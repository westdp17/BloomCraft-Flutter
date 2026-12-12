import 'package:flutter/material.dart';
import 'screens.dart';

void main() {
  runApp(const BloomCraftApp());
}

class FlowerItem {
  final String id;
  final String name;
  final String category;
  final int price;
  final String color;

  const FlowerItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.color,
  });
}

const List<FlowerItem> flowerCatalog = [
  FlowerItem(id: 'rose', name: 'Blush Rose', category: 'Focal', price: 75, color: 'Dusty Pink'),
  FlowerItem(id: 'tulip', name: 'White Tulip', category: 'Focal', price: 85, color: 'Cream White'),
  FlowerItem(id: 'carnation', name: 'Pink Carnation', category: 'Focal', price: 45, color: 'Soft Coral'),
  FlowerItem(id: 'babysbreath', name: "Baby's Breath", category: 'Filler', price: 35, color: 'Cloud White'),
  FlowerItem(id: 'sunflower', name: 'Sunflower', category: 'Focal', price: 90, color: 'Golden Yellow'),
  FlowerItem(id: 'eucalyptus', name: 'Eucalyptus', category: 'Foliage', price: 40, color: 'Sage Green'),
];

class SavedBouquet {
  final int id;
  final String title;
  final String date;
  final int stems;
  final int total;
  final Map<String, int> quantities;
  final String wrapName;
  final int wrapPrice;
  final Color wrapColor;
  final String ribbonName;
  final int ribbonPrice;
  final Color ribbonColor;

  SavedBouquet({
    required this.id,
    required this.title,
    required this.date,
    required this.stems,
    required this.total,
    required this.quantities,
    required this.wrapName,
    required this.wrapPrice,
    required this.wrapColor,
    required this.ribbonName,
    required this.ribbonPrice,
    required this.ribbonColor,
  });
}

class BloomCraftApp extends StatelessWidget {
  const BloomCraftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloomCraft',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAF8F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD88C9A),
          primary: const Color(0xFFD88C9A),
          secondary: const Color(0xFF6B8E78),
        ),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => BloomCraftState();
}

class BloomCraftState extends State<MainShell> {
  int currentTab = 0;
  String? subScreen;

  final TextEditingController titleController = TextEditingController(text: 'Blush Rose & White Tulip');

  Map<String, int> quantities = {
    'rose': 6,
    'tulip': 4,
    'babysbreath': 2,
    'carnation': 0,
    'sunflower': 0,
    'eucalyptus': 0,
  };

  String wrapName = 'Blush Matte';
  int wrapPrice = 45;
  Color wrapColor = const Color(0xFFF2C6CE);

  String ribbonName = 'Dusty Rose Satin';
  int ribbonPrice = 25;
  Color ribbonColor = const Color(0xFFD88C9A);

  List<SavedBouquet> savedDesigns = [
    SavedBouquet(
      id: 1,
      title: 'Blush Rose & White Tulip',
      date: 'Dec 12, 2026',
      stems: 12,
      total: 930,
      quantities: {'rose': 6, 'tulip': 4, 'babysbreath': 2, 'carnation': 0, 'sunflower': 0, 'eucalyptus': 0},
      wrapName: 'Blush Matte',
      wrapPrice: 45,
      wrapColor: const Color(0xFFF2C6CE),
      ribbonName: 'Dusty Rose Satin',
      ribbonPrice: 25,
      ribbonColor: const Color(0xFFD88C9A),
    ),
    SavedBouquet(
      id: 2,
      title: 'Sunflower & Eucalyptus',
      date: 'Dec 10, 2026',
      stems: 10,
      total: 620,
      quantities: {'rose': 0, 'tulip': 0, 'babysbreath': 0, 'carnation': 4, 'sunflower': 3, 'eucalyptus': 3},
      wrapName: 'Kraft Paper',
      wrapPrice: 35,
      wrapColor: const Color(0xFFC8A27C),
      ribbonName: 'Jute Twine',
      ribbonPrice: 15,
      ribbonColor: const Color(0xFFA68966),
    ),
  ];

  int get totalStems => quantities.values.fold(0, (sum, q) => sum + q);

  int get totalCost {
    int flowerCost = 0;
    for (final f in flowerCatalog) {
      flowerCost += (quantities[f.id] ?? 0) * f.price;
    }
    return flowerCost + wrapPrice + ribbonPrice;
  }

  void setTab(int index) {
    setState(() {
      currentTab = index;
      subScreen = null;
    });
  }

  void openSubScreen(String screen) {
    setState(() {
      subScreen = screen;
    });
  }

  void updateQty(String id, int delta) {
    setState(() {
      final current = quantities[id] ?? 0;
      quantities[id] = (current + delta).clamp(0, 99);
    });
  }

  void selectWrap(String name, int price, Color color) {
    setState(() {
      wrapName = name;
      wrapPrice = price;
      wrapColor = color;
    });
  }

  void selectRibbon(String name, int price, Color color) {
    setState(() {
      ribbonName = name;
      ribbonPrice = price;
      ribbonColor = color;
    });
  }

  void loadPreset(String type) {
    setState(() {
      if (type == 'blush') {
        quantities = {'rose': 6, 'tulip': 4, 'babysbreath': 3, 'carnation': 0, 'sunflower': 0, 'eucalyptus': 0};
        wrapName = 'Blush Matte';
        wrapPrice = 45;
        wrapColor = const Color(0xFFF2C6CE);
        ribbonName = 'Dusty Rose Satin';
        ribbonPrice = 25;
        ribbonColor = const Color(0xFFD88C9A);
        titleController.text = 'Blush Rose & Tulip Classic';
      } else {
        quantities = {'rose': 0, 'tulip': 0, 'babysbreath': 0, 'carnation': 4, 'sunflower': 3, 'eucalyptus': 3};
        wrapName = 'Kraft Paper';
        wrapPrice = 35;
        wrapColor = const Color(0xFFC8A27C);
        ribbonName = 'Jute Twine';
        ribbonPrice = 15;
        ribbonColor = const Color(0xFFA68966);
        titleController.text = 'Sunflower & Eucalyptus';
      }
      currentTab = 2;
      subScreen = null;
    });
  }

  void saveCurrentDesign() {
    setState(() {
      final title = titleController.text.trim().isEmpty ? 'Custom Bouquet' : titleController.text.trim();
      savedDesigns.insert(
        0,
        SavedBouquet(
          id: DateTime.now().millisecondsSinceEpoch,
          title: title,
          date: 'Just now',
          stems: totalStems,
          total: totalCost,
          quantities: Map<String, int>.from(quantities),
          wrapName: wrapName,
          wrapPrice: wrapPrice,
          wrapColor: wrapColor,
          ribbonName: ribbonName,
          ribbonPrice: ribbonPrice,
          ribbonColor: ribbonColor,
        ),
      );
    });
  }

  void editSavedDesign(SavedBouquet design) {
    setState(() {
      quantities = Map<String, int>.from(design.quantities);
      wrapName = design.wrapName;
      wrapPrice = design.wrapPrice;
      wrapColor = design.wrapColor;
      ribbonName = design.ribbonName;
      ribbonPrice = design.ribbonPrice;
      ribbonColor = design.ribbonColor;
      titleController.text = design.title;
      currentTab = 2;
      subScreen = null;
    });
  }

  void deleteDesign(int id) {
    setState(() {
      savedDesigns.removeWhere((d) => d.id == id);
    });
  }

  String generateClipboardText() {
    final buffer = StringBuffer();
    buffer.writeln('BloomCraft Shopping List: ${titleController.text}');
    buffer.writeln('--------------------------------');
    for (final f in flowerCatalog) {
      final qty = quantities[f.id] ?? 0;
      if (qty > 0) {
        buffer.writeln('- ${qty}x ${f.name}: ₱${qty * f.price}');
      }
    }
    buffer.writeln('- 1x $wrapName Wrap: ₱$wrapPrice');
    buffer.writeln('- 1x $ribbonName Ribbon: ₱$ribbonPrice');
    buffer.writeln('--------------------------------');
    buffer.writeln('Estimated Total: ₱$totalCost.00');
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (subScreen == 'preview') {
      body = PreviewScreen(appState: this);
    } else if (subScreen == 'shopping') {
      body = ShoppingListScreen(appState: this);
    } else {
      switch (currentTab) {
        case 0:
          body = HomeScreen(appState: this);
          break;
        case 1:
          body = LibraryScreen(appState: this);
          break;
        case 2:
          body = DesignerScreen(appState: this);
          break;
        default:
          body = SavedDesignsScreen(appState: this);
      }
    }

    return Scaffold(
      body: SafeArea(child: body),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentTab,
        onDestinationSelected: setTab,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFF9EBEE),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: Color(0xFFB96B7A)), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.local_florist_outlined), selectedIcon: Icon(Icons.local_florist, color: Color(0xFFB96B7A)), label: 'Library'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome, color: Color(0xFFB96B7A)), label: 'Designer'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark, color: Color(0xFFB96B7A)), label: 'My Designs'),
        ],
      ),
    );
  }
}
