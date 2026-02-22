# Project Folder Reference

> [!TIP]
> This is a detailed guide. For a high-level overview, see the **[Architecture & Implementation](./02_architecture.md)**.

This document provides a detailed explanation of the project structure and the purpose of each directory.

---

## 🌳 Folder Tree Structure (Travalo App)

```text
lib/
├── app/                              # Global App Setup
│   ├── app.dart                      # Main MaterialApp entry
│   ├── router/                       # GoRouter configuration
│   ├── theme/                        # Light/Dark mode themes
│   ├── localization/                 # AppLocalizations setup
│   └── bootstrap/                    # App initialization (Firebase, DI)
├── core/                             # Infrastructure & Utilities
│   ├── config/                       # Env variables, API keys
│   ├── constants/                    # Colors, Styles, Asset paths
│   ├── errors/                       # Failures and Exceptions
│   ├── network/                      # Dio client, interceptors
│   ├── storage/                      # Local data (SharedPreferences/Hive)
│   ├── utils/                        # Helpers (Location, Date)
│   └── di/                           # Dependency Injection (get_it)
├── shared/                           # Shared UI and Logic
│   ├── widgets/                      # Reusable buttons, loaders
│   ├── components/                   # Complex UI (e.g., VehicleSelector)
│   ├── extensions/                   # Dart extensions
│   └── services/                     # Global services (LocationService)
├── features/                         # Feature-Modular Clean Architecture
│   ├── onboarding/                   # Splash & Intro
│   ├── auth/                         # Login & Guest Access
│   ├── dashboard/                    # Home & Map Search
│   ├── route_planning/               # Navigation & Comparison
│   ├── live_tracking/                # Real-time ETA & Icons
│   ├── fare_estimation/              # Cost comparison
│   ├── saved_items/                  # Favorites & History
│   ├── notifications/                # Alerts & Delays
│   ├── profile/                      # Settings & Preferences
│   └── support/                      # Help & Chat
├── l10n/                             # ARB localization files
└── main.dart                         # Entry point
```

---

## 📂 Root Directories

| Folder | Description |
| :--- | :--- |
| `lib/` | Contains all Dart source code for the application. |
| `l10n/` | Localization files (ARB) for multi-language support. |
| `assets/` | Static assets like images, fonts, and configuration files. |
| `test/` | Unit, widget, and integration tests. |

---

## 📂 `lib/` Implementation Details

### 1. `app/` (Global Configuration)
*   `bootstrap/`: App initialization logic (DI registration, Firebase, etc.).
*   `router/`: Navigation and route definitions (e.g., GoRouter).
*   `theme/`: App-wide design system (Colors, Typography, Dark Mode).
*   `localization/`: Logic for switching between languages.

### 2. `core/` (Infrastructure & Utilities)
*   `config/`: Environment-specific variables (API base URLs, keys).
*   `network/`: API client configuration (Dio/HTTP client, interceptors).
*   `storage/`: Local database/cache logic (Hive, SharedPreferences).
*   `errors/`: Global exception and failure handling.
*   `utils/`: Generic helper functions (Date formatters, Validators).
*   `di/`: Dependency injection setup using `get_it`.

### 3. `shared/` (Reusable Components)
*   `widgets/`: Basic atomic UI components (Buttons, Inputs).
*   `components/`: More complex, reusable UI blocks (Cards, Headers).
*   `services/`: Global services used across features (Location, Analytics).
*   `extensions/`: Dart extensions on existing classes.

### 4. `features/` (Modular Business Logic)
Each feature follows a **Clean Architecture** internal structure:

#### `[feature_name]/presentation/`
*   `providers/`: State management logic using `Provider` (ChangeNotifier).
*   `pages/`: Full-screen widgets.
*   `widgets/`: Widgets exclusive to this specific feature.

#### `[feature_name]/domain/`
*   `entities/`: Pure business models (no JSON logic).
*   `usecases/`: Single-responsibility business logic classes.
*   `repositories/`: Abstract interface definitions for data operations.

#### `[feature_name]/data/`
*   `models/`: Data Transfer Objects (DTOs) with JSON serialization.
*   `datasources/`: Concrete API or Local DB calls.
*   `repositories/`: Concrete implementation of domain repository interfaces.
