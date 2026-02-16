import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../tabs/presentation/widgets/glass_nav_bar.dart';
import '../../bloc/shop_bloc.dart';
import '../widgets/category_selector.dart';
import '../widgets/products_grid.dart';
import '../widgets/search_bar.dart';


class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true, // Crucial: Content flows behind the glass bar
      body: Stack(
        children: [
          // 1. CONTENT LAYER
          _buildCurrentPage(),

          // 2. NAVIGATION LAYER
          GlassNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPage() {
    if (_currentIndex != 0) {
      return Center(
        child: Text(
          _currentIndex == 1 ? "Cart Screen" : "Profile Screen",
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
      );
    }

    return SafeArea(
      bottom: false, // Prevents safe area from pushing the grid above the nav bar
      child: RefreshIndicator(
        color: const Color(0xFF1DB954),
        onRefresh: () async => context.read<ShopBloc>().add(LoadProducts()),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Header Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Shop", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                            Text("Browse all products", style: TextStyle(color: Colors.grey, fontSize: 14)),
                          ],
                        ),
                        _buildFilterButton(),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const CustomSearchBar(),
                  ],
                ),
              ),
            ),

            // Category Selector
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: CategorySelector(
                  onCategorySelected: (cat) => context.read<ShopBloc>().add(FilterByCategory(cat)),
                ),
              ),
            ),

            // Product Grid
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 150), // Extra bottom padding for floating bar
              sliver: ProductsGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), shape: BoxShape.circle),
      child: const Icon(Icons.tune_rounded, color: Colors.white, size: 22),
    );
  }
}