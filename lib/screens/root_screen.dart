import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/providers/cart_provider.dart';
import 'package:mobilna_parfimerija/screens/cart/cart_screen.dart';
import 'package:mobilna_parfimerija/screens/home_screen.dart';
import 'package:mobilna_parfimerija/screens/profile_screen.dart';
import 'package:mobilna_parfimerija/screens/search_screen.dart';
import 'package:mobilna_parfimerija/services/navigation_bus.dart';
import 'package:provider/provider.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late final List<Widget> screens;
  late final PageController controller;
  int currentScreen = 0;

  @override
  void initState() {
    super.initState();
    screens = const [
      HomeScreen(),
      SearchScreen(),
      CartScreen(),
      ProfileScreen(),
    ];
    controller = PageController(initialPage: currentScreen);
    rootTabNotifier.addListener(_onTabRequested);
  }

  void _onTabRequested() => _goTo(rootTabNotifier.value);

  void _goTo(int index) {
    if (index == currentScreen) return;
    setState(() => currentScreen = index);
    controller.jumpToPage(index);
  }

  @override
  void dispose() {
    rootTabNotifier.removeListener(_onTabRequested);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<CartProvider>().itemCount;

    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentScreen,
        onDestinationSelected: (index) {
          rootTabNotifier.value = index;
          _goTo(index);
        },
        destinations: [
          const NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: 'Početna',
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.search),
            icon: Icon(Icons.search_outlined),
            label: 'Pretraga',
          ),
          NavigationDestination(
            selectedIcon: const Icon(Icons.shopping_bag),
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            label: 'Korpa',
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.person),
            icon: Icon(Icons.person_outlined),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
