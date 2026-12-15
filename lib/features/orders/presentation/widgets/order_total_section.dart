
import 'package:flutter/material.dart';
import 'package:shopmate/core/utils/currency_helper.dart';

class OrderTotalSection extends StatelessWidget {
  final double totalAmount;

  const OrderTotalSection({
    super.key,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Total Amount',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        Text(
          CurrencyHelper.formatPrice(totalAmount),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.indigo,
          ),
        ),
      ],
    );
  }
}
