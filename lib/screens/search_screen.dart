import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/data/perfume_data.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';
import 'package:mobilna_parfimerija/services/navigation_bus.dart';
import 'package:mobilna_parfimerija/widgets/empty_bag.dart';
import 'package:mobilna_parfimerija/widgets/pill_chip.dart';
import 'package:mobilna_parfimerija/widgets/products/product_widget.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';

enum SortMode { recommended, priceAsc, priceDesc, rating }

extension on SortMode {
  String get label => switch (this) {
        SortMode.recommended => 'Preporučeno',
        SortMode.priceAsc => 'Cena: rastuće',
        SortMode.priceDesc => 'Cena: opadajuće',
        SortMode.rating => 'Najbolje ocenjeni',
      };
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchTextController = TextEditingController();
  String query = '';
  PerfumeCategory? category;
  String? family;
  SortMode sort = SortMode.recommended;

  @override
  void initState() {
    super.initState();
    final preset = searchPreset.value;
    if (preset != null) {
      category = preset.category;
      family = preset.family;
      searchPreset.value = null;
    }
    searchPreset.addListener(_onPreset);
  }

  void _onPreset() {
    final preset = searchPreset.value;
    if (preset == null) return;
    setState(() {
      category = preset.category;
      family = preset.family;
      query = '';
      searchTextController.clear();
    });
    searchPreset.value = null;
  }

  @override
  void dispose() {
    searchPreset.removeListener(_onPreset);
    searchTextController.dispose();
    super.dispose();
  }

  List<Perfume> get results {
    final q = query.trim().toLowerCase();
    final list = PerfumeData.all.where((p) {
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.allNotes.any((n) => n.toLowerCase().contains(q));
      return matchesQuery &&
          (category == null || p.category == category) &&
          (family == null || p.family == family);
    }).toList();

    switch (sort) {
      case SortMode.priceAsc:
        list.sort((a, b) => a.basePrice.compareTo(b.basePrice));
      case SortMode.priceDesc:
        list.sort((a, b) => b.basePrice.compareTo(a.basePrice));
      case SortMode.rating:
        list.sort((a, b) => b.rating.compareTo(a.rating));
      case SortMode.recommended:
        break;
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final items = results;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Pretraga')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: TextField(
                controller: searchTextController,
                onChanged: (v) => setState(() => query = v),
                decoration: InputDecoration(
                  hintText: 'Naziv, brend ili nota (npr. vanila)',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            FocusScope.of(context).unfocus();
                            searchTextController.clear();
                            setState(() => query = '');
                          },
                        ),
                ),
              ),
            ),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _chip('Svi', category == null,
                      () => setState(() => category = null)),
                  for (final c in PerfumeCategory.values)
                    _chip(c.label, category == c,
                        () => setState(() => category = c)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _chip('Sve porodice', family == null,
                      () => setState(() => family = null)),
                  for (final f in PerfumeData.families)
                    _chip(f, family == f, () => setState(() => family = f)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
              child: Row(
                children: [
                  SubtitleTextWidget(
                    label: 'Rezultata: ${items.length}',
                    fontSize: 14,
                  ),
                  const Spacer(),
                  PopupMenuButton<SortMode>(
                    tooltip: 'Sortiraj',
                    onSelected: (m) => setState(() => sort = m),
                    itemBuilder: (_) => [
                      for (final m in SortMode.values)
                        PopupMenuItem(value: m, child: Text(m.label)),
                    ],
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          const Icon(Icons.swap_vert, size: 20),
                          const SizedBox(width: 4),
                          SubtitleTextWidget(label: sort.label, fontSize: 14),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? const EmptyBagWidget(
                      icon: Icons.search_off,
                      title: 'Nema rezultata',
                      subtitle: 'Probajte drugu notu, brend ili filter.',
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        childAspectRatio: 0.6,
                      ),
                      itemCount: items.length,
                      itemBuilder: (context, i) =>
                          ProductWidget(perfume: items[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: 10),
        child: PillChip(label: label, selected: selected, onTap: onTap),
      );
}
