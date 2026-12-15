
import '../../domain/entities/voucher.dart';

class VoucherModel extends Voucher {
  const VoucherModel({
    required super.code,
    required super.description,
    required super.discountType,
    required super.discountValue,
    required super.minimumOrderAmount,
  });

  factory VoucherModel.fromEntity(Voucher voucher) {
    return VoucherModel(
      code: voucher.code,
      description: voucher.description,
      discountType: voucher.discountType,
      discountValue: voucher.discountValue,
      minimumOrderAmount: voucher.minimumOrderAmount,
    );
  }
}

