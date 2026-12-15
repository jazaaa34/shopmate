
import 'package:dio/dio.dart';

import 'razorpay_service.dart';

class RazorpayCheckoutService {
  final RazorpayService _service = RazorpayService();

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://shopmate-payment-api.jazaaa34.workers.dev',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  void initialize({
    required void Function(Map<String, dynamic>) onSuccess,
    required void Function(String) onError,
    required void Function(String) onExternalWallet,
  }) {
    _service.initialize(
      onSuccess: (response) {
        onSuccess({
          'razorpay_payment_id': response.paymentId,
          'razorpay_order_id': response.orderId,
          'razorpay_signature': response.signature,
        });
      },
      onError: (response) {
        onError(response.message ?? 'Payment failed');
      },
      onExternalWallet: (response) {
        onExternalWallet(response.walletName ?? 'External wallet');
      },
    );
  }

  Future<Map<String, dynamic>> createOrder(int amountInPaise) {
    return _service.createOrder(amountInPaise);
  }

  void openCheckout({
    required String keyId,
    required String orderId,
    required int amountInPaise,
    required String email,
    required String contact,
  }) {
    _service.openCheckout(
      keyId: keyId,
      orderId: orderId,
      amountInPaise: amountInPaise,
      email: email,
      contact: contact,
    );
  }

  Future<Map<String, dynamic>> verifyPayment(
      Map<String, dynamic> payment,
      ) async {
    final response = await _dio.post(
      '/verify-payment',
      data: payment,
    );

    return Map<String, dynamic>.from(response.data);
  }

  void dispose() {
    _service.dispose();
  }
}
