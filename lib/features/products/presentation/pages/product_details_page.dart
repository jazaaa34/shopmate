
import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import '../widgets/product_image.dart';
import '../widgets/product_price.dart';
import '../widgets/product_image_indicators.dart';
import '../widgets/product_information.dart';
import '../widgets/product_review.dart';
import '../widgets/add_to_cart_button.dart';
import '../widgets/product_description.dart';
import '../widgets/product_favorite_button.dart';


class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsPage> createState() =>
      _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;


    final images = product.images.isNotEmpty
        ? product.images
        : [product.thumbnail];

    return Scaffold(

        appBar: AppBar(
          title: const Text('Product Details'),
          actions: [
          ProductFavoriteButton(
          product: product,
          iconSize: 28,
        ),
        ]

        ),
        body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [


                    SizedBox(
                      height: 250,
                      child: PageView.builder(
                        itemCount: images.length,
                        onPageChanged: (index) {
                          setState(() {
                            currentImageIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return ProductImage(
                            imageUrl: images[index],
                            width: double.infinity,
                            height: 250,
                            fit: BoxFit.contain,

                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 10),


                    ProductImageIndicators(
                      itemCount: images.length,
                      currentIndex: currentImageIndex,
                    ),

                    const SizedBox(height: 20),


                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    ProductPrice(
                      price: product.price,
                      fontSize: 22,
                      color: Colors.green,
                    ),

                    const SizedBox(height: 15),

                    ProductDescription(
                      description: product.description,
                    ),
                    const SizedBox(height: 20),

                    ProductInformation(
                      rating: product.rating,
                      category: product.category,
                      brand: product.brand,
                      stock: product.stock,
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Customer Reviews',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    if (product.reviews.isEmpty)
                      const Text('No reviews available.')
                    else
                      ...product.reviews.map(
                            (review) => ProductReviewCard(review: review),
                      ),

                    const SizedBox(height: 20),

                    AddToCartButton(product: product),
                  ],
                )
            )
        )
    );
  }
}
