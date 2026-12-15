
import 'package:flutter/material.dart';
import '../../../../core/utils/currency_helper.dart';

class ProductPrice extends StatelessWidget {
  final double price;
  final double? fontSize;
  final Color? color;

  const ProductPrice({
    super.key,
    required this.price,
    this.fontSize = 16,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      CurrencyHelper.formatPrice(price),
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: color ?? Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
