import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/theme_data.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/providers/theme_provider.dart';
import 'package:mobilna_parfimerija/providers/wishlist_provider.dart';
import 'package:mobilna_parfimerija/screens/product_details_screen.dart';
import 'package:mobilna_parfimerija/screens/root_screen.dart';
import 'package:mobilna_parfimerija/screens/wishlist_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobilna_parfimerija/screens/admin_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(ScentHouseApp(prefs: prefs));
}

class ScentHouseApp extends StatelessWidget {
  const ScentHouseApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider(prefs)),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider(prefs)),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) => MaterialApp(
          title: 'Scent House',
          debugShowCheckedModeBanner: false,
          theme: Styles.themeData(isDark: themeProvider.isDark),
          home: const RootScreen(),
          routes: {
            ProductDetailsScreen.routeName: (_) => const ProductDetailsScreen(),
            WishlistScreen.routeName: (_) => const WishlistScreen(),
            '/admin': (_) => const AdminScreen(),
          },
        ),
      ),
    );
  }
}
