
import '../repositories/cart_repository.dart';

class MoveToCart {
  final CartRepository repository;

  MoveToCart(this.repository);

  Future<void> call(int productId) async {
    await repository.moveToCart(productId);
  }
}
