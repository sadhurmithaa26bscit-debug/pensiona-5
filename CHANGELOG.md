# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [ea20826] - 2026-12-31 12:28:30 IST

- **Progression**: `6c40c52` --> `2e53682` --> `ea20826`
- **Old Commit Hash**: `6c40c52`
- **New Commit Hash**: `ea20826`
- **Timestamp (IST)**: `2026-12-31 12:28:30 IST`
- **Commit Message**: `style(theme): apply navy blue, white, and light green palette`

### Progression Summary
Updated Source-Code/lib/theme/app_theme.dart with a navy blue (#0F2747), white (#FFFFFF), and light green (#A8E6CF) Material 3 palette.
Styled light and dark color schemes, outlined cards, rounded buttons, focused input borders, and navigation bar indicators.
Kept the interface mobile-friendly with consistent spacing and high-contrast text on navy and white surfaces.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a modern, professional navy blue, white, and light green interface with automatic GitHub push.
The commit updates the shared AppTheme while avoiding artificial empty commits.

---

## [6c40c52] - 2026-12-31 12:25:00 IST

- **Progression**: `9942621` --> `6c40c52`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `6c40c52`
- **Timestamp (IST)**: `2026-12-31 12:25:00 IST`
- **Commit Message**: `feat(app): build complete Pensiona Flutter Android app`

### Progression Summary
Renamed the Flutter package in Source-Code/pubspec.yaml to pensiona and applied a Material 3 light/dark theme.
Added the PensionPlan data model with compound corpus and monthly pension calculations, plus local SharedPreferences storage.
Built the four core screens (Dashboard, Calculator, History, and Retirement Guide) with bottom navigation in lib/app.dart.
Updated unit and widget tests in Source-Code/test/widget_test.dart to cover the model and app shell.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log captures this VS Code session starting with the GitHub remote setup request.
It records pasting the repository URL, asking to push automatically and use the keylogger, and initiating the Pensiona Android app prompt.
The recorded actions align with configuring origin and creating the Pensiona Flutter app files in Source-Code/.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
