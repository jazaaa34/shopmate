
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';

import 'package:shopmate/features/vouchers/presentation/bloc/voucher_bloc.dart';
import 'package:shopmate/features/vouchers/presentation/bloc/voucher_state.dart';

import '../widgets/delivery_progress.dart';
import '../widgets/empty_cart.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/saved_item_card.dart';
import '../widgets/voucher_section.dart';
import '../widgets/cart_checkout_section.dart';
import 'package:shopmate/core/utils/currency_helper.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController _voucherController =
  TextEditingController();

  static const double freeDeliveryLimit = 100;
  static const double deliveryCharge = 99;

  @override
  void dispose() {
    _voucherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartBloc, CartState>(
      listenWhen: (previous, current) =>
      previous.recentlyRemovedItem !=
          current.recentlyRemovedItem &&
          current.recentlyRemovedItem != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Product removed from cart'),
            action: SnackBarAction(
              label: 'UNDO',
              onPressed: () {
                context.read<CartBloc>().add(UndoRemoveEvent());
              },
            ),
            duration: const Duration(seconds: 4),
          ),
        );
      },
      builder: (context, state) {
        final cubit = context.read<CartBloc>();

        final subtotal = CurrencyHelper.convertToInr(cubit.subtotal);
        final totalItems = cubit.totalItems;

        final delivery = subtotal == 0
            ? 0.0
            : subtotal >= freeDeliveryLimit
            ? 0.0
            : deliveryCharge;

        final remainingForFreeDelivery =
            freeDeliveryLimit - subtotal;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'My Cart',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),

          body: Column(
            children: [
              if (state.isLoading)
                const LinearProgressIndicator(),

              if (state.error != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  color: Colors.red.shade50,
                  child: Text(
                    state.error!,
                    style: const TextStyle(
                      color: Colors.red,
                    ),
                  ),
                ),

              Expanded(
                child: state.isLoading &&
                    state.cartItems.isEmpty &&
                    state.savedItems.isEmpty
                    ? const Center(
                  child: CircularProgressIndicator(),
                )
                    : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (state.cartItems.isNotEmpty) ...[
                      DeliveryProgress(
                        subtotal: subtotal,
                        remaining: remainingForFreeDelivery,
                        freeDeliveryLimit: freeDeliveryLimit,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        'Cart Items ($totalItems)',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      ...state.cartItems.map(
                            (item) => CartItemCard(item: item),
                      ),
                    ] else ...[
                      const EmptyCart(),
                    ],

                    if (state.savedItems.isNotEmpty) ...[
                      const SizedBox(height: 24),

                      const Text(
                        'Saved for Later',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      ...state.savedItems.map(
                            (item) => SavedItemCard(item: item),
                      ),
                    ],

                    if (state.cartItems.isNotEmpty)
                      VoucherSection(
                        controller: _voucherController,
                        subtotal: subtotal,
                      ),
                  ],
                ),
              ),

              if (state.cartItems.isNotEmpty)
                BlocBuilder<VoucherBloc, VoucherState>(
                  builder: (context, voucherState) {
                    final voucher = voucherState.appliedVoucher;

                    double discount = 0;
                    double finalDelivery = delivery;

                    if (voucher != null) {
                      if (voucher.discountType == 'percentage') {
                        discount =
                            subtotal * voucher.discountValue / 100;
                      } else if (voucher.discountType == 'fixed') {
                        discount = voucher.discountValue;
                      } else if (voucher.discountType == 'free_delivery') {
                        finalDelivery = 0;
                      }
                    }

                    if (discount > subtotal) {
                      discount = subtotal;
                    }

                    final finalTotal =
                        subtotal - discount + finalDelivery;

                    return CartCheckoutSection(
                      subtotal: subtotal,
                      delivery: finalDelivery,
                      total: finalTotal,
                      discount: discount,
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
