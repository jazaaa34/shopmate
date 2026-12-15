
import 'package:flutter/material.dart';

import '../../domain/entities/product.dart';
import '../pages/product_details_page.dart';

import 'product_image.dart';
import 'product_price.dart';
import 'product_rating.dart';
import 'product_favorite_button.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        leading: ProductImage(
          imageUrl: product.thumbnail,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),

        title: Text(
          product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ProductPrice(
              price: product.price,
              fontSize: 14,
            ),
            ProductRating(
              rating: product.rating,
              iconSize: 14,
              fontSize: 12,
            ),
          ],
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ProductFavoriteButton(
              product: product,
              iconSize: 24,
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
          ],
        ),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailsPage(
                product: product,
              ),
            ),
          );
        },
      ),
    );
  }
}
