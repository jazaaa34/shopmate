
import 'package:equatable/equatable.dart';

abstract class VoucherEvent extends Equatable {
  const VoucherEvent();

  @override
  List<Object?> get props => [];
}

class ApplyVoucherEvent extends VoucherEvent {
  final String code;
  final double cartSubtotal;

  const ApplyVoucherEvent({
    required this.code,
    required this.cartSubtotal,
  });

  @override
  List<Object?> get props => [code, cartSubtotal];
}

class RemoveVoucherEvent extends VoucherEvent {}
