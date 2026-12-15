
import 'package:flutter/material.dart';

class DeliveryProgress extends StatelessWidget {
  final double subtotal;
  final double remaining;
  final double freeDeliveryLimit;

  const DeliveryProgress({
    super.key,
    required this.subtotal,
    required this.remaining,
    required this.freeDeliveryLimit,
  });

  @override
  Widget build(BuildContext context) {
    final isEligible = subtotal >= freeDeliveryLimit;

    final progress =
    (subtotal / freeDeliveryLimit).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isEligible
                ? 'You have unlocked free delivery!'
                : 'Add ₹${remaining.toStringAsFixed(2)} more for free delivery',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.grey.shade300,
            color: Colors.green,
          ),
        ],
      ),
    );
  }
}
