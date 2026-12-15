
import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.rating,
    required super.category,
    required super.thumbnail,
    required super.brand,
    required super.stock,
    super.images,
    super.reviews,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num? ?? 0).toDouble(),
      rating: (json['rating'] as num? ?? 0).toDouble(),
      category: json['category'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      brand: json['brand'] ?? 'Unknown',
      stock: json['stock'] ?? 0,


      images: (json['images'] as List<dynamic>? ?? [])
          .map((image) => image.toString())
          .toList(),


      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((review) => ProductReview(
        rating: (review['rating'] as num? ?? 0).toDouble(),
        comment: review['comment'] ?? '',
        date: DateTime.tryParse(review['date'] ?? '') ??
            DateTime(2000),
        reviewerName: review['reviewerName'] ?? 'Anonymous',
        reviewerEmail: review['reviewerEmail'] ?? '',
      ))
          .toList(),
    );
  }
}
