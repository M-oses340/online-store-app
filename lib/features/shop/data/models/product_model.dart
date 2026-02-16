import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.stock,
    required super.category,
    required super.images,
    required super.averageRating,
    required super.totalReviews,
    super.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      // Safely convert int or double to double
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int,
      category: json['category'] as String,
      // Pass the full list of images from the JSON
      images: List<String>.from(json['images'] ?? []),
      // Add the missing required parameters from your log
      averageRating: (json['averageRating'] as num? ?? 0).toDouble(),
      totalReviews: json['totalReviews'] as int? ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'category': category,
      'images': images,
    };
  }
}