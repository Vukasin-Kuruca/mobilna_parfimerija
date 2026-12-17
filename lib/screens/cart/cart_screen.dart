import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/screens/cart/bottom_checkout.dart';
import 'package:mobilna_parfimerija/screens/cart/cart_widget.dart';
import 'package:mobilna_parfimerija/services/navigation_bus.dart';
import 'package:mobilna_parfimerija/services/utils.dart';
import 'package:mobilna_parfimerija/widgets/empty_bag.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _checkout(BuildContext context, CartProvider cart) async {
    final total = formatRsd(cart.total);
    final sample = cart.freeSample;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Porudžbina je primljena'),
        content: Text(
          'Ukupan iznos: $total.${sample ? '\nUz porudžbinu stiže i besplatan uzorak.' : ''}'
          '\nPlaćanje pouzećem pri isporuci.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('U redu'),
          ),
        ],
      ),
    );
    cart.clear();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    if (cart.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Korpa')),
        body: EmptyBagWidget(
          icon: Icons.shopping_bag_outlined,
          title: 'Korpa je prazna',
          subtitle: 'Dodajte miris koji vam se dopada.',
          buttonText: 'Istraži parfeme',
          onPressed: () => rootTabNotifier.value = 1,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Korpa'),
        actions: [
          IconButton(
            tooltip: 'Isprazni korpu',
            onPressed: cart.clear,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: cart.items.length,
        itemBuilder: (context, index) =>
            CartWidget(item: cart.items[index]),
      ),
      bottomNavigationBar: CartBottomSheetWidget(
        onCheckout: () => _checkout(context, cart),
      ),
    );
  }
}
