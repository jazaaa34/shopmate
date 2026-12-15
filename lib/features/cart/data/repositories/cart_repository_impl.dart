
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_remote_data_source.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<List<CartItem>> getCart() async {
    return await remoteDataSource.getCart();
  }

  @override
  Future<void> addToCart(CartItem item) async {
    final model = CartItemModel.fromEntity(item);

    await remoteDataSource.addToCart(model);
  }

  @override
  Future<void> removeFromCart(int productId) async {
    await remoteDataSource.removeFromCart(productId);
  }

  @override
  Future<void> updateQuantity(
      int productId,
      int quantity,
      ) async {
    await remoteDataSource.updateQuantity(
      productId,
      quantity,
    );
  }

  @override
  Future<void> clearCart() async {
    await remoteDataSource.clearCart();
  }

  @override
  Future<void> saveForLater(int productId) async {
    await remoteDataSource.saveForLater(productId);
  }

  @override
  Future<void> moveToCart(int productId) async {
    await remoteDataSource.moveToCart(productId);
  }

  @override
  Future<List<CartItem>> getSavedItems() async {
    return await remoteDataSource.getSavedItems();
  }

  @override
  Future<void> removeSavedItem(int productId) async {
    await remoteDataSource.removeSavedItem(productId);
  }
}
