
import 'package:equatable/equatable.dart';

import '../../domain/entities/order.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}
class RequestReturnEvent extends OrderEvent {
  final String orderId;

  const RequestReturnEvent(this.orderId);

  @override
  List<Object?> get props => [orderId];
}


class PlaceOrderEvent extends OrderEvent {
  final OrderEntity order;

  const PlaceOrderEvent(this.order);

  @override
  List<Object?> get props => [order];
}

class LoadOrdersEvent extends OrderEvent {}


class LoadOrderDetailsEvent extends OrderEvent {
  final String orderId;

  const LoadOrderDetailsEvent(this.orderId);

  @override
  List<Object?> get props => [orderId];
}
class CancelOrderEvent extends OrderEvent {
  final String orderId;

  const CancelOrderEvent(this.orderId);

  @override
  List<Object?> get props => [orderId];
}
