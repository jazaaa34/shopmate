
import 'package:flutter/material.dart';
import '../../../cart/domain/entities/cart_item.dart';
import 'package:shopmate/core/utils/currency_helper.dart';

class CheckoutOrderItem extends StatelessWidget {
  final CartItem item;

  const CheckoutOrderItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final product = item.product;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Image.network(
              product.thumbnail,
              width: 65,
              height: 65,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) =>
              const Icon(Icons.image_not_supported),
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
                  Text('Quantity: ${item.quantity}'),
                ],
              ),
            ),
            Text(
              CurrencyHelper.formatPrice(
                product.price * item.quantity,
              ),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),

            ),
          ],
        ),
      ),
    );
  }
}
