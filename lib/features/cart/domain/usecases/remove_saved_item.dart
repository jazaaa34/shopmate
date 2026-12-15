
import '../repositories/cart_repository.dart';

class RemoveSavedItem {
  final CartRepository repository;

  RemoveSavedItem(this.repository);

  Future<void> call(int productId) async {
    await repository.removeSavedItem(productId);
  }
}
