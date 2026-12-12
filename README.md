# BloomCraft
### Design Your Bouquet. Create Something Beautiful.

**BloomCraft** is a mobile bouquet design and floral costing application developed using **Flutter**. It provides an interactive platform where users can explore flowers, create personalized bouquet arrangements, calculate costs in real time, and organize their shopping needs in one place.

Whether you're a florist, a DIY gift-maker, or an event planner, BloomCraft makes bouquet designing more convenient, creative, and accessible.

---

## Key Features

### 1. Interactive Home
- View your current bouquet draft and arrangement summary.
- Access important features through quick-navigation shortcuts.
- Explore curated bouquet presets for inspiration.

### 2. Flower Library
- Browse a collection of individual flower stems and greenery.
- Filter flowers by category.
- View stem prices, flower meanings, and care information.

### 3. Bouquet Design Studio
- Add or remove flowers from your arrangement.
- Adjust the quantity of each selected stem.
- Customize wrapping styles and ribbon colors.
- Monitor the total stem count and estimated cost in real time.

### 4. Custom Bouquet Preview
- Visualize your bouquet through a custom-designed canvas.
- Automatically render selected flowers and arrangement details.
- Display wrapping styles and ribbon accents.
- Powered by Flutter's `CustomPainter` for dynamic bouquet rendering.

### 5. Shopping List & Checklist
- Automatically generate a shopping list based on your bouquet design.
- View the required flower stems and materials.
- Mark purchased items using interactive checkboxes.
- Track the estimated total purchasing cost.

### 6. Saved Designs Management
- Save customized bouquet arrangements.
- Rename existing designs.
- Reload saved arrangements into the Design Studio.
- Delete designs that are no longer needed.

---

## Built With

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Primary programming language |
| CustomPainter | Custom flower illustrations and bouquet previews |

---

## Project Structure

```text
delapasiom_bloomcraft/
│
├── lib/
│   ├── main.dart
│   │   └── App entry point, navigation, and state management
│   │
│   ├── screens.dart
│   │   └── Home, Library, Designer, Preview,
│   │       Shopping List, and Saved Designs screens
│   │
│   └── painters.dart
│       └── CustomPainter classes for flower icons
│           and dynamic bouquet rendering
│
├── screenshots/
│   └── Application screenshots for documentation
│
├── test/
│   └── widget_test.dart
│       └── Basic widget smoke tests
│
├── analysis_options.yaml
│   └── Dart static analyzer configuration
│
└── pubspec.yaml
    └── Project dependencies and Flutter configuration
```

---

## Getting Started

Follow these steps to run BloomCraft on your local machine.

### Prerequisites

Make sure you have the following installed:

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android Emulator or a physical Android device

### Installation

**1. Clone the repository**

```bash
git clone <repository-url>
```

**2. Navigate to the project directory**

```bash
cd delapasiom_bloomcraft
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

---

## Testing

To run the available widget tests, execute:

```bash
flutter test
```

To check the project for potential code issues, execute:

```bash
flutter analyze
```

---

## Project Goal

BloomCraft aims to simplify the process of designing personalized bouquets by combining floral creativity with practical cost management. Through its interactive design tools, visual previews, and automated shopping checklist, users can plan their floral arrangements more efficiently while keeping their designs and estimated expenses organized.

---

<p align="center">
  <strong>BloomCraft</strong>
  <br>
  <em>Every bouquet begins with an idea.</em>
</p>