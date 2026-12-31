# SlopeSafe

> **Platform:** Android & Web (Flutter)  
> **Latest Release:** `v1.0.0` (Prompt 30 — Final UI & Release)  
> **Status:** Complete

---

## Description

**SlopeSafe** is an offline-first Flutter disaster-safety application designed to help learners understand landslide hazards, recognize early warning signs, prepare before storms, and respond safely during emergencies.  
It features a consistent Material 3 disaster-safety theme (Light, Dark, and System modes), scalable text sizes, high-contrast emergency screens, and responsive layouts that adapt smoothly between phones and tablets.

---

## Key Features

- **Splash & Onboarding:** Animated splash screen (`SplashScreen`) with first-launch routing to a 3-page onboarding flow (`OnboardingScreen`) persisted via `shared_preferences`.
- **Responsive 5-Tab Navigation:** `MainShell` with **Home**, **Learn**, **Practice**, **Saved**, and **Profile** using `NavigationBar` on phones and `NavigationRail` on tablets, preserving state with `IndexedStack`.
- **Home Screen & Search:** Welcome header, live search bar opening unified search (`SearchScreen`) across terms, guides, and topics, **Daily Safety Tip** rotating each day, hazard categories, and a one-tap **Emergency Quick Access** button.
- **Emergency Quick Reference:** High-contrast offline screen (`EmergencyQuickRefScreen`) featuring helplines (**112**, **1070**, **108**), key warning signs, immediate 3-step safety actions, and an emergency disclaimer.
- **Learning Hub (`LearnScreen`):**
  - **Landslide Categories** (Basics, Warning Signs, Causes & Triggers, Preparedness, Emergency Response)
  - **Early Warning Signs** in plain English with detail pages
  - **Types of Landslides** (Falls, Topples, Slides, Spreads, Flows)
  - **Causes & Risk Factors** (Heavy Rainfall, Earthquakes, Deforestation, Unsafe Construction, Poor Drainage)
  - **Before / During / After a Landslide** guides (including step-by-step navigation)
  - **Landslide Glossary** with full **Term Details** pages and bookmarking
  - **Real-Life Examples** linking concepts to everyday situations
- **Practice Hub (`PracticeScreen`):**
  - Interactive **Preparedness Checklist** with persistent progress bar and Reset
  - Multiple-choice **Practice Quiz** with dedicated **Quiz Results** and answer review
  - Interactive **Safety Flashcards** with animated flip, Previous, and Next controls
- **Bookmarks & Progress:** Persistent **Saved** section grouped by type (**Terms** and **Guides**), automatic **Learning Progress** dashboard, editable **Profile**, opt-in **Daily Reminder**, and **Settings** (Light/Dark/System theme, Text Size, reminder time).
- **Offline-First Repository:** `OfflineDatabaseService` bundles all educational content locally and persists user data via `shared_preferences`.

---

## Screenshots

| Home | Learn | Emergency (112) |
| :---: | :---: | :---: |
| `<!-- assets/screenshots/01-home.png -->` | `<!-- assets/screenshots/02-learn.png -->` | `<!-- assets/screenshots/03-emergency.png -->` |

---

## Emergency Disclaimer

> **SlopeSafe** is an educational preparedness tool and does **not** replace official government warnings or emergency services.  
> In a real landslide emergency, always call **112** and follow instructions from local disaster-management authorities.

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK (for Android builds) or Chrome (for web preview)
- Git

### Run Locally
```bash
cd Source-Code
flutter pub get
flutter run
# Or preview in Chrome:
flutter run -d chrome --web-port=8080
```

### Test & Verify
```bash
cd Source-Code
flutter analyze
flutter test
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```

---

## Changelog

Progress is tracked in [CHANGELOG.md](CHANGELOG.md) and Git commit history (`Prompt 1` – `Prompt 30`).
