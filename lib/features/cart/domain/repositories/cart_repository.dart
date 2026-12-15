
import '../entities/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getCart();

  Future<void> addToCart(CartItem item);

  Future<void> removeFromCart(int productId);

  Future<void> updateQuantity(int productId, int quantity);

  Future<void> clearCart();

  Future<void> saveForLater(int productId);

  Future<void> moveToCart(int productId);

  Future<List<CartItem>> getSavedItems();

  Future<void> removeSavedItem(int productId);
}
