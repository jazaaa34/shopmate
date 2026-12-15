
import '../../../products/domain/entities/product.dart';

abstract class WishlistRepository {
  Future<void> addToWishlist(Product product);

  Future<void> removeFromWishlist(int productId);

  Stream<List<Product>> getWishlist();

  Future<bool> isInWishlist(int productId);
}
