
import '../entities/order.dart';
import '../repositories/order_repository.dart';

class GetOrders {
  final OrderRepository repository;

  GetOrders(this.repository);

  Stream<List<OrderEntity>> call() {
    return repository.getOrders();
  }
}
