
import '../../../products/domain/entities/product.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../datasources/wishlist_remote_data_source.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  final WishlistRemoteDataSource remoteDataSource;

  WishlistRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<void> addToWishlist(Product product) {
    return remoteDataSource.addToWishlist(product);
  }

  @override
  Future<void> removeFromWishlist(int productId) {
    return remoteDataSource.removeFromWishlist(productId);
  }

  @override
  Stream<List<Product>> getWishlist() {
    return remoteDataSource.getWishlist();
  }

  @override
  Future<bool> isInWishlist(int productId) {
    return remoteDataSource.isInWishlist(productId);
  }
}
