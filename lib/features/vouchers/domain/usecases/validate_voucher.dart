
import '../entities/voucher.dart';
import '../repositories/voucher_repository.dart';

class ValidateVoucher {
  final VoucherRepository repository;

  ValidateVoucher(this.repository);

  Future<Voucher?> call(
      String code,
      double cartSubtotal,
      ) {
    return repository.validateVoucher(
      code,
      cartSubtotal,
    );
  }
}
