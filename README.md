# SlopeSafe

> **Platform:** Android & Web (Flutter)  
> **Latest Release:** `v1.0.0` (Prompt 29 — Testing & Bug Fixing)  
> **Status:** In Progress

---

## Description

**SlopeSafe** is a Flutter disaster-safety application focused on landslide awareness, slope stability checks, risk alerts, and emergency preparedness.  
It is built with a clean modular folder structure, a professional disaster-safety Material 3 theme (light and dark modes), and responsive layouts that adapt smoothly between phones and tablets.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`), Light & Dark themes, Responsive Phone/Tablet Layout |
| **Local Storage** | `shared_preferences` (ready for offline-first features) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git |

---

## Project Setup & Features (Prompt 1)

- **Clean Folder Structure:** Organized under `Source-Code/lib/` into `core/`, `models/`, `providers/`, `routes/`, `screens/`, `services/`, `theme/`, `utils/`, and `widgets/`.
- **Disaster-Safety Theme:** High-clarity Material 3 light & dark themes (`AppTheme`) with semantic risk colors (`SafetyColors`: safe green, caution amber, high orange, critical red, slate navy).
- **Responsive Phone & Tablet Layouts:**
  - Phones (`< 600px`): bottom `NavigationBar` and single-column card layout.
  - Tablets & wide screens (`>= 600px`): side `NavigationRail`, centered constrained content, and multi-column action grid.
- **Starter Screens:** `HomeScreen`, `ChecklistScreen`, `AlertsScreen`, and `GuideScreen`.

### Splash Screen & First-Launch Navigation (Prompt 2)

- **Splash Screen (`SplashScreen`):** Gradient disaster-safety background with the SlopeSafe logo badge, app name, tagline (`"Stay alert. Stay safe on every slope."`), fade/scale entrance animation, and amber loading indicator.
- **Persistent Launch Routing (`PreferencesService`):** Uses `shared_preferences` to route first-time users to `OnboardingScreen` and returning users directly to `MainShell` (Home).

### Onboarding Screen (Prompt 3)

- **Three Guided Pages (`OnboardingScreen`):**
  1. **Landslide Awareness** — heavy rain, steep terrain, and soil saturation basics.
  2. **Recognize Warning Signs** — ground/wall cracks, leaning trees, muddy runoff, and rumbling.
  3. **Prepare & Respond Safely** — emergency kit, evacuation routes, and moving to high ground.
- **Navigation & Persistence:** Animated dot indicators with working **Skip**, **Next**, and **Get Started** buttons that persist completion via `PreferencesService` and navigate to Home.

### Home Screen (Prompt 4)

- **Welcome & Search:** Personalized welcome header with a live search bar that filters hazard categories and learning shortcuts.
- **Emergency Quick Access:** High-visibility red quick-access button linked directly to the active Alerts screen.
- **Hazard Categories & Learning Shortcuts:** Interactive chips (Heavy Rain, Ground Cracks, Steep Terrain, Rockfall) and responsive cards (Inspection Checklist, Slope Risk Alerts, Preparedness Guide) connected to their corresponding screens.

### Bottom Navigation (Prompt 5)

- **Five Main Sections:** **Home**, **Learn**, **Practice**, **Saved**, and **Profile** in both `NavigationBar` (phones) and `NavigationRail` (tablets).
- **State Preservation:** Uses `IndexedStack` so switching tabs keeps each section's scroll position and state intact.

### Landslide Categories (Prompt 6)

- **Five Categories (`landslide_category.dart`):** Landslide Basics, Warning Signs, Causes & Triggers, Preparedness, and Emergency Response.
- **Interactive Navigation (`LearnScreen` → `CategoryDetailScreen`):** Clicking any category opens its dedicated detail screen with structured key safety points and responsive phone/tablet layouts.

### Landslide Glossary (Prompt 7)

- **Glossary Model (`glossary_term.dart`):** Curated geological and emergency terms (Debris Flow, Tension Crack, Soil Saturation, Rockfall, Retaining Wall, Evacuation Zone) with simple meanings, detailed explanations, and safety tips.
- **Searchable Glossary (`GlossaryScreen`):** Accessible from the Learn screen with live search and a bottom-sheet detail view when any term is tapped.

### Term Details (Prompt 8)

- **Detailed Term Page (`TermDetailScreen`):** Dedicated screen showing each term's definition, simple explanation, real-life educational example, and safety tip.
- **Back & Save Buttons:** Working AppBar back navigation and persistent bookmarking via `PreferencesService` (`getSavedTerms` / `toggleSavedTerm`) with snackbar confirmation.

### Search Function (Prompt 9)

- **Unified Search (`SearchScreen`):** Searches across glossary terms, landslide guides, and category topics by name or keyword with result badges (`TERM`, `GUIDE`, `TOPIC`) and a clear count.
- **No-Results State:** Shows a friendly empty state with suggested keywords when no matches are found. Accessible directly from the Home screen search bar.

### Warning Signs (Prompt 10)

- **Plain-English Topics (`warning_sign.dart`):** Five key early warning signs (*New Cracks*, *Leaning Trees/Poles*, *Muddy Water/New Springs*, *Sticking Doors & Windows*, *Rumbling Sounds*) with severity badges.
- **Topic Cards & Detail Pages (`WarningSignsScreen` → `WarningSignDetailScreen`):** Accessible from the Learn screen; tapping any card opens a detailed page covering what it means, what to look for, and what to do immediately.

### Types of Landslides (Prompt 11)

- **Visual Types Model (`landslide_type.dart`):** Covers Falls, Topples, Slides, Spreads, and Flows with speed badges, icons, explanations of how they happen, and safety advice.
- **Interactive Guide (`LandslideTypesScreen`):** Accessible from the Learn screen; tapping any type opens a detail sheet with movement mechanics and safety tips.

### Causes & Risk Factors (Prompt 12)

- **Risk Factors Model (`risk_factor.dart`):** Covers Heavy Rainfall, Earthquakes, Deforestation, Unsafe Construction, and Poor Drainage with clear explanations and risk-reduction advice.
- **Interactive Causes Page (`CausesScreen`):** Accessible from the Learn screen; every topic card opens a readable detail sheet.

### Before a Landslide (Prompt 13)

- **Preparedness Guide (`BeforeLandslideScreen`):** Beginner-friendly guide covering Family Emergency Plan, Emergency Go-Bag Kit, Evacuation Routes, and Weather & Rainfall Warnings, accessible from the Learn screen.

### During a Landslide (Prompt 14)

- **Step-by-Step Response Guide (`DuringLandslideScreen`):** Interactive 4-step guide covering moving away from the slope, avoiding valleys & stream channels, protecting your head & body, and following official instructions, with Previous/Next navigation and direct step jumping.

### After a Landslide (Prompt 15)

- **Recovery Safety Guide (`AfterLandslideScreen`):** Clickable topic cards with detail sheets covering staying away from the slide area, checking for injuries, avoiding damaged utilities, watching for secondary slides, and reporting to authorities.

### Real-Life Examples (Prompt 16)

- **Everyday Scenarios (`real_life_example.dart` & `RealLifeExamplesScreen`):** Practical examples linking landslide concepts (Tension Crack, Debris Flow, Warning Sign, Retaining Wall, Rockfall) to everyday situations, accessible from both `LearnScreen` and `TermDetailScreen`.

### Emergency Quick Reference (Prompt 17)

- **One-Tap Offline Guide (`EmergencyQuickRefScreen`):** High-contrast emergency card reachable in one tap from the Home screen, featuring emergency helplines (**112**, **1070**, **108**), key warning signs, and immediate 3-step safety actions.

### Preparedness Checklist (Prompt 18)

- **Interactive Checklist (`ChecklistScreen`):** Working checkboxes covering emergency kits, family communication plans, evacuation routes, safe meeting points, and important documents.
- **Progress Tracking & Persistence:** Displays live completion percentage and count with a Reset option, saved locally via `shared_preferences`.

### Practice Quiz (Prompt 19)

- **Multiple-Choice Quiz (`QuizScreen`):** Covers landslide basics, warning signs, preparedness, safe response, and emergency calling (**112**).
- **Answer Submission & Scoring:** Supports option selection, answer submission with immediate explanations, final score summary, and retake. Accessible from the **Practice** tab.

### Quiz Results (Prompt 20)

- **Results & Answer Review (`QuizResultsScreen`):** Displays overall score and percentage, each question's selected vs. correct answer, and full explanations.
- **Working Actions:** Includes **Retry** (resets and restarts the quiz) and **Back to Practice** buttons.

### Flashcards (Prompt 21)

- **Interactive Flashcards (`FlashcardsScreen`):** Study deck with landslide terms and safety questions on the front and meanings/answers on the back, featuring animated **Flip Card**, **Previous**, and **Next** controls. Accessible from the **Practice** tab.

### Bookmark System (Prompt 22)

- **Persistent Bookmarks (`PreferencesService`):** Save and remove both glossary **Terms** (`toggleSavedTerm`) and landslide **Guides** (`toggleSavedGuide`) using `shared_preferences`.
- **Grouped Saved Section (`SavedScreen`):** Displays saved items grouped by type (**Saved Terms**, **Saved Guides**) with pull-to-refresh, quick remove buttons, and direct navigation.

### Learning Progress (Prompt 23)

- **Automatic Tracking (`PreferencesService`):** Automatically marks landslide categories as completed when viewed and records quiz percentage scores upon completion.
- **Progress Dashboard (`ProgressDashboardScreen`):** Displays overall progress bar, completed topics count, best quiz score, and recent attempt chips. Accessible from the **Profile** tab.

### Daily Safety Tip (Prompt 24)

- **Daily Rotation (`daily_tip.dart`):** Deterministically selects one safety tip per calendar day using day-of-year so content refreshes automatically each day.
- **Home Screen Card:** Displayed prominently on `HomeScreen` with a short explanation and category badge.

### Daily Reminder Notifications (Prompt 25)

- **Opt-In Reminder Settings (`DailyReminderScreen`):** Lets learners opt in with a polite permission dialog, handles denial gracefully, picks a preferred daily time (persisted via `shared_preferences`), and previews today's **Daily Safety Tip**. Accessible from the **Profile** tab.

### Profile Screen (Prompt 26)

- **Learner Profile (`ProfileScreen`):** Displays avatar, editable name and location/area (persisted via `PreferencesService`), live learning statistics (completed topics, quiz performance, saved bookmarks), and quick links to **Learning Progress** and **Daily Reminder**.

### Settings Screen (Prompt 27)

- **Live Preferences (`AppSettings` & `SettingsScreen`):** Switch between **Light**, **Dark**, and **System** themes, adjust **Text Size** (`Small`, `Normal`, `Large`), and manage **Daily Safety Tip** notification preferences & reminder time. All settings persist via `shared_preferences`.

### Offline Database Integration (Prompt 28)

- **Offline-First Repository (`OfflineDatabaseService`):** Unified local data layer serving bundled learning content (categories, glossary, warning signs, landslide types, risk factors, real-life examples, daily tips) with zero internet requirement, and persisting profiles, bookmarks, progress, checklist, quiz history, and settings via `shared_preferences`.

### Testing & Bug Fixing (Prompt 29)

- **Updated Widget & Unit Tests (`Source-Code/test/widget_test.dart`):** Fixed outdated template tests to cover the 5-tab `MainShell` on phone and tablet, `EmergencyQuickRefScreen` (112), `SearchScreen` no-results state, `FlashcardsScreen` flip/next controls, `QuizScreen` submission/scoring, and `getDailyTip()`.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── core/          # App constants & responsive breakpoints
│   │   ├── models/        # Data models
│   │   ├── providers/     # State management
│   │   ├── routes/        # Navigation routes
│   │   ├── screens/       # Home, Checklist, Alerts, Guide screens
│   │   ├── services/      # Local storage & services
│   │   ├── theme/         # Disaster-safety Material 3 light & dark themes
│   │   ├── utils/         # Helper utilities
│   │   ├── widgets/       # Reusable responsive & status card widgets
│   │   ├── app.dart       # SlopeSafeApp root widget
│   │   └── main.dart      # App entry point
│   ├── test/              # Widget tests (phone & tablet layouts)
│   └── pubspec.yaml       # Dependencies (package: slope_safe)
├── apk/                   # Release APK output directory
├── assets/                # Screenshots & optional app icon
├── setup/                 # Project setup scripts
├── CHANGELOG.md           # Progression changelog
└── README.md              # Project overview & setup details
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK (for Android builds) or Chrome (for web preview)
- Git

### Run Locally
```bash
# 1. Navigate to the Flutter project
cd Source-Code

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
# Or preview in Chrome:
flutter run -d chrome --web-port=8080
```

### Verify & Test
```bash
cd Source-Code
flutter analyze
flutter test
```

---

## Changelog

Progress is tracked in [CHANGELOG.md](CHANGELOG.md).
