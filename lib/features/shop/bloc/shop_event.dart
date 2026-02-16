part of 'shop_bloc.dart';

abstract class ShopEvent {}

class LoadProducts extends ShopEvent {}

class SearchProducts extends ShopEvent {
  final String query;
  SearchProducts(this.query);
}

class FilterByCategory extends ShopEvent {
  final String category;
  FilterByCategory(this.category);
}