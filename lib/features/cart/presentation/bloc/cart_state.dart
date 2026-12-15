
import '../../domain/entities/cart_item.dart';

class CartState {
  final List<CartItem> cartItems;
  final List<CartItem> savedItems;

  final CartItem? recentlyRemovedItem;
  final int? removedItemIndex;

  final bool isLoading;
  final String? error;

  const CartState({
    this.cartItems = const [],
    this.savedItems = const [],
    this.recentlyRemovedItem,
    this.removedItemIndex,
    this.isLoading = false,
    this.error,
  });

  CartState copyWith({
    List<CartItem>? cartItems,
    List<CartItem>? savedItems,
    CartItem? recentlyRemovedItem,
    int? removedItemIndex,
    bool? isLoading,
    String? error,
    bool clearRecentlyRemoved = false,
    bool clearError = false,
  }) {
    return CartState(
      cartItems: cartItems ?? this.cartItems,
      savedItems: savedItems ?? this.savedItems,
      recentlyRemovedItem: clearRecentlyRemoved
          ? null
          : recentlyRemovedItem ?? this.recentlyRemovedItem,
      removedItemIndex: clearRecentlyRemoved
          ? null
          : removedItemIndex ?? this.removedItemIndex,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
    );
  }
}
