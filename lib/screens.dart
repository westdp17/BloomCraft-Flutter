import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart';
import 'painters.dart';

class HomeScreen extends StatelessWidget {
  final BloomCraftState appState;
  const HomeScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Floral Arrangement Studio', style: TextStyle(fontSize: 11, color: Color(0xFF6E6A6C))),
                  Text('BloomCraft', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2B292A))),
                ],
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9EBEE),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFD88C9A).withValues(alpha: 0.4)),
                ),
                child: const Icon(Icons.local_florist_outlined, color: Color(0xFFB96B7A), size: 22),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFF9EBEE), Color(0xFFF4DCE1), Color(0xFFEBD0D6)]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Create your bouquet.\nPreview & plan costs.', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFF2B292A))),
                const SizedBox(height: 6),
                const Text('Select fresh stems, customize wrapping & ribbons, and generate a shopping list.', style: TextStyle(fontSize: 12, color: Color(0xFF6E6A6C))),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => appState.setTab(1),
                    icon: const Text('Start Designing', style: TextStyle(fontWeight: FontWeight.bold)),
                    label: const Icon(Icons.arrow_forward, size: 16),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD88C9A), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _wfCard(Icons.local_florist_outlined, '1. Pick Stems', () => appState.setTab(1)),
              const SizedBox(width: 10),
              _wfCard(Icons.auto_awesome_outlined, '2. Customize', () => appState.setTab(2)),
              const SizedBox(width: 10),
              _wfCard(Icons.checklist_rounded, '3. Plan Buy', () => appState.openSubScreen('shopping')),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Curated Templates', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _preset('Blush Rose & Tulip Classic', "6 Roses • 4 Tulips • 3 Baby's Breath", 'Est. ₱965.00', {'rose': 6, 'tulip': 4, 'babysbreath': 3}, const Color(0xFFF2C6CE), const Color(0xFFD88C9A), () => appState.loadPreset('blush')),
          const SizedBox(height: 10),
          _preset('Sunflower & Eucalyptus', '3 Sunflowers • 4 Carnations • 3 Foliage', 'Est. ₱620.00', {'sunflower': 3, 'carnation': 4, 'eucalyptus': 3}, const Color(0xFFC8A27C), const Color(0xFFA68966), () => appState.loadPreset('sunny')),
          const SizedBox(height: 16),
          ListTile(
            onTap: () => appState.setTab(3),
            tileColor: const Color(0xFF2B292A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Text('My Saved Arrangements', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text('${appState.savedDesigns.length} saved bouquets', style: const TextStyle(color: Colors.white70, fontSize: 11)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Color(0xFFD88C9A), size: 16),
          ),
        ],
      ),
    );
  }

  Widget _wfCard(IconData icon, String title, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFECE6E2))),
          child: Column(
            children: [
              Icon(icon, color: const Color(0xFFB96B7A)),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _preset(String title, String sub, String price, Map<String, int> q, Color wc, Color rc, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFECE6E2))),
      leading: SizedBox(width: 45, height: 45, child: CustomPaint(painter: BouquetPainter(quantities: q, wrapColor: wc, ribbonColor: rc))),
      title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      subtitle: Text('$sub\n$price', style: const TextStyle(fontSize: 11)),
      trailing: const Icon(Icons.chevron_right, color: Color(0xFFD88C9A)),
    );
  }
}

class LibraryScreen extends StatefulWidget {
  final BloomCraftState appState;
  const LibraryScreen({super.key, required this.appState});
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _search = '';
  String _cat = 'All';

  @override
  Widget build(BuildContext context) {
    final cats = ['All', 'Focal', 'Filler', 'Foliage'];
    final list = flowerCatalog.where((f) => f.name.toLowerCase().contains(_search.toLowerCase()) && (_cat == 'All' || f.category == _cat)).toList();

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Flower Library', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(
                onChanged: (v) => setState(() => _search = v),
                decoration: InputDecoration(
                  hintText: 'Search flowers...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: cats.map((c) => ChoiceChip(label: Text(c), selected: _cat == c, onSelected: (_) => setState(() => _cat = c))).toList(),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: list.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.8),
                itemBuilder: (context, i) {
                  final f = list[i];
                  final qty = widget.appState.quantities[f.id] ?? 0;
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: qty > 0 ? const Color(0xFFD88C9A) : const Color(0xFFECE6E2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: Center(child: SizedBox(width: 60, height: 60, child: CustomPaint(painter: FlowerIconPainter(f.id))))),
                        Text(f.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('${f.category} • ₱${f.price}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Qty: $qty', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFFB96B7A))),
                            IconButton.filled(
                              onPressed: () => widget.appState.updateQty(f.id, 1),
                              icon: const Icon(Icons.add, size: 16),
                              style: IconButton.styleFrom(backgroundColor: const Color(0xFFD88C9A)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 12,
          child: ElevatedButton(
            onPressed: () => widget.appState.setTab(2),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2B292A),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text('Proceed to Studio (${widget.appState.totalStems} Stems)', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}

class DesignerScreen extends StatelessWidget {
  final BloomCraftState appState;
  const DesignerScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final active = flowerCatalog.where((f) => (appState.quantities[f.id] ?? 0) > 0).toList();
    final wraps = [
      {'name': 'Blush Matte', 'price': 45, 'color': const Color(0xFFF2C6CE)},
      {'name': 'Kraft Paper', 'price': 35, 'color': const Color(0xFFC8A27C)},
      {'name': 'Noir Matte', 'price': 50, 'color': const Color(0xFF2B292A)},
    ];
    final ribbons = [
      {'name': 'Dusty Rose Satin', 'price': 25, 'color': const Color(0xFFD88C9A)},
      {'name': 'Ivory Silk', 'price': 30, 'color': const Color(0xFFE8E2D5)},
      {'name': 'Jute Twine', 'price': 15, 'color': const Color(0xFFA68966)},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Arrangement Studio', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFEBF2EE), borderRadius: BorderRadius.circular(16)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total: ₱${appState.totalCost}.00', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('${appState.totalStems} Stems', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...active.map(
            (f) => Card(
              child: ListTile(
                leading: SizedBox(width: 32, height: 32, child: CustomPaint(painter: FlowerIconPainter(f.id))),
                title: Text(f.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text('₱${f.price} each'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: () => appState.updateQty(f.id, -1), icon: const Icon(Icons.remove_circle_outline)),
                    Text('${appState.quantities[f.id]}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(onPressed: () => appState.updateQty(f.id, 1), icon: const Icon(Icons.add_circle_outline)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text('Wrapping Paper', style: TextStyle(fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 8,
            children: wraps
                .map(
                  (w) => ChoiceChip(
                    label: Text('${w['name']} (₱${w['price']})'),
                    selected: appState.wrapName == w['name'],
                    onSelected: (_) => appState.selectWrap(w['name'] as String, w['price'] as int, w['color'] as Color),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          const Text('Ribbon Finish', style: TextStyle(fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 8,
            children: ribbons
                .map(
                  (r) => ChoiceChip(
                    label: Text('${r['name']} (₱${r['price']})'),
                    selected: appState.ribbonName == r['name'],
                    onSelected: (_) => appState.selectRibbon(r['name'] as String, r['price'] as int, r['color'] as Color),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => appState.openSubScreen('preview'),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD88C9A), foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
              child: const Text('Generate Bouquet Preview', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

class PreviewScreen extends StatelessWidget {
  final BloomCraftState appState;
  const PreviewScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(onPressed: () => appState.setTab(2), icon: const Icon(Icons.arrow_back), label: const Text('Back to Studio')),
          ),
          Container(
            height: 240,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Center(
              child: SizedBox(
                width: 210,
                height: 210,
                child: CustomPaint(painter: BouquetPainter(quantities: appState.quantities, wrapColor: appState.wrapColor, ribbonColor: appState.ribbonColor)),
              ),
            ),
          ),
          const SizedBox(height: 14),
          TextField(controller: appState.titleController, decoration: const InputDecoration(labelText: 'Arrangement Title', filled: true, fillColor: Colors.white)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    appState.saveCurrentDesign();
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved to My Designs!')));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2B292A), foregroundColor: Colors.white),
                  child: const Text('Save Design'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => appState.openSubScreen('shopping'),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD88C9A), foregroundColor: Colors.white),
                  child: const Text('Shopping List'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ShoppingListScreen extends StatefulWidget {
  final BloomCraftState appState;
  const ShoppingListScreen({super.key, required this.appState});
  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final Set<String> _checked = {};

  @override
  Widget build(BuildContext context) {
    final active = flowerCatalog.where((f) => (widget.appState.quantities[f.id] ?? 0) > 0).toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Shopping List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text('Estimated Total: ₱${widget.appState.totalCost}.00', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6B8E78))),
          const SizedBox(height: 12),
          ...active.map((f) {
            final q = widget.appState.quantities[f.id]!;
            return CheckboxListTile(
              value: _checked.contains(f.id),
              onChanged: (v) => setState(() => v! ? _checked.add(f.id) : _checked.remove(f.id)),
              title: Text('${q}x ${f.name}'),
              secondary: Text('₱${q * f.price}'),
            );
          }),
          CheckboxListTile(
            value: _checked.contains('wrap'),
            onChanged: (v) => setState(() => v! ? _checked.add('wrap') : _checked.remove('wrap')),
            title: Text('1x ${widget.appState.wrapName} Wrap'),
            secondary: Text('₱${widget.appState.wrapPrice}'),
          ),
          CheckboxListTile(
            value: _checked.contains('ribbon'),
            onChanged: (v) => setState(() => v! ? _checked.add('ribbon') : _checked.remove('ribbon')),
            title: Text('1x ${widget.appState.ribbonName} Ribbon'),
            secondary: Text('₱${widget.appState.ribbonPrice}'),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: widget.appState.generateClipboardText()));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied to clipboard!')));
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy Shopping List'),
            ),
          ),
        ],
      ),
    );
  }
}

class SavedDesignsScreen extends StatelessWidget {
  final BloomCraftState appState;
  const SavedDesignsScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('My Designs', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          ...appState.savedDesigns.map(
            (d) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    ListTile(
                      leading: SizedBox(
                        width: 48,
                        height: 48,
                        child: CustomPaint(painter: BouquetPainter(quantities: d.quantities, wrapColor: d.wrapColor, ribbonColor: d.ribbonColor)),
                      ),
                      title: Text(d.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${d.stems} Stems • Est. ₱${d.total}.00'),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: () => appState.editSavedDesign(d), child: const Text('Edit')),
                        TextButton(
                          onPressed: () {
                            appState.editSavedDesign(d);
                            appState.openSubScreen('shopping');
                          },
                          child: const Text('List'),
                        ),
                        TextButton(onPressed: () => appState.deleteDesign(d.id), child: const Text('Delete', style: TextStyle(color: Colors.red))),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}