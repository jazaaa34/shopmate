
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_data_source.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<void> placeOrder(OrderEntity order) {
    return remoteDataSource.placeOrder(order);
  }

  @override
  Stream<List<OrderEntity>> getOrders() {
    return remoteDataSource.getOrders();
  }

  @override
  Future<OrderEntity?> getOrderDetails(String orderId) {
    return remoteDataSource.getOrderDetails(orderId);
  }
  @override
  Future<void> requestReturn(String orderId) {
    return remoteDataSource.requestReturn(orderId);
  }
  @override
  Future<void> cancelOrder(String orderId) {
    return remoteDataSource.cancelOrder(orderId);
  }
}

