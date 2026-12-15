
import '../../domain/entities/voucher.dart';
import '../../domain/repositories/voucher_repository.dart';
import '../datasources/voucher_local_data_source.dart';

class VoucherRepositoryImpl implements VoucherRepository {
  final VoucherLocalDataSource localDataSource;

  VoucherRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<Voucher?> validateVoucher(
      String code,
      double cartSubtotal,
      ) {
    return localDataSource.validateVoucher(
      code,
      cartSubtotal,
    );
  }
}
