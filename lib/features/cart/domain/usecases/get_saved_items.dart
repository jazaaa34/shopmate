
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class GetSavedItems {
  final CartRepository repository;

  GetSavedItems(this.repository);

  Future<List<CartItem>> call() async {
    return await repository.getSavedItems();
  }
}
