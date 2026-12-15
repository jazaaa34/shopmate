
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../cart/domain/entities/cart_item.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_state.dart';
import '../../../cart/presentation/bloc/cart_event.dart';

import '../../../vouchers/presentation/bloc/voucher_bloc.dart';
import '../../../vouchers/presentation/bloc/voucher_state.dart';

import '../../../profile/domain/entities/address.dart';
import '../../../profile/presentation/bloc/profile_bloc.dart';
import '../../../profile/presentation/bloc/profile_event.dart';
import '../../../profile/presentation/bloc/profile_state.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';

import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';

import '../widgets/checkout_section_title.dart';
import '../widgets/checkout_order_item.dart';
import '../widgets/payment_method_section.dart';
import '../widgets/checkout_price_details.dart';
import '../widgets/place_order_button.dart';
import '../widgets/delivery_address_section.dart';
import '../../../orders/presentation/pages/order_success_page.dart';
import 'package:shopmate/core/utils/currency_helper.dart';
import 'package:shopmate/core/services/razorpay_checkout_service.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _addressController =
  TextEditingController();
  final RazorpayCheckoutService _razorpayService =
  RazorpayCheckoutService();
  OrderEntity? _pendingOrder;

  static const String _manualAddressId = '__manual__';

  String? _selectedAddressId;

  String _paymentMethod = 'Cash on Delivery';

  static const double freeDeliveryLimit = 100;
  static const double deliveryCharge = 99;

  @override
  void initState() {
    super.initState();

    context.read<ProfileBloc>().add(LoadAddressesEvent());

    _razorpayService.initialize(
      onSuccess: _handlePaymentSuccess,
      onError: _handlePaymentError,
      onExternalWallet: _handleExternalWallet,
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    _razorpayService.dispose();
    super.dispose();
  }


  Future<void> _handlePaymentSuccess(
      Map<String, dynamic> payment,
      ) async {
    try {

      final result = await _razorpayService.verifyPayment(payment);

      if (!mounted) return;

      if (result['verified'] == true && result['paid'] == true) {
        if (_pendingOrder == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Order details are missing'),
            ),
          );
          return;
        }

    final paidOrder = OrderEntity(
          orderId: _pendingOrder!.orderId,
          userId: _pendingOrder!.userId,
          items: _pendingOrder!.items,
          subtotal: _pendingOrder!.subtotal,
          discount: _pendingOrder!.discount,
          deliveryCharge: _pendingOrder!.deliveryCharge,
          totalAmount: _pendingOrder!.totalAmount,
          address: _pendingOrder!.address,
          paymentMethod: _pendingOrder!.paymentMethod,
          paymentStatus: 'Paid',
          orderStatus: _pendingOrder!.orderStatus,
          createdAt: _pendingOrder!.createdAt,
        );

        context.read<OrderBloc>().add(
          PlaceOrderEvent(paidOrder),
        );

        _pendingOrder = null;
      } else {
        _pendingOrder = null;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Payment is not captured. Order not placed.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      _pendingOrder = null;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Payment verification failed: $e'),
        ),
      );
    }
  }


  Future<void> _startRazorpayPayment({
    required OrderEntity order,
    required double total,
    required User user,
  }) async {
    try {
      final amountInPaise = (total * 100).round();

      debugPrint('RAZORPAY PAYMENT STARTED');
      debugPrint('AMOUNT IN PAISE: $amountInPaise');


      final razorpayOrder =
      await _razorpayService.createOrder(amountInPaise);

      debugPrint('RAZORPAY ORDER: $razorpayOrder');

      if (!mounted) return;


      _pendingOrder = order;


      _razorpayService.openCheckout(
        keyId: razorpayOrder['keyId'],
        orderId: razorpayOrder['orderId'],
        amountInPaise: amountInPaise,
        email: user.email ?? '',
        contact: user.phoneNumber ?? '',
      );
    } catch (e) {
      _pendingOrder = null;

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not start payment: $e'),
        ),
      );
    }
  }


  void _handlePaymentError(String message) {
    _pendingOrder = null;

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  void _handleExternalWallet(String walletName) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('External wallet selected: $walletName'),
      ),
    );
  }



  void _handleAddressesLoaded(
      BuildContext context,
      ProfileState state,
      ) {
    if (state is AddressesLoaded && _selectedAddressId == null) {
      final addresses = state.addresses;

      if (addresses.isNotEmpty) {
        final defaultAddress = addresses.where(
              (address) => address.isDefault,
        );

        setState(() {
          _selectedAddressId = defaultAddress.isNotEmpty
              ? defaultAddress.first.id
              : addresses.first.id;
        });
      } else {
        setState(() {
          _selectedAddressId = _manualAddressId;
        });
      }
    }
  }


  String _formatAddress(Address address) {
    return '${address.fullName}\n'
        '${address.phone}\n'
        '${address.houseNumber}, ${address.street}\n'
        '${address.city}, ${address.state} - '
        '${address.postalCode}\n'
        '${address.country}';
  }


  String _getDeliveryAddress(ProfileState profileState) {
    if (profileState is AddressesLoaded &&
        profileState.addresses.isNotEmpty) {
      final addresses = profileState.addresses;

      if (_selectedAddressId != _manualAddressId) {
        for (final address in addresses) {
          if (address.id == _selectedAddressId) {
            return _formatAddress(address);
          }
        }

        final defaultAddress = addresses.where(
              (address) => address.isDefault,
        );

        if (defaultAddress.isNotEmpty) {
          return _formatAddress(defaultAddress.first);
        }

        return _formatAddress(addresses.first);
      }
    }

    return _addressController.text.trim();
  }


  void _placeOrder({
    required List<CartItem> cartItems,
    required double subtotal,
    required double discount,
    required double delivery,
    required double total,
    required ProfileState profileState,
  }) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login first'),
        ),
      );
      return;
    }

    final deliveryAddress = _getDeliveryAddress(profileState);

    if (deliveryAddress.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your delivery address'),
        ),
      );
      return;
    }

    final orderId =
    DateTime.now().microsecondsSinceEpoch.toString();

    final orderItems = cartItems.map((item) {
      return OrderItem(
        productId: item.product.id,
        title: item.product.title,
        thumbnail: item.product.thumbnail,
        price: CurrencyHelper.convertToInr(item.product.price),
        quantity: item.quantity,
      );
    }).toList();

    final order = OrderEntity(
      orderId: orderId,
      userId: user.uid,
      items: orderItems,
      subtotal: subtotal,
      discount: discount,
      deliveryCharge: delivery,
      totalAmount: total,
      address: deliveryAddress,
      paymentMethod: _paymentMethod,
      paymentStatus: 'Pending',
      orderStatus: 'Placed',
      createdAt: DateTime.now(),
    );

    if (_paymentMethod == 'Cash on Delivery') {

      context.read<OrderBloc>().add(
        PlaceOrderEvent(order),
      );
    } else {

      _startRazorpayPayment(
        order: order,
        total: total,
        user: user,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: _handleAddressesLoaded,
      child: BlocListener<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderPlacedSuccess) {
            context.read<CartBloc>().add(EmptyCartEvent());

            context.read<ProfileBloc>().add(LoadProfileEvent());

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => OrderSuccessPage(
                  orderId: state.orderId,
                ),
              ),
                  (route) => route.isFirst,
            );
          }
          else if (state is OrderFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
              ),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              'Checkout',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),

          body: BlocBuilder<CartBloc, CartState>(
            builder: (context, cartState) {
              final cartItems = cartState.cartItems;
              final subtotal = CurrencyHelper.convertToInr(
                context.read<CartBloc>().subtotal,
              );

              return BlocBuilder<VoucherBloc, VoucherState>(
                builder: (context, voucherState) {
                  final voucher = voucherState.appliedVoucher;

                  double discount = 0;

                  double delivery = subtotal >= freeDeliveryLimit
                      ? 0
                      : deliveryCharge;

                  if (voucher != null) {
                    if (voucher.discountType == 'percentage') {
                      discount =
                          subtotal * voucher.discountValue / 100;
                    } else if (voucher.discountType == 'fixed') {
                      discount = voucher.discountValue;
                    } else if (voucher.discountType == 'free_delivery') {
                      delivery = 0;
                    }
                  }

                  if (discount > subtotal) {
                    discount = subtotal;
                  }

                  final total = subtotal - discount + delivery;

                  return BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, profileState) {

                      if (profileState is AddressesLoaded) {
                      }
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [



                            const CheckoutSectionTitle(
                              title: 'Delivery Address',
                              icon: Icons.location_on_outlined,
                            ),

                            const SizedBox(height: 12),

                            DeliveryAddressSection(
                              profileState: profileState,
                              selectedAddressId: _selectedAddressId,
                              manualAddressId: _manualAddressId,
                              addressController: _addressController,
                              onAddressChanged: (value) {
                                setState(() {
                                  _selectedAddressId = value;
                                });
                              },
                              formatAddress: _formatAddress,
                            ),

                            const SizedBox(height: 25),



                            const CheckoutSectionTitle(
                              title: 'Order Summary',
                              icon: Icons.shopping_bag_outlined,
                            ),

                            const SizedBox(height: 12),

                            if (cartItems.isEmpty)
                              const Text('Your cart is empty.')
                            else
                              ...cartItems.map(
                                    (item) => CheckoutOrderItem(
                                  item: item,
                                ),
                              ),

                            const SizedBox(height: 25),



                            const CheckoutSectionTitle(
                              title: 'Payment Method',
                              icon: Icons.payment_outlined,
                            ),

                            const SizedBox(height: 12),

                            PaymentMethodSection(
                              selectedMethod: _paymentMethod,
                              onChanged: (value) {
                                setState(() {
                                  _paymentMethod = value;
                                });
                              },
                            ),

                            const SizedBox(height: 25),



                            const CheckoutSectionTitle(
                              title: 'Price Details',
                              icon: Icons.receipt_long_outlined,
                            ),

                            const SizedBox(height: 12),

                            CheckoutPriceDetails(
                              subtotal: subtotal,
                              delivery: delivery,
                              discount: discount,
                              total: total,
                            ),

                            const SizedBox(height: 25),



                            PlaceOrderButton(
                              isCartEmpty: cartItems.isEmpty,
                              onPressed: () {
                                _placeOrder(
                                  cartItems: cartItems,
                                  subtotal: subtotal,
                                  discount: discount,
                                  delivery: delivery,
                                  total: total,
                                  profileState: profileState,
                                );
                              },
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
