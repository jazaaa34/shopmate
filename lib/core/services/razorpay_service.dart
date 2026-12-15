
import 'package:dio/dio.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorpayService {
  final Razorpay _razorpay = Razorpay();

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://shopmate-payment-api.jazaaa34.workers.dev',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );


  void initialize({
    required void Function(PaymentSuccessResponse) onSuccess,
    required void Function(PaymentFailureResponse) onError,
    required void Function(ExternalWalletResponse) onExternalWallet,
  }) {
    _razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      onSuccess,
    );

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      onError,
    );

    _razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      onExternalWallet,
    );
  }


  Future<Map<String, dynamic>> createOrder(
      int amountInPaise,
      ) async {
    final response = await _dio.post(
      '/create-order',
      data: {
        'amount': amountInPaise,
      },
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
    final options = {
      'key': keyId,
      'amount': amountInPaise,
      'currency': 'INR',
      'name': 'ShopMate',
      'description': 'Shopping Payment',
      'order_id': orderId,
      'prefill': {
        'email': email,
        'contact': contact,
      },
    };

    _razorpay.open(options);
  }


  Future<Map<String, dynamic>> verifyPayment(
      PaymentSuccessResponse payment,
      ) async {
    final response = await _dio.post(
      '/verify-payment',
      data: {
        'razorpay_payment_id': payment.paymentId,
        'razorpay_order_id': payment.orderId,
        'razorpay_signature': payment.signature,
      },
    );

    return Map<String, dynamic>.from(response.data);
  }


  void dispose() {
    _razorpay.clear();
  }
}
