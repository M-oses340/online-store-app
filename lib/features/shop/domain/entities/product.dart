import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String category;
  final List<String> images;
  final double averageRating;
  final int totalReviews;
  final DateTime? createdAt; // <--- Make sure this exists!

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.category,
    required this.images,
    required this.averageRating,
    required this.totalReviews,
    this.createdAt, // <--- And this!
  });

  @override
  List<Object?> get props => [id, name, price, category, createdAt];
}