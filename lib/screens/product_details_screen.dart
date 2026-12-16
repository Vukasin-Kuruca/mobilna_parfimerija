import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';
import 'package:mobilna_parfimerija/consts/app_constants.dart';
import 'package:mobilna_parfimerija/data/perfume_data.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/providers/wishlist_provider.dart';
import 'package:mobilna_parfimerija/services/utils.dart';
import 'package:mobilna_parfimerija/widgets/perfume_bottle.dart';
import 'package:mobilna_parfimerija/widgets/pill_chip.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';
import 'package:mobilna_parfimerija/widgets/title_text.dart';
import 'package:provider/provider.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const routeName = '/product-details';
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int ml = 50;

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)!.settings.arguments as String;
    final p = PerfumeData.byId(id);
    final wishlist = context.watch<WishlistProvider>();
    final liked = wishlist.contains(p.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalji'),
        actions: [
          IconButton(
            tooltip: 'Lista želja',
            onPressed: () => wishlist.toggle(p.id),
            icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          Container(
            height: 300,
            alignment: Alignment.bottomCenter,
            padding: const EdgeInsets.fromLTRB(60, 50, 60, 24),
            decoration: const BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(150),
                bottom: Radius.circular(24),
              ),
            ),
            child: FittedBox(
              child: PerfumeBottle(
                  shape: p.shape, liquid: p.liquid, height: 200),
            ),
          ),
          const SizedBox(height: 20),
          SubtitleTextWidget(
            label: p.brand,
            fontSize: 14,
            color: AppColors.cream.withOpacity(0.75),
          ),
          const SizedBox(height: 4),
          TitlesTextWidget(label: p.name, fontSize: 38),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: AppColors.babyBlue),
              const SizedBox(width: 4),
              SubtitleTextWidget(
                  label: p.rating.toStringAsFixed(1),
                  fontWeight: FontWeight.w600),
              const SizedBox(width: 16),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.cream.withOpacity(0.5)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SubtitleTextWidget(
                    label: '${p.family} • ${p.category.label}', fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SubtitleTextWidget(
            label: p.description,
            color: AppColors.cream.withOpacity(0.9),
          ),
          const SizedBox(height: 24),
          const TitlesTextWidget(label: 'Zapremina', fontSize: 26),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: [
              for (final v in AppConstants.volumes)
                PillChip(
                  label: '$v ml',
                  selected: ml == v,
                  onTap: () => setState(() => ml = v),
                ),
            ],
          ),
          const SizedBox(height: 24),
          const TitlesTextWidget(label: 'Piramida mirisa', fontSize: 26),
          const SizedBox(height: 10),
          _NotesRow(title: 'Vršne note', notes: p.topNotes),
          _NotesRow(title: 'Srednje note', notes: p.heartNotes),
          _NotesRow(title: 'Bazne note', notes: p.baseNotes),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          color: Theme.of(context).colorScheme.surface,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SubtitleTextWidget(
                      label: '$ml ml',
                      fontSize: 13,
                      color: AppColors.cream.withOpacity(0.75),
                    ),
                    TitlesTextWidget(
                        label: formatRsd(p.priceFor(ml)), fontSize: 28),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CartProvider>().add(p, ml);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(
                        content: Text('${p.name} ($ml ml) je u korpi')));
                },
                icon: const Icon(Icons.add_shopping_cart_outlined),
                label: const Text('Dodaj u korpu'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotesRow extends StatelessWidget {
  const _NotesRow({required this.title, required this.notes});
  final String title;
  final List<String> notes;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 104,
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: SubtitleTextWidget(
                label: title,
                fontSize: 14,
                color: AppColors.cream.withOpacity(0.75),
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final n in notes)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.cream,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SubtitleTextWidget(
                        label: n, fontSize: 14, color: AppColors.ink),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
