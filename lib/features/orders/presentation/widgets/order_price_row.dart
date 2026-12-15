
import 'package:flutter/material.dart';
import 'package:shopmate/core/utils/currency_helper.dart';

class OrderPriceRow extends StatelessWidget {
  final String title;
  final double amount;

  const OrderPriceRow({
    super.key,
    required this.title,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            '${amount < 0 ? '-' : ''}${CurrencyHelper.formatPrice(amount.abs())}',
          ),
        ],
      ),
    );
  }
}
