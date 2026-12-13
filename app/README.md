# Nyatoon — client Flutter

La bibliothèque affiche d’abord les données locales. Après la synchronisation,
les titres et affiches absents du cache sont récupérés par lots avec
`GET /api/anime/cards`. La récupération automatique des vignettes nécessite
une version du serveur qui expose cette route.

Clients natifs macOS (Apple Silicon uniquement), Windows, iOS et Android. Ce document décrit les
**décisions d'architecture**.

> Les commandes d'analyse et de test figurent dans la [mise en route](#mise-en-route).

> Interface : les règles visuelles (palette dérivée de `#643E5B`,
> claymorphisme retenu, plans de profondeur, inventaire des composants)
> vivent dans [`DESIGN.md`](DESIGN.md).

> Frontière avec le serveur : le seul contrat partagé est
> [`../contracts/openapi.json`](../contracts/openapi.json), régénéré par
> `make openapi`. Les builds desktop embarquent également la passerelle
> `server/streamer/` dans un processus distinct.

---

## Le principe qui commande tout : offline-first

L'application **n'attend jamais le réseau pour écrire**. Mettre un épisode en
pause dans le métro doit fonctionner exactement comme au salon.

```
       UI (Riverpod)
            │  lit / écrit
            ▼
   Repository (domain)
            │
       ┌────┴────┐
       ▼         ▼
   drift      Outbox            ← source de vérité LOCALE
  (SQLite)   (file d'envoi)
                 │  au retour du réseau
                 ▼
          POST /api/sync/state
                 │
            WebSocket ◄──── deltas des autres appareils
```

Conséquences directes, à ne pas contourner :

1. **drift est la source de vérité de l'UI.** Aucun écran ne lit l'API
   directement. Un écran qui affiche un *spinner* réseau au démarrage est un
   bug d'architecture, pas un problème de performance.
2. **Toute mutation passe par l'outbox.** On écrit dans drift *et* on empile
   une intention de synchronisation, dans la même transaction locale. Sans
   cela, une écriture faite hors-ligne juste avant la fermeture de
   l'application serait perdue.
3. **Le serveur peut refuser.** Sa réponse contient des `conflicts` avec la
   valeur serveur : le client l'applique telle quelle, sans discuter. C'est le
   serveur qui arbitre — voir
   [`../contracts/sync-protocol.md`](../contracts/sync-protocol.md).

---

## Arborescence

```
app/
├── pubspec.yaml
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── config/          # environnements, URL d'API
│   │   ├── di/              # providers Riverpod racine
│   │   ├── router/          # go_router, routes typées
│   │   ├── theme/           # design tokens, thèmes clair/sombre
│   │   └── result.dart      # Result<T, E> — pas d'exceptions en couche métier
│   ├── data/
│   │   ├── local/
│   │   │   ├── database.dart      # drift : schéma miroir du serveur
│   │   │   ├── daos/              # un DAO par agrégat
│   │   │   └── sync_outbox.dart   # ★ file des mutations locales
│   │   ├── remote/
│   │   │   ├── api_client.dart    # dio + intercepteur de rafraîchissement
│   │   │   ├── ws_client.dart     # WebSocket + reconnexion exponentielle
│   │   │   └── dto/               # généré depuis contracts/openapi.json
│   │   └── repositories/          # implémentations offline-first
│   ├── domain/
│   │   ├── entities/        # objets métier purs, sans dépendance
│   │   ├── repositories/    # interfaces
│   │   └── usecases/
│   ├── features/
│   │   ├── onboarding/      # ★ langue + qualité, 1ʳᵉ connexion
│   │   ├── auth/
│   │   ├── home/            # GET /api/home, en un seul appel
│   │   ├── catalog/         # fiche anime UNIQUE
│   │   ├── library/         # bibliothèque, statuts, statistiques
│   │   ├── player/          # ★ lecteur + sélecteur de source
│   │   ├── profile/
│   │   └── settings/
│   │       └── advanced/    # ★ flux RSS personnels
│   └── shared/
│       ├── widgets/
│       └── extensions/
└── test/
```

---

## Points d'attention par fonctionnalité

### Onboarding (`features/onboarding/`)

Trois écrans, pas un de plus : langue, qualité, économie de données. Chaque
écran supplémentaire fait abandonner des utilisateurs, et tout reste
modifiable ensuite. Si l'utilisateur passe l'étape, le serveur applique
**1080p VOSTFR**.

`POST /api/onboarding/preferences`

### Fiche anime (`features/catalog/`)

Une œuvre = **un écran**. Le serveur ne renvoie qu'une source par épisode —
celle qui correspond aux réglages du compte. N'affichez le bouton « changer de
source » que si `episode.source_count > 1`.

`GET /api/anime/{id}`

### Lecteur (`features/player/`) — le point le plus subtil

`GET /api/episodes/{id}/sources` distingue **deux gestes que l'interface ne
doit jamais confondre** :

| Champ | Signification | Ce que fait l'UI |
|---|---|---|
| `inline_audio_tracks` | Pistes présentes dans le fichier en cours (MULTi) | Bascule **instantanée**, aucun téléchargement |
| `languages_requiring_switch` | Langues disponibles sur une **autre** release | Changement de torrent : prévenir, puis reprendre à la même seconde |

Présenter les deux dans la même liste laisserait croire qu'un simple bouton
suffit, alors qu'un téléchargement de plusieurs centaines de mégaoctets
démarre.

Chaque source porte `swarm_health` (`excellent` / `good` / `fair` / `poor`) :
affichez-le. En P2P, une source magnifique sans pairs ne se lit pas, et
l'utilisateur doit pouvoir en juger.

Le choix manuel est **synchronisé** (`preferred_release_id` dans
`UserEpisodeProgress`) : changer de source sur macOS doit se retrouver sur
iPhone.

### Paramètres avancés (`features/settings/advanced/`)

Ajout de flux RSS personnels. Le bouton « Tester » (`POST
/api/settings/feeds/preview`) montre le résultat **avant** enregistrement.
Gardez « réinitialiser aux réglages par défaut » toujours visible : c'est ce
qui rend acceptable d'exposer des réglages fins.

---

## Synchronisation côté client

Chaque couple serveur/compte a son fichier SQLite : bibliothèque,
progressions, cache, outbox et curseur. Après mise à niveau, une reconnexion
est nécessaire et la première synchronisation repart de zéro. L'ancien
`anima.sqlite` est conservé à part. Ses mutations jamais reçues par le
serveur ne sont pas attribuées automatiquement à un compte.

```
Démarrage
  ├─ lire drift → afficher immédiatement (jamais d'attente réseau)
  ├─ ouvrir /ws/sync?token=…&since=<curseur>
  └─ vider l'outbox → POST /api/sync/state

À chaque mutation
  ├─ écrire drift + outbox (une seule transaction locale)
  └─ déclencher une synchro différée (~2 s d'anti-rebond)

Réception d'une notification WebSocket
  └─ synchroniser par HTTP → l'UI se rafraîchit à la validation de la page

Reconnexion
  └─ TOUJOURS GET /api/sync/delta?since=<curseur>
```

**Le WebSocket ne garantit rien.** C'est le `delta` HTTP qui assure la
cohérence ; le temps réel ne fait que supprimer l'attente. Un client qui se
fierait au seul WebSocket perdrait des données à chaque coupure.

Trois règles à ne pas enfreindre côté client :

- **Conserver `next_sync_token` en base locale**, pas en mémoire. C'est le
  curseur ; le perdre force un rattrapage complet.
- **Ne jamais recalculer `total_watch_time_seconds` localement.** Pousser des
  `watch_sessions` avec un `client_session_id` stable ; le serveur agrège.
  Recalculer localement produit des totaux divergents entre appareils.
- **Ne pas corriger l'horloge de l'appareil.** Le serveur rabat les
  horodatages trop en avance et le signale par `clock_skew_detected` : montrez
  un avertissement, ne trichez pas.

---

## Choix techniques

| Besoin | Retenu | Pourquoi |
|---|---|---|
| État | Riverpod | Providers testables, pas de `BuildContext` en couche métier |
| Base locale | drift | SQL typé à la compilation, migrations, requêtes réactives |
| Réseau | dio | Intercepteurs (rafraîchissement de jeton, `request_id`) |
| DTO | générés depuis OpenAPI | Le contrat ne peut pas dériver en silence |
| Navigation | go_router | Liens profonds, indispensable pour « reprendre l'épisode » |
| Torrent | **local sur macOS et Windows**, passerelle serveur sur mobile | WebTorrent rejoint l'essaim et sert les plages HTTP à mpv. Sur ordinateur, le processus démarre à la lecture, écoute uniquement sur `127.0.0.1` et s'arrête en quittant le lecteur. Les pairs voient l'adresse IP de l'ordinateur. |

---

## Mise en route

Utilisez Flutter 3.47 ou plus récent (Dart 3.13 minimum).

```bash
cd app
flutter pub get --enforce-lockfile
dart run build_runner build
flutter analyze --no-pub
flutter test --no-pub
```

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:8000
```

Les archives desktop de CI contiennent Node et le moteur WebTorrent. Pour
essayer la lecture depuis `flutter run` sur Mac ou Windows, ajoutez
`--dart-define=NYANIM_STREAMER_DIR=/chemin/absolu/vers/le/moteur`. Ce dossier
doit contenir `node` (ou `node.exe`), `server.js`, `video.js`, `package.json`
et les `node_modules` de `server/streamer` installés pour la machine avec
Node 22. Une application sans moteur empaqueté affiche une erreur de lecture.
