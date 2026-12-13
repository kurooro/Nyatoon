# Nyatoon Foundations Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create an autonomous local-first Nyatoon Flutter app by adapting the Anima client, while separating manga/webtoon data, favorites, and reading progress and preparing a future Nyanim synchronization boundary.

**Architecture:** Nyatoon starts from the Anima Flutter client at the plugin prototype revision, but becomes its own application repository and runtime database. The UI uses the independent `nya_design` package. Local repositories sit behind domain interfaces; screens never access Drift directly, and the future Nyanim server will be added as a synchronization adapter rather than as a prerequisite for startup.

**Tech Stack:** Flutter/Dart, Riverpod, Drift/SQLite, `path_provider`, `go_router`, `dio` only where retained for future providers, `flutter_secure_storage` only where retained for future credentials, `nya_design` Git dependency.

## Global Constraints

- Nyatoon is independent from Anima at runtime and has no server requirement for first render, library, favorites, or reading progress.
- Preserve the Anima layout and visual behavior through `nya_design`; do not maintain a second copy of shared theme primitives inside Nyatoon.
- Keep the manga/webtoon domain separate from anime, films, and series data.
- Preserve four Flutter targets: macOS, Android, Windows, and iOS.
- Store an extensible reading position: page index for paged reading and normalized scroll offset for vertical webtoon reading.
- External metadata IDs and source-native IDs are provider-qualified and never assumed globally unique.
- Mihon/source adapters, Cloudflare handling, readers, metadata APIs, and the final home redesign are later plans.
- Do not copy Anima secrets, `.env` files, server code, contracts, generated local databases, or private credentials.

---

### Task 1: Copy the correct Anima Flutter client into the Nyatoon repository

**Files:**
- Create/modify: `/home/openclawuser/projects/Nyatoon/app/**`
- Modify: `/home/openclawuser/projects/Nyatoon/README.md`
- Create: `/home/openclawuser/projects/Nyatoon/.gitignore`

**Interfaces:**
- Produces an independent Flutter application at `Nyatoon/app`.
- Keeps `Nyatoon/docs` and the existing Nyatoon Git history untouched.

- [ ] **Step 1: Fetch the exact source revision into the Anima checkout without changing its working branch.**

```bash
git -C /home/openclawuser/projects/Anima fetch origin 46788ce2a4445b126bbbc87008c70ecb91d72d70
```

Expected result: the object is available locally; no checkout or reset is performed in Anima.

- [ ] **Step 2: Export only the Flutter client into Nyatoon.**

```bash
mkdir -p /home/openclawuser/projects/Nyatoon/app
git -C /home/openclawuser/projects/Anima archive 46788ce2a4445b126bbbc87008c70ecb91d72d70 app \
  | tar -x --strip-components=1 -C /home/openclawuser/projects/Nyatoon/app
```

Do not copy `server/`, `contracts/`, `.env`, secrets, SQL backups, or Anima’s repository metadata.

- [ ] **Step 3: Remove generated and machine-local artifacts before the first Nyatoon commit.**

```bash
find /home/openclawuser/projects/Nyatoon/app -type d -name build -prune -exec rm -rf {} +
find /home/openclawuser/projects/Nyatoon/app -type f \( -name '*.g.dart' -o -name '*.freezed.dart' \) -delete
```

Generated files will be recreated with Nyatoon’s package name and schema.

- [ ] **Step 4: Rename the application identity.**

Update `app/pubspec.yaml`:

```yaml
name: nyatoon
description: Local-first manga and webtoon reader.
publish_to: "none"
```

Update the root widget title to `Nyatoon`, remove references to `K/anim` from user-facing labels, and leave copyright/license notices intact.

- [ ] **Step 5: Add a clean Nyatoon ignore file and verify repository scope.**

The ignore file must exclude `.dart_tool/`, `build/`, generated Drift/Freezed output, local SQLite files, `.env*`, and IDE files. Then run:

```bash
git -C /home/openclawuser/projects/Nyatoon status --short
git -C /home/openclawuser/projects/Nyatoon diff --check
```

- [ ] **Step 6: Commit the imported application shell.**

```bash
git -C /home/openclawuser/projects/Nyatoon add app .gitignore README.md
git -C /home/openclawuser/projects/Nyatoon commit -m "feat: import Flutter client shell for Nyatoon"
```

### Task 2: Make the application local-first and remove video-only startup requirements

**Files:**
- Modify: `app/pubspec.yaml`
- Modify: `app/lib/main.dart`
- Modify: `app/lib/core/router/app_router.dart`
- Modify: `app/lib/core/config/app_config.dart`
- Modify: `app/lib/core/di/providers.dart`
- Modify: `app/lib/shared/widgets/app_shell.dart`
- Create: `app/test/core/local_first_startup_test.dart`

**Interfaces:**
- `NyatoonApp` starts with `NyaTheme.dark()` and `/home` without network, authentication, WebSocket, or media-kit initialization.
- `resolveNyatoonRedirect({required String location})` returns `null` for local application routes and never redirects to an auth server in this tranche.
- Future services can be injected through repositories without being required by `main()`.

- [ ] **Step 1: Write the startup contract test.**

```dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('local-first routes do not require authentication', () {
    expect(resolveNyatoonRedirect(location: '/home'), isNull);
    expect(resolveNyatoonRedirect(location: '/library'), isNull);
    expect(resolveNyatoonRedirect(location: '/settings'), isNull);
  });
}
```

- [ ] **Step 2: Remove video-only initialization from `main.dart`.**

Delete the `media_kit` initialization and its error path. Keep `WidgetsFlutterBinding.ensureInitialized()`, construct the local provider container, and call `runApp` even when local database initialization is delayed.

- [ ] **Step 3: Remove video-only dependencies from `pubspec.yaml`.**

Remove `media_kit`, `media_kit_video`, `media_kit_libs_video`, and video-only FFI dependencies. Keep Drift, Riverpod, navigation, image, path, and test dependencies that are used by the local-first client.

- [ ] **Step 4: Replace auth/server gating with local routes.**

Remove the auth redirect from the initial Nyatoon router. Keep future service interfaces in the dependency layer, but `/home`, `/browse`, `/library`, `/settings`, and `/work/:workId` must render without a token or network.

- [ ] **Step 5: Adapt the app shell labels and routes.**

Use neutral Nyatoon navigation entries:

```dart
const nyatoonNavCategories = <NavCategory>[
  NavCategory('Accueil', '/home', matchPrefix: '/work'),
  NavCategory('Dernières sorties', '/browse?f=latest'),
  NavCategory('Genres', '/browse?f=genres'),
  NavCategory('Ma bibliothèque', '/library'),
];
```

The shell must not import anime sync status or anime search overlays in this tranche.

- [ ] **Step 6: Run the local-first test and commit.**

```bash
cd /home/openclawuser/projects/Nyatoon/app
flutter pub get
dart format lib test
flutter analyze
flutter test test/core/local_first_startup_test.dart
git -C .. add app
git -C .. commit -m "feat: make Nyatoon local-first"
```

### Task 3: Introduce the Nyatoon manga/webtoon domain model

**Files:**
- Create: `app/lib/domain/entities/reading_work.dart`
- Create: `app/lib/domain/entities/reading_chapter.dart`
- Create: `app/lib/domain/entities/reading_progress.dart`
- Create: `app/lib/domain/entities/installed_source.dart`
- Create: `app/lib/domain/repositories/reading_repository.dart`
- Create: `app/lib/domain/repositories/reading_progress_repository.dart`
- Create: `app/lib/domain/repositories/source_repository.dart`
- Create: `app/test/domain/reading_entities_test.dart`

**Interfaces:**

```dart
enum ReadingWorkKind { manga, webtoon, manhwa, manhua, novel }

class ReadingWork {
  const ReadingWork({
    required this.id,
    required this.kind,
    required this.title,
    this.coverImageUrl,
    this.bannerImageUrl,
    this.synopsis,
    this.isFavorite = false,
  });
  final String id;
  final ReadingWorkKind kind;
  final String title;
  final String? coverImageUrl;
  final String? bannerImageUrl;
  final String? synopsis;
  final bool isFavorite;
}
```

`ReadingChapter` must include `id`, `workId`, `sourceId`, optional volume/chapter numbers, title, publication date, page count, and an optional external/native ID. `ReadingProgress` must include `workId`, `chapterId`, `pageIndex`, `scrollOffset`, `isCompleted`, and `updatedAt`.

- [ ] **Step 1: Write entity tests.**

Cover manga and webtoon kinds, nullable chapter numbering, favorite immutability through `copyWith`, and reading progress preserving both page and scroll positions.

- [ ] **Step 2: Implement immutable entities with equality and `copyWith`.**

Do not use anime names or episode terminology in these classes. Source/provider IDs are represented as qualified strings such as `mangadex:<id>` and are never parsed as globally unique IDs by the domain layer.

- [ ] **Step 3: Define repository interfaces.**

```dart
abstract interface class ReadingRepository {
  Stream<List<ReadingWork>> watchLibrary();
  Stream<List<ReadingWork>> watchFavorites();
  Future<void> upsertWork(ReadingWork work);
  Future<void> setFavorite(String workId, bool favorite);
}

abstract interface class ReadingProgressRepository {
  Stream<List<ReadingProgress>> watchInProgress();
  Future<ReadingProgress?> get(String workId, String chapterId);
  Future<void> save(ReadingProgress progress);
}

abstract interface class SourceRepository {
  Stream<List<InstalledSource>> watchInstalled();
}
```

- [ ] **Step 4: Run tests and commit.**

```bash
dart format lib test
flutter analyze
flutter test test/domain/reading_entities_test.dart
git add app/lib/domain app/test/domain
git commit -m "feat: define Nyatoon reading domain"
```

### Task 4: Replace the Anima Drift schema with isolated Nyatoon local storage

**Files:**
- Modify: `app/lib/data/local/database.dart`
- Create: `app/lib/data/local/daos/reading_work_dao.dart`
- Create: `app/lib/data/local/daos/reading_progress_dao.dart`
- Create: `app/lib/data/local/daos/source_dao.dart`
- Create: `app/lib/data/repositories/local_reading_repository.dart`
- Create: `app/lib/data/repositories/local_reading_progress_repository.dart`
- Create: `app/lib/data/repositories/local_source_repository.dart`
- Create: `app/test/data/local/reading_database_test.dart`

**Interfaces:**
- Database filename is `nyatoon.sqlite`, never `anima.sqlite`.
- Tables are `reading_works`, `reading_chapters`, `reading_progress`, and `installed_sources`.
- `LocalReadingRepository` implements `ReadingRepository`.
- `LocalReadingProgressRepository` implements `ReadingProgressRepository`.
- `LocalSourceRepository` implements `SourceRepository`.

- [ ] **Step 1: Write the database persistence test.**

```dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('favorite and progress survive repository round trip', () async {
    final database = NyatoonDatabase(NativeDatabase.memory());
    final repository = LocalReadingRepository(database);
    final progress = LocalReadingProgressRepository(database);

    await repository.upsertWork(const ReadingWork(
      id: 'work:demo',
      kind: ReadingWorkKind.webtoon,
      title: 'Demo webtoon',
    ));
    await repository.setFavorite('work:demo', true);
    await progress.save(ReadingProgress(
      workId: 'work:demo',
      chapterId: 'chapter:1',
      pageIndex: 0,
      scrollOffset: 0.42,
      isCompleted: false,
      updatedAt: DateTime.utc(2026, 1, 1),
    ));

    expect((await repository.watchFavorites().first).single.isFavorite, isTrue);
    expect((await progress.get('work:demo', 'chapter:1'))!.scrollOffset, 0.42);
    await database.close();
  });
}
```

- [ ] **Step 2: Define Drift tables with provider-qualified keys.**

Use text primary keys for works, chapters, and sources. Store `kind`, cover/banner/synopsis, favorite, timestamps, source ID, page/scroll position, and completion state. Keep `externalIdsJson` or a provider-qualified mapping field on works for future metadata providers.

- [ ] **Step 3: Create the database with an explicit schema version and migration.**

Use:

```dart
NyatoonDatabase({QueryExecutor? executor})
    : super(executor ?? _openConnection('nyatoon.sqlite'));
```

The first Nyatoon schema starts at version `1`; it must not attempt to migrate Anima’s `anime_states` or `episode_progress` tables because Nyatoon has a different database filename and domain.

- [ ] **Step 4: Implement DAOs and repository mapping.**

Map Drift rows to immutable domain entities. `setFavorite` updates only `reading_works.is_favorite`; it must never touch any anime table. `save` updates the complete progress record and allows `scrollOffset` to move backward when the reader is rewound.

- [ ] **Step 5: Wire repositories through Riverpod.**

Expose providers for the database and each local repository. UI providers depend on repository interfaces, not on Drift tables.

- [ ] **Step 6: Generate code and run persistence tests.**

```bash
dart run build_runner build --delete-conflicting-outputs
dart format lib test
flutter analyze
flutter test test/data/local/reading_database_test.dart
git add app/lib/data app/test/data
git commit -m "feat: add isolated Nyatoon local database"
```

### Task 5: Connect the shell to local library, favorites, and reading-progress states

**Files:**
- Modify: `app/lib/features/home/home_screen.dart`
- Modify: `app/lib/features/library/library_screen.dart`
- Create: `app/lib/features/library/library_controller.dart`
- Create: `app/lib/features/home/widgets/continue_reading_rail.dart`
- Create: `app/lib/features/works/work_placeholder_screen.dart`
- Modify: `app/lib/core/router/app_router.dart`
- Create: `app/test/features/local_library_screen_test.dart`

**Interfaces:**
- `/home` renders local “Continuer la lecture”, empty state, and future discovery slots without calling a network provider.
- `/library` exposes separate tabs/filters for `Favoris` and `Bibliothèque` within the manga/webtoon domain.
- `/work/:workId` opens a local placeholder detail screen until catalogue enrichment is implemented.
- `LibraryController.toggleFavorite(workId)` delegates to `ReadingRepository.setFavorite`.

- [ ] **Step 1: Write widget tests for empty local state and favorite separation.**

Pump the shell with an in-memory repository, assert that `Nyatoon` and `Ma bibliothèque` render, assert that an empty local state is actionable, and assert that a stored `ReadingWork` appears under the Nyatoon favorites filter.

- [ ] **Step 2: Replace anime-specific home models with local reading projections.**

Do not port `ContinueWatchingRail` or `AnimeCard` unchanged. Use a `ContinueReadingItem` containing work/chapter IDs, title, cover URL, kind, and progress. The action must route to `/work/:workId` until the reader tranche supplies `/read/:chapterId`.

- [ ] **Step 3: Adapt the library screen to manga/webtoon terminology.**

Use the shared poster/media widgets and keep favorite state in `ReadingRepository`. No anime, episode, simulcast, or video labels may remain in Nyatoon’s visible foundation screens.

- [ ] **Step 4: Add the local work route and non-network placeholder.**

The placeholder must show title, type, cover fallback, favorite action, and a clear “sources/chapters will appear here” state. It must not pretend that reading is available before the source/reader tranche.

- [ ] **Step 5: Run widget tests and commit.**

```bash
dart format lib test
flutter analyze
flutter test test/features/local_library_screen_test.dart
git add app/lib/features app/lib/core/router app/test/features
git commit -m "feat: connect Nyatoon local library experience"
```

### Task 6: Integrate `nya_design` and verify all available platforms

**Files:**
- Modify: `app/pubspec.yaml`
- Modify: `app/lib/main.dart`
- Modify: `app/lib/core/theme/app_theme.dart` or delete it after imports are migrated
- Modify: shared-widget imports under `app/lib/**`
- Create: `app/test/design_system_integration_test.dart`
- Modify: `README.md`

- [ ] **Step 1: Replace local Anima theme imports with the shared package.**

Add the versioned Git dependency:

```yaml
nya_design:
  git:
    url: https://github.com/kurooro/nya-design-system.git
    ref: v0.1.0
```

Replace imports of `core/theme/app_theme.dart`, `core/theme/clay_tokens.dart`, and local shared copies with `package:nya_design/nya_design.dart`. Keep only Nyatoon-specific theme extensions in Nyatoon.

- [ ] **Step 2: Add an integration test.**

```dart
testWidgets('Nyatoon uses the shared dark theme', (tester) async {
  await tester.pumpWidget(const NyatoonApp());
  final context = tester.element(find.byType(MaterialApp));
  expect(Theme.of(context).extension<NyaPalette>(), isNotNull);
  expect(find.text('Nyatoon'), findsOneWidget);
});
```

- [ ] **Step 3: Run the full static/test verification.**

```bash
cd /home/openclawuser/projects/Nyatoon/app
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

- [ ] **Step 4: Build each available target.**

```bash
flutter build macos --debug
flutter build windows --debug
flutter build apk --debug
flutter build ios --debug --no-codesign
```

If a target is unavailable in the Linux environment, record the exact toolchain error and run the platform-independent analyzer/tests; do not report that target as built.

- [ ] **Step 5: Document the foundation boundary and commit.**

Update the README with local-first startup, supported targets, `nyatoon.sqlite`, the `nya_design` dependency, and explicit links to the later source/reader and metadata plans. Then commit:

```bash
git add app README.md
git commit -m "feat: establish Nyatoon local-first foundations"
git push origin main
```

