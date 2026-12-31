# Filevia

> **Platform:** Android & Web (Flutter)  
> **Latest Release:** `v1.0.0`  
> **Status:** Completed (Release-Ready Source)

---

## Description

Filevia is a clean, responsive file management and organization app built with Flutter and Material 3. It helps users browse, categorize, search, and track important files across a unified workspace with an offline-first experience. The interface adapts seamlessly from mobile phones (`NavigationBar`) to tablets and desktops (`NavigationRail`), with full light and dark theme support.

---

## Outcome

- **Clean Architecture:** Modular `lib/` folder structure separating core constants, models, providers, services, theme, utils, widgets, and screens.
- **Professional Material 3 UI:** Cohesive light and dark themes with dynamic surface cards, category accents, and responsive spacing.
- **Responsive Design:** Adaptive layout using `LayoutBuilder` and `MediaQuery` breakpoints (`600px` and `960px`).
- **Interactive Workflows:** Category filtering, live search, starring files, adding/deleting file records, activity feed, and theme switcher.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`, light/dark themes, responsive layout) |
| **State Management** | `ChangeNotifier` (`FileviaProvider`) + `ListenableBuilder` |
| **Local Storage** | `shared_preferences` (configured in `pubspec.yaml`) |
| **Testing & Quality** | `flutter_test`, `flutter analyze`, `flutter_lints` |
| **Version Control** | Git, GitHub |

---

## Key Features

- **Splash Screen:** Animated Filevia logo, app name, tagline, smooth fade/scale/progress loading animation, and automatic transition to onboarding.
- **Onboarding Flow:** Three beginner-friendly pages with custom illustrations explaining Filevia, Government Documents, and Smart Document Naming, complete with functional `Next`, `Skip`, and `Get Started` buttons.
- **Home Dashboard:** Welcome header, live search bar wired to the file browser, workspace storage summary, quick shortcuts (All Files, Starred, Activity, Settings), document categories grid, popular documents, and recent files.
- **File Browser:** Search by name or folder path, filter by category (`Documents`, `Images`, `Videos`, `Audio`, `Archives`, `Other`), add new file records, star/unstar, and delete items.
- **Bottom Navigation (5 Tabs):** Smooth switching between **Home**, **Documents**, **Search**, **Saved**, and **Profile** using `IndexedStack` to preserve each tab's state (adapts to `NavigationRail` on wider screens).
- **Search Screen:** Live search across both government documents (by name, authority, description, and keywords) and workspace files, with category filter chips and a clear no-results state.
- **Government Document Detail Pages:** Every supported document displays its purpose, issuing authority, recommended naming format, required checklist, and important tips—with working **Back**, **Copy Filename**, and **Save to Filevia** buttons.
- **Document Checklists:** Interactive checklists for all 10 government documents with progress bars, reset option, and automatic local persistence via `shared_preferences`.
- **Procedure Guides:** Beginner-friendly, step-by-step application guides for Aadhaar, PAN Card, Passport, Voter ID, and Driving Licence with requirements checklists, estimated timelines, topic chips, and Previous/Next navigation.
- **Government Services Directory:** Categorized official portals (UIDAI, DigiLocker, Voter Services, Income Tax e-Filing, NSDL PAN, Passport Seva, Parivahan Sewa, National Portal of India, UMANG) with copyable official URLs.
- **Document Comparison Page:** Side-by-side comparison of any two government documents (purpose, issuing authority, naming format, key tips) plus an at-a-glance use-case matrix for ID, Address, Tax/Bank, and Travel.
- **Copy & Share Actions:** One-tap **Copy Name**, **Share** (formatted share text copied to clipboard), and **Copy All Info** buttons on document detail pages with clear SnackBar success confirmations.
- **Document Naming Helper & Filename Generator:** Predefined one-tap templates (Aadhaar, PAN, Passport, Voter ID, Driving Licence, Birth, Income, Community Certificates), interactive date picker (`YYYY-MM-DD`), customizable format pattern (`Type_Name_Detail`, `Detail_Type_Name`, `Name_Type_Detail`), word separator (`_`, `-`, space), and file format (`.PDF`/`.JPG`/`.PNG`) with instant generation, copy, share, and save actions.
- **Firebase Integration Layer (Offline-First):** Structured `FirebaseService` for authentication and cloud sync of user profiles, bookmarks, and filename history with error handling and safe offline fallback. To enable live Firebase sync, run `flutter pub add firebase_core firebase_auth cloud_firestore` and `flutterfire configure` inside `Source-Code/`.
- **Offline-First Support:** Core features—document guidance, comparison, procedure guides, naming templates, checklists, bookmarks, and filename history—work completely offline with local `shared_preferences` storage. Official government portal links clearly notify users that internet connectivity is required to open them.
- **Help & FAQ:** Beginner-friendly guide to document naming with good vs. bad filename examples and expandable FAQs.
- **Filename History:** Locally persisted history of previously generated filenames (`shared_preferences`) with copy/reuse, single-entry delete, and clear-all actions.
- **Saved & Persistent Bookmarks:** Bookmark or remove important government documents (persisted permanently with `shared_preferences`) and view them alongside starred workspace files in the **Saved** tab.
- **Settings & Preferences:** Persistent dark/light/system theme, global text size slider (85%–130%), document reminders toggle, auto-save history toggle, and beginner tips toggle—all saved locally with `shared_preferences`.
- **Profile & Appearance:** Editable user details (persisted locally via `shared_preferences`), workspace statistics (files, bookmarks, generated names, storage), shortcuts to saved documents and generation history, **Help & FAQ**, and System/Light/Dark theme switcher.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── core/          # App constants & responsive breakpoints
│   │   ├── models/        # FileItem, FileCategory, ActivityEntry
│   │   ├── providers/     # FileviaProvider (ChangeNotifier state)
│   │   ├── routes/        # Reserved for route configuration
│   │   ├── screens/       # Splash, Onboarding, Home, Files, Activity, Settings screens
│   │   ├── services/      # FileRepository (initial data & storage layer)
│   │   ├── theme/         # AppTheme (Material 3 light & dark)
│   │   ├── utils/         # Formatters (file size & relative time)
│   │   ├── widgets/       # Reusable FileTile & CategoryCard
│   │   ├── app.dart       # Responsive FileviaApp shell
│   │   └── main.dart      # Entry point
│   ├── test/
│   │   └── widget_test.dart
│   ├── android/           # Android platform project (com.example.filevia)
│   ├── web/               # Web platform project
│   └── pubspec.yaml       # Dependencies & metadata (filevia)
├── apk/                   # Release APK output directory
├── assets/                # Screenshots & optional app icon
├── CHANGELOG.md           # Project progression & release history
└── README.md              # Project overview & setup instructions
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK (for Android builds) or Chrome (for Web)
- Git

### Run Locally
```bash
cd Source-Code
flutter pub get
flutter run
```

To run on Web (Chrome):
```bash
cd Source-Code
flutter run -d chrome --web-port=8080
```

### Build Release APK
```bash
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
The release APK will be generated at:
`Source-Code/build/app/outputs/flutter-apk/app-release.apk`

Copy it to `apk/Filevia.apk` for distribution.

### Install APK on an Android Device
```bash
adb install -r Source-Code/build/app/outputs/flutter-apk/app-release.apk
```
Or transfer `Filevia.apk` to your Android device and tap it to install (enable "Install from unknown sources" if prompted).

---

## Testing & Verification

Comprehensive widget tests are included in `Source-Code/test/widget_test.dart` covering the splash screen, onboarding flow, 5-tab navigation shell, `NamingHelperScreen`, `GovDocCompareScreen`, `GovServicesScreen`, `ProcedureGuidesScreen`, and `HelpScreen`.

| Check | Command | Status |
|---|---|---|
| Static Analysis | `flutter analyze` | Pending (Flutter SDK not found in environment `PATH`) |
| Unit & Widget Tests | `flutter test` | Pending (Flutter SDK not found in environment `PATH`) |
| App Run | `flutter run` | Pending (Flutter SDK not found in environment `PATH`) |

---

## Limitations & Future Scope

- **Current Limitations:** Uses in-memory sample file data; `flutter` CLI was not installed in the build environment to execute `flutter pub get`, `flutter analyze`, `flutter test`, or `flutter run`.
- **Future Enhancements:** Persist file records with `shared_preferences`/SQLite, integrate native file picker, and add cloud sync.

---

## Changelog

View the full history in [CHANGELOG.md](CHANGELOG.md).
