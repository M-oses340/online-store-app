part of 'shop_bloc.dart';

abstract class ShopState {}

class ShopInitial extends ShopState {}

class ShopLoading extends ShopState {}

class ShopLoaded extends ShopState {
  final List<Product> allProducts;
  final List<Product> filteredProducts;
  final String searchQuery;
  final String selectedCategory;

  ShopLoaded({
    required this.allProducts,
    required this.filteredProducts,
    this.searchQuery = "",
    this.selectedCategory = "All",
  });

  ShopLoaded copyWith({
    List<Product>? allProducts,
    List<Product>? filteredProducts,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return ShopLoaded(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class ShopError extends ShopState {
  final String message;
  ShopError(this.message);
}