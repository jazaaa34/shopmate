
import '../entities/order.dart';

abstract class OrderRepository {
  Future<void> placeOrder(OrderEntity order);

  Stream<List<OrderEntity>> getOrders();

  Future<OrderEntity?> getOrderDetails(String orderId);

  Future<void> requestReturn(String orderId);

  Future<void> cancelOrder(String orderId);
}
