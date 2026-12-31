# Pensiona

> **Platform:** Android (Flutter / Material 3)  
> **Package Name:** `pensiona`  
> **Version:** `1.0.0`  
> **Theme:** Navy Blue (`#0F2747`), White (`#FFFFFF`), and Light Green (`#A8E6CF`)  
> **Data Mode:** Offline-first (`SharedPreferences`, no login required)

---

## Description

**Pensiona** is a beginner-friendly, offline-first Android mobile application designed to help students, employees, and families understand pensions and plan for retirement with confidence. It combines simple educational guides, real-life examples, a pension glossary, FAQs, interactive quizzes with automatic scoring, bookmarks, learning progress tracking, optional study reminders, and an educational retirement corpus calculator inside a clean Material 3 interface.

All data—including saved retirement projections, bookmarked guides, completed topics, recently viewed subjects, quiz score history, and reminder preferences—is stored locally on the user's device.

---

## Key Features

- **Welcome Screen:** Pensiona logo badge, navy growth-bar retirement illustration, welcome message, and responsive **Get Started** entry flow.
- **Home Dashboard:** Displays Learning Progress, a Quick Reference row (**Eligibility**, **Documents**, **Steps**), **Pension Categories**, **Popular Topics**, **Recently Viewed Guides**, and quick links to all learning tools.
- **Six Pension Categories:** Beginner-friendly explanations (**What it is**, **Who it is for**, **Key points**) for:
  - Government Pension
  - Private Pension
  - Retirement Planning
  - Family Pension
  - Disability Pension
  - National Pension Scheme (NPS)
- **Popular Topics & Real-Life Examples:** Relatable everyday examples on every topic plus one-tap bookmarking.
- **Eligibility & Age Rules:** Entry ages, payout ages, and scheme-specific conditions.
- **Required Documents Checklist:** Identity proof, age proof, bank details, and application documents.
- **Step-by-Step How to Apply Guide:** 6-step pension procedure and scheme-specific **Where to Apply** guidance.
- **Pension Glossary:** Clear definitions and examples for *Pension*, *Retirement*, *Contribution*, *Beneficiary*, *Nominee*, *Annuity*, and *Monthly Payout*.
- **Pension FAQs:** 7 expandable beginner questions with plain-English answers.
- **Interactive Pension Quiz:** Multiple-choice questions (4 options each), automatic score & percentage calculation, **Correct / Incorrect** badges, and per-question explanations.
- **Saved Guides (Bookmarks):** Bookmark important topics and access them anytime from the dedicated **Saved Guides** page.
- **Learning Progress:** Live completion bar, **Quiz Scores** (best score + attempt history), **Recently Studied Subjects**, and **Completed Topics** checklist.
- **Educational Retirement Calculator:** Uses monthly contributions, years to retire, existing savings, and assumed annual return to estimate retirement corpus and monthly pension with a **Contributions vs. Compounding Growth** bar.
- **Live Search:** Searches across categories, topics, explanations, real-life examples, and glossary terms.
- **Optional Study Reminders:** Toggleable offline reminders for reading guides and completing quizzes with preferred time selection.
- **Profile & Settings:** Offline display name, retirement goal, global **Text-Size Options** (`Small`, `Normal`, `Large`), notification preferences, and app information.

---

## Project Structure

```text
.
├── Source-Code/                    # Complete Flutter / Android Studio project
│   ├── android/                    # Native Android configuration
│   ├── lib/
│   │   ├── main.dart               # App entry point
│   │   ├── app.dart                # State, persistence wiring, 5-tab navigation
│   │   ├── theme/
│   │   │   └── app_theme.dart      # Navy blue, white & light green Material 3 theme
│   │   ├── models/
│   │   │   ├── guide_data.dart     # Categories, topics, real-life examples
│   │   │   └── pension_plan.dart   # Retirement calculation model
│   │   ├── services/
│   │   │   └── pension_storage.dart # SharedPreferences offline storage
│   │   ├── utils/
│   │   │   └── formatters.dart     # Currency and date helpers
│   │   └── screens/
│   │       ├── welcome_screen.dart
│   │       ├── dashboard_screen.dart
│   │       ├── categories_screen.dart
│   │       ├── topics_screen.dart
│   │       ├── progress_screen.dart
│   │       ├── recent_guides_screen.dart
│   │       ├── eligibility_screen.dart
│   │       ├── documents_screen.dart
│   │       ├── application_guide_screen.dart
│   │       ├── glossary_screen.dart
│   │       ├── faq_screen.dart
│   │       ├── quiz_screen.dart
│   │       ├── saved_guides_screen.dart
│   │       ├── search_screen.dart
│   │       ├── reminders_screen.dart
│   │       ├── settings_screen.dart
│   │       ├── calculator_screen.dart
│   │       ├── history_screen.dart
│   │       └── guide_screen.dart
│   ├── test/
│   │   └── widget_test.dart        # Unit & widget tests
│   └── pubspec.yaml                # Dependencies & package config
├── apk/                            # Place compiled release APK here
├── CHANGELOG.md                    # Two-commit progression log
└── README.md                       # Project documentation
```

---

## How to Open in Android Studio & Build the APK

1. Open **Android Studio** and select **Open** → choose the `Source-Code/` folder.
2. In the terminal inside `Source-Code/`, install dependencies and verify the project:
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   ```
3. Build the installable Android APK:
   ```bash
   flutter build apk --release
   ```
4. The installable APK will be generated at:
   ```text
   Source-Code/build/app/outputs/flutter-apk/app-release.apk
   ```
   Copy it to `apk/pensiona-1.0.0.apk` for demonstration or install it directly on any Android phone.

> **Note:** The Flutter SDK is not installed in the automated build environment where this repository was prepared, so run `flutter build apk --release` locally in Android Studio or a Flutter-enabled terminal to generate the final `.apk` binary.

---

## Changelog

Every milestone is tracked using the two-commit progression workflow.  
View the full history in [CHANGELOG.md](CHANGELOG.md).
