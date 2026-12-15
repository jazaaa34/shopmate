
import '../repositories/wishlist_repository.dart';

class CheckWishlist {
  final WishlistRepository repository;

  CheckWishlist(this.repository);

  Future<bool> call(int productId) {
    return repository.isInWishlist(productId);
  }
}
