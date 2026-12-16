import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';
import 'package:mobilna_parfimerija/consts/app_constants.dart';
import 'package:mobilna_parfimerija/data/perfume_data.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';
import 'package:mobilna_parfimerija/providers/wishlist_provider.dart';
import 'package:mobilna_parfimerija/screens/wishlist_screen.dart';
import 'package:mobilna_parfimerija/services/navigation_bus.dart';
import 'package:mobilna_parfimerija/services/utils.dart';
import 'package:mobilna_parfimerija/widgets/perfume_bottle.dart';
import 'package:mobilna_parfimerija/widgets/pill_chip.dart';
import 'package:mobilna_parfimerija/widgets/products/product_widget.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';
import 'package:mobilna_parfimerija/widgets/title_text.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openSearch({PerfumeCategory? category, String? family}) {
    searchPreset.value = SearchPreset(category: category, family: family);
    rootTabNotifier.value = 1;
  }

  @override
  Widget build(BuildContext context) {
    final wishCount = context.watch<WishlistProvider>().count;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scent House'),
        actions: [
          IconButton(
            tooltip: 'Lista želja',
            onPressed: () =>
                Navigator.pushNamed(context, WishlistScreen.routeName),
            icon: Badge(
              isLabelVisible: wishCount > 0,
              label: Text('$wishCount'),
              child: const Icon(Icons.favorite_border),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _Hero(onExplore: () => _openSearch()),
          const SizedBox(height: 20),
          _Section(
            title: 'Kategorije',
            child: SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final c in PerfumeCategory.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: PillChip(
                        label: c.label,
                        selected: false,
                        onTap: () => _openSearch(category: c),
                      ),
                    ),
                ],
              ),
            ),
          ),
          _Section(
            title: 'Bestseleri',
            child: _ProductRow(perfumes: PerfumeData.bestsellers),
          ),
          _Section(
            title: 'Mirisne porodice',
            child: SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final f in PerfumeData.families)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: PillChip(
                        label: f,
                        selected: false,
                        onTap: () => _openSearch(family: f),
                      ),
                    ),
                ],
              ),
            ),
          ),
          _Section(
            title: 'Novo u ponudi',
            child: _ProductRow(perfumes: PerfumeData.newest),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.babyBlue),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_shipping_outlined,
                      color: AppColors.babyBlue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SubtitleTextWidget(
                      label:
                          'Besplatna dostava za porudžbine preko ${formatRsd(AppConstants.freeShippingFrom)}.',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onExplore});
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.fromLTRB(22, 22, 16, 22),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TitlesTextWidget(
                  label: 'Miris koji ostaje u sećanju',
                  fontSize: 36,
                ),
                const SizedBox(height: 10),
                SubtitleTextWidget(
                  label: 'Muški, ženski i uniseks parfemi na jednom mestu.',
                  fontSize: 15,
                  color: AppColors.cream.withOpacity(0.8),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: onExplore,
                  child: const Text('Istraži kolekciju'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 112,
            height: 170,
            padding: const EdgeInsets.fromLTRB(10, 26, 10, 12),
            decoration: const BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(56),
                bottom: Radius.circular(16),
              ),
            ),
            child: const FittedBox(
              child: PerfumeBottle(shape: 1, liquid: AppColors.babyBlue),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: TitlesTextWidget(label: title, fontSize: 28),
          ),
          child,
        ],
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  const _ProductRow({required this.perfumes});
  final List<Perfume> perfumes;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: perfumes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) =>
            SizedBox(width: 178, child: ProductWidget(perfume: perfumes[i])),
      ),
    );
  }
}
