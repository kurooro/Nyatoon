# Nyaa-Kit et Nyatoon — prototype local manga/webtoon

## Résumé

Nyatoon sera reconstruite comme une application Flutter locale dédiée aux
mangas et aux webtoons. Elle conservera les principes d'interface validés dans
le prototype Nyanim/Anima — accueil éditorial, reprise de lecture, rails de
contenu, navigation persistante et réglages regroupés — mais ne reprendra pas
ses modèles métier anime, son authentification ni son lecteur vidéo.

Le design system commun sera un dépôt séparé nommé **Nyaa-Kit**. Nyaa-Kit sera
un package Flutter indépendant, réutilisable par les autres projets Nya et
sans dépendance vers Nyatoon. Nyatoon consommera une version Git taguée du
package.

La première livraison sera un prototype local complet : le catalogue, les
chapitres de démonstration, la bibliothèque, les favoris, les statuts, la
progression et les préférences seront stockés sur l'appareil. Aucun compte,
aucune API distante et aucun identifiant de connexion ne seront nécessaires.

## Dépôts et stratégie de migration

### Dépôt `kurooro/Nyaa-Kit`

Ce dépôt contiendra le package Dart/Flutter `nyaa_kit`. Il ne connaîtra ni les
mangas, ni les webtoons, ni les chapitres, ni les règles propres à une
application de lecture.

Sa responsabilité sera limitée à :

- définir les tokens visuels et les thèmes clair/sombre ;
- fournir les composants visuels génériques ;
- fournir le shell de navigation responsif ;
- documenter et tester l'API publique du package ;
- publier des versions Git taguées, en commençant par `v0.1.0`.

### Dépôt `kurooro/Nyatoon`

Ce dépôt restera l'application produit. Le code actuel ne sera pas supprimé
de l'historique Git, mais le contenu applicatif de `app/` sera remplacé par la
nouvelle base après validation de la spécification et du plan d'implémentation.

La nouvelle branche de travail sera distincte de
`feat/nyatoon-foundations-build`. Cette branche historique et ses workflows
resteront disponibles comme référence jusqu'à la validation de la nouvelle
application.

Nyatoon déclarera Nyaa-Kit comme dépendance Git versionnée :

```yaml
nyaa_kit:
  git:
    url: https://github.com/kurooro/Nyaa-Kit.git
    ref: v0.1.0
```

Une modification du kit donnera lieu à un nouveau tag avant d'être consommée
par Nyatoon. Les deux dépôts auront leur propre analyse, suite de tests et
workflow GitHub Actions.

## Principes visuels hérités de Nyanim/Anima

Le style de base sera conservé, sans recopier les composants métier de
l'ancien client :

- surfaces douces et hiérarchie de profondeur inspirées du claymorphisme ;
- palette dérivée d'une couleur de marque, avec variantes clair et sombre ;
- ombres et halos mesurés, suffisamment légers pour ne pas alourdir les cartes
  et les boutons ;
- transitions courtes et cohérentes ;
- contenu organisé en rails et sections éditoriales ;
- navigation persistante entre les écrans principaux ;
- lecteur hors du shell de navigation afin de permettre une lecture immersive.

Nyaa-Kit exposera les primitives et composants. Nyatoon décidera de leur
contenu, de l'ordre des sections et des règles de bibliothèque.

## Surface publique de Nyaa-Kit

### Fondations

Le package exposera des tokens nommés et stables, plutôt que des couleurs
écrites directement dans les écrans :

- palette sémantique : marque, accent, surfaces, texte, bordures, états et
  couleurs de statut ;
- typographie et styles de texte ;
- espacements, rayons, élévations et niveaux de profondeur ;
- durées et courbes d'animation ;
- contraintes responsives communes.

Le point d'entrée public fournira une configuration d'application de type
`NyaaApp` ou équivalente, ainsi que les thèmes et extensions nécessaires aux
composants. Le nom final de chaque symbole sera fixé dans le plan
d'implémentation en respectant l'API Dart idiomatique.

### Structure et navigation

Nyaa-Kit fournira :

- un shell d'application avec surface et arrière-plan cohérents ;
- une navigation mobile par barre inférieure ;
- une navigation desktop par rail ou barre latérale selon la largeur ;
- des destinations génériques avec icône, libellé et route fournis par le
  consommateur ;
- des conteneurs responsifs pour adapter les marges et les grilles.

Le kit ne décidera pas quelles routes existent dans Nyatoon. Il fournira la
structure visuelle et les callbacks nécessaires.

### Composants génériques

La première version du kit contiendra les composants réutilisables suivants :

- surfaces, panneaux et cartes ;
- boutons principaux, secondaires et icônes ;
- champs de saisie, interrupteurs, cases à cocher et curseurs ;
- puces de filtre et sélecteurs ;
- barres de progression ;
- grilles responsives ;
- rails horizontaux ;
- feuilles modales et panneaux de confirmation ;
- états de chargement, vide, erreur et hors-ligne ;
- sections de paramètres.

### Composants de contenu génériques

Ces composants accepteront des données d'affichage et des callbacks, sans
importer les entités de Nyatoon :

- `NyaaPosterCard` : couverture verticale, titre et métadonnées courtes ;
- `NyaaWideCard` : couverture et contenu horizontal ;
- `NyaaProgressCard` : reprise avec pourcentage ou progression de chapitre ;
- `NyaaReleaseCard` : œuvre, chapitre, date et badge de nouveauté ;
- `NyaaMediaRail` : titre, sous-titre et liste horizontale ;
- `NyaaHeroBanner` : contenu mis en avant, image, résumé court et actions.

Chaque composant devra fonctionner avec des images locales ou distantes et
prévoir un état de remplacement quand aucune image n'est disponible.

### Limites du kit

Nyaa-Kit ne contiendra pas :

- de classes `Manga`, `Webtoon`, `Chapter` ou `LibraryEntry` ;
- de règles de statut, de favoris ou de progression ;
- de navigation codée en dur vers les routes de Nyatoon ;
- de client réseau, de base Drift ou d'authentification ;
- de lecteur de pages ou de source de contenu.

## Fonctionnalités de Nyatoon v0.1

### Démarrage

L'application démarre directement sur l'accueil. Aucun écran de connexion ne
sera affiché et aucun backend ne sera appelé. Un catalogue de démonstration
local sera inséré ou vérifié au premier démarrage, puis les données de
l'utilisateur seront conservées séparément.

### Navigation

Les destinations principales seront :

1. **Accueil** ;
2. **Explorer** ;
3. **Bibliothèque** ;
4. **Paramètres**.

Les fiches d'œuvres seront ouvertes depuis l'accueil, l'exploration ou la
bibliothèque. Le lecteur sera une route plein écran hors du shell afin que la
navigation principale ne recouvre pas la lecture.

Les routes fonctionnelles seront équivalentes à :

```text
/home
/explore
/library
/settings
/manga/:id
/reader/:chapterId
```

Les noms internes pourront évoluer, mais les responsabilités et la hiérarchie
resteront celles-ci.

### Accueil

L'ordre des sections est intentionnel :

1. **Reprendre la lecture** : œuvres commencées, dernier chapitre et
   progression ;
2. **Dernières sorties** : chapitres récemment ajoutés, avec date et badge de
   nouveauté ;
3. **À découvrir** : recommandations issues du catalogue local ;
4. **Tendances** : œuvres populaires dans les données de démonstration ;
5. **Mangas et webtoons** : sélections ou rails permettant de distinguer les
   deux formats.

La section « Dernières sorties » sera visible à chaque ouverture lorsqu'elle
contient des entrées. Elle sera prioritaire dans le parcours de découverte,
car les nouvelles sorties sont un besoin central d'une application de lecture.

Si aucune progression n'existe, « Reprendre la lecture » sera masqué ou
remplacé par un état d'accueil compact ; l'écran ne montrera pas un rail vide.

### Explorer

Explorer permettra de rechercher et filtrer le catalogue local par :

- type : manga ou webtoon ;
- genre ;
- statut de publication ;
- ordre de popularité, titre ou date d'ajout.

Les résultats seront affichés dans une grille responsive issue de Nyaa-Kit.
La recherche sera locale et instantanée dans cette version.

### Fiche d'œuvre

La fiche affichera :

- couverture, titre principal et titre secondaire éventuel ;
- type manga/webtoon ;
- auteur et artiste quand ils existent ;
- genres et statut de publication ;
- résumé ;
- action de favori ;
- statut de bibliothèque ;
- liste des chapitres de démonstration, avec date et état de lecture.

Une action principale ouvrira le dernier chapitre commencé ou le premier
chapitre disponible. La fiche ne prétendra pas fournir de contenu distant.

### Bibliothèque

La bibliothèque sera alimentée par les actions locales de l'utilisateur et non
par une requête réseau. Elle offrira :

- des onglets ou filtres manga, webtoon et tous les contenus ;
- les statuts « En cours », « À lire », « Terminé », « En pause » et
  « Abandonné » ;
- un filtre favoris ;
- une recherche locale ;
- un tri par dernière activité, titre et progression ;
- une grille responsive de couvertures ;
- un état vide guidant vers Explorer.

Les compteurs et les filtres porteront uniquement sur les œuvres visibles dans
le type sélectionné, afin d'éviter d'annoncer des résultats absents de la vue.

### Lecteur de transition

La première version fournira un écran de transition de lecteur, hors de la
navigation principale. Il présentera le titre, le chapitre choisi, les
commandes prévues et une progression de démonstration clairement identifiée.

Il mémorisera la progression locale lorsqu'une interaction de lecture est
effectuée, mais ne téléchargera ni ne chargera de vraies pages. La lecture
réelle, le préchargement, le mode page et le défilement vertical seront conçus
dans une tranche ultérieure à partir de la même interface de chapitre.

### Paramètres

Les paramètres seront locaux et regroupés en sections :

- **Apparence** : thème système, clair ou sombre ; palette de marque ;
  réduction des animations ;
- **Lecture** : mode page ou défilement vertical prévu, sens de lecture,
  ajustement de l'image et masquage automatique des commandes ;
- **Bibliothèque** : comportement des favoris et statut par défaut ;
- **Données locales** : taille estimée, réinitialisation du catalogue de
  démonstration et suppression des données utilisateur ;
- **À propos** : version de Nyatoon et version de Nyaa-Kit.

Les options de lecture qui ne pilotent pas encore un vrai contenu seront
présentées comme préférences prêtes pour le lecteur à venir, sans simuler une
fonctionnalité absente.

## Modèle de données local

Nyatoon utilisera une base Drift locale comme source de vérité de l'interface.
Les modèles métier resteront dans Nyatoon, indépendants des widgets de
Nyaa-Kit.

Le modèle minimal comprendra :

- `works` : titre, type, résumé, images, auteur, genres et statut ;
- `chapters` : œuvre, numéro, titre, date de sortie et ordre ;
- `library_entries` : œuvre, favori, statut et date de dernière activité ;
- `reading_progress` : œuvre, chapitre, progression et date de mise à jour ;
- `preferences` : apparence, lecture et options locales sérialisées.

Les données de démonstration seront déterministes et comprendront assez de
mangas, webtoons, chapitres récents et états variés pour rendre visibles tous
les rails et filtres. Une migration ou une réinitialisation ne devra jamais
effacer les préférences sans action explicite de l'utilisateur.

Riverpod exposera les flux et commandes nécessaires aux écrans. Toute mutation
qui concerne la bibliothèque ou la progression sera écrite localement avant
de rafraîchir l'interface.

## Tests et vérification

### Nyaa-Kit

Les tests couvriront :

- dérivation des palettes clair/sombre ;
- rendu des composants dans leurs variantes principales ;
- comportement responsive du shell et des grilles ;
- états vide, erreur, chargement et image manquante ;
- API publique documentée par au moins un exemple exécutable.

### Nyatoon

Les tests couvriront :

- insertion et lecture du catalogue de démonstration ;
- persistance des favoris, statuts et progressions après redémarrage du
  conteneur ;
- filtres et tris de la bibliothèque ;
- présence et ordre des sections de l'accueil, dont « Dernières sorties » ;
- navigation vers une fiche et un chapitre ;
- sauvegarde et réinitialisation des paramètres ;
- parcours principal sans réseau.

Chaque dépôt exécutera `flutter analyze` et `flutter test` dans GitHub Actions.
Nyatoon conservera des builds GitHub natifs pour Android, iOS, macOS et
Windows. L'iOS de la première version restera non signé tant que les secrets
Apple ne sont pas configurés.

## Ordre de réalisation

1. créer le dépôt Nyaa-Kit et son package Flutter minimal ;
2. implémenter les tokens, thèmes et composants génériques du kit ;
3. ajouter les tests, la documentation et le tag `v0.1.0` de Nyaa-Kit ;
4. créer la branche de reconstruction dans Nyatoon et remplacer l'ancienne
   application par une base locale neuve ;
5. intégrer Nyaa-Kit par dépendance Git ;
6. construire les données locales et les écrans dans l'ordre accueil,
   exploration, fiche, bibliothèque, lecteur de transition et paramètres ;
7. vérifier les tests, l'analyse et les parcours sur les quatre plateformes ;
8. lancer les builds GitHub et valider les artefacts avant de proposer le
   remplacement de la branche applicative de référence.

## Décisions explicites

- Le dépôt Nyatoon est conservé ; son historique et sa branche actuelle ne
  sont pas supprimés.
- Nyaa-Kit est un dépôt séparé, pas un sous-dossier de Nyatoon.
- La première version ne demande aucun compte et ne contient aucun identifiant
  de démonstration à saisir.
- Le catalogue est local et déterministe ; les dernières sorties ne sont pas
  encore un flux distant en temps réel.
- Le lecteur réel de pages, les sources externes, la synchronisation et les
  téléchargements appartiennent à des tranches ultérieures.
- Les types et règles manga/webtoon restent dans Nyatoon ; Nyaa-Kit demeure
  générique.
