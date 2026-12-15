
import '../../domain/entities/voucher.dart';

class VoucherState {
  final Voucher? appliedVoucher;
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const VoucherState({
    this.appliedVoucher,
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  VoucherState copyWith({
    Voucher? appliedVoucher,
    bool? isLoading,
    String? error,
    String? successMessage,
    bool clearVoucher = false,
    bool clearError = false,
    bool clearSuccessMessage = false,
  }) {
    return VoucherState(
      appliedVoucher:
      clearVoucher ? null : appliedVoucher ?? this.appliedVoucher,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      successMessage: clearSuccessMessage
          ? null
          : successMessage ?? this.successMessage,
    );
  }
}
