
import 'package:equatable/equatable.dart';

import 'order_item.dart';

class OrderEntity extends Equatable {
  final String orderId;
  final String userId;
  final List<OrderItem> items;
  final double subtotal;
  final double discount;
  final double deliveryCharge;
  final double totalAmount;
  final String address;
  final String paymentMethod;
  final String paymentStatus;
  final String orderStatus;
  final String returnStatus;
  final DateTime createdAt;

  const OrderEntity({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.deliveryCharge,
    required this.totalAmount,
    required this.address,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    this.returnStatus = 'Not Requested',
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    orderId,
    userId,
    items,
    subtotal,
    discount,
    deliveryCharge,
    totalAmount,
    address,
    paymentMethod,
    paymentStatus,
    orderStatus,
    returnStatus,
    createdAt,
  ];
}
