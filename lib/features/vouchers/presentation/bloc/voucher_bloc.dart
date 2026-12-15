
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/validate_voucher.dart';
import 'voucher_event.dart';
import 'voucher_state.dart';

class VoucherBloc extends Bloc<VoucherEvent, VoucherState> {
  final ValidateVoucher validateVoucher;

  VoucherBloc({
    required this.validateVoucher,
  }) : super(const VoucherState()) {
    on<ApplyVoucherEvent>(_onApplyVoucher);
    on<RemoveVoucherEvent>(_onRemoveVoucher);
  }

  Future<void> _onApplyVoucher(
      ApplyVoucherEvent event,
      Emitter<VoucherState> emit,
      ) async {
    emit(state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccessMessage: true,
    ));

    try {
      final voucher = await validateVoucher(
        event.code,
        event.cartSubtotal,
      );

      if (voucher == null) {
        emit(state.copyWith(
          isLoading: false,
          error: 'Invalid voucher or minimum order amount not reached.',
        ));
        return;
      }

      emit(state.copyWith(
        appliedVoucher: voucher,
        isLoading: false,
        successMessage: 'Voucher applied successfully!',
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Unable to apply voucher. Please try again.',
      ));
    }
  }

  void _onRemoveVoucher(
      RemoveVoucherEvent event,
      Emitter<VoucherState> emit,
      ) {
    emit(state.copyWith(
      clearVoucher: true,
      clearError: true,
      clearSuccessMessage: true,
    ));
  }
}
