
import '../repositories/cart_repository.dart';

class SaveForLater {
  final CartRepository repository;

  SaveForLater(this.repository);

  Future<void> call(int productId) async {
    await repository.saveForLater(productId);
  }
}
