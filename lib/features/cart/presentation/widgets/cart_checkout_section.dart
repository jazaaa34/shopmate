
import 'package:flutter/material.dart';

import 'package:shopmate/features/orders/presentation/pages/checkout_page.dart';

class CartCheckoutSection extends StatelessWidget {
  final double subtotal;
  final double delivery;
  final double total;
  final double discount;

  const CartCheckoutSection({
    super.key,
    required this.subtotal,
    required this.delivery,
    required this.total,
    required this.discount,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        children: [
          _priceRow('Subtotal', subtotal),
          const SizedBox(height: 8),
          _priceRow('Delivery', delivery),

          if (discount > 0) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Voucher Discount',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '-₹${discount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],

          const Divider(height: 20),

          _priceRow('Total', total, isTotal: true),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CheckoutPage(),
                  ),
                );
              },
              child: const Text(
                'Proceed to Checkout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
      String label,
      double amount, {
        bool isTotal = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 17 : 14,
            fontWeight:
            isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
    Text(
    '₹${amount.toStringAsFixed(2)}',
    style: TextStyle(
    fontSize: isTotal ? 18 : 14,
    fontWeight: FontWeight.bold,
    ),
        ),
      ],
    );
  }
}
