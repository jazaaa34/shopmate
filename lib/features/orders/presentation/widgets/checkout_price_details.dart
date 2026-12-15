
import 'package:flutter/material.dart';

class CheckoutPriceDetails extends StatelessWidget {
  final double subtotal;
  final double delivery;
  final double discount;
  final double total;

  const CheckoutPriceDetails({
    super.key,
    required this.subtotal,
    required this.delivery,
    required this.discount,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _priceRow('Subtotal', subtotal),

        const SizedBox(height: 8),

        _priceRow('Delivery Charge', delivery),

        if (discount > 0) ...[
          const SizedBox(height: 8),
          _priceRow(
            'Voucher Discount',
            -discount,
            color: Colors.green,
          ),
        ],

        const Divider(height: 25),

        _priceRow(
          'Total Payable',
          total,
          isTotal: true,
        ),
      ],
    );
  }

  Widget _priceRow(
      String label,
      double amount, {
        bool isTotal = false,
        Color? color,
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
          '${amount < 0 ? '-' : ''}₹${amount.abs().toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 19 : 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
