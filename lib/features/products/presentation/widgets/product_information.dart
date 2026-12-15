import 'package:flutter/material.dart';

class ProductInformation extends StatelessWidget {
  final double rating;
  final String category;
  final String brand;
  final int stock;

  const ProductInformation({
    super.key,
    required this.rating,
    required this.category,
    required this.brand,
    required this.stock,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Rating: ⭐ $rating'),
        const SizedBox(height: 10),
        Text('Category: $category'),
        const SizedBox(height: 10),
        Text('Brand: $brand'),
        const SizedBox(height: 10),
        Text('Stock: $stock'),
      ],
    );
  }
}