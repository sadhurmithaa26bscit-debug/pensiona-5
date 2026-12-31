# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [7561383] - 2026-12-31 15:34:30 IST

- **Progression**: `e8e7e26` --> `7a86a8c` --> `7561383`
- **Old Commit Hash**: `e8e7e26`
- **New Commit Hash**: `7561383`
- **Timestamp (IST)**: `2026-12-31 15:34:30 IST`
- **Commit Message**: `ci(android): add GitHub Actions workflow to build release APK`

### Progression Summary
Added .github/workflows/build-apk.yml to automatically compile Source-Code/ into a release Android APK on GitHub Actions.
Configured Java 17 (Temurin) and Flutter stable, running flutter pub get and flutter build apk --release on every push to main or manual trigger.
Uploads app-release.apk as the downloadable artifact pensiona-release-apk (90-day retention).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested building the app in GitHub Actions and getting the shareable link of the app.
The commit delivers the CI workflow and pushes it to GitHub to trigger the cloud APK build automatically.

---

## [e8e7e26] - 2026-12-31 14:32:00 IST

- **Progression**: `283ae71` --> `9112fe6` --> `e8e7e26`
- **Old Commit Hash**: `283ae71`
- **New Commit Hash**: `e8e7e26`
- **Timestamp (IST)**: `2026-12-31 14:32:00 IST`
- **Commit Message**: `feat(preview): add standalone visual browser preview of Pensiona`

### Progression Summary
Added preview/index.html as a standalone, zero-setup visual preview of Pensiona styled in navy blue, white, and light green.
Allows instant viewing of the Welcome screen, Home dashboard, Categories, Topics, Quiz, and Retirement Calculator in any browser.
Note: APK compilation and JDK bundling require a local Flutter/Android SDK installation and cannot be generated in this shell.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a visual app preview alongside APK, README, and JDK downloads in one path.
The commit delivers the interactive HTML preview and pushes it to GitHub alongside the existing README and Flutter source code.

---

## [283ae71] - 2026-12-31 14:29:45 IST

- **Progression**: `1d4416b` --> `ca39b4a` --> `283ae71`
- **Old Commit Hash**: `1d4416b`
- **New Commit Hash**: `283ae71`
- **Timestamp (IST)**: `2026-12-31 14:29:45 IST`
- **Commit Message**: `docs(readme): complete Pensiona project documentation and Android Studio build guide`

### Progression Summary
Rewrote README.md as complete college project documentation for Pensiona, listing all implemented features, screens, and the full Source-Code/ project structure.
Added step-by-step instructions to open Source-Code/ in Android Studio, run flutter pub get / analyze / test, and build apk/pensiona-1.0.0.apk.
Noted clearly that flutter build apk --release must be run locally because the Flutter SDK is not installed in this shell.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested completing and verifying the Pensiona application, generating an Android APK, and providing the complete Android Studio source code.
The commit delivers the finalized documentation and completes the repository push.

---

## [1d4416b] - 2026-12-31 14:25:00 IST

- **Progression**: `5aaa613` --> `3ab05eb` --> `1d4416b`
- **Old Commit Hash**: `5aaa613`
- **New Commit Hash**: `1d4416b`
- **Timestamp (IST)**: `2026-12-31 14:25:00 IST`
- **Commit Message**: `fix(responsive): prevent welcome overflow and expand widget tests`

### Progression Summary
Wrapped Source-Code/lib/screens/welcome_screen.dart in LayoutBuilder + SingleChildScrollView so small phones and Large text scaling never overflow vertically.
Updated Source-Code/test/widget_test.dart to test the real app entry flow (Welcome -> Get Started -> 5-tab navigation across Home, Categories, Topics, Progress, and Recent).
Added widget tests for SearchScreen filtering and QuizScreen incomplete-submission validation alongside the PensionPlan unit test.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested making all screens responsive and accessible, testing navigation, buttons, search, quiz, and calculator, and fixing errors.
The commit delivers the responsive WelcomeScreen fix and expanded widget test suite (note: flutter CLI is not installed in this shell).

---

## [5aaa613] - 2026-12-31 14:21:45 IST

- **Progression**: `4584562` --> `e751941` --> `5aaa613`
- **Old Commit Hash**: `4584562`
- **New Commit Hash**: `5aaa613`
- **Timestamp (IST)**: `2026-12-31 14:21:45 IST`
- **Commit Message**: `feat(settings): add profile, text-size options, notifications, and app info`

### Progression Summary
Added Source-Code/lib/screens/settings_screen.dart with Profile Information, Text-Size Options (Small, Normal, Large), Notification Preferences link, and Application Information.
Wired live global text scaling in Source-Code/lib/app.dart via MediaQuery.textScaler so accessibility size changes apply across the entire app.
Added a Settings gear icon button to the header of Source-Code/lib/screens/dashboard_screen.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested profile information, text-size options, notification preferences, and application information, pushed automatically.
The commit delivers SettingsScreen and integrates it into the app shell and dashboard header.

---

## [4584562] - 2026-12-31 14:19:15 IST

- **Progression**: `279520c` --> `696ae29` --> `4584562`
- **Old Commit Hash**: `279520c`
- **New Commit Hash**: `4584562`
- **Timestamp (IST)**: `2026-12-31 14:19:15 IST`
- **Commit Message**: `feat(reminders): add optional guide and quiz reminder settings`

### Progression Summary
Added Source-Code/lib/screens/reminders_screen.dart with optional toggles for Pension Guide Reminders and Quiz Reminders plus preferred reminder time chips.
Extended Source-Code/lib/services/pension_storage.dart to persist reminder preferences offline via SharedPreferences.
Added a Study Reminders quick-access card to Source-Code/lib/screens/dashboard_screen.dart right below Saved Guides.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested optional notifications to remind users to read pension guides and complete quizzes, pushed automatically.
The commit delivers RemindersScreen with persistent offline notification preferences.

---

## [279520c] - 2026-12-31 14:17:00 IST

- **Progression**: `09c659e` --> `7051302` --> `279520c`
- **Old Commit Hash**: `09c659e`
- **New Commit Hash**: `279520c`
- **Timestamp (IST)**: `2026-12-31 14:17:00 IST`
- **Commit Message**: `feat(storage): persist bookmarks, quiz results, progress, and recent topics locally`

### Progression Summary
Extended Source-Code/lib/services/pension_storage.dart with SharedPreferences persistence for bookmarks, completed guides, recently viewed topic IDs, and quiz scores.
Updated Source-Code/lib/app.dart to load all saved data on startup and write updates automatically whenever the user bookmarks, opens a guide, or completes a quiz.
Ensures Pensiona keeps user progress offline across app restarts without requiring any login or backend.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested local storage to save bookmarks, quiz results, learning progress, and recently viewed topics, pushed automatically.
The commit delivers full offline persistence in PensionStorage and app.dart.

---

## [09c659e] - 2026-12-31 14:14:15 IST

- **Progression**: `124a806` --> `f10e219` --> `09c659e`
- **Old Commit Hash**: `124a806`
- **New Commit Hash**: `09c659e`
- **Timestamp (IST)**: `2026-12-31 14:14:15 IST`
- **Commit Message**: `feat(calculator): add educational growth breakdown and estimate disclaimer`

### Progression Summary
Enhanced Source-Code/lib/screens/calculator_screen.dart with a visual Contributions vs. Compounding Growth bar.
Clearly distinguishes money contributed from estimated growth driven by assumed annual returns over the selected years.
Added an educational disclaimer note explaining that projected retirement savings are estimates and actual returns vary.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested an educational calculator using monthly contributions, years, and assumed returns to estimate retirement savings, pushed automatically.
The commit delivers the enhanced educational breakdown in CalculatorScreen.

---

## [124a806] - 2026-12-31 14:11:30 IST

- **Progression**: `1a5b516` --> `3da21e1` --> `124a806`
- **Old Commit Hash**: `1a5b516`
- **New Commit Hash**: `124a806`
- **Timestamp (IST)**: `2026-12-31 14:11:30 IST`
- **Commit Message**: `feat(progress): display completed topics, quiz scores, and recently studied subjects`

### Progression Summary
Updated Source-Code/lib/screens/progress_screen.dart to display three sections: Quiz Scores (with best score and attempt history), Recently Studied Subjects, and Completed Topics.
Added an onQuizCompleted callback to Source-Code/lib/screens/quiz_screen.dart to record each submitted score in app state.
Wired _quizScores and _recentGuides in Source-Code/lib/app.dart and passed onQuizCompleted through Source-Code/lib/screens/dashboard_screen.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a progress page displaying completed topics, quiz scores, and recently studied subjects, pushed automatically.
The commit delivers the enhanced ProgressScreen with live quiz score tracking.

---

## [1a5b516] - 2026-12-31 13:24:45 IST

- **Progression**: `05259fc` --> `24571cf` --> `1a5b516`
- **Old Commit Hash**: `05259fc`
- **New Commit Hash**: `1a5b516`
- **Timestamp (IST)**: `2026-12-31 13:24:45 IST`
- **Commit Message**: `feat(bookmarks): allow bookmarking guides and add Saved Guides page`

### Progression Summary
Added Source-Code/lib/screens/saved_guides_screen.dart to view and manage bookmarked pension guides with a clean empty state.
Added bookmark toggle buttons to every topic card in Source-Code/lib/screens/topics_screen.dart.
Wired bookmarked guide state in Source-Code/lib/app.dart and added a Saved Guides quick-access card with live count on Source-Code/lib/screens/dashboard_screen.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested allowing users to bookmark important pension guides and access them through a saved guides page, pushed automatically.
The commit delivers bookmark toggling and SavedGuidesScreen integrated across Topics, Home, and App state.

---

## [05259fc] - 2026-12-31 13:22:45 IST

- **Progression**: `9dff897` --> `01efb55` --> `05259fc`
- **Old Commit Hash**: `9dff897`
- **New Commit Hash**: `05259fc`
- **Timestamp (IST)**: `2026-12-31 13:22:45 IST`
- **Commit Message**: `feat(search): add live search across categories, topics, explanations, and glossary`

### Progression Summary
Added Source-Code/lib/screens/search_screen.dart with a live search bar indexing pension categories, topics, full explanations, real-life examples, and glossary terms.
Displays type badges (Category, Topic, Glossary), clear-query button, result count, and an empty-state suggestion view.
Added a search icon button to the header of Source-Code/lib/screens/dashboard_screen.dart to open SearchScreen directly.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a working search bar to find pension categories, topics, explanations, and glossary terms, pushed automatically.
The commit delivers SearchScreen and links it from the Home dashboard header.

---

## [9dff897] - 2026-12-31 13:21:00 IST

- **Progression**: `d8ab1ff` --> `e95d7d6` --> `9dff897`
- **Old Commit Hash**: `d8ab1ff`
- **New Commit Hash**: `9dff897`
- **Timestamp (IST)**: `2026-12-31 13:21:00 IST`
- **Commit Message**: `feat(dashboard): add Quick Reference section for eligibility, documents, and steps`

### Progression Summary
Added a compact 3-tile Quick Reference section to Source-Code/lib/screens/dashboard_screen.dart.
Gives one-tap access to Eligibility (EligibilityScreen), Documents (DocumentsScreen), and Steps (ApplicationGuideScreen).
Styled with navy blue circular badges and light green icons matching the Pensiona theme.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a quick reference section containing pension eligibility, required documents, and application steps, pushed automatically.
The commit delivers the Quick Reference tile row on the Home dashboard.

---

## [d8ab1ff] - 2026-12-31 13:19:00 IST

- **Progression**: `8a14292` --> `6482db1` --> `d8ab1ff`
- **Old Commit Hash**: `8a14292`
- **New Commit Hash**: `d8ab1ff`
- **Timestamp (IST)**: `2026-12-31 13:19:00 IST`
- **Commit Message**: `feat(quiz): display correct/incorrect counts and answer explanations`

### Progression Summary
Enhanced Source-Code/lib/screens/quiz_screen.dart to show explicit Correct and Incorrect count badges in the quiz score summary card.
Added a highlighted feedback box below each question showing whether the selected answer was correct or incorrect, the right option, and its explanation.
Maintained the navy blue, white, and light green theme with clear contrast.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested displaying quiz scores along with correct and incorrect answers and explanations for each question, pushed automatically.
The commit delivers the enhanced result summary and per-question explanation cards in QuizScreen.

---

## [8a14292] - 2026-12-31 13:17:15 IST

- **Progression**: `902cc30` --> `c12e32c` --> `8a14292`
- **Old Commit Hash**: `902cc30`
- **New Commit Hash**: `8a14292`
- **Timestamp (IST)**: `2026-12-31 13:17:15 IST`
- **Commit Message**: `feat(quiz): add multiple-choice pension quiz with automatic score calculation`

### Progression Summary
Added Source-Code/lib/screens/quiz_screen.dart with 6 beginner-friendly multiple-choice pension questions, each offering 4 answer options.
Automatically calculates the final score and percentage, highlights correct and incorrect answers with explanations, and supports retaking the quiz.
Added a Pension Quiz quick-access card to Source-Code/lib/screens/dashboard_screen.dart right below Pension FAQs.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested multiple-choice pension quizzes with four answer options and automatic score calculation, pushed automatically.
The commit delivers QuizScreen and links it from the Home dashboard.

---

## [902cc30] - 2026-12-31 13:14:25 IST

- **Progression**: `45e93e9` --> `2b3bbbf` --> `902cc30`
- **Old Commit Hash**: `45e93e9`
- **New Commit Hash**: `902cc30`
- **Timestamp (IST)**: `2026-12-31 13:14:25 IST`
- **Commit Message**: `feat(faq): add frequently asked pension questions screen`

### Progression Summary
Added Source-Code/lib/screens/faq_screen.dart with 7 expandable frequently asked pension questions and simple, clear answers.
Covers starting early, multiple pension accounts, job changes, nominees, lump sum vs monthly payouts, NPS minimums, and offline privacy.
Added a Pension FAQs quick-access card to Source-Code/lib/screens/dashboard_screen.dart right below Pension Glossary.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested frequently asked pension questions with simple and clear answers, pushed automatically.
The commit delivers FaqScreen and links it from the Home dashboard.

---

## [45e93e9] - 2026-12-31 13:13:00 IST

- **Progression**: `2c41c38` --> `c1ac2d3` --> `45e93e9`
- **Old Commit Hash**: `2c41c38`
- **New Commit Hash**: `45e93e9`
- **Timestamp (IST)**: `2026-12-31 13:13:00 IST`
- **Commit Message**: `feat(glossary): add beginner-friendly pension glossary screen`

### Progression Summary
Added Source-Code/lib/screens/glossary_screen.dart explaining pension, retirement, contribution, beneficiary, nominee, annuity, and monthly payout.
Each term includes a plain-English definition and a short everyday example styled in the navy blue, white, and light green theme.
Added a Pension Glossary quick-access card to Source-Code/lib/screens/dashboard_screen.dart right below How to Apply.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a glossary explaining pension, retirement, contribution, beneficiary, nominee, annuity, and monthly payout, pushed automatically.
The commit delivers GlossaryScreen and links it from the Home dashboard.

---

## [2c41c38] - 2026-12-31 13:10:15 IST

- **Progression**: `31c0d93` --> `42486d2` --> `2c41c38`
- **Old Commit Hash**: `31c0d93`
- **New Commit Hash**: `2c41c38`
- **Timestamp (IST)**: `2026-12-31 13:10:15 IST`
- **Commit Message**: `feat(topics): add simple real-life examples to every pension topic`

### Progression Summary
Added a realLifeExample field to GuideTopic in Source-Code/lib/models/guide_data.dart with relatable, beginner-friendly examples for all six pension topics.
Updated Source-Code/lib/screens/topics_screen.dart to display each topic's example inside a light green callout box with a lightbulb icon.
Helps new learners connect concepts like compounding, NPS tiers, EPF vs PPF, annuities, inflation, and nomination to everyday situations.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested simple real-life examples for every pension topic to help beginners understand concepts, pushed automatically.
The commit delivers the examples in guide_data.dart and renders them on TopicsScreen.

---

## [31c0d93] - 2026-12-31 13:07:45 IST

- **Progression**: `91a7f73` --> `08f21fc` --> `31c0d93`
- **Old Commit Hash**: `91a7f73`
- **New Commit Hash**: `31c0d93`
- **Timestamp (IST)**: `2026-12-31 13:07:45 IST`
- **Commit Message**: `feat(guide): add step-by-step pension procedure and where-to-apply page`

### Progression Summary
Added Source-Code/lib/screens/application_guide_screen.dart with a 6-step pension application procedure in simple, beginner-friendly English.
Included a Where to Apply section covering Government Pension, Private Pension/EPF, NPS, Family Pension, and Disability Pension.
Added a How to Apply quick-access card to Source-Code/lib/screens/dashboard_screen.dart right below Required Documents.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a step-by-step guide explaining pension procedures and where to apply, pushed automatically.
The commit delivers ApplicationGuideScreen and links it from the Home dashboard.

---

## [91a7f73] - 2026-12-31 13:02:30 IST

- **Progression**: `a43fcd6` --> `0c76edc` --> `d5b3494` --> `91a7f73`
- **Old Commit Hash**: `d5b3494`
- **New Commit Hash**: `91a7f73`
- **Timestamp (IST)**: `2026-12-31 13:02:30 IST`
- **Commit Message**: `feat(documents): add required pension documents checklist page`

### Progression Summary
Added Source-Code/lib/screens/documents_screen.dart with a beginner-friendly checklist covering identity proof, age proof, bank details, and application documents.
Included the navy blue, white, and light green header card, section checklists, and a matching-details tip card.
Added a Required Documents quick-access card to Source-Code/lib/screens/dashboard_screen.dart right below Eligibility & Age Rules.
Also pushed the preceding Eligibility & Age Rules page commit (d5b3494).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested an explanation of commonly required documents including identity proof, age proof, bank details, and application documents, pushed automatically.
The commit delivers DocumentsScreen and wires it into the Home dashboard.

---

## [a43fcd6] - 2026-12-31 12:43:15 IST

- **Progression**: `6bf8b85` --> `e659399` --> `a43fcd6`
- **Old Commit Hash**: `6bf8b85`
- **New Commit Hash**: `a43fcd6`
- **Timestamp (IST)**: `2026-12-31 12:43:15 IST`
- **Commit Message**: `feat(guides): add beginner-friendly explanations for every pension category`

### Progression Summary
Extended PensionCategory in Source-Code/lib/models/guide_data.dart with overview, whoIsItFor, and keyPoints fields.
Wrote plain, beginner-friendly English explanations for all six categories (Government, Private, Retirement Planning, Family, Disability, and NPS).
Updated Source-Code/lib/screens/categories_screen.dart to open a detailed bottom sheet when a user taps any category.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested simple and detailed beginner-friendly explanations for every pension category, pushed automatically.
The commit delivers the full explanation content and interactive detail view inside the Categories screen.

---

## [6bf8b85] - 2026-12-31 12:40:30 IST

- **Progression**: `4bb2dfa` --> `b7859ae` --> `6bf8b85`
- **Old Commit Hash**: `4bb2dfa`
- **New Commit Hash**: `6bf8b85`
- **Timestamp (IST)**: `2026-12-31 12:40:30 IST`
- **Commit Message**: `feat(categories): add Government, Private, Planning, Family, Disability, and NPS`

### Progression Summary
Updated kPensionCategories in Source-Code/lib/models/guide_data.dart to include all six requested pension categories.
Added Government Pension, Private Pension, Retirement Planning, Family Pension, Disability Pension, and National Pension Scheme.
Each category includes a tailored description, Material icon, and guide count displayed automatically on both Home and Categories screens.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested categories for Government pension, private pension, retirement planning, family pension, disability pension, and national pension scheme.
The commit updates the shared category catalog and pushes both progression commits to GitHub.

---

## [4bb2dfa] - 2026-12-31 12:36:45 IST

- **Progression**: `57881f5` --> `9fbc532` --> `4bb2dfa`
- **Old Commit Hash**: `57881f5`
- **New Commit Hash**: `4bb2dfa`
- **Timestamp (IST)**: `2026-12-31 12:36:45 IST`
- **Commit Message**: `feat(dashboard): display categories, popular topics, progress, and recent guides`

### Progression Summary
Redesigned Source-Code/lib/screens/dashboard_screen.dart to surface Learning Progress, Pension Categories, Popular Topics, and Recently Viewed Guides in one hub.
Added a navy blue Learning Progress hero card with a light green completion bar and quick Calc button in the header.
Updated Source-Code/lib/app.dart to pass live progress counts, recent guides, and section navigation callbacks into DashboardScreen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a dashboard displaying pension categories, popular topics, learning progress, and recently viewed guides, pushed automatically.
The commit delivers the unified Home dashboard wired to the five-tab navigation shell.

---

## [57881f5] - 2026-12-31 12:34:30 IST

- **Progression**: `db7ae51` --> `1fac5db` --> `57881f5`
- **Old Commit Hash**: `db7ae51`
- **New Commit Hash**: `57881f5`
- **Timestamp (IST)**: `2026-12-31 12:34:30 IST`
- **Commit Message**: `feat(nav): add smooth navigation across Home, Categories, Topics, Progress, and Recent`

### Progression Summary
Added Source-Code/lib/models/guide_data.dart with pension categories (NPS, EPF & PPF, Annuity Plans, Senior Citizen Schemes) and sample guide topics.
Created four new screens: CategoriesScreen, TopicsScreen, ProgressScreen, and RecentGuidesScreen styled with the navy, white, and light green theme.
Updated Source-Code/lib/app.dart to animate smoothly between Home, Categories, Topics, Progress, and Recent using AnimatedSwitcher and NavigationBar.
Kept the Pension Calculator accessible directly from Home via push navigation.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested smooth navigation between Home, pension categories, popular topics, learning progress, and recently viewed guides, pushed automatically.
The commit delivers the five-tab navigation flow and live tracking of completed and recently viewed guides.

---

## [db7ae51] - 2026-12-31 12:31:30 IST

- **Progression**: `ea20826` --> `e5685c9` --> `db7ae51`
- **Old Commit Hash**: `ea20826`
- **New Commit Hash**: `db7ae51`
- **Timestamp (IST)**: `2026-12-31 12:31:30 IST`
- **Commit Message**: `feat(ui): add Pensiona welcome screen with logo and Get Started`

### Progression Summary
Added Source-Code/lib/screens/welcome_screen.dart with the Pensiona logo badge, a navy growth-bar retirement illustration, welcome copy, and a Get Started button.
Updated Source-Code/lib/app.dart to display the welcome screen on launch and transition into the four-tab app shell when Get Started is tapped.
Styled the screen consistently with the navy blue, white, and light green AppTheme palette.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-06-38.log continues to cover this VS Code session.
The user requested a welcome screen with the Pensiona logo, a pension-related illustration, welcome message, and Get Started button, pushed automatically.
The commit delivers WelcomeScreen and wires it into the app entry flow.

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
