
import 'package:flutter/material.dart';

class PlaceOrderButton extends StatelessWidget {
  final bool isCartEmpty;
  final VoidCallback onPressed;

  const PlaceOrderButton({
    super.key,
    required this.isCartEmpty,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: isCartEmpty ? null : onPressed,
        child: const Text(
          'Place Order',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
