# MyCampus — Mobile Architecture & Technical Blueprint

This document specifies the software architecture, design patterns, folder structure, and technical standards applied in the **MyCampus** Flutter application for **SoftTaqwa University**.

---

## 1. Architectural Overview

The application follows **Clean Architecture** combined with **MVVM (Model-View-ViewModel)** powered by **BLoC / Cubit** in a **feature-first** modular layout.

```mermaid
graph TD
    subgraph Presentation Layer [Presentation Layer: MVVM + Cubit]
        View[UI Views / Screens / Widgets]
        Cubit[Cubit / ViewModel]
        State[Immutable UI State]
        View -->|Dispatches Actions| Cubit
        Cubit -->|Emits State| State
        State -->|Rebuilds| View
    end

    subgraph Domain Layer [Domain Layer: Pure Dart Business Rules]
        UseCase[UseCases / Interactors]
        Service[Domain Services]
        Entity[Domain Entities]
        RepoContract[Repository Interfaces]
        Cubit -->|Calls| UseCase
        UseCase -->|Executes with| Entity
        UseCase -->|Uses| Service
        UseCase -->|Accesses via| RepoContract
    end

    subgraph Data Layer [Data Layer: Data Access & Implementations]
        RepoImpl[Repository Implementations]
        DataSource[Local & Remote DataSources]
        Model[DTO Models / JSON Mappers]
        RepoImpl -->|Implements| RepoContract
        RepoImpl -->|Queries| DataSource
        DataSource -->|Yields| Model
        Model -->|Maps to| Entity
    end
```

### Key Architectural Tenets
1. **Separation of Concerns (SoC):** UI widgets never directly access `SharedPreferences`, data sources, or repositories.
2. **Single Responsibility Principle (SRP):** Each UseCase represents one concrete business transaction (e.g., `LoginWithCredentialsUseCase`, `LogoutUseCase`, `ResolveInitialRouteUseCase`).
3. **Dependency Inversion Principle (DIP):** Presentation and Domain layers depend on abstract contracts; implementations are registered in `injection_container.dart` using `get_it`.
4. **Deterministic Error Handling:** Domain operations return `Either<Failure, T>` via `dartz`.
5. **Offline-First Design:** Typography uses the bundled `Inter-Variable.ttf` (`GoogleFonts.config.allowRuntimeFetching = false`), and remote data sources simulate API responses from local `assets/mock_data/*.json` cached in `SharedPreferences`.

---

## 2. Directory Structure

```text
lib/
├── app.dart                          # Root MaterialApp, ThemeCubit provider, routing
├── injection_container.dart          # Service Locator (get_it) dependency wiring
├── main.dart                         # Native splash preserve, DI init, initial route resolution
│
├── core/                             # Cross-cutting concerns & shared foundations
│   ├── constants/
│   │   ├── app_assets.dart           # Static asset paths (app_logo.png, campus_banner.jpg)
│   │   ├── app_colors.dart           # SoftTaqwa emerald green, mint, background, dark surfaces
│   │   ├── app_strings.dart          # Shared string constants (unused placeholder)
│   │   ├── app_typography.dart       # Bundled Inter font scale
│   │   └── storage_keys.dart         # Centralized SharedPreferences keys
│   ├── error/
│   │   ├── exceptions.dart           # Data source runtime exceptions
│   │   └── failures.dart             # Domain failure abstractions (Equatable)
│   ├── routes/
│   │   └── app_routes.dart           # Route definitions & MultiBlocProvider wiring
│   ├── theme/
│   │   ├── app_theme.dart            # Material 3 light/dark themes with bundled Inter
│   │   └── theme_cubit.dart          # Light/Dark mode switcher with SharedPreferences
│   ├── usecases/
│   │   └── usecase.dart              # Base UseCase<Type, Params> abstract contract
│   └── widgets/                      # Shared reusable UI primitives
│       ├── app_button.dart
│       ├── app_text_field.dart
│       ├── custom_app_bar.dart
│       ├── custom_bottom_nav.dart
│       ├── metric_card.dart
│       └── status_badge.dart
│
└── features/                         # Feature-first modules
    ├── auth/                         # [Implemented] SSO login, simulated biometrics, LogoutUseCase, GetCurrentUserUseCase
    ├── onboarding/                   # [Implemented] First-launch carousel & persistent flag
    ├── splash/                       # [Implemented] Domain entity AppLaunchDestination & initial route resolver
    ├── navigation/                   # [Implemented] presentation/pages/main_navigation_shell.dart (5-tab IndexedStack)
    ├── dashboard/                    # [Implemented] Hero, Next Class, 8 Quick Actions (94% badge), event RSVP
    ├── routine/                      # [Implemented] 5-day selector, live lecture card, upcoming timeline
    ├── attendance/                   # [Implemented] Circular gauge, AttendanceCalculator domain service, simulator
    ├── profile/                      # [Implemented] PVC Digital ID, QR/Code-128, avatar fallback, settings, logout
    ├── academics/                    # [Planned] Empty scaffold (.gitkeep)
    ├── assignments/                  # [Planned] Empty scaffold (.gitkeep)
    ├── events/                       # [Planned] Empty scaffold (.gitkeep)
    ├── messaging/                    # [Planned] Empty scaffold (.gitkeep)
    ├── notices/                      # [Planned] Empty scaffold (.gitkeep)
    └── services/                     # [Planned] Empty scaffold (.gitkeep)
```

---

## 3. Layer Breakdown & Contracts

### A. Domain Layer (Pure Dart)
* **Entities:** Plain Dart classes extending `Equatable` (including `AppLaunchDestination` under `features/splash/domain/entities/`).
* **Domain Services:** Pure business calculation logic such as `AttendanceCalculator` (`features/attendance/domain/services/`).
* **Repositories (Contracts):** Abstract classes specifying data operations.
* **UseCases:** Callable classes implementing `UseCase<Type, Params>`.

### B. Data Layer
* **Models:** Extend Domain Entities with `fromJson` / `toJson`.
* **Data Sources:** Local (`SharedPreferences` using `StorageKeys`) and simulated Remote (`assets/mock_data/*.json`).
* **Repositories (Implementations):** Coordinate data sources, map `Exceptions` to `Failures`, and invoke domain services where needed.

### C. Presentation Layer (MVVM + Cubit)
* **Cubits:** Scoped per route via `AppRoutes.onGenerateRoute` (`BlocProvider` / `MultiBlocProvider`). `ThemeCubit` is provided globally in `MyCampusApp`.
* **Widgets:** Consume Cubit states with `BlocBuilder` / `BlocConsumer` without directly accessing `get_it` (`sl`) or `SharedPreferences`.

---

## 4. Toolchain & Packages

* **Flutter:** `3.50.1` (`Dart 3.14.0`)
* **Android:** Gradle `9.3.1`, AGP `9.1.1`, Kotlin `2.4.10`, Java 17 (`kotlin.incremental=false`, `android.builtInKotlin=false`, `android.newDsl=false`)

| Package | Status | Purpose |
| :--- | :--- | :--- |
| **`flutter_bloc`** | Active (`8.1.6`) | Cubit state management |
| **`get_it`** | Active (`7.7.0`) | Service locator for DI |
| **`dartz`** | Active (`0.10.1`) | `Either<Failure, T>` error handling |
| **`equatable`** | Active (`2.1.0`) | Value equality for entities, failures, and states |
| **`shared_preferences`** | Active (`2.5.5`) | Theme, onboarding, and session persistence |
| **`percent_indicator`** | Active (`4.2.4`) | Circular attendance gauge and progress bars |
| **`qr_flutter`** | Active (`4.1.0`) | QR code rendering on Digital Student ID |
| **`barcode_widget`** | Active (`2.0.4`) | Code-128 barcode rendering on Digital Student ID |
| **`google_fonts`** | Config only (`6.3.3`) | Used solely to set `allowRuntimeFetching = false` (fonts are bundled in `assets/fonts/Inter-Variable.ttf`) |
| **`fl_chart`** | Unused (`0.70.2`) | Reserved for planned `academics` CGPA chart |
| **`intl`** | Unused (`0.19.0`) | Reserved for future date/time formatting |
| **`flutter_svg`** | Unused (`2.3.0`) | Reserved for future SVG assets |
| **`cupertino_icons`** | Unused (`1.0.9`) | Template default |
