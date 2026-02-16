import 'package:flutter/material.dart';
import '../../../shop/presentation/screens/shop_screen.dart';
import '../widgets/glass_nav_bar.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _currentIndex = 0;

  // List of screens for the tabs
  final List<Widget> _screens = [
    const ShopScreen(),
    const Center(child: Text("Cart Feed", style: TextStyle(color: Colors.white))),
    const Center(child: Text("Profile Feed", style: TextStyle(color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // extendBody ensures the ShopScreen content flows behind the navigation bar
      // making the glass blur effect visible.
      extendBody: true,
      body: Stack(
        children: [
          // 1. CONTENT LAYER
          // IndexedStack preserves the scroll position of your products
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),

          // 2. NAVIGATION LAYER
          // We use Align to float the bar over the content manually
          Align(
            alignment: Alignment.bottomCenter,
            child: GlassNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}