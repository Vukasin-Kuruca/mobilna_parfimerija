import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishlistProvider extends ChangeNotifier {
  WishlistProvider(SharedPreferences prefs)
      : _prefs = prefs,
        _ids = (prefs.getStringList(_key) ?? <String>[]).toSet();

  static const String _key = 'wishlist';
  final SharedPreferences _prefs;
  final Set<String> _ids;

  Set<String> get ids => Set.unmodifiable(_ids);
  int get count => _ids.length;
  bool contains(String id) => _ids.contains(id);

  void toggle(String id) {
    if (!_ids.remove(id)) _ids.add(id);
    _prefs.setStringList(_key, _ids.toList());
    notifyListeners();
  }
}