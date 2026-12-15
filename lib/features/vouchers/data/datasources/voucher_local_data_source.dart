
import '../models/voucher_model.dart';

class VoucherLocalDataSource {
  final List<VoucherModel> vouchers = [
    const VoucherModel(
      code: 'WELCOME10',
      description: '10% off your order',
      discountType: 'percentage',
      discountValue: 10,
      minimumOrderAmount: 500,
    ),
    const VoucherModel(
      code: 'SAVE200',
      description: '₹200 off your order',
      discountType: 'fixed',
      discountValue: 200,
      minimumOrderAmount: 1000,
    ),
    const VoucherModel(
      code: 'FREESHIP',
      description: 'Free delivery',
      discountType: 'free_delivery',
      discountValue: 0,
      minimumOrderAmount: 0,
    ),
  ];

  Future<VoucherModel?> validateVoucher(
      String code,
      double cartSubtotal,
      ) async {
    final enteredCode = code.trim().toUpperCase();

    try {
      final voucher = vouchers.firstWhere(
            (voucher) => voucher.code == enteredCode,
      );

      if (cartSubtotal < voucher.minimumOrderAmount) {
        return null;
      }

      return voucher;
    } catch (e) {
      return null;
    }
  }
}
