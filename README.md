BloomCraft — Floral Arrangement Studio

BloomCraft is a mobile-first floral arrangement studio application built with Flutter and Dart. It allows aspiring florists, event planners, and DIY gift-givers to select fresh stems, customize wrapping paper and ribbon finishes, preview custom-rendered bouquets in real time, manage saved arrangements, and generate an interactive shopping list with automated cost estimation.

Key Features

Curated Templates & Quick Start: Start from scratch or load pre-designed bouquet presets (Blush Rose & Tulip Classic, Sunflower & Eucalyptus) directly from the Home dashboard.

Interactive Flower Library: Browse, search, and filter stems by category (Focal, Filler, Foliage) with custom-painted floral icons and live stem counters.

Arrangement Studio: Fine-tune stem quantities, choose wrapping paper (Blush Matte, Kraft Paper, Noir Matte) and ribbon finishes (Dusty Rose Satin, Ivory Silk, Jute Twine), and view real-time total cost and stem count updates.

Real-Time Bouquet Preview: Dynamically renders a custom-painted visual preview of the bouquet based on selected stems, wrap color, and ribbon color using Flutter CustomPainter.

Saved Arrangements (CRUD): Create, view, edit, and delete personalized bouquet designs with title customization.

Interactive Shopping List: Automatically compiles all required stems, wrapping, and ribbon materials with estimated costs, interactive purchase checkboxes, and one-tap clipboard export.

Project Structure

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


Screenshots

Note: Place your captured app screenshots inside the screenshots/ folder using the filenames below so they render automatically on GitHub.

Home Screen

Flower Library

Arrangement Studio







Bouquet Preview

Shopping List

My Saved Designs







Tech Stack

Framework: Flutter (Material Design)

Language: Dart

Graphics & Rendering: Flutter CustomPainter (Canvas API)

State Management: Flutter Stateful Architecture (BloomCraftState)

How to Run Locally

Prerequisites

Flutter SDK installed and configured on your machine

A connected Android/iOS device, emulator, or web browser (Chrome/Edge)

Installation & Execution

Clone the repository:

git clone https://github.com/westdp17/BloomCraft-Flutter.git
cd BloomCraft-Flutter


Install dependencies:

flutter pub get


Run the application:

flutter run


Developer Information

Developer: Prince Wesley Delapasion

Course: PC16 – Mobile Development (Final Project)