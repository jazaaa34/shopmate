
import 'dart:js_interop';

import 'package:dio/dio.dart';

class RazorpayCheckoutService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://shopmate-payment-api.jazaaa34.workers.dev',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  void Function(Map<String, dynamic>)? _onSuccess;
  void Function(String)? _onError;

  void initialize({
    required void Function(Map<String, dynamic>) onSuccess,
    required void Function(String) onError,
    required void Function(String) onExternalWallet,
  }) {
    _onSuccess = onSuccess;
    _onError = onError;
  }

  Future<Map<String, dynamic>> createOrder(int amountInPaise) async {
    final response = await _dio.post(
      '/create-order',
      data: {'amount': amountInPaise},
    );

    return Map<String, dynamic>.from(response.data);
  }

  void openCheckout({
    required String keyId,
    required String orderId,
    required int amountInPaise,
    required String email,
    required String contact,
  }) {
    final options = _RazorpayOptions(
      key: keyId,
      amount: amountInPaise,
      currency: 'INR',
      name: 'ShopMate',
      description: 'Shopping Payment',
      order_id: orderId,
      prefill: _RazorpayPrefill(
        email: email,
        contact: contact,
      ),
      handler: (( _RazorpayPaymentResponse payment) {
        _onSuccess?.call({
          'razorpay_payment_id': payment.razorpay_payment_id,
          'razorpay_order_id': payment.razorpay_order_id,
          'razorpay_signature': payment.razorpay_signature,
        });
      }).toJS,
    );

    final checkout = _RazorpayCheckout(options);

    checkout.on(
      'payment.failed',
      (( _RazorpayFailureResponse response) {
        _onError?.call(
          response.error.description ?? 'Payment failed',
        );
      }).toJS,
    );

    checkout.open();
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

  void dispose() {}
}

extension type _RazorpayOptions._(JSObject _) implements JSObject {
  external factory _RazorpayOptions({
    required String key,
    required int amount,
    required String currency,
    required String name,
    required String description,
    required String order_id,
    required _RazorpayPrefill prefill,
    required JSFunction handler,
  });
}

extension type _RazorpayPrefill._(JSObject _) implements JSObject {
  external factory _RazorpayPrefill({
    required String email,
    required String contact,
  });
}

@JS('Razorpay')
extension type _RazorpayCheckout._(JSObject _) implements JSObject {
  external factory _RazorpayCheckout(_RazorpayOptions options);

  external void open();

  external void on(String event, JSFunction handler);
}

extension type _RazorpayPaymentResponse._(JSObject _) implements JSObject {
  external String get razorpay_payment_id;

  external String get razorpay_order_id;

  external String get razorpay_signature;
}

extension type _RazorpayFailureResponse._(JSObject _) implements JSObject {
  external _RazorpayError get error;
}

extension type _RazorpayError._(JSObject _) implements JSObject {
  external String? get description;
}
