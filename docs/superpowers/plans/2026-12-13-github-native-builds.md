# GitHub-Native Builds Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make GitHub Actions the authoritative build environment for Nyatoon, producing Android, macOS, Windows, and iOS artifacts on GitHub-hosted runners.

**Architecture:** A lightweight CI workflow runs Flutter analysis and tests on every push and pull request. A separate release-build workflow runs only through manual dispatch or tags matching `v*`, with one native runner job per platform and a final job that publishes all artifacts to a GitHub Release for tags.

**Tech Stack:** GitHub Actions, `actions/checkout@v5`, `subosito/flutter-action@v2`, Flutter 3.50.3, Ubuntu/macOS/Windows hosted runners, `actions/upload-artifact@v5`, `softprops/action-gh-release@v2`.

## Global Constraints

- The Flutter project lives in `app/`.
- CI must run `flutter analyze` and `flutter test` on every push and pull request.
- Full builds must run on `workflow_dispatch` and tags matching `v*`.
- Android, macOS, Windows, and iOS must build on their native GitHub-hosted runner.
- iOS uses `flutter build ios --release --no-codesign`; its artifact is unsigned and is not directly installable until signed by Apple tooling.
- macOS and Windows artifacts are zipped directories; Android is an APK; iOS is an unsigned `.app` bundle archive.
- Tag builds publish artifacts to a GitHub Release; manual builds remain downloadable from the workflow run.
- Generated build directories and local APKs remain ignored and are never committed.

---

### Task 1: Add the push and pull-request CI workflow

**Files:**
- Create: `.github/workflows/ci.yml`

**Interfaces:**
- Consumes: `app/pubspec.yaml`, checked-in generated Dart files, Flutter 3.50.3.
- Produces: a GitHub Actions check named `analyze-and-test` for every push and pull request.

- [ ] **Step 1: Create the workflow**

The workflow must check out the repository, install Flutter 3.50.3 on `ubuntu-latest`, then run `flutter pub get`, `flutter analyze`, and `flutter test` from `app/`.

- [ ] **Step 2: Check the workflow syntax**

Run: `ruby -e 'require "yaml"; YAML.load_file(".github/workflows/ci.yml"); puts "valid"'`

Expected: `valid`.

- [ ] **Step 3: Commit**

```bash
git add .github/workflows/ci.yml
git commit -m "ci: run Flutter checks on pushes and pull requests"
```

### Task 2: Add native platform build jobs

**Files:**
- Create: `.github/workflows/builds.yml`

**Interfaces:**
- Consumes: the Flutter app under `app/` and Flutter 3.50.3.
- Produces: four named workflow artifacts: `nyatoon-android`, `nyatoon-macos`, `nyatoon-windows`, and `nyatoon-ios`.

- [ ] **Step 1: Define triggers and permissions**

Use `workflow_dispatch`, plus a push trigger for tags matching `v*`. Set `contents: write` permission because tag builds publish releases. Define `FLUTTER_VERSION: 3.50.3` at workflow level.

- [ ] **Step 2: Add the Android job**

Use `ubuntu-latest`, set `working-directory: app`, install Flutter 3.50.3, run `flutter pub get`, run `flutter build apk --release`, and upload `app/build/app/outputs/flutter-apk/app-release.apk` as `nyatoon-android`.

- [ ] **Step 3: Add the macOS job**

Use `macos-latest`, install Flutter 3.50.3, run `flutter pub get`, run `flutter build macos --release`, zip `app/build/macos/Build/Products/Release/Nyatoon.app` into `nyatoon-macos.zip`, and upload it as `nyatoon-macos`.

- [ ] **Step 4: Add the Windows job**

Use `windows-latest`, install Flutter 3.50.3, run `flutter pub get`, run `flutter build windows --release`, compress `app/build/windows/x64/runner/Release` into `nyatoon-windows.zip`, and upload it as `nyatoon-windows`.

- [ ] **Step 5: Add the iOS job**

Use `macos-latest`, install Flutter 3.50.3, run `flutter pub get`, run `flutter build ios --release --no-codesign`, zip `app/build/ios/iphoneos/Runner.app` into `nyatoon-ios-unsigned.zip`, and upload it as `nyatoon-ios`.

- [ ] **Step 6: Add tag-release publication**

Add a `publish-release` job depending on all four platform jobs. Run it only when `startsWith(github.ref, 'refs/tags/v')`, download all four artifacts into `release/`, and use `softprops/action-gh-release@v2` to upload every file under `release/` to the tag release.

- [ ] **Step 7: Check workflow syntax**

Run: `ruby -e 'require "yaml"; YAML.load_file(".github/workflows/builds.yml"); puts "valid"'`

Expected: `valid`.

- [ ] **Step 8: Commit**

```bash
git add .github/workflows/builds.yml
git commit -m "ci: build Nyatoon on native GitHub runners"
```

### Task 3: Document GitHub build usage and artifact limitations

**Files:**
- Modify: `README.md`

**Interfaces:**
- Consumes: workflow names and artifact names created in Tasks 1 and 2.
- Produces: user-facing instructions for push/PR checks, manual builds, tags, and iOS signing limitations.

- [ ] **Step 1: Add the GitHub Actions section**

Document that push and pull request checks run automatically, that `Actions > Platform builds > Run workflow` starts manual builds, and that tag builds publish Android, macOS, Windows, and unsigned iOS artifacts to a GitHub Release.

Include this release example:

```bash
git tag v0.1.0
git push origin v0.1.0
```

Explain that iOS requires Apple signing and provisioning after downloading the unsigned bundle, and that these workflows do not produce a signed App Store IPA.

- [ ] **Step 2: Verify Markdown**

Run: `git diff --check`.

Expected: no output and exit code `0`.

- [ ] **Step 3: Commit**

```bash
git add README.md
git commit -m "docs: document GitHub platform builds"
```

### Task 4: Validate and push

**Files:**
- Verify: `.github/workflows/ci.yml`
- Verify: `.github/workflows/builds.yml`
- Verify: `README.md`

- [ ] **Step 1: Run local checks**

```bash
git diff --check
/tmp/opencode/flutter/bin/flutter analyze --directory app
```

Expected: no whitespace errors and `No issues found!`.

- [ ] **Step 2: Validate YAML**

```bash
ruby -e 'require "yaml"; %w[.github/workflows/ci.yml .github/workflows/builds.yml].each { |f| YAML.load_file(f); puts "valid #{f}" }'
```

Expected: two `valid` lines.

- [ ] **Step 3: Confirm repository state**

```bash
git status --short --branch
git log --oneline --max-count=5
```

Expected: only intentional changes and no generated build output.

- [ ] **Step 4: Push**

```bash
git push
```

- [ ] **Step 5: Report**

Report the workflow files, the manual dispatch location, the tag command, and the four artifact names.
