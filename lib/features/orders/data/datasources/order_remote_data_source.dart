
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/order.dart';
import '../models/order_model.dart';

class OrderRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  OrderRemoteDataSource({
    required this.firestore,
    required this.auth,
  });

  String get _userId {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    return user.uid;
  }


  Future<void> placeOrder(OrderEntity order) async {
    final orderModel = OrderModel.fromEntity(order);

    await firestore
        .collection('users')
        .doc(_userId)
        .collection('orders')
        .doc(order.orderId)
        .set(orderModel.toMap());
  }


  Stream<List<OrderEntity>> getOrders() {
    return firestore
        .collection('users')
        .doc(_userId)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
          .map((doc) => OrderModel.fromMap(doc.data()))
          .toList(),
    );
  }


  Future<OrderEntity?> getOrderDetails(String orderId) async {
    final doc = await firestore
        .collection('users')
        .doc(_userId)
        .collection('orders')
        .doc(orderId)
        .get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return OrderModel.fromMap(doc.data()!);
  }

  Future<void> requestReturn(String orderId) async {
    final orderRef = firestore
        .collection('users')
        .doc(_userId)
        .collection('orders')
        .doc(orderId);

    final orderDoc = await orderRef.get();

    if (!orderDoc.exists) {
      throw Exception('Order not found');
    }

    final data = orderDoc.data()!;

    if ((data['orderStatus'] as String? ?? '').toLowerCase() !=
        'delivered') {
      throw Exception('Only delivered orders can be returned');
    }

    if ((data['returnStatus'] as String? ?? 'Not Requested') !=
        'Not Requested') {
      throw Exception('Return has already been requested');
    }

    await orderRef.update({
      'returnStatus': 'Requested',
    });
  }
  Future<void> cancelOrder(String orderId) async {
    final orderRef = firestore
        .collection('users')
        .doc(_userId)
        .collection('orders')
        .doc(orderId);

    await firestore.runTransaction((transaction) async {

      final orderDoc = await transaction.get(orderRef);

      if (!orderDoc.exists) {
        throw Exception('Order not found');
      }


      final data = orderDoc.data()!;


      final orderStatus =
      (data['orderStatus'] as String? ?? '').trim().toLowerCase();


      if (orderStatus != 'placed' && orderStatus != 'processing') {
        throw Exception(
          'This order cannot be cancelled because it is already $orderStatus',
        );
      }

      transaction.update(orderRef, {
        'orderStatus': 'Cancelled',
      });
    });
  }
}
