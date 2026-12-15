
import '../repositories/order_repository.dart';

class RequestReturn {
  final OrderRepository repository;

  RequestReturn(this.repository);

  Future<void> call(String orderId) {
    return repository.requestReturn(orderId);
  }
}
