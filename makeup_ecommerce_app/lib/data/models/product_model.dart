//import 'package:flutter/foundation.dart';

class ProductModel {
  final String title;
  final String description;
  final num price;
  final String images;
  final String category;
  ProductModel({
    required this.title,
    required this.description,
    required this.price,
    required this.images,
    required this.category,
  });
  factory ProductModel.fromJson(Map<String, dynamic> jcon) {
    return ProductModel(
      title: jcon["title"] ?? "",
      description: jcon["description"] ?? "",
      price: (jcon["price"]) ?? 0.0,
      images: (jcon["thumbnail"]) ?? "",
      category: jcon["category"] ?? "",
    );
  }
}
