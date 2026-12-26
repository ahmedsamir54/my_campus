# MyCampus — SoftTaqwa University Mobile Portal 🎓

[![Figma Design](https://img.shields.io/badge/Figma-Design%20System-F24E1E?logo=figma&logoColor=white&style=for-the-badge)](https://www.figma.com/board/8b2pyF8bwhxUE5ccD3QYiJ/MyCampus-%E2%80%94-SoftTaqwa-Design-System?node-id=0-1&t=A6f5gN4Dui6qBHRz-1)

[![Flutter](https://img.shields.io/badge/Flutter-3.50.1-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20BLoC%20%2F%20Cubit-00A651?logo=blueprint&logoColor=white)](ARCHITECTURE.md)
[![Tests](https://img.shields.io/badge/Tests-39%2F39%20Passed-10B981?logo=checkmarx&logoColor=white)](test/)
[![Theme](https://img.shields.io/badge/Theme-Light%20%26%20Dark%20Mode-131D28)](lib/core/theme/)

> **MyCampus** is a mobile campus portal for **SoftTaqwa University**, engineered with **Clean Architecture**, **BLoC/Cubit**, and an offline-first mock data layer.

---

## ⚡ Quick Links & Evaluator Access

| 📦 **Releases** | 🎨 **Figma Design Board** | 📖 **Architecture Docs** |
| :--- | :--- | :--- |
| [**GitHub Releases**](https://github.com/ahmedsamir54/my_campus/releases) <br/> *(Publish APKs there rather than in Git)* | [**MyCampus — SoftTaqwa Design System**](https://www.figma.com/board/8b2pyF8bwhxUE5ccD3QYiJ/MyCampus-%E2%80%94-SoftTaqwa-Design-System?node-id=0-1&t=A6f5gN4Dui6qBHRz-1) <br/> *(Component tokens & UI mockups)* | [**Read Technical Blueprint**](ARCHITECTURE.md) <br/> *(Clean Architecture & BLoC state specs)* |

### 🔑 Demo Student Credentials (Instant Evaluation)

The app ships with mock JSON data under `assets/mock_data/` and local `shared_preferences` caching for immediate evaluation without backend setup:

> **Portal Login Credentials:**
> - **Student ID / Email:** `CU-2023-8841` *(pre-filled by default)*
> - **Password:** `password123` *(pre-filled by default)*
> - **One-Tap Entry:** Tap **"Sign In to Campus"** or **"Face ID" / "Touch ID"** *(simulated biometric flow)*.

---

## 🎨 Design System & Typography

- **Official Figma Design Workspace:**  
  👉 [**MyCampus — SoftTaqwa Design System**](https://www.figma.com/board/8b2pyF8bwhxUE5ccD3QYiJ/MyCampus-%E2%80%94-SoftTaqwa-Design-System?node-id=0-1&t=A6f5gN4Dui6qBHRz-1)
- **Brand Primary:** `#00A651` (SoftTaqwa Emerald)
- **Deep Primary:** `#064E3B` & `#073A27`
- **Mint Accents & Badges:** `#34D399` & `#D1FAE5`
- **Dark Mode Canvas:** `#0B0F17` (Deep Obsidian) and `#131D28` / `#101B27` (Card Surface)
- **Offline-First Typography:** Bundled `Inter-Variable.ttf` under `assets/fonts/` (`GoogleFonts.config.allowRuntimeFetching = false`).

---

## ⚡ Core Features & Implementation Status

### Implemented (All 14 Modules)
1. **Unified Splash & Lifecycle Router (`splash`):**
   - Native splash configured via `flutter_native_splash` with `ResolveInitialRouteUseCase` routing to Onboarding, Login, or Dashboard.
2. **One-Time Onboarding (`onboarding`):**
   - Persistent `StorageKeys.hasCompletedOnboarding` flag via `shared_preferences` through `OnboardingCubit`.
3. **SSO Login & Session Management (`auth`):**
   - Pre-filled demo credentials, **simulated** Face ID / Touch ID biometric login, session token caching, and working logout (`LogoutUseCase`).
4. **Smart Academic Dashboard (`dashboard`):**
   - Campus hero banner, next-class card, 8-tile quick actions grid (with `94%` attendance badge), featured event RSVP with non-destructive error handling, and full light/dark theme support.
5. **Interactive Routine & Schedule (`routine`):**
   - 5-day horizontal date selector, ongoing lecture card with elapsed progress, and upcoming lecture timeline with dark mode support.
6. **Attendance Analytics & Absence Simulator (`attendance`):**
   - Circular gauge (`percent_indicator`), safe-zone absence calculator (`AttendanceCalculator` domain service), and simulated what-if projections.
   - *(Note: camera QR check-in is planned / not yet wired to a camera plugin.)*
7. **Digital PVC Student ID Card (`profile`):**
   - Card render with QR code (`qr_flutter`), Code-128 barcode (`barcode_widget`), safe icon fallback when no student avatar image is present, academic metrics, settings toggles, and logout confirmation.
   - *(Note: NFC tap pass and hardware biometrics are simulated UI.)*
8. **Campus Notices & Circulars (`notices`, Tab 2):**
   - Category filtering, unread badge, detail sheet with simulated PDF download, and persisted read state.
9. **Academic Messaging (`messaging`, Tab 3):**
   - Channels across `Courses`, `Faculty`, and `Groups`, online dots, unread counters, and thread bottom sheet with persisted simulated message sending.
10. **Assignments (`assignments`):**
    - Summary counters (`Pending`, `Submitted`, `Overdue`), status filter chips, and detail sheet with persisted simulated submission.
11. **Campus Events (`events`):**
    - Category/registered filtering, persisted RSVP toggle, and QR digital entry pass (`qr_flutter`).
12. **Campus Services (`services`):**
    - Searchable/filterable campus directory with open/closed status badges and contact/hours sheet.
13. **Academics & Results (`academics`):**
    - CGPA hero card with credit progress bar, custom-painted semester progression trend chart, interactive target-semester GPA predictor slider (`GpaCalculator`), and course grades list.

---

## 🛠️ Tech Stack & Toolchain

| Component | Version / Package | Purpose |
| :--- | :--- | :--- |
| **Flutter SDK** | `3.50.1` (`stable`) | Cross-platform mobile framework |
| **Dart SDK** | `3.14.0` (`^3.10.7`) | Language runtime |
| **Android Build** | Gradle `9.3.1` / AGP `9.1.1` / Kotlin `2.4.10` | Android build toolchain (`kotlin.incremental=false` on Windows multi-drive setups) |
| **State Management** | `flutter_bloc` (`^8.1.6`) | Cubit-based unidirectional state |
| **DI** | `get_it` (`^7.7.0`) | Service locator |
| **Functional Errors** | `dartz` (`^0.10.1`) | `Either<Failure, T>` error handling |
| **Value Equality** | `equatable` (`^2.0.7`) | Immutable state & entity equality |
| **Persistence** | `shared_preferences` (`^2.3.2`) | Onboarding flags, session tokens, theme mode |
| **Fonts** | Bundled `Inter-Variable.ttf` | Offline-first typography |
| **Visuals** | `percent_indicator`, `qr_flutter`, `barcode_widget` | Gauge, QR, and Code-128 barcode |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `3.50.1` (Dart `3.14.0`) — minimum locked constraint Dart `>=3.10.7 <4.0.0`
- Android Studio / Xcode / VS Code with Flutter extensions
- Java 17 (for Android builds)

### Installation & Run

```bash
git clone https://github.com/ahmedsamir54/my_campus.git
cd my_campus
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
flutter run
```

---

## 🧪 Testing & Verification

Latest verified checks:
- **`flutter analyze`:** `0` errors, `0` warnings *(45 `info` notices for `package:flutter/material.dart` deprecation on Flutter 3.50.1).*
- **`flutter test`:** **`39 / 39` passed.**
- **`flutter build apk --debug`:** **`√ Built build\app\outputs\flutter-apk\app-debug.apk`.**

Test suites:
- `test/widget_test.dart` — `MyCampusApp` login screen smoke test.
- `test/features/onboarding/onboarding_test.dart` — Onboarding model, persistence, Cubit, and splash lifecycle logic.
- `test/features/auth/auth_test.dart` — Auth model, login, biometric simulation, and logout session clearing.
- `test/features/splash/splash_test.dart` — Initial route resolution.
- `test/features/dashboard/dashboard_cubit_test.dart` — Dashboard loading and non-destructive event registration error state.
- `test/features/attendance/attendance_test.dart` — Absence projection & safe-zone calculation.
- `test/features/routine/routine_test.dart` — Daily lecture parsing & schedule switching.
- `test/features/profile/profile_test.dart` — Student ID serialization and local preferences.

---

## 📄 License & Intellectual Property

This project is developed for **SoftTaqwa University**. All university trademarks, logos, and UI designs belong to their respective copyright holders.
