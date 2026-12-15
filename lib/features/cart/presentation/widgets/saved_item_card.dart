
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../../../../core/utils/currency_helper.dart';

class SavedItemCard extends StatelessWidget {
  final CartItem item;

  const SavedItemCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final product = item.product;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.network(
              product.thumbnail,
              width: 65,
              height: 70,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) {
                return const SizedBox(
                  width: 65,
                  height: 70,
                  child: Icon(Icons.image_not_supported),
                );
              },
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    CurrencyHelper.formatPrice(product.price),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Quantity: ${item.quantity}'),
                  TextButton(
                    onPressed: () {
                      context.read<CartBloc>().add(
                        MoveSavedProductToCartEvent(product.id),
                      );
                    },
                    child: const Text('Move to Cart'),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Delete saved item',
              onPressed: () {
                context.read<CartBloc>().add(
                  DeleteSavedProductEvent(product.id),
                );
              },
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
