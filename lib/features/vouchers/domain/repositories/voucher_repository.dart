
import '../entities/voucher.dart';

abstract class VoucherRepository {
  Future<Voucher?> validateVoucher(
      String code,
      double cartSubtotal,
      );
}
