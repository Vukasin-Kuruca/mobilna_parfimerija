import 'package:flutter/foundation.dart';
import 'package:mobilna_parfimerija/consts/app_constants.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';

class CartItem {
  CartItem({required this.perfume, required this.ml, this.qty = 1});

  final Perfume perfume;
  final int ml;
  int qty;

  String get key => '${perfume.id}_$ml';
  int get unitPrice => perfume.priceFor(ml);
  int get lineTotal => unitPrice * qty;
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};
  bool _giftWrap = false;
  bool _freeSample = false;

  List<CartItem> get items => _items.values.toList();
  bool get isEmpty => _items.isEmpty;
  bool get giftWrap => _giftWrap;
  bool get freeSample => _freeSample;

  int get itemCount => _items.values.fold(0, (s, i) => s + i.qty);
  int get subtotal => _items.values.fold(0, (s, i) => s + i.lineTotal);
  int get shipping =>
      isEmpty || subtotal >= AppConstants.freeShippingFrom
          ? 0
          : AppConstants.shippingCost;
  int get giftCost => _giftWrap && !isEmpty ? AppConstants.giftWrapCost : 0;
  int get total => isEmpty ? 0 : subtotal + shipping + giftCost;

  void add(Perfume perfume, int ml, {int qty = 1}) {
    final key = '${perfume.id}_$ml';
    final existing = _items[key];
    if (existing != null) {
      existing.qty = (existing.qty + qty).clamp(1, AppConstants.maxQuantity);
    } else {
      _items[key] = CartItem(
        perfume: perfume,
        ml: ml,
        qty: qty.clamp(1, AppConstants.maxQuantity),
      );
    }
    notifyListeners();
  }

  void setQty(String key, int qty) {
    final item = _items[key];
    if (item == null) return;
    item.qty = qty.clamp(1, AppConstants.maxQuantity);
    notifyListeners();
  }

  void remove(String key) {
    _items.remove(key);
    notifyListeners();
  }

  void setGiftWrap(bool value) {
    _giftWrap = value;
    notifyListeners();
  }

  void setFreeSample(bool value) {
    _freeSample = value;
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _giftWrap = false;
    _freeSample = false;
    notifyListeners();
  }
}
