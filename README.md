# BloomCraft

**BloomCraft** is a mobile bouquet-design and floral-costing application built with Flutter. It enables florists, DIY gift-givers, and event planners to browse flower stems, customize bouquet arrangements with real-time pricing, preview visual compositions on a custom canvas, manage saved designs, and generate an organized shopping checklist.

---

## Key Features

* **Interactive Home & Quick Actions:** Displays the active draft summary, quick-navigation shortcuts, and curated arrangement presets.
* **Filterable Flower Library:** Browse individual flower stems and greenery with category filters, stem pricing, and care/meaning details.
* **Arrangement Studio:** Add or remove stems, adjust quantities, select wrapping styles and ribbon colors, and monitor real-time subtotal and stem count calculations.
* **Custom Canvas Bouquet Preview:** Renders a visual bouquet preview using Flutter `CustomPainter` based on selected stems, wrap style, and ribbon accents.
* **Shopping List & Checklist:** Automatically aggregates required stems and materials with interactive checkboxes and cost totals for purchasing.
* **Saved Designs Management (CRUD):** Save custom bouquets, rename or reload saved arrangements into the studio, and delete old drafts.

---

## Project Structure

```text
delapasiom_bloomcraft/
├── lib/
│   ├── main.dart          # App entry point, navigation shell, and BloomCraftState management
│   ├── screens.dart       # UI screens (Home, Library, Designer, Preview, Shopping List, Saved Designs)
│   └── painters.dart      # CustomPainter classes for flower icons and dynamic bouquet rendering
├── screenshots/           # Application screenshots for documentation
├── test/
│   └── widget_test.dart   # Basic widget smoke tests
├── analysis_options.yaml  # Dart static analyzer configuration
└── pubspec.yaml           # Project dependencies and Flutter configuration