# Nyatoon — fondations et système de design partagé

**Date :** 2026-12-13  
**Statut :** proposition validée en conversation, en attente de revue du document  
**Périmètre :** première tranche de Nyatoon : package visuel partagé et fondations de l’application.

## Objectifs

1. Créer un package Flutter autonome de système de design, réutilisable par Nyatoon, Nyanim et de futurs projets.
2. Fonder Nyatoon sur l’application Flutter d’Anima, en conservant son langage visuel et ses éléments génériques utiles.
3. Faire fonctionner Nyatoon en local sans dépendre du serveur Nyanim, tout en préparant une frontière de synchronisation compatible avec son intégration future.
4. Isoler le domaine manga/webtoon, ses favoris et sa progression de lecture du domaine anime.
5. Préparer macOS, Android, Windows et iOS comme plateformes de l’application.

## Découpage produit

Le projet complet se réalise en livrables successifs :

1. **Fondations et design partagé** — décrit dans cette spécification.
2. **Sources et lecture** — reprise du prototype `wakuro/Anima` (`feature/plugins-sources`, commit `46788ce2a4445b126bbbc87008c70ecb91d72d70`), adaptation des sources Mihon et lecteur manga/webtoon.
3. **Catalogue enrichi et expérience d’accueil** — identification des œuvres, métadonnées et visuels externes, fiches, dernières sorties, reprise de lecture et favoris.

Les étapes 2 et 3 disposeront de spécifications et de plans d’implémentation propres. La présente spécification n’intègre pas leur logique au premier livrable.

## Dépôts et dépendances

- `kurooro/Nyatoon` reste le dépôt de l’application.
- `kurooro/nya-design-system` est un dépôt distinct hébergeant le package Flutter commun.
- Le package partagé ne dépend d’aucune application et n’inclut aucune logique métier de catalogue, d’authentification ou de synchronisation.
- Nyatoon consomme le package partagé par une référence de dépôt versionnée compatible avec l’outillage Flutter/Dart. Nyanim migrera vers cette dépendance après que l’API publique du package sera stabilisée.
- Le dépôt de design peut être intégré à un autre projet Flutter sans reprendre les données ou services de Nyatoon.

## Package `nya-design-system`

### Contenu public

- **Tokens** : palettes, couleurs sémantiques, espaces, rayons, dimensions, profondeur, ombres, durées et courbes d’animation.
- **Thèmes** : thèmes Flutter et extensions typées, avec modes clair et sombre et possibilité d’overrides propres à l’application consommatrice.
- **Typographie** : styles et familles typographiques. Les polices embarquées ne sont publiées qu’avec une licence permettant explicitement leur redistribution ; la licence et l’attribution de chaque fichier sont incluses.
- **Icônes et illustrations** : API d’icônes, SVG et autres ressources vectorielles livrées avec leurs licences et attributions. Les icônes standard Flutter/Material ne sont pas recopiées sans besoin ni droit distinct.
- **Composants** : boutons, surfaces, champs, puces, badges, progression, menus, images, cartes d’affiche, rails de contenu et composants spatiaux utilisés par Anima.
- **Documentation et exemple** : inventaire et usage des tokens/composants, plus une petite app d’exemple compilable.

### Principes visuels à préserver

- Une palette pilotée par tokens ; les écrans ne fixent pas leur propre palette.
- Relief claymorphique réservé aux commandes et surfaces interactives ; les affiches, bandeaux, illustrations et textes de contenu restent visuellement nets.
- Source lumineuse cohérente et niveaux de profondeur explicites.
- Animations définies centralement et respectueuses des préférences de mouvement de la plateforme.
- Images de contenu adaptables au thème, avec un état de chargement et un repli visuel qualitatif.
- Le package expose une API Flutter publique documentée ; les détails internes demeurent privés.

### Licence des ressources

Aucune police, icône, illustration ou image n’est intégrée avant vérification de sa licence de redistribution. Le code du package et les ressources tierces ont des notices de licence distinctes. Toute attribution requise est fournie avec le package et affichable par les apps consommatrices.

## Application Nyatoon

### Socle

- Reprendre l’application Flutter existante d’Anima comme base, dans le dépôt séparé Nyatoon, puis adapter son identité, sa navigation et ses fonctions au manga/webtoon.
- Réutiliser les structures et dépendances génériques après examen de leurs usages ; retirer les fonctions et dépendances strictement liées au streaming d’épisodes lorsqu’elles ne servent pas Nyatoon.
- Consommer le système de design partagé pour les éléments visuels communs au lieu de maintenir une seconde implémentation de ces primitives dans Nyatoon.
- Conserver les quatre cibles Flutter : macOS, Android, Windows et iOS. La compilation et les éventuelles limites natives seront vérifiées par plateforme au cours de l’implémentation.

### Données et hors-ligne

- Le stockage local est la source de vérité pour l’expérience de base et reste utilisable sans compte ni réseau.
- Le domaine local propre à Nyatoon contient les concepts nécessaires à la bibliothèque, aux sources installées, aux œuvres identifiées, aux chapitres et à l’état de lecture.
- Les favoris manga/webtoon sont distincts des favoris anime, films et séries de Nyanim/Anima.
- La progression de lecture conserve l’œuvre, le chapitre/source et la position/page ou l’emplacement de défilement, sous une forme extensible aux lecteurs retenus dans l’étape 2.
- Les identifiants externes de métadonnées et identifiants natifs d’extensions restent distincts et qualifiés par fournisseur ; aucune clé d’un fournisseur n’est supposée globalement unique.

### Synchronisation future

- L’application n’appelle pas le serveur Nyanim dans cette tranche.
- Les cas d’usage locaux passent par des interfaces de dépôt afin que l’ajout futur de synchronisation ne lie pas les écrans ou le lecteur au transport réseau.
- Les opérations de synchronisation devront, dans une tranche ultérieure, traiter les conflits et les modifications hors ligne sans compromettre la progression enregistrée localement.
- La forme du protocole et les tables serveur sont hors de portée tant que le serveur Nyanim central n’a pas défini son contrat multi-application.

## Architecture logique

```text
Nyanim ─────┐
Nyatoon ────┼──> nya-design-system (tokens, thème, composants, assets sous licence)
Futur app ──┘

Nyatoon UI -> cas d’usage et dépôts -> stockage local
                                      └─> interface de synchronisation future (inactive)
```

Le système de design est une dépendance unidirectionnelle. Le stockage local et le modèle métier restent dans Nyatoon. Les intégrations de source et de métadonnées sont des fournisseurs remplaçables et seront détaillées dans les tranches suivantes.

## Gestion des erreurs et états visuels

- L’application s’ouvre sans réseau ; une erreur réseau ne bloque ni la bibliothèque locale ni la progression.
- Les vues de contenu prévoient chargement, contenu vide, erreur récupérable et repli visuel.
- Une ressource de design manquante ou une image absente ne doit pas rendre une commande ou un écran inutilisable.
- Les fonctions non encore implémentées ne sont pas présentées comme disponibles.

## Vérification et critères d’acceptation

### Package partagé

- Un projet Flutter indépendant résout le package par son entrée publique.
- L’app d’exemple compile et montre au moins le thème, les tokens et les principaux composants.
- Les tests widget valident les comportements et thèmes documentés des composants exportés.
- Les assets distribués sont inventoriés avec leurs licences et attributions.

### Nyatoon

- Le dépôt Nyatoon contient une app Flutter autonome et n’exige pas le dépôt Anima comme dépendance à l’exécution.
- L’app s’initialise et affiche son enveloppe sur chacune des cibles macOS, Android, Windows et iOS disponibles dans l’environnement de test ; les tests hors environnement natif sont signalés explicitement.
- Une donnée locale de bibliothèque, de favori et de progression peut être créée, lue et conservée après redémarrage sans connexion au serveur.
- Les favoris Nyatoon utilisent un domaine/stockage propre et ne modifient pas la bibliothèque anime d’Anima/Nyanim.
- La dépendance au système de design est unidirectionnelle ; le package partagé ne dépend pas de Nyatoon.
- Les vérifications Flutter (`format`, `analyze`, tests pertinents et builds disponibles) réussissent avant livraison.

## Hors périmètre

- Intégration opérationnelle des extensions Mihon, exécution de scripts JavaScript, contournement Cloudflare ou authentification interactive de sources.
- Lecteur de pages, lecteur vertical, préchargement et téléchargement de chapitres.
- Choix final des API de métadonnées et règles de rapprochement de titres.
- Refonte complète de l’accueil et fiches de catalogue enrichies.
- Comptes, synchronisation effective, déploiement du serveur Nyanim et protocole de conflits.
- Import de toutes les ressources ou de toute la configuration du client Anima sans audit de licence et dépendances.

## Décisions prises

- Nyatoon est une application séparée, fondée sur l’app Flutter Anima existante.
- L’expérience démarre en local ; le serveur Nyanim est une cible future.
- La progression 3 → 2 → 1 signifie fondations, sources/lecteur, puis catalogue/accueil.
- Le système de design partagé est un dépôt autonome et réutilisable.
- Le kit inclut tokens, thèmes, typographie, polices redistribuables, icônes/SVG, composants et règles de mise en page, sans domaine métier.
