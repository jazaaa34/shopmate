
class Voucher {
  final String code;
  final String description;
  final String discountType;
  final double discountValue;
  final double minimumOrderAmount;

  const Voucher({
    required this.code,
    required this.description,
    required this.discountType,
    required this.discountValue,
    required this.minimumOrderAmount,
  });
}
