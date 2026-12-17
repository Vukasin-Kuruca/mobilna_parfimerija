import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_constants.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/services/utils.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';
import 'package:mobilna_parfimerija/widgets/title_text.dart';
import 'package:provider/provider.dart';

class CartBottomSheetWidget extends StatelessWidget {
  const CartBottomSheetWidget({super.key, required this.onCheckout});

  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SwitchListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: SubtitleTextWidget(
              label:
                  'Poklon pakovanje (+${formatRsd(AppConstants.giftWrapCost)})',
              fontSize: 15,
            ),
            value: cart.giftWrap,
            onChanged: cart.setGiftWrap,
          ),
          CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const SubtitleTextWidget(
              label: 'Besplatan uzorak (2 ml)',
              fontSize: 15,
            ),
            value: cart.freeSample,
            onChanged: (v) => cart.setFreeSample(v ?? false),
          ),
          const Divider(),
          _line('Međuzbir', formatRsd(cart.subtotal)),
          _line('Dostava',
              cart.shipping == 0 ? 'Besplatno' : formatRsd(cart.shipping)),
          if (cart.giftCost > 0) _line('Poklon pakovanje', formatRsd(cart.giftCost)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: TitlesTextWidget(
                  label: 'Ukupno: ${formatRsd(cart.total)}',
                  fontSize: 26,
                ),
              ),
              ElevatedButton(
                onPressed: onCheckout,
                child: const Text('Poruči'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _line(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SubtitleTextWidget(label: label, fontSize: 14),
            SubtitleTextWidget(label: value, fontSize: 14),
          ],
        ),
      );
}
