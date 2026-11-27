# Agronex – Project Architecture

**Application name:** Agronex  **AI assistant name:** AgriAI
**Languages:** English and Urdu (Urdu is right-to-left)
**Platform:** Android-first, Flutter / Dart

## Technology decisions

| Area | Decision | Status |
|---|---|---|
| Backend | FastAPI | Confirmed |
| Database | PostgreSQL | Confirmed |
| State management | Riverpod | **Proposed only – not installed** |
| Navigation | go_router | **Proposed only – not installed** |
| Disease model | Lightweight CNN (e.g. MobileNetV2), PlantVillage for initial work | Per proposal |
| Weather | External weather API | Per proposal |

## Hardware scope (Smart Soil Analyzer)

- Microcontroller: ESP32
- Sensors: pH, NPK, moisture, temperature, EC
- RS485 / Modbus where applicable (e.g. NPK sensor)
- **App-to-device connectivity is NOT decided.** Bluetooth / Wi-Fi are not assumed.
  `lib/services/soil_analyzer/` is a placeholder until the transport is confirmed.
  Manual entry of laboratory results (Soil Test screen) works independently of the device.

## Folder layout

```
lib/
  app/            App widget, router, bottom-nav shell (Home / Farm / History / AgriAI)
  core/           config, constants (app_routes.dart), errors, network (HTTP client base), storage, theme, utils
  l10n/           English / Urdu strings
  shared/         reusable widgets (buttons, cards, inputs, layout, feedback) + cross-feature models
  services/
    api/              FastAPI endpoints / calls
    ai/               disease detection, AgriAI assistant, crop model calls
    weather/          weather API
    soil_analyzer/    ESP32 soil analyzer link (transport TBD)
  features/
    auth/                 Login
    farm/                 Farm Setup
    dashboard/            Home Dashboard
    soil_test/            Soil Test (manual lab input / analyzer reading)
    soil_report/          Soil Report
    history/              Soil history (past tests and reports)
    crop_recommendation/  Ranked crop suggestions
    weather_irrigation/   Weather + irrigation advisory
    disease_scan/         Plant Disease Scan + Disease Result
    ai_assistant/         Ask AgriAI
assets/ images, icons, fonts
test/   mirrors lib/ (core, shared, features/*, helpers)
```

Each feature contains `data/{models,repositories}` and `presentation/{screens,widgets}`.

## Screen → file map (stubs only, nothing implemented)

| Reference screen | File |
|---|---|
| Login | features/auth/presentation/screens/login_screen.dart |
| Farm Setup | features/farm/presentation/screens/farm_setup_screen.dart |
| Home Dashboard | features/dashboard/presentation/screens/home_dashboard_screen.dart |
| Soil Test | features/soil_test/presentation/screens/soil_test_screen.dart |
| Soil Report | features/soil_report/presentation/screens/soil_report_screen.dart |
| Plant Disease Scan | features/disease_scan/presentation/screens/plant_disease_scan_screen.dart |
| Disease Result | features/disease_scan/presentation/screens/disease_result_screen.dart |
| Ask AgriAI | features/ai_assistant/presentation/screens/ask_agriai_screen.dart |

## Phase 1 foundation (implemented)

- `lib/main.dart` – starts the app and registers global error handlers.
- `lib/app/app.dart` – `AgronexApp` root widget (temporary placeholder home, not a reference screen).
- `lib/core/config/app_config.dart` – app name, assistant name, approved languages.
- `lib/core/errors/app_exception.dart` – `AppException`, `NetworkException`, `ValidationException`, `UnknownException`.
- `lib/core/theme/app_theme.dart` – **provisional** theme; real tokens come from the UI reference in Phase 2.
- `test/widget_test.dart` – smoke test replacing the template counter test.

Flutter CLI note: inside the restricted agent shell `flutter` hangs because it cannot write to
`%APPDATA%`. It runs normally in a normal terminal.

## Open items

- Device connectivity (ESP32 ↔ app) and RS485/Modbus gateway path.
- Final Android application ID and app label (still `com.example.agro_nex1` / `agro_nex1`).
- Visual design tokens (colours, fonts, spacing) – the UI reference PDF could not be rendered.
