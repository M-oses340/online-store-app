import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/entities/product.dart';
import '../domain/repositories/i_shop_repository.dart';

part 'shop_event.dart';
part 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  final IShopRepository repository;

  ShopBloc(this.repository) : super(ShopInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<SearchProducts>(_onSearchProducts);
    on<FilterByCategory>(_onFilterByCategory);
  }

  Future<void> _onLoadProducts(LoadProducts event, Emitter<ShopState> emit) async {
    emit(ShopLoading());
    try {
      final products = await repository.getProducts();
      emit(ShopLoaded(
        allProducts: products,
        filteredProducts: products,
        selectedCategory: "All",
        searchQuery: "",
      ));
    } catch (e) {
      emit(ShopError("Failed to fetch products: $e"));
    }
  }

  void _onSearchProducts(SearchProducts event, Emitter<ShopState> emit) {
    if (state is ShopLoaded) {
      final currentState = state as ShopLoaded;
      final filtered = _performFiltering(
        currentState.allProducts,
        event.query,
        currentState.selectedCategory,
      );

      emit(currentState.copyWith(
        filteredProducts: filtered,
        searchQuery: event.query,
      ));
    }
  }

  void _onFilterByCategory(FilterByCategory event, Emitter<ShopState> emit) {
    if (state is ShopLoaded) {
      final currentState = state as ShopLoaded;
      final filtered = _performFiltering(
        currentState.allProducts,
        currentState.searchQuery,
        event.category,
      );

      emit(currentState.copyWith(
        filteredProducts: filtered,
        selectedCategory: event.category,
      ));
    }
  }

  /// Combined Logic: Handles search AND category filtering simultaneously
  List<Product> _performFiltering(List<Product> products, String query, String category) {
    return products.where((p) {
      final matchesCategory = category == "All" || p.category == category;
      final matchesSearch = p.name.toLowerCase().contains(query.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }
}