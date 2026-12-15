
import '../entities/order.dart';
import '../repositories/order_repository.dart';

class GetOrderDetails {
  final OrderRepository repository;

  GetOrderDetails(this.repository);

  Future<OrderEntity?> call(String orderId) {
    return repository.getOrderDetails(orderId);
  }
}
