# AGRONEX

## Master Development Roadmap & Antigravity Execution Guide

**Project:** Agronex --- An AI-Powered Agriculture Application\
**Project type:** Final Year Project (FYP)\
**Institution:** University of Engineering & Technology Taxila,
Pakistan\
**Primary platform:** Android\
**Mobile framework:** Flutter\
**Mobile language:** Dart\
**Backend:** Python / FastAPI\
**Database:** PostgreSQL\
**AI/ML:** Scikit-learn, PyTorch, OpenCV, MobileNetV2/CNN, RAG\
**Hardware:** ESP32-based Smart Soil Analyzer\
**Document purpose:** Single source of truth for phased implementation,
verification and approval.

------------------------------------------------------------------------

# 0. How Antigravity Must Use This Document

This README is the master implementation contract for Agronex. Read it
completely before making changes. The project proposal defines the
functional and technical scope.
`docs/design_reference/Agronex_UI_Reference.pdf` defines the visual and
interaction target for the eight supplied application screens.
`docs/ARCHITECTURE.md` records the currently approved folder
architecture and decisions.

## 0.1 Non-negotiable execution rule

**Work on one phase at a time. Never begin the next phase without
explicit user approval.**

At the beginning of a phase:

1.  Read this README and the relevant architecture/design documents.
2.  Inspect the current workspace and the actual implementation.
3.  Check what is already complete; do not recreate it.
4.  Identify conflicts, missing information and files that will be
    affected.
5.  Present a short implementation plan and wait for approval if the
    user has not already approved that phase.

After approval:

1.  Implement only the approved phase and its stated scope.
2.  Keep changes focused and minimal.
3.  Run the checks relevant to the changes.
4.  Launch the Android app or relevant service when applicable.
5.  Inspect the actual result, not just the source code.
6.  Fix regressions introduced by the phase.
7.  Report all changes and test evidence.
8.  Stop and wait for approval.

Do not interpret a request to create or read this README as permission
to implement Phase 1.

## 0.2 Protect the existing project

-   Work in the existing project at `E:\agro_nex1`; do not create a
    replacement project.
-   Inspect before editing.
-   Do not delete or overwrite working files without explaining the
    reason and receiving approval.
-   Do not run destructive commands, reset Git history, remove folders
    or replace project configuration without approval.
-   Do not modify unrelated files.
-   Do not install packages simply because they are commonly used.
-   Do not fabricate successful test results, API responses, sensor
    readings, model metrics or screenshots.
-   Do not commit, push, publish or deploy without explicit permission.
-   Keep secrets, tokens, passwords, keystores and private configuration
    out of source control.
-   If an instruction conflicts with the proposal, UI reference or
    approved architecture, stop and explain the conflict.

## 0.3 Evidence-based completion

A task is complete only when the relevant implementation exists and has
been verified. A file being created is not proof that a feature works.

For every phase, distinguish clearly between: - **Implemented** -
**Tested and passed** - **Implemented but not verified** - **Blocked** -
**Not included in this phase**

Never mark a command or test as passed if it was not executed
successfully.

------------------------------------------------------------------------

# 1. Project Vision and Purpose

Agronex is an Android agriculture application intended to help Pakistani
farmers make better-informed farming decisions. It combines farm
information, soil testing, crop recommendations, irrigation guidance,
weather information, plant disease identification and an agricultural AI
assistant. The wider system includes a portable ESP32-based soil
analyzer and a backend that connects mobile, database and AI services.

The application must be practical, approachable and understandable to
farmers with varying levels of digital literacy. It is not merely a
collection of attractive screens: the final objective is a working,
integrated FYP prototype.

## 1.1 Primary objectives

1.  Provide farmer registration and login.
2.  Allow farmers to create and manage farm profiles.
3.  Support manual laboratory soil-data entry.
4.  Support readings from the Smart Soil Analyzer.
5.  Present soil analysis reports and retain soil-test history.
6.  Recommend suitable crops using an evaluated machine-learning model.
7.  Provide irrigation advisory using relevant soil, crop and weather
    information.
8.  Display weather information relevant to the farm.
9.  Identify possible plant diseases from plant photographs.
10. Identify disease stages only where suitable labelled data and model
    evaluation support it.
11. Provide symptoms and treatment information.
12. Provide an agricultural assistant named **AgriAI**.
13. Integrate the Flutter app, FastAPI backend, PostgreSQL database, AI
    services and ESP32 hardware.
14. Support English and Urdu in the approved application interface.

## 1.2 Scope boundaries

### Included

-   Android mobile application.
-   Farmer account and farm management.
-   Manual and sensor-based soil testing.
-   Soil reports and history.
-   Crop recommendations.
-   Irrigation advisory.
-   Weather information.
-   Plant disease identification.
-   Disease-stage identification where data supports it.
-   AgriAI agricultural assistant.
-   Backend and database.
-   ESP32 and soil-sensor integration.
-   Testing, evaluation and documentation.

### Excluded unless the project scope is formally changed

-   Automatic water-pump control.
-   Drone monitoring.
-   Satellite-image processing.
-   Commercial farm-management/ERP functionality.
-   Automatic fertilizer application.
-   Laboratory certification.
-   Guaranteed diagnoses.
-   Autonomous farm machinery.

Do not add unrelated features or extra screens just to make the
application appear larger.

------------------------------------------------------------------------

# 2. Source-of-Truth Documents

Use these documents in this order:

1.  **`Agronex_Proposal_FYP.pdf`** --- functional scope, objectives,
    technology choices, hardware, risks, team roles and milestones.
2.  **`docs/design_reference/Agronex_UI_Reference.pdf`** --- exact
    visual and interaction reference for the eight supplied mobile
    screens.
3.  **`docs/ARCHITECTURE.md`** --- approved project structure and
    architecture decisions.
4.  **This `README.md`** --- phased execution plan and implementation
    rules.

If the proposal and an approved later decision differ, preserve the
approved decision but document the difference. Do not silently alter the
proposal or invent a resolution.

## 2.1 Mandatory visual inspection of the reference

Before implementing or redesigning a screen, Antigravity must inspect
the actual rendered PDF page, not just extracted text. Review all eight
pages and note:

-   Overall composition and hierarchy.
-   Backgrounds and surface colours.
-   Header and navigation placement.
-   Card dimensions, shape and spacing.
-   Typography and text hierarchy.
-   Image placement, crop and treatment.
-   Icons and visual indicators.
-   Button shape, colour and position.
-   English/Urdu text arrangement.
-   RTL alignment and Urdu font appearance.
-   Content density and vertical scrolling.

If the PDF cannot be rendered by the available tools, report that
limitation and ask the user for page screenshots or exported PNGs. **Do
not guess the visual design and do not substitute a generic template.**

## 2.2 Visual fidelity requirement

The target is to reproduce the supplied reference as closely as
practical on an Android phone, while making the UI responsive and
usable. The reference is the design specification, not loose
inspiration.

-   Do not redesign the screens into a different layout without
    approval.
-   Do not replace the reference with a generic white screen and green
    buttons.
-   Do not invent new navigation patterns or move major elements without
    justification.
-   Do not omit visible content or bilingual labels.
-   Use matching assets when supplied. If an exact image asset is
    unavailable, identify the missing asset and propose a visually
    consistent replacement for approval.
-   Use screenshots from the running emulator to compare implementation
    with the PDF.
-   Check the complete screen at the same approximate viewport/aspect
    ratio as the reference.
-   Maintain the reference's visual hierarchy, spacing, alignment and
    component relationships.
-   Make small accessibility/responsiveness adjustments only where
    needed and report them.

------------------------------------------------------------------------

# 3. UI Reference --- Required Screens

The reference contains eight primary screens. Keep these eight screens
as the core design target. Supporting flows such as Sign Up may be added
where required by the proposal, but do not invent unnecessary primary
screens.

## Screen 1 --- Login (reference PDF page 1)

Required visible elements: - Agronex branding and agricultural hero
visual. - Welcome heading and supporting text. - English and Urdu copy
as shown. - Phone number input. - Password input with visibility
control. - Login action. - Sign Up link/action. - English/Urdu language
control as shown. - Preserve the reference's lower trust/brand area if
it is part of the supplied artwork.

Behaviour: - Validate required fields and phone-number format. - Show
clear, farmer-friendly errors. - Password must be obscured by default. -
Login must connect to real authentication when backend integration is
implemented. - During early UI development, any mock state must be
clearly identified as temporary and must not be presented as real
authentication.

## Screen 2 --- Farm Setup (reference PDF page 2)

Required visible elements: - Agronex branding. - Farm Setup heading and
Urdu equivalent. - Farm banner/visual. - Farm name. - Village. -
District. - Farm area. - Preferred language control. - Continue
action. - Offline security/synchronization message. - Bottom navigation
as shown.

Behaviour: - Validate required fields. - Store farm information through
the approved local/backend strategy. - Do not hardcode the sample
farmer, village, district or acreage as a real user. - Explain
location/GPS permission before requesting it, if location functionality
is implemented.

## Screen 3 --- Home Dashboard (reference PDF page 3)

Required visible elements: - Farmer greeting and name. - Weather summary
card. - Farm/location context. - Soil Test shortcut. - Plant Scan
shortcut. - Ask AgriAI shortcut. - Soil information summary including
pH, N, P and K. - Soil-health status/indicator. - Crop recommendation
preview. - Irrigation schedule/advisory preview. - Bottom navigation:
Home, Farm, History and AI.

Behaviour: - Show real user/farm information when available. - Show
loading, empty and error states. - Do not present sample weather, soil
readings, suitability or irrigation timings as live information. -
Tapping a card/action must navigate to the correct feature.

## Screen 4 --- Soil Test (reference PDF page 4)

Required visible elements: - Soil Test title and agricultural visual. -
Manual soil-data entry. - pH, Nitrogen, Phosphorus and Potassium
fields. - Relevant guidance/range information where scientifically
supported. - Analyze Soil action. - Sensor-report scanning option if
supported by the approved design and hardware workflow.

The wider proposal also requires moisture, temperature and EC. Support
these fields in the data model and sensor workflow; show them in the UI
when appropriate and available without distorting the reference screen.

Behaviour: - Validate numeric values and units. - Distinguish manual
laboratory readings from device readings. - Never invent missing
values. - Give understandable input errors.

## Screen 5 --- Soil Report (reference PDF page 5)

Required visible elements: - Soil condition summary. - Measured soil
parameters. - Crop suitability/recommendations where available. -
Recommendations. - Save Report action. - Navigation consistent with the
reference.

Behaviour: - Display values from the submitted soil test. - Identify
missing/unavailable parameters. - Do not hardcode the reference's sample
results. - Do not display fabricated suitability percentages or
recommendations.

## Screen 6 --- Plant Disease Scan (reference PDF page 6)

Required visible elements: - Plant Disease Scan title. - Explanatory AI
diagnostic text. - Photo/camera area. - Upload image action. - Capture
image action. - Lighting and image-quality tips. - Clear scanning
instructions.

Behaviour: - Validate image type and size. - Handle camera/gallery
permission denial. - Show preview before submission where appropriate. -
Explain errors in simple language.

## Screen 7 --- Disease Result (reference PDF page 7)

Required visible elements: - Uploaded plant image. - Predicted
disease/healthy result. - Disease stage where supported. - Confidence
information. - Symptoms. - Treatment guidance. - Ask AgriAI action. -
Share Report action if supported. - Clear warning that AI prediction is
not a confirmed professional diagnosis. - Return navigation.

Behaviour: - Use actual model output. - Do not invent confidence or
model accuracy. - Handle uncertain/unsupported predictions honestly. -
Disease-stage prediction must not be claimed unless the dataset has
suitable stage labels and the model has been evaluated for that task.

## Screen 8 --- Ask AgriAI (reference PDF page 8)

Required visible elements: - AgriAI identity and greeting. - Suggested
questions. - Chat history/conversation area. - Message input and send
action. - Weather/farm context where available. - Soil moisture context
where available. - Bottom navigation consistent with the reference.

Behaviour: - Support English and Urdu. - Answer agriculture-related
questions. - Clearly indicate when information is unavailable. -
Distinguish sensor/database facts from generated AI advice. - Do not
claim to be a human agronomist or provide guaranteed diagnoses.

------------------------------------------------------------------------

# 4. User Experience and Design System

## 4.1 Design principles

-   Match the supplied reference first.
-   Premium, polished agricultural product quality.
-   Green/white agricultural identity as shown in the reference.
-   Clear visual hierarchy.
-   Consistent spacing and alignment.
-   Rounded cards and controls consistent with the reference.
-   Subtle shadows only where visually appropriate.
-   Authentic agricultural imagery.
-   Consistent icon style.
-   Readable typography and sufficient contrast.
-   Responsive layouts for supported Android screen sizes.
-   Avoid clutter, excessive decoration and unnecessary animation.

## 4.2 English and Urdu

The currently approved app UI languages are **English and Urdu**.

-   Preserve bilingual text shown in the reference.
-   Use a suitable Urdu font and verify that it renders correctly.
-   Use correct RTL direction for Urdu.
-   Ensure mixed English/Urdu text, numbers and phone fields remain
    readable.
-   Avoid manually reversing Urdu strings.
-   Do not add Roman Urdu as a third UI language unless the user
    explicitly changes the requirement. The original proposal mentions
    Roman Urdu; record this as a documented scope difference.

## 4.3 Design tokens and reusable components

Create a centralized design system based on measured/observed values
from the reference: - Brand colours. - Surface/background colours. -
Text colours. - Typography styles. - Spacing scale. - Corner radii. -
Elevation/shadows. - Button styles. - Input styles. - Card styles. -
Icon sizing. - Navigation styles.

Do not scatter hardcoded styling throughout screens. Avoid creating
abstractions that add complexity without reuse.

## 4.4 Visual acceptance process

For each screen: 1. Inspect the corresponding PDF page. 2. Implement the
screen. 3. Run it on the Android emulator. 4. Capture a screenshot. 5.
Compare layout, hierarchy, colour, spacing, text and imagery against the
reference. 6. List visual differences. 7. Correct significant
mismatches. 8. Ask the user to review the screenshot before treating the
screen as accepted.

A screen is not visually complete merely because it compiles.

------------------------------------------------------------------------

# 5. Approved Technical Direction

Use the following as the project baseline. Verify compatibility with the
existing environment before adding dependencies.

  Area                 Technology / Direction
  -------------------- ---------------------------------
  Mobile application   Flutter
  Mobile language      Dart
  Backend              Python
  API framework        FastAPI
  Database             PostgreSQL
  Data processing      Pandas, NumPy
  Machine learning     Scikit-learn
  Crop model           Random Forest
  Deep learning        PyTorch
  Computer vision      OpenCV
  Disease model        MobileNetV2 / CNN
  Assistant            RAG + embeddings + LLM
  Weather              Weather API
  Microcontroller      ESP32
  Sensor protocol      RS485 / Modbus where applicable
  API testing          Postman
  Backend testing      PyTest
  Version control      Git / GitHub
  Design reference     Figma/PDF

## 5.1 Dependency policy

Riverpod and go_router have been discussed as possible choices but are
not approved merely by appearing in this document. Before installation,
Antigravity must: - Explain the purpose of the package. - Check current
Flutter/Dart compatibility. - Check maintenance and stability. - Check
whether an existing project capability already solves the need. -
Explain any alternatives. - Obtain approval for major architectural
dependencies.

Do not install packages in bulk at project setup.

## 5.2 Backend and database

Use FastAPI and PostgreSQL. Keep backend code in a separate, clearly
organized backend directory when its phase is approved.

Potential data entities include: - Users. - Farms. - Soil tests. - Soil
readings. - Crop recommendations. - Irrigation advisories. - Weather
records/cache. - Disease predictions/records. - Assistant
conversations. - Reports.

Finalize relationships, constraints, indexes, timestamps and ownership
rules before creating migrations.

**Resolve the authentication mismatch:** the reference shows phone
number + password, while the proposal's initial user table mentions
email and password hash. Ask the user to confirm the intended account
identifier before implementing the final schema. Never store plain-text
passwords.

## 5.3 AI and data integrity

-   Use real datasets and document their source/licence.
-   Split data correctly into training, validation and test sets.
-   Prevent data leakage.
-   Report suitable evaluation metrics.
-   Save model versions and preprocessing assumptions.
-   Do not fabricate model performance.
-   Do not hardcode prediction results.
-   Return uncertainty or unsupported-result states.
-   Separate model inference from Flutter presentation.
-   Keep model files and datasets organized and documented.

## 5.4 Cost control

Prefer open-source and free/low-cost options. Before selecting a paid
API, hosting provider, LLM or weather service: - Explain what it is
needed for. - Check current free-tier limits and pricing. - Identify a
practical alternative. - Ask for approval before creating a paid
dependency.

------------------------------------------------------------------------

# 6. System Architecture and Data Flow

The intended logical architecture is:

``` text
Flutter Android App
        |
        | HTTPS / REST API
        v
FastAPI Backend ---------------- Weather API
        |
        +---------------- PostgreSQL
        |
        +---------------- Crop Recommendation Model
        |
        +---------------- Plant Disease Model
        |
        +---------------- AgriAI / RAG Service

ESP32 Smart Soil Analyzer
        |
        +---- pH / NPK / Moisture / Temperature / EC
        |
        +---- Approved communication method
                    |
                    v
             Backend or Mobile App
```

The exact ESP32-to-app/backend transport is not finalized. Do not assume
Bluetooth, Wi-Fi or a direct connection without an approved decision.
RS485/Modbus concerns communication between the ESP32 and relevant
sensors; it does not by itself decide how readings reach the mobile app.

## 6.1 Architecture rules

-   Separate presentation, domain/business logic and data access
    appropriately.
-   Keep widgets focused on UI.
-   Keep API calls out of presentation widgets.
-   Use typed request/response models.
-   Centralize API configuration.
-   Handle loading, success, empty and failure states.
-   Validate data on client and server.
-   Protect user-owned records.
-   Avoid duplicate repositories/services/models.
-   Keep modules testable.
-   Document API contracts between mobile, backend and AI modules.

------------------------------------------------------------------------

# 7. Flutter Workspace Structure

The approved structure is the starting point. Inspect the actual
workspace and `docs/ARCHITECTURE.md` before changing it.

``` text
agro_nex1/
├── android/
├── assets/
│   ├── images/
│   ├── icons/
│   └── fonts/
├── docs/
│   ├── design_reference/
│   │   └── Agronex_UI_Reference.pdf
│   └── ARCHITECTURE.md
├── lib/
│   ├── main.dart
│   ├── app/
│   │   ├── app.dart
│   │   ├── router/
│   │   └── shell/
│   ├── core/
│   │   ├── config/
│   │   ├── constants/
│   │   ├── errors/
│   │   ├── network/
│   │   ├── storage/
│   │   ├── theme/
│   │   └── utils/
│   ├── l10n/
│   ├── shared/
│   │   ├── models/
│   │   └── widgets/
│   │       ├── buttons/
│   │       ├── cards/
│   │       ├── inputs/
│   │       ├── layout/
│   │       └── feedback/
│   ├── services/
│   │   ├── api/
│   │   ├── ai/
│   │   ├── weather/
│   │   └── soil_analyzer/
│   └── features/
│       ├── auth/
│       ├── farm/
│       ├── dashboard/
│       ├── soil_test/
│       ├── soil_report/
│       ├── crop_recommendation/
│       ├── weather_irrigation/
│       ├── disease_scan/
│       ├── ai_assistant/
│       └── history/
├── test/
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

A feature may use this structure where justified:

``` text
feature_name/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
└── presentation/
    ├── screens/
    └── widgets/
```

Do not create empty layers or placeholder files just to match a diagram.
Add folders when implementation needs them. Keep `core/network` for
shared HTTP/client concerns and `services/api` for application-specific
API operations; avoid duplicate responsibilities.

------------------------------------------------------------------------

# 8. Twelve Controlled Development Phases

Every phase has a scope, tasks, deliverables and acceptance checks.
Complete only the phase approved by the user.

## PHASE 1 --- Project Foundation and Environment Verification

**Goal:** Establish a stable, maintainable Flutter foundation in the
existing project without prematurely building features.

### Tasks

1.  Inspect the actual workspace, Flutter/Dart versions and Android
    configuration.
2.  Diagnose the previously reported Flutter CLI hang.
3.  Check SDK paths, emulator/device availability and
    `flutter doctor -v`.
4.  Inspect `pubspec.yaml`, lockfile and existing dependencies.
5.  Inspect `main.dart`, Android manifest, Gradle files and app
    identifiers.
6.  Inspect Git status and `.gitignore`; do not initialize or overwrite
    a repository without approval.
7.  Compare existing folders/files with `docs/ARCHITECTURE.md`.
8.  Identify duplicate, unnecessary or missing folders.
9.  Propose the final minimal feature-first Flutter structure.
10. Confirm package choices before installing any architectural
    dependency.
11. Establish app entry-point organization.
12. Establish the initial theme/design-token foundation only to the
    extent needed for later screen work.
13. Establish configuration and error-handling foundations.
14. Ensure the project can resolve dependencies and run on the Android
    emulator.
15. Keep the existing project identity and package ID unchanged until
    the user approves a final ID.

### Do not do in Phase 1

-   Do not implement all eight screens.
-   Do not implement authentication.
-   Do not connect the backend.
-   Do not train AI models.
-   Do not implement hardware communication.
-   Do not install optional packages without approval.
-   Do not generate release keys.
-   Do not change the application ID without approval.

### Deliverables

-   Verified existing environment.
-   Clean and agreed Flutter foundation.
-   Minimal architecture files.
-   Initial theme/configuration foundation.
-   Updated architecture notes if necessary.

### Acceptance checks

Run, where the environment supports them:

``` bash
flutter doctor -v
flutter pub get
dart format .
flutter analyze
flutter test
flutter run
```

Record actual output. If the Flutter CLI still hangs, diagnose and
report the cause; do not claim verification.

**Stop. Report Phase 1 and wait for explicit approval.**

## PHASE 2 --- Design System, Localization and Authentication UI

**Goal:** Establish the visual system and implement the Login/Sign Up
experience to match reference page 1.

### Tasks

1.  Inspect and measure reference page 1.
2.  Extract approved colours, typography, spacing, radii, shadows and
    image treatment.
3.  Configure centralized design tokens.
4.  Configure English and Urdu localization.
5.  Configure Urdu font and RTL behaviour.
6.  Build only reusable components needed by the screens.
7.  Implement Login layout to match the reference.
8.  Implement phone and password fields.
9.  Implement password visibility.
10. Implement validation and farmer-friendly feedback.
11. Implement Sign Up navigation and registration UI required by the
    project.
12. Keep the registration form aligned with approved farmer/account
    fields.
13. Add loading, error and disabled states.
14. Verify layout in English and Urdu.
15. Compare emulator screenshots with the reference and correct visible
    mismatches.

### Deliverables

-   Design tokens and reusable foundations.
-   Login screen.
-   Registration flow/UI.
-   English/Urdu rendering and RTL support.

### Acceptance checks

-   Visual comparison with page 1.
-   Empty/invalid form validation.
-   Password visibility.
-   English and Urdu layout.
-   Navigation.
-   Widget tests for key form behaviour.

Backend authentication is not considered complete until Phase 5/6.

**Stop and wait for approval.**

## PHASE 3 --- Farm Setup and Home Dashboard

**Goal:** Reproduce reference pages 2 and 3 and implement their basic
interactions.

### Tasks

1.  Implement Farm Setup layout matching page 2.
2.  Add farm name, village, district and area.
3.  Add preferred language control as shown.
4.  Reproduce the offline-sync message and explain actual offline
    capability honestly.
5.  Validate and save farm data using the approved local approach.
6.  Implement dashboard layout matching page 3.
7.  Add farmer greeting and farm context.
8.  Add weather summary component.
9.  Add Soil Test, Plant Scan and Ask AgriAI shortcuts.
10. Add soil summary for pH/N/P/K.
11. Add crop recommendation and irrigation preview areas.
12. Implement the four destinations shown in the reference: Home, Farm,
    History and AI.
13. Add loading, empty and error states.
14. Use sample data only as clearly labelled UI preview data.
15. Compare emulator screenshots with pages 2 and 3.

### Deliverables

-   Farm Setup screen.
-   Home Dashboard.
-   Farm data model/local persistence foundation.
-   Bottom-navigation shell.

### Acceptance checks

-   Visual comparison with pages 2 and 3.
-   Form validation.
-   Navigation.
-   Data persistence behaviour.
-   Empty/loading/error states.
-   English/Urdu layout.

**Stop and wait for approval.**

## PHASE 4 --- Soil Test, Soil Report and History UI

**Goal:** Reproduce reference pages 4 and 5 and establish the soil-data
workflow.

### Tasks

1.  Implement Soil Test page matching page 4.
2.  Add pH, N, P and K manual inputs.
3.  Support moisture, temperature and EC in the underlying data
    structure.
4.  Decide how additional parameters appear without breaking the
    reference layout.
5.  Validate numeric values and units.
6.  Distinguish manual lab input from sensor readings.
7.  Implement Analyze Soil interaction using an explicitly labelled
    temporary preview only until real analysis is connected.
8.  Implement Soil Report matching page 5.
9.  Display submitted values, condition and recommendations only when
    supported.
10. Add Save Report interaction.
11. Establish soil-test history data structure and screen entry.
12. Handle missing or unavailable values honestly.
13. Compare screenshots with pages 4 and 5.

### Deliverables

-   Soil Test UI and validation.
-   Soil report UI.
-   Soil data models.
-   Save/history foundation.

### Acceptance checks

-   Visual comparison with pages 4 and 5.
-   Numeric validation.
-   Missing values.
-   Manual versus sensor source distinction.
-   Save/retrieve preview data.
-   No hardcoded production claims or fabricated suitability.

**Stop and wait for approval.**

## PHASE 5 --- FastAPI Backend and PostgreSQL

**Goal:** Build the backend foundation and data layer.

### Tasks

1.  Create/organize a separate backend directory.
2.  Establish Python environment and dependency management.
3.  Set up FastAPI.
4.  Configure environment variables and secret handling.
5.  Configure PostgreSQL connection.
6.  Design ER diagram and schema.
7.  Resolve phone-versus-email authentication identifier with the user.
8.  Define user, farm, soil test, soil reading, report and history
    entities.
9.  Define request/response schemas.
10. Add database migrations.
11. Implement validation and consistent errors.
12. Implement authentication with secure password hashing.
13. Implement authorization and ownership checks.
14. Implement farm CRUD endpoints.
15. Implement soil test/report endpoints.
16. Implement history endpoints.
17. Add API documentation.
18. Write PyTest tests.
19. Document local backend startup instructions.

### Deliverables

-   FastAPI backend.
-   PostgreSQL schema and migrations.
-   Auth/farm/soil/report/history APIs.
-   API documentation and tests.

### Acceptance checks

-   Health endpoint.
-   Database connectivity.
-   CRUD operations.
-   Invalid request handling.
-   Password hashing.
-   Authorization/ownership tests.
-   PyTest results.

**Stop and wait for approval.**

## PHASE 6 --- Flutter/Backend Integration and Offline Data Foundation

**Goal:** Connect implemented mobile features to real backend APIs.

### Tasks

1.  Agree API contracts between Flutter and FastAPI.
2.  Configure environment-specific base URLs.
3.  Implement typed API client and error handling.
4.  Integrate registration/login.
5.  Integrate farm create/read/update.
6.  Integrate soil-test submission.
7.  Integrate report retrieval and history.
8.  Handle token/session lifecycle securely.
9.  Handle timeout, server errors and no-network states.
10. Implement local persistence for approved offline data.
11. Define synchronization rules and conflict handling.
12. Remove mock data only for flows now backed by real APIs.
13. Test against the running backend.

### Deliverables

-   Real authentication integration.
-   Real farm and soil APIs in Flutter.
-   Report/history integration.
-   Offline storage/sync foundation.

### Acceptance checks

-   End-to-end register/login.
-   Create and retrieve farm.
-   Submit and retrieve soil test.
-   Retrieve history.
-   Server unavailable handling.
-   Offline and later synchronization tests.

**Stop and wait for approval.**

## PHASE 7 --- Crop Recommendation Model

**Goal:** Train and integrate a defensible crop recommendation model.

### Tasks

1.  Identify and document suitable dataset sources/licences.
2.  Inspect columns, labels, missing values and data quality.
3.  Define supported input features.
4.  Clean and preprocess data.
5.  Split training/validation/test data without leakage.
6.  Train Random Forest as proposed.
7.  Evaluate with suitable metrics and class-wise results.
8.  Inspect class imbalance and limitations.
9.  Save model and preprocessing pipeline.
10. Implement prediction service.
11. Return ranked recommendations and useful explanation.
12. Expose model through FastAPI.
13. Integrate the dashboard/recommendation UI.
14. Distinguish unsupported inputs from model predictions.

### Deliverables

-   Dataset documentation.
-   Training/evaluation code.
-   Saved model.
-   Prediction API.
-   Flutter recommendation display.

### Acceptance checks

-   Reproducible training.
-   Held-out evaluation.
-   Invalid/missing input handling.
-   API tests.
-   No hardcoded crop predictions.
-   Documented model limitations.

**Stop and wait for approval.**

## PHASE 8 --- Irrigation Advisory

**Goal:** Deliver useful advisory based on relevant farm conditions.

### Tasks

1.  Define advisory inputs and units.
2.  Use soil moisture where available.
3.  Consider crop and growth stage.
4.  Consider temperature, humidity and rainfall where available.
5.  Consider forecast and irrigation history where available.
6.  Select a transparent rule-based/agronomic approach appropriate to
    available data.
7.  Document assumptions and data limitations.
8.  Implement backend advisory service.
9.  Expose advisory API.
10. Display advice in dashboard and relevant feature areas.
11. Handle stale/missing weather and sensor data.
12. Avoid unsupported precise water-quantity claims.

### Deliverables

-   Irrigation advisory logic/service.
-   API integration.
-   Farmer-friendly advisory UI.

### Acceptance checks

-   Representative crop/stage cases.
-   Missing sensor/weather data.
-   Rainfall scenarios.
-   Explainable output.
-   API and UI tests.

**Stop and wait for approval.**

## PHASE 9 --- Plant Disease Identification

**Goal:** Implement reference pages 6 and 7 with a genuinely evaluated
computer-vision model.

### Tasks

1.  Inspect PlantVillage and other suitable permitted datasets.
2.  Document crop/disease classes and licence/source.
3.  Check whether disease-stage labels actually exist.
4.  Define the supported classification task.
5.  Prepare train/validation/test splits.
6.  Preprocess images consistently.
7.  Train/fine-tune MobileNetV2 or approved CNN.
8.  Evaluate accuracy and appropriate class-wise metrics.
9.  Review confusion matrix and failure cases.
10. Save model and preprocessing pipeline.
11. Implement image validation and prediction service.
12. Define low-confidence/unknown handling.
13. Implement disease-stage classification only if labelled data
    supports it.
14. Prepare reviewed symptom/treatment information.
15. Expose prediction API.
16. Implement upload/camera flow matching page 6.
17. Implement result UI matching page 7.
18. Display model output and disclaimer.
19. Compare emulator screenshots with pages 6 and 7.

### Deliverables

-   Dataset and model documentation.
-   Evaluated disease model.
-   Prediction API.
-   Scan and result screens.

### Acceptance checks

-   Held-out model evaluation.
-   Valid/invalid image handling.
-   Low-confidence case.
-   Supported and unsupported classes.
-   API tests.
-   Visual comparison with reference pages 6 and 7.
-   No fabricated accuracy or stage prediction.

**Stop and wait for approval.**

## PHASE 10 --- Weather Integration and AgriAI Assistant

**Goal:** Implement weather functionality and the agricultural chat
experience matching reference page 8.

### Weather tasks

1.  Compare weather providers and free-tier limits.
2.  Obtain user approval for the selected provider.
3.  Store API keys securely.
4.  Retrieve farm-relevant weather.
5.  Display current conditions and forecast fields supported by the
    provider.
6.  Cache suitable data.
7.  Handle location and API failures.
8.  Integrate weather context into dashboard and advisory.

### AgriAI tasks

1.  Define assistant scope and safety boundaries.
2.  Identify reliable agricultural knowledge sources.
3.  Document source provenance and usage rights.
4.  Prepare document ingestion and chunking.
5.  Generate embeddings.
6.  Implement retrieval and RAG.
7.  Evaluate suitable LLM options and costs.
8.  Obtain approval before paid services.
9.  Implement assistant API and conversation model.
10. Use relevant farm/soil/weather context only when available and
    authorized.
11. Support English and Urdu.
12. Implement suggested questions and chat UI matching page 8.
13. Handle unavailable services and uncertain answers.
14. Distinguish measured facts from generated advice.

### Deliverables

-   Weather API integration.
-   Weather UI.
-   Agricultural knowledge base and retrieval.
-   AgriAI API.
-   Chat UI matching page 8.

### Acceptance checks

-   Weather success/failure/cache.
-   English and Urdu prompts.
-   Relevant agriculture questions.
-   Retrieval relevance.
-   Context correctness.
-   Provider outage handling.
-   Visual comparison with page 8.

**Stop and wait for approval.**

## PHASE 11 --- ESP32 Smart Soil Analyzer Integration

**Goal:** Connect the physical soil analyzer and its readings to
Agronex.

### Tasks

1.  Review hardware components and datasheets.
2.  Confirm ESP32 board and sensor models.
3.  Confirm electrical requirements and pin mapping.
4.  Implement sensor reading for pH, NPK, moisture, temperature and EC.
5.  Implement RS485/Modbus where required.
6.  Validate data formats and units.
7.  Implement calibration and error handling.
8.  Test sensor readings against appropriate reference measurements.
9.  Decide and approve device-to-app/backend connectivity.
10. Define secure device data format and identification.
11. Transmit readings through the approved connection.
12. Associate readings with the correct farm/user.
13. Store readings through backend/local flow as designed.
14. Display device readings in Soil Test and Soil Report.
15. Test end-to-end hardware workflow.

### Important distinction

RS485/Modbus is a sensor communication protocol; it does not determine
whether the ESP32 sends data to the phone using Bluetooth, Wi-Fi or
another approved transport. Obtain approval for that architecture before
implementation.

### Deliverables

-   ESP32 firmware.
-   Sensor integration.
-   Calibration/test evidence.
-   Approved connectivity.
-   Mobile/backend integration.

### Acceptance checks

-   Individual sensor tests.
-   Calibration evidence.
-   Communication failure handling.
-   Valid data transfer.
-   Correct farm association.
-   End-to-end soil report.

**Stop and wait for approval.**

## PHASE 12 --- Full Integration, Quality Assurance and FYP Delivery

**Goal:** Validate the integrated prototype and prepare defensible final
documentation/demo.

### Tasks

1.  Test all eight reference screens and supporting flows.
2.  Test registration/login and farm management.
3.  Test manual soil workflow.
4.  Test sensor-based soil workflow.
5.  Test report saving and history.
6.  Test crop recommendation.
7.  Test irrigation advisory.
8.  Test weather.
9.  Test disease scan/result.
10. Test AgriAI.
11. Test English/Urdu and RTL.
12. Test offline behaviour and synchronization.
13. Test API security and authorization.
14. Test database integrity.
15. Test AI model performance and limitations.
16. Test hardware reliability and calibration.
17. Test end-to-end workflows.
18. Test responsiveness/performance on target Android devices.
19. Fix high-priority bugs.
20. Review permissions, secrets and release configuration.
21. Prepare architecture and ER diagrams.
22. Prepare test/evaluation report.
23. Prepare user instructions and setup documentation.
24. Prepare final demonstration script and presentation material.

### End-to-end workflows

**A. Account and farm:** Sign Up → Login → Farm Setup → Dashboard.

**B. Manual soil:** Soil Test → Enter Values → Analyze → Soil Report →
Save → History.

**C. Sensor soil:** ESP32 → Sensors → Approved communication →
Backend/App → Soil Report.

**D. Crop recommendation:** Farm/Soil/Season inputs → Crop model →
Ranked recommendations.

**E. Irrigation:** Soil moisture + crop/stage + weather → Advisory.

**F. Disease:** Plant photo → Model → Prediction → Supported stage →
Symptoms/treatment.

**G. AgriAI:** Farmer question + available context → Retrieval/LLM →
Answer.

### Final deliverables

-   Integrated Android APK/build instructions.
-   Backend source and setup instructions.
-   Database schema/migrations.
-   AI training and evaluation documentation.
-   Hardware firmware and wiring/communication documentation.
-   Test report.
-   Architecture and ER diagrams.
-   FYP demonstration workflow.
-   Known limitations and future work.

**Stop and provide the final report. Do not deploy, publish or sign a
release without approval.**

------------------------------------------------------------------------

# 9. Offline, Security and Reliability Requirements

## 9.1 Offline support

The reference indicates offline farm-profile synchronization, and the
proposal identifies internet unavailability as a project risk. Design
offline support deliberately.

At minimum, evaluate: - Local storage for farm profile and selected
records. - Clear online/offline status. - Queuing supported changes. -
Synchronization when connectivity returns. - Conflict handling. -
Timestamps and sync status. - Clear indication when AI/weather services
require internet.

Do not claim the AI assistant, remote model inference or live weather
work offline unless that capability is genuinely implemented.

## 9.2 Security

-   Hash passwords on the backend.
-   Never store plain-text passwords.
-   Keep secrets in environment configuration.
-   Never commit `.env`, API keys, keystores or passwords.
-   Use HTTPS in deployed environments.
-   Validate and authorize access to user-owned data.
-   Request Android permissions only when needed and explain why.
-   Avoid logging sensitive user information.
-   Do not expose internal stack traces to the app.

## 9.3 Reliability

-   Handle unavailable backend/weather/AI services.
-   Handle invalid or missing sensor values.
-   Handle malformed images and network interruptions.
-   Use timeouts and sensible retry behaviour.
-   Do not silently discard farmer-entered data.
-   Show clear, actionable errors.

------------------------------------------------------------------------

# 10. Testing and Quality Gates

Testing is required during each phase, not only at the end.

## Flutter

Run relevant commands when the environment is functioning:

``` bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter run
```

Use unit, widget and integration tests as appropriate.

## Backend

Use PyTest for: - API endpoints. - Validation. - Authentication and
authorization. - Database operations. - Error handling. - Service
integrations.

## AI

Record: - Dataset source and version. - Preprocessing. -
Train/validation/test split. - Evaluation metrics. - Class-level
performance. - Known limitations. - Model version.

## Hardware

Record: - Sensor model. - Calibration procedure. - Units. - Reference
comparison. - Communication protocol. - Failure cases. - Test evidence.

## Quality gate

A phase may be reported complete only when: - Its agreed tasks are
implemented. - Relevant tests have been run. - The app/service has been
executed where applicable. - Regressions have been checked. - Known
limitations are documented. - The user has received the completion
report.

------------------------------------------------------------------------

# 11. Git and Change Management

The inspection found that Git was not initialized at that time. Re-check
current status before acting.

-   Never overwrite an existing `.git` directory.
-   Ask before initializing a repository or creating a remote.
-   Inspect `.gitignore` before the first commit.
-   Exclude secrets, local SDK paths, build output and private signing
    files.
-   Use meaningful checkpoints after approved milestones.
-   Do not push to GitHub without permission.
-   Do not rewrite history or force-push.

Suggested branch strategy, if approved: - `main` --- stable
milestones. - `develop` --- integration. - `feature/...` --- isolated
tasks.

------------------------------------------------------------------------

# 12. Decisions That Must Not Be Guessed

The following are open or require confirmation. Raise each at the phase
where it becomes necessary.

  -----------------------------------------------------------------------
  Decision                            Current understanding
  ----------------------------------- -----------------------------------
  Product name                        Agronex

  Assistant name                      AgriAI

  Platform                            Android

  Mobile stack                        Flutter/Dart

  Backend                             FastAPI

  Database                            PostgreSQL

  UI languages                        English and Urdu approved

  Roman Urdu                          Mentioned in proposal; not part of
                                      currently approved UI

  State management                    Riverpod proposed; not
                                      installed/confirmed

  Routing                             go_router proposed; not
                                      installed/confirmed

  Application ID                      Existing placeholder; final ID not
                                      approved

  Authentication identifier           Phone in UI reference; proposal
                                      data model mentions email ---
                                      confirm

  ESP32 transport to app/backend      Undecided

  Offline sync design                 Required by design intent; detailed
                                      rules to be agreed

  Weather provider                    Not selected

  LLM/provider                        Not selected

  Disease-stage labels                Must be verified in available
                                      dataset

  Registration fields                 Must be finalized

  Release signing                     Not configured
  -----------------------------------------------------------------------

For each decision, explain the options, trade-offs, compatibility and
costs (if any), then ask the user. Do not block unrelated work
unnecessarily, but do not implement the affected feature using an
invented assumption.

------------------------------------------------------------------------

# 13. Mandatory Phase Completion Report

At the end of every phase, return this report:

## Phase \[number\] --- \[name\]

### 1. Summary

What was implemented and why.

### 2. Files created

Exact paths and purpose.

### 3. Files modified

Exact paths and summary of changes.

### 4. Files deleted or renamed

Exact paths and reason. If none, say none.

### 5. Dependencies

Packages added/removed/updated, versions, purpose and compatibility.

### 6. Verification evidence

  -----------------------------------------------------------------------
  Check                   Status                  Evidence
  ----------------------- ----------------------- -----------------------
  Dependency resolution   Passed / Failed / Not   Actual output
                          run                     

  Formatting              Passed / Failed / Not   Actual output
                          run                     

  Static analysis         Passed / Failed / Not   Actual output
                          run                     

  Unit/widget tests       Passed / Failed / Not   Actual output
                          run                     

  App/service launch      Passed / Failed / Not   Actual output
                          run                     

  Visual comparison       Passed / Needs review / Screenshot/notes
                          Not applicable          
  -----------------------------------------------------------------------

### 7. Visual evidence

For UI phases, provide emulator screenshots and describe differences
from the corresponding PDF page. Do not claim exact visual matching
without comparing.

### 8. Known issues and limitations

List blockers, unresolved decisions and work intentionally deferred.

### 9. Acceptance criteria

Mark each criterion as met, not met or blocked.

### 10. Next phase

Briefly state what it will cover. Do not begin it.

End with: **"Phase \[number\] is awaiting user review and approval. No
work on the next phase has started."**

------------------------------------------------------------------------

# 14. Immediate Instruction --- README Creation Only

When this document is provided to Antigravity for workspace setup:

1.  Inspect the existing root `README.md` first.
2.  Create or replace the root `README.md` with this complete roadmap,
    preserving all twelve phases and their tasks.
3.  Do not shorten the document into a summary.
4.  Do not modify `main.dart`, `pubspec.yaml`, Android configuration,
    application screens or other source files as part of README
    creation.
5.  Do not install packages.
6.  Do not start Phase 1.
7.  Read the saved README back and verify that all twelve phase
    headings, requirements and approval rules are present.
8.  Report the exact path and verification result.
9.  Stop and wait.

**Creating this README is documentation work only. It is not
authorization to begin implementation.**

------------------------------------------------------------------------

# 15. Final Principle

Build Agronex as a professional, usable and demonstrable Android
agriculture application.

**The supplied UI reference determines how the eight core screens should
look. The proposal determines what the overall system must do. This
README determines how Antigravity must execute the work.**

Follow the approved phases in order. Build carefully, verify honestly,
preserve the existing project and obtain user approval before moving
forward.
