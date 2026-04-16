# Invoice Maker

A production-grade **Invoice Generator & Maker** app built with Flutter, showcasing clean architecture, GetX state management, Hive local storage, and PDF generation — developed with maximum efficiency using Agentic AI tools (Cursor, GitHub Copilot).

---

## Features

- **Dashboard** — Summary stats (total, paid, unpaid invoices, revenue) with 2×2 grid layout and recent invoices list
- **Client Management** — Add, edit, delete clients with search; swipe-to-dismiss
- **Invoice Creation** — Dynamic line items, GST/tax calculation (CGST+SGST or IGST), discount %, due date picker, notes
- **Invoice List** — Filter by status (All / Paid / Unpaid / Draft), sorted by date
- **Invoice Detail** — Full invoice view, mark as paid/unpaid, delete, notes display
- **PDF Generation** — Professional A4 invoices with business logo, line items table, GST breakdown, bank details
- **PDF Preview** — In-app PDF viewer with download and share
- **Reports** — Monthly revenue bar chart, top clients, outstanding amount
- **Global Search** — Search across invoices and clients
- **Settings** — Business profile, logo upload, default tax %, payment terms, bank details
- **Tax / GST Config** — Toggle interstate/intrastate, select GST slab (0%, 5%, 12%, 18%, 28%)

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (latest stable) |
| State Management | GetX 4.6.6 |
| Local Storage | Hive 2.2.3 (sync Box, TypeAdapters) |
| PDF | pdf 3.10.8 + printing 5.12.0 |
| Charts | fl_chart 0.66.2 |
| Fonts | Google Fonts — Inter |
| Image | image_picker 1.0.7 |
| Sharing | share_plus 7.2.2 |
| Loading | shimmer 3.0.0 |
| Unique IDs | uuid 4.3.3 |

---

## Architecture

Clean Architecture with 3 layers:

```
lib/
├── core/               # Theme, constants, utils, extensions, validators
├── data/               # Hive models, repositories, services
├── domain/             # Entities, use cases, repository interfaces
├── presentation/       # Screens, controllers, bindings, widgets
└── routes/             # GetX named routes + middleware guards
```

**Key design decisions:**
- All business logic lives in GetX controllers — zero `setState` anywhere
- Hive `Box` (not `LazyBox`) for synchronous reads on small datasets
- `Obx` scoped to the smallest possible widget to prevent unnecessary rebuilds
- `fenix: true` on all lazy-put dependencies for automatic recreation after disposal
- Hero transitions scoped per-screen with unique tags to prevent conflicts
- Navbar uses `Transition.noTransition` for instant tab switching

---

## Getting Started

### Prerequisites
- Flutter SDK `>=3.3.0`
- Android Studio / VS Code
- Android device or emulator (API 21+)

### Setup

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/invoice_app.git
cd invoice_app

# Install dependencies
flutter pub get

# Run code generation for Hive adapters
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Build APK

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## AI Tools Used

This project was built with maximum AI assistance to demonstrate Agentic AI workflow efficiency:

- **Cursor** — Primary agentic AI coding tool; used for scaffolding, architecture generation, bug fixing, and iterative refinement via Composer sessions
- **GitHub Copilot** — Inline suggestions for boilerplate, validators, and Hive adapters

The entire project (12 screens, clean architecture, PDF generation, GetX routing, Hive persistence) was produced with minimal manual coding, demonstrating the kind of AI-assisted development workflow used at App Studio.

---

## Project Structure

```
lib/
├── core/
│   ├── constants/        app_colors, app_constants, app_strings, hive_boxes
│   ├── extensions/       format_extensions (currency, date)
│   ├── theme/            app_theme (Material 3, cached)
│   ├── utils/            pdf_invoice_builder, file_utils, tax_utils, layout_utils
│   └── validators/       app_validators
├── data/
│   ├── models/           Hive TypeAdapter models + generated .g.dart
│   ├── repositories/     concrete repository implementations
│   └── services/         HiveStorageService, AppLifecycleService
├── domain/
│   ├── entities/         pure Dart entity classes
│   ├── repositories/     abstract repository interfaces
│   └── use_cases/        business logic use cases
├── presentation/
│   ├── bindings/         GetX dependency injection bindings (1 per screen)
│   ├── controllers/      GetX controllers (all business logic)
│   ├── screens/          12 screens
│   └── widgets/          reusable widgets
└── routes/
    ├── app_pages.dart    GetPage route definitions
    ├── app_routes.dart   route name constants
    └── route_guards.dart GetMiddleware route guards
```

---

## Submission Details

| | |
|---|---|
| **Availability** | Full-time / Part-time |
| **Status** | Individual Developer |
| **WhatsApp** | +91 XXXXXXXXXX |
| **AI Tools** | Cursor (primary), GitHub Copilot |
| **Platform** | Android (iOS-compatible code) |

---

## License

This project was created as a technical assessment for App Studio. All rights reserved.
