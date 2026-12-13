# Nyatoon

Projet d’application indépendante dédiée aux mangas et aux webtoons, dans l’esprit visuel de Nyanim.

**Statut : en pause.** Le développement reste concentré sur Nyanim.

## Builds GitHub Actions

Les vérifications Flutter s'exécutent automatiquement sur chaque push et chaque
pull request via [CI](.github/workflows/ci.yml).

Les builds natifs sont centralisés dans GitHub Actions via [Platform builds](.github/workflows/builds.yml) :

- `Actions > Platform builds > Run workflow` lance manuellement les builds ;
- un tag `v*` lance automatiquement les builds et publie les quatre artefacts
  dans une GitHub Release ;
- Android produit un APK release ;
- macOS produit une archive de `Nyatoon.app` ;
- Windows produit une archive de l'application release ;
- iOS produit une archive `.app` non signée.

Pour publier une version :

```bash
git tag v0.1.0
git push origin v0.1.0
```

L'artefact iOS est volontairement non signé : il doit être signé avec un compte
Apple, un certificat et un profil de provisioning avant installation ou
distribution. Le workflow ne produit donc pas encore d'IPA App Store signé.

## Pour la reprise

Le prototype de lecture est conservé dans le dépôt `wakuro/Anima`, sur la branche [`feature/plugins-sources`](https://github.com/wakuro/Anima/tree/46788ce2a4445b126bbbc87008c70ecb91d72d70/app/lib/features/sources) au commit `46788ce`. Il contient l’import des sources, les adaptateurs MangaDex et Madara et les lecteurs par pages et en défilement vertical.

Les pistes à reprendre dans Nyatoon sont les fiches illustrées, les dernières sorties, la reprise de lecture, les favoris propres à la lecture et la compatibilité des sources nécessitant une vérification interactive.
