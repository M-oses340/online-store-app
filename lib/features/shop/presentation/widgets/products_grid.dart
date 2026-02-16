import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/shop_bloc.dart';
import '../../domain/entities/product.dart';


class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopBloc, ShopState>(
      builder: (context, state) {
        if (state is ShopLoading) {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: CircularProgressIndicator(color: Color(0xFF00D9FF))),
          );
        }

        if (state is ShopError) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: _buildErrorView(context, state.message),
          );
        }

        if (state is ShopLoaded) {
          // FIX: Access 'filteredProducts' instead of 'products'
          if (state.filteredProducts.isEmpty) {
            return const SliverFillRemaining(
              hasScrollBody: false,
              child: _NoProductsFound(),
            );
          }

          return SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 260,
            ),
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final product = state.filteredProducts[index];
                return _ProductCard(product: product);
              },
              childCount: state.filteredProducts.length,
            ),
          );
        }

        return const SliverToBoxAdapter(child: SizedBox.shrink());
      },
    );
  }

  Widget _buildErrorView(BuildContext context, String message) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline_rounded, size: 48, color: Color(0xFFFF6B6B)),
        const SizedBox(height: 16),
        Text(message, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        TextButton(
          onPressed: () => context.read<ShopBloc>().add(LoadProducts()),
          child: const Text("Try Again", style: TextStyle(color: Color(0xFF1DB954))),
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  // FIX: Use the specific Product entity instead of dynamic
  final Product product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/product-details', arguments: product.id),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  child: Image.network(
                    product.images.isNotEmpty ? product.images[0] : 'https://via.placeholder.com/150',
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    // Error handling for broken network images
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 140,
                      color: Colors.grey[900],
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: _WishlistButton(productId: product.id),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.category, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${product.price.toStringAsFixed(2)}",
                        style: const TextStyle(color: Color(0xFF1DB954), fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      _AddToCartButton(product: product),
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

// Dummy implementations to prevent build errors; replace with your actual logic/blocs
class _WishlistButton extends StatelessWidget {
  final String productId;
  const _WishlistButton({required this.productId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.heart_broken_outlined, color: Colors.white, size: 18),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  final Product product;
  const _AddToCartButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: const BoxDecoration(
        color: Color(0xFF1DB954),
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.add, color: Colors.black, size: 20),
    );
  }
}

class _NoProductsFound extends StatelessWidget {
  const _NoProductsFound();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("No products found.", style: TextStyle(color: Colors.grey)),
    );
  }
}