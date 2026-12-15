
import 'package:flutter/material.dart';
import '../../domain/entities/order_item.dart';
import 'package:shopmate/core/utils/currency_helper.dart';

class OrderProductItem extends StatelessWidget {
  final OrderItem item;

  const OrderProductItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              item.thumbnail,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 70,
                  height: 70,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.image_not_supported),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text('Quantity: ${item.quantity}'),
                Text(
                  '${CurrencyHelper.formatPrice(item.price)} each',
                  style: const TextStyle(color: Colors.grey),
                ),
                Text(
                  'Total: ${CurrencyHelper.formatPrice(item.price * item.quantity)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
