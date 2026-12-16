import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/providers/wishlist_provider.dart';
import 'package:mobilna_parfimerija/screens/product_details_screen.dart';
import 'package:mobilna_parfimerija/services/utils.dart';
import 'package:mobilna_parfimerija/widgets/perfume_bottle.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';
import 'package:mobilna_parfimerija/widgets/title_text.dart';
import 'package:provider/provider.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key, required this.perfume});

  final Perfume perfume;

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final liked = wishlist.contains(perfume.id);

    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        ProductDetailsScreen.routeName,
        arguments: perfume.id,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.creamDeep,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(90),
                            bottom: Radius.circular(14),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(14, 26, 14, 12),
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: PerfumeBottle(
                            shape: perfume.shape,
                            liquid: perfume.liquid,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Material(
                      color: AppColors.cream,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => wishlist.toggle(perfume.id),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            liked ? Icons.favorite : Icons.favorite_border,
                            size: 20,
                            color: AppColors.brownDarkSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (perfume.isNew)
                    Positioned(
                      top: 14,
                      left: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.babyBlue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const SubtitleTextWidget(
                          label: 'Novo',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 2, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SubtitleTextWidget(
                    label: perfume.brand,
                    fontSize: 12,
                    color: AppColors.ink.withOpacity(0.6),
                    maxLines: 1,
                  ),
                  const SizedBox(height: 2),
                  TitlesTextWidget(
                    label: perfume.name,
                    fontSize: 22,
                    color: AppColors.ink,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: SubtitleTextWidget(
                          label: formatRsd(perfume.basePrice),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                          maxLines: 1,
                        ),
                      ),
                      Material(
                        color: AppColors.babyBlue,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () {
                            context.read<CartProvider>().add(perfume, 50);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(SnackBar(
                                content: Text(
                                    '${perfume.name} (50 ml) je u korpi'),
                                duration: const Duration(seconds: 2),
                              ));
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.add_shopping_cart_outlined,
                                size: 18, color: AppColors.ink),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
