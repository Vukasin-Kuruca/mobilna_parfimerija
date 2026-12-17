import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/screens/cart/quantity_btm_sheet.dart';
import 'package:mobilna_parfimerija/services/utils.dart';
import 'package:mobilna_parfimerija/widgets/perfume_bottle.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';
import 'package:mobilna_parfimerija/widgets/title_text.dart';
import 'package:provider/provider.dart';

class CartWidget extends StatelessWidget {
  const CartWidget({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    final p = item.perfume;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 84,
            height: 108,
            padding: const EdgeInsets.fromLTRB(10, 22, 10, 10),
            decoration: const BoxDecoration(
              color: AppColors.creamDeep,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(42),
                bottom: Radius.circular(12),
              ),
            ),
            child: FittedBox(
              child: PerfumeBottle(shape: p.shape, liquid: p.liquid),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubtitleTextWidget(
                  label: p.brand,
                  fontSize: 12,
                  color: AppColors.ink.withOpacity(0.6),
                  maxLines: 1,
                ),
                TitlesTextWidget(
                  label: p.name,
                  fontSize: 22,
                  color: AppColors.ink,
                  maxLines: 1,
                ),
                SubtitleTextWidget(
                  label: '${item.ml} ml • ${formatRsd(item.unitPrice)}',
                  fontSize: 13,
                  color: AppColors.ink.withOpacity(0.7),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: SubtitleTextWidget(
                        label: formatRsd(item.lineTotal),
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                        maxLines: 1,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final value = await showModalBottomSheet<int>(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(28)),
                          ),
                          builder: (_) =>
                              QuantityBottomSheetWidget(current: item.qty),
                        );
                        if (value != null) cart.setQty(item.key, value);
                      },
                      icon: const Icon(Icons.arrow_drop_down),
                      label: Text('Kol: ${item.qty}'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.ink,
                        side: BorderSide(color: AppColors.ink.withOpacity(0.4)),
                        shape: const StadiumBorder(),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Ukloni',
            onPressed: () => cart.remove(item.key),
            icon: const Icon(Icons.close, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}
