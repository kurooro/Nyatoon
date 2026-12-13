# Nya Design System Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a standalone, reusable Flutter package containing the shared Nyanim/Nyatoon visual language, tokens, themes, licensed assets, and domain-neutral components.

**Architecture:** `nya_design_system` is a dependency-free-from-apps Flutter package. Its public barrel exports tokens, themes, icons, and domain-neutral widgets; it does not import Nyatoon, Nyanim, Anima repositories, application routers, database models, or network services. The package is published in its own Git repository and consumed by applications through a versioned Git/tag reference.

**Tech Stack:** Dart/Flutter package, Material 3, `flutter_svg` for explicitly licensed SVG assets, `flutter_test`, `flutter_lints`, GitHub Actions.

## Global Constraints

- Preserve the Anima visual language: dark plum palette, claymorphism for controls, flat content imagery, spatial depth, and centralized motion tokens.
- Use one seed color and semantic tokens; application screens must not hard-code the package palette.
- Do not add a font, icon, illustration, or image unless its redistribution license is recorded in the package.
- The package must not contain anime/manga/source/player/catalog business models.
- Public API is exposed only through `lib/nya_design.dart`; implementation files remain under `lib/src/`.
- Support the Flutter platforms required by consumers: macOS, Android, Windows, and iOS.
- Every task ends with formatting, analysis, and the smallest relevant test command.

---

### Task 1: Scaffold the standalone package repository

**Files:**
- Create: `/home/openclawuser/projects/nya-design-system/pubspec.yaml`
- Create: `/home/openclawuser/projects/nya-design-system/analysis_options.yaml`
- Create: `/home/openclawuser/projects/nya-design-system/lib/nya_design.dart`
- Create: `/home/openclawuser/projects/nya-design-system/lib/src/nya_design_version.dart`
- Create: `/home/openclawuser/projects/nya-design-system/test/nya_design_smoke_test.dart`
- Create: `/home/openclawuser/projects/nya-design-system/README.md`
- Create: `/home/openclawuser/projects/nya-design-system/LICENSE`
- Create: `/home/openclawuser/projects/nya-design-system/.gitignore`

**Interfaces:**
- Produces the import `package:nya_design/nya_design.dart`.
- Produces a package repository that can be connected to `kurooro/nya-design-system`.

- [ ] **Step 1: Create the package directory without touching Nyatoon.**

```bash
mkdir -p /home/openclawuser/projects/nya-design-system
cd /home/openclawuser/projects/nya-design-system
flutter create --template=package --platforms=android,ios,macos,windows .
```

- [ ] **Step 2: Set the package identity and dependency policy.**

`pubspec.yaml` must contain:

```yaml
name: nya_design
description: Shared Nya visual language and Flutter components.
publish_to: none
version: 0.1.0
environment:
  sdk: ^3.8.0
  flutter: '>=3.32.0'
dependencies:
  flutter:
    sdk: flutter
  flutter_svg: ^2.1.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

The package does not depend on Riverpod, Drift, Dio, GoRouter, media players, or application services.

- [ ] **Step 3: Replace generated exports with the public barrel.**

`lib/nya_design.dart` must export only the package marker at this stage:

```dart
library nya_design;

export 'src/nya_design_version.dart';
```

`lib/src/nya_design_version.dart` must contain:

```dart
const nyaDesignVersion = '0.1.0';
```

- [ ] **Step 4: Add a package smoke test.**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:nya_design/nya_design.dart';

void main() {
  test('public barrel exposes the package version', () {
    expect(nyaDesignVersion, '0.1.0');
  });
}
```

- [ ] **Step 5: Verify and commit.**

```bash
flutter pub get
dart format lib test
flutter analyze
flutter test test/nya_design_smoke_test.dart
git add .
git commit -m "chore: scaffold shared Nya design package"
```

Expected result: package resolution, analysis, and the smoke test pass.

### Task 2: Port tokens, palette, and themes from Anima

**Files:**
- Create: `lib/src/tokens/nya_tokens.dart`
- Create: `lib/src/theme/nya_palette.dart`
- Create: `lib/src/theme/nya_theme.dart`
- Modify: `lib/nya_design.dart`
- Create: `test/theme/nya_palette_test.dart`
- Create: `test/theme/nya_theme_test.dart`

**Reference files:**
- `/home/openclawuser/projects/Anima/app/lib/core/theme/app_palette.dart`
- `/home/openclawuser/projects/Anima/app/lib/core/theme/app_theme.dart`
- `/home/openclawuser/projects/Anima/app/lib/core/theme/clay_tokens.dart`

**Interfaces:**
- `NyaPalette.fromSeed(Color seed, Brightness brightness)` returns all semantic colors.
- `NyaTheme.light()` and `NyaTheme.dark()` return `ThemeData` with `NyaPalette` as a theme extension.
- `BuildContext.nyaPalette` reads the active package palette.
- `NyaSpace`, `NyaRadii`, `NyaMotion`, `NyaDepth`, and `NyaMediaRatio` expose spacing, shape, motion, depth, and media ratios.

- [ ] **Step 1: Write tests for semantic palette generation and token values.**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nya_design/nya_design.dart';

void main() {
  test('dark palette derives semantic surfaces from the shared seed', () {
    final palette = NyaPalette.fromSeed(NyaPalette.kSeed, Brightness.dark);
    expect(palette.canvas, isNot(palette.surfaceHigh));
    expect(palette.brand, NyaPalette.kSeed);
    expect(palette.isDark, isTrue);
  });

  test('tokens keep the four-point spacing rhythm', () {
    expect(NyaSpace.xs, 8);
    expect(NyaSpace.md, 16);
    expect(NyaRadii.rMd, const BorderRadius.all(Radius.circular(20)));
    expect(NyaMotion.fast, const Duration(milliseconds: 180));
  });
}
```

- [ ] **Step 2: Port `AppPalette` into `NyaPalette` without application names.**

Copy the HSL derivation and semantic fields from Anima, rename the public type, and retain `kSeed == Color(0xFF643E5B)`. Keep health colors and danger as semantic status colors; do not expose raw screen-specific colors.

- [ ] **Step 3: Port `clay_tokens.dart` into `nya_tokens.dart`.**

Keep the values for `Space`, `Radii`, `Motion`, `Depth`, and poster/backdrop/thumbnail ratios, but expose them with the `Nya` prefix. Add the webtoon ratio as `NyaMediaRatio.webtoonPage = 0.66` and document that it is a fallback layout ratio, not a crop instruction.

- [ ] **Step 4: Port `AppTheme` into `NyaTheme`.**

Build Material 3 `ThemeData` only from `NyaPalette`; keep the tooltip, dialog, snackbar, progress, scrollbar, text, and page transition rules. Do not import or reference Anima classes.

- [ ] **Step 5: Add a configurable theme seed without duplicating the default.**

Implement:

```dart
static ThemeData dark({Color seed = NyaPalette.kSeed});
static ThemeData light({Color seed = NyaPalette.kSeed});
```

The default keeps Nyanim/Nyatoon visually consistent; a consumer can supply a seed for a future project.

- [ ] **Step 6: Run tests and commit.**

```bash
dart format lib test
flutter analyze
flutter test test/theme/nya_palette_test.dart test/theme/nya_theme_test.dart
git add lib test
git commit -m "feat: add shared palette tokens and themes"
```

### Task 3: Port domain-neutral clay and spatial components

**Files:**
- Create: `lib/src/components/clay/clay_surface.dart`
- Create: `lib/src/components/clay/clay_tappable.dart`
- Create: `lib/src/components/clay/clay_button.dart`
- Create: `lib/src/components/clay/clay_chip.dart`
- Create: `lib/src/components/clay/clay_field.dart`
- Create: `lib/src/components/clay/clay_progress.dart`
- Create: `lib/src/components/spatial/ambient_backdrop.dart`
- Create: `lib/src/components/spatial/spatial_stage.dart`
- Modify: `lib/nya_design.dart`
- Create: `test/components/clay_button_test.dart`
- Create: `test/components/clay_surface_test.dart`
- Create: `test/components/spatial_stage_test.dart`

**Reference files:**
- `/home/openclawuser/projects/Anima/app/lib/shared/widgets/clay/`
- `/home/openclawuser/projects/Anima/app/lib/shared/widgets/spatial/`

**Interfaces:**
- `ClaySurface`, `ClayTappable`, `ClayButton`, `ClayChip`, `ClayTextField`, `ClayProgressBar`, and `ClayScrubBar` accept only generic Flutter values/callbacks.
- `AmbientBackdrop`, `SpatialStage`, `ParallaxLayer`, and `TiltCard` accept generic child/image/depth inputs.

- [ ] **Step 1: List imports for the reference widgets and classify dependencies.**

```bash
grep -R "^import " /home/openclawuser/projects/Anima/app/lib/shared/widgets/clay /home/openclawuser/projects/Anima/app/lib/shared/widgets/spatial
```

Only Flutter, Material, and theme/token dependencies may remain. Remove imports of Anima feature controllers, entities, repositories, or router helpers.

- [ ] **Step 2: Port `ClaySurface` and test its semantic output.**

The test must pump a raised surface under `NyaTheme.dark()`, find the child, and verify that the widget renders without requiring an app provider or database. The widget must use `NyaPalette` and `NyaDepth`, not literal shadow colors.

- [ ] **Step 3: Port generic interactive controls.**

Keep pressed/hovered states, semantic labels, keyboard activation, and reduced-motion compatibility. The primary button remains the only light accent variant by default.

- [ ] **Step 4: Port spatial components.**

Keep the `ValueNotifier`-based pointer path from Anima so pointer movement does not rebuild the entire carousel. Use `NyaDepth.parallax` and `NyaDepth.shadowScale` rather than per-widget depth constants.

- [ ] **Step 5: Export only the stable widget types.**

Add barrel exports under `lib/src/components/components.dart`, then export that barrel from `lib/nya_design.dart`. Keep painters and private helpers unexported.

- [ ] **Step 6: Test and commit.**

```bash
dart format lib test
flutter analyze
flutter test test/components/clay_button_test.dart test/components/clay_surface_test.dart test/components/spatial_stage_test.dart
git add lib test
git commit -m "feat: port shared clay and spatial components"
```

### Task 4: Add media components, icon API, and licensed asset inventory

**Files:**
- Create: `lib/src/media/nya_media.dart`
- Create: `lib/src/components/media/smart_image.dart`
- Create: `lib/src/components/media/poster_card.dart`
- Create: `lib/src/components/media/media_rail.dart`
- Create: `lib/src/icons/nya_icon.dart`
- Create: `assets/icons/.gitkeep`
- Create: `assets/ATTRIBUTIONS.md`
- Create: `docs/assets-and-licenses.md`
- Modify: `pubspec.yaml`
- Modify: `lib/nya_design.dart`
- Create: `test/components/media_components_test.dart`

**Interfaces:**
- `NyaSmartImage` accepts a nullable URL and renders loading, success, and fallback states.
- `NyaPosterCard` accepts title, image URL, optional progress/badge, and generic callbacks; it does not know about anime or manga.
- `NyaMediaRail` accepts a title, item count, dimensions, and item builder.
- `NyaIcon` exposes a fixed semantic icon set using Material fallback icons until a licensed custom SVG is added.

- [ ] **Step 1: Add the asset declarations and audit document.**

```yaml
flutter:
  assets:
    - assets/icons/
```

`assets/ATTRIBUTIONS.md` must say `No third-party assets are distributed in this release` until a concrete asset has a source URL, license, copyright holder, and redistribution permission recorded.

- [ ] **Step 2: Port generic media widgets.**

Do not copy `AnimeCard`, `EpisodeCard`, or `AnimeContextMenu`. Define a neutral `NyaMediaCardData` with title, poster URL, optional banner URL, optional color, and optional metadata labels. Support poster ratio, backdrop ratio, and the webtoon page fallback ratio.

- [ ] **Step 3: Implement the icon API without unlicensed glyph files.**

Define:

```dart
enum NyaIconName { home, search, library, bookmark, settings, arrowRight, play, close, refresh }

class NyaIcon extends StatelessWidget {
  const NyaIcon(this.name, {super.key, this.size, this.color});
  final NyaIconName name;
  final double? size;
  final Color? color;
}
```

Map the names to Material icons internally. Add SVG loading support only for files present under `assets/icons/` and documented in `ATTRIBUTIONS.md`.

- [ ] **Step 4: Test fallback and content states.**

Cover null URL, loading, failed image, accessible card label, and horizontal rail layout in widget tests. A failed image must render a themed fallback instead of a gray/blank box.

- [ ] **Step 5: Run tests and commit.**

```bash
dart format lib test
flutter analyze
flutter test test/components/media_components_test.dart
git add assets docs lib pubspec.yaml test
git commit -m "feat: add reusable media and icon components"
```

### Task 5: Add documentation/example, CI, and publish the repository

**Files:**
- Create: `example/lib/main.dart`
- Create: `example/pubspec.yaml`
- Create: `docs/tokens.md`
- Create: `docs/components.md`
- Create: `docs/usage.md`
- Create: `.github/workflows/ci.yml`
- Modify: `README.md`

- [ ] **Step 1: Build an example app that uses only the public barrel.**

The example must show `NyaTheme.dark()`, a `NyaButton`, a `NyaPosterCard`, a `NyaMediaRail`, a `NyaSmartImage` fallback, a `NyaIcon`, and a spatial backdrop. It must not import `lib/src`.

- [ ] **Step 2: Document the consumer contract.**

`docs/usage.md` must show:

```dart
import 'package:flutter/material.dart';
import 'package:nya_design/nya_design.dart';

MaterialApp(
  theme: NyaTheme.light(),
  darkTheme: NyaTheme.dark(),
  themeMode: ThemeMode.dark,
  home: const ExampleScreen(),
);
```

Document that applications own routing, localization, data, source attribution, and business state.

- [ ] **Step 3: Add CI.**

`.github/workflows/ci.yml` must run on pushes and pull requests:

```yaml
- uses: subosito/flutter-action@v2
  with:
    channel: stable
- run: flutter pub get
- run: dart format --output=none --set-exit-if-changed lib test example/lib
- run: flutter analyze
- run: flutter test
```

- [ ] **Step 4: Verify the full package.**

```bash
flutter pub get
dart format --output=none --set-exit-if-changed lib test example/lib
flutter analyze
flutter test
flutter build macos --debug
```

Record unavailable platform builds explicitly in the delivery notes rather than silently claiming support.

- [ ] **Step 5: Create and publish the dedicated repository.**

Use the authenticated GitHub account and a public repository so future Flutter projects can consume the package without private credentials:

```bash
git init -b main
git add .
git commit -m "feat: publish Nya shared design system"
gh repo create kurooro/nya-design-system --public --source . --remote origin --push
git tag v0.1.0
git push origin v0.1.0
```

Expected result: `https://github.com/kurooro/nya-design-system` contains a reusable package, its example, documentation, attribution inventory, and passing CI.

