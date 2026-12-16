import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/data/perfume_data.dart';
import 'package:mobilna_parfimerija/providers/wishlist_provider.dart';
import 'package:mobilna_parfimerija/widgets/empty_bag.dart';
import 'package:mobilna_parfimerija/widgets/products/product_widget.dart';
import 'package:provider/provider.dart';

class WishlistScreen extends StatelessWidget {
  static const routeName = '/wishlist';
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final items =
        PerfumeData.all.where((p) => wishlist.contains(p.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Lista želja')),
      body: items.isEmpty
          ? const EmptyBagWidget(
              icon: Icons.favorite_border,
              title: 'Lista želja je prazna',
              subtitle: 'Dodirnite srce na parfemu da ga sačuvate.',
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.6,
              ),
              itemCount: items.length,
              itemBuilder: (context, i) => ProductWidget(perfume: items[i]),
            ),
    );
  }
}
