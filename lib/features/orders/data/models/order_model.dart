
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order.dart';
import 'order_item_model.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.orderId,
    required super.userId,
    required super.items,
    required super.subtotal,
    required super.discount,
    required super.deliveryCharge,
    required super.totalAmount,
    required super.address,
    required super.paymentMethod,
    required super.paymentStatus,
    required super.orderStatus,
    super.returnStatus = 'Not Requested',
    required super.createdAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderId: map['orderId'] as String,
      userId: map['userId'] as String,
      items: (map['items'] as List<dynamic>)
          .map(
            (item) => OrderItemModel.fromMap(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList(),
      subtotal: (map['subtotal'] as num).toDouble(),
      discount: (map['discount'] as num).toDouble(),
      deliveryCharge: (map['deliveryCharge'] as num).toDouble(),
      totalAmount: (map['totalAmount'] as num).toDouble(),
      address: map['address'] as String,
      paymentMethod: map['paymentMethod'] as String,
      paymentStatus: map['paymentStatus'] as String,
      orderStatus: map['orderStatus'] as String,
      returnStatus: map['returnStatus'] as String? ?? 'Not Requested',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  factory OrderModel.fromEntity(OrderEntity order) {
    return OrderModel(
      orderId: order.orderId,
      userId: order.userId,
      items: order.items
          .map(
            (item) => OrderItemModel(
          productId: item.productId,
          title: item.title,
          thumbnail: item.thumbnail,
          price: item.price,
          quantity: item.quantity,
        ),
      )
          .toList(),
      subtotal: order.subtotal,
      discount: order.discount,
      deliveryCharge: order.deliveryCharge,
      totalAmount: order.totalAmount,
      address: order.address,
      paymentMethod: order.paymentMethod,
      paymentStatus: order.paymentStatus,
      orderStatus: order.orderStatus,
      returnStatus: order.returnStatus,
      createdAt: order.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'userId': userId,
      'items': items
          .map(
            (item) => OrderItemModel(
          productId: item.productId,
          title: item.title,
          thumbnail: item.thumbnail,
          price: item.price,
          quantity: item.quantity,
        ).toMap(),
      )
          .toList(),
      'subtotal': subtotal,
      'discount': discount,
      'deliveryCharge': deliveryCharge,
      'totalAmount': totalAmount,
      'address': address,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'orderStatus': orderStatus,
      'returnStatus': returnStatus,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
