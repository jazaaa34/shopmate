
import 'package:equatable/equatable.dart';

import '../../domain/entities/order.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderPlacedSuccess extends OrderState {
  final String orderId;

  const OrderPlacedSuccess(this.orderId);

  @override
  List<Object?> get props => [orderId];
}

class OrderFailure extends OrderState {
  final String message;

  const OrderFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class OrdersLoaded extends OrderState {
  final List<OrderEntity> orders;

  const OrdersLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class OrderDetailsLoaded extends OrderState {
  final OrderEntity order;

  const OrderDetailsLoaded(this.order);

  @override
  List<Object?> get props => [order];
}
class ReturnRequestSuccess extends OrderState {
  final String orderId;

  const ReturnRequestSuccess(this.orderId);

  @override
  List<Object?> get props => [orderId];
}

class CancelOrderSuccess extends OrderState {
  final String orderId;

  const CancelOrderSuccess(this.orderId);

  @override
  List<Object?> get props => [orderId];
}
