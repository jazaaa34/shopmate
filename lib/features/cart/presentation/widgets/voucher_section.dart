
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shopmate/features/vouchers/presentation/bloc/voucher_bloc.dart';
import 'package:shopmate/features/vouchers/presentation/bloc/voucher_event.dart';
import 'package:shopmate/features/vouchers/presentation/bloc/voucher_state.dart';

class VoucherSection extends StatelessWidget {
  final TextEditingController controller;
  final double subtotal;

  const VoucherSection({
    super.key,
    required this.controller,
    required this.subtotal,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VoucherBloc, VoucherState>(
      builder: (context, voucherState) {
        final voucher = voucherState.appliedVoucher;

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.local_offer_outlined),
                    SizedBox(width: 8),
                    Text(
                      'Apply Voucher',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (voucher == null) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          textCapitalization:
                          TextCapitalization.characters,
                          decoration: const InputDecoration(
                            hintText: 'Enter voucher code',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: voucherState.isLoading
                            ? null
                            : () {
                          context.read<VoucherBloc>().add(
                            ApplyVoucherEvent(
                              code: controller.text,
                              cartSubtotal: subtotal,
                            ),
                          );
                        },
                        child: voucherState.isLoading
                            ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                            : const Text('Apply'),
                      ),
                    ],
                  ),
                ] else ...[
                  Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              voucher.code,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(voucher.description),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.read<VoucherBloc>().add(
                            RemoveVoucherEvent(),
                          );
                          controller.clear();
                        },
                        child: const Text('Remove'),
                      ),
                    ],
                  ),
                ],

                if (voucherState.error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    voucherState.error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],

                if (voucherState.successMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    voucherState.successMessage!,
                    style: const TextStyle(color: Colors.green),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
