
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/remove_from_cart.dart';
import '../../domain/usecases/update_cart_quantity.dart';
import '../../domain/usecases/get_cart.dart';
import '../../domain/usecases/clear_cart.dart';
import '../../domain/usecases/save_for_later.dart';
import '../../domain/usecases/move_to_cart.dart';
import '../../domain/usecases/get_saved_items.dart';
import '../../domain/usecases/remove_saved_item.dart';

import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final AddToCart addToCart;
  final RemoveFromCart removeFromCart;
  final UpdateCartQuantity updateCartQuantity;
  final GetCart getCart;
  final ClearCart clearCart;
  final SaveForLater saveForLater;
  final MoveToCart moveToCart;
  final GetSavedItems getSavedItems;
  final RemoveSavedItem removeSavedItem;

  CartBloc({
    required this.addToCart,
    required this.removeFromCart,
    required this.updateCartQuantity,
    required this.getCart,
    required this.clearCart,
    required this.saveForLater,
    required this.moveToCart,
    required this.getSavedItems,
    required this.removeSavedItem,
  }) : super(const CartState()) {
    on<LoadCartEvent>(_onLoadCart);
    on<AddProductEvent>(_onAddProduct);
    on<RemoveProductEvent>(_onRemoveProduct);
    on<IncreaseQuantityEvent>(_onIncreaseQuantity);
    on<DecreaseQuantityEvent>(_onDecreaseQuantity);
    on<UndoRemoveEvent>(_onUndoRemove);
    on<SaveProductForLaterEvent>(_onSaveForLater);
    on<MoveSavedProductToCartEvent>(_onMoveToCart);
    on<DeleteSavedProductEvent>(_onDeleteSavedProduct);
    on<EmptyCartEvent>(_onEmptyCart);
  }

  Future<void> _refreshCart(Emitter<CartState> emit) async {
    final cartItems = await getCart();
    final savedItems = await getSavedItems();

    emit(state.copyWith(
      cartItems: cartItems,
      savedItems: savedItems,
      isLoading: false,
    ));
  }

  Future<void> _onLoadCart(
      LoadCartEvent event,
      Emitter<CartState> emit,
      ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onAddProduct(
      AddProductEvent event,
      Emitter<CartState> emit,
      ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final item = CartItem(
        product: event.product,
        quantity: 1,
      );

      await addToCart(item);
      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onRemoveProduct(
      RemoveProductEvent event,
      Emitter<CartState> emit,
      ) async {
    final index = state.cartItems.indexWhere(
          (item) => item.product.id == event.productId,
    );

    if (index == -1) return;

    final removedItem = state.cartItems[index];

    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      await removeFromCart(event.productId);
      await _refreshCart(emit);

      emit(state.copyWith(
        recentlyRemovedItem: removedItem,
        removedItemIndex: index,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onIncreaseQuantity(
      IncreaseQuantityEvent event,
      Emitter<CartState> emit,
      ) async {
    final index = state.cartItems.indexWhere(
          (item) => item.product.id == event.productId,
    );

    if (index == -1) return;

    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await updateCartQuantity(
        event.productId,
        state.cartItems[index].quantity + 1,
      );

      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onDecreaseQuantity(
      DecreaseQuantityEvent event,
      Emitter<CartState> emit,
      ) async {
    final index = state.cartItems.indexWhere(
          (item) => item.product.id == event.productId,
    );

    if (index == -1) return;

    final item = state.cartItems[index];

    if (item.quantity <= 1) {
      add(RemoveProductEvent(event.productId));
      return;
    }

    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await updateCartQuantity(
        event.productId,
        item.quantity - 1,
      );

      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onUndoRemove(
      UndoRemoveEvent event,
      Emitter<CartState> emit,
      ) async {
    final item = state.recentlyRemovedItem;

    if (item == null) return;

    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await addToCart(item);
      await _refreshCart(emit);

      emit(state.copyWith(clearRecentlyRemoved: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onSaveForLater(
      SaveProductForLaterEvent event,
      Emitter<CartState> emit,
      ) async {
    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await saveForLater(event.productId);
      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onMoveToCart(
      MoveSavedProductToCartEvent event,
      Emitter<CartState> emit,
      ) async {
    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await moveToCart(event.productId);
      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onDeleteSavedProduct(
      DeleteSavedProductEvent event,
      Emitter<CartState> emit,
      ) async {
    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await removeSavedItem(event.productId);
      await _refreshCart(emit);
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onEmptyCart(
      EmptyCartEvent event,
      Emitter<CartState> emit,
      ) async {
    try {
      emit(state.copyWith(isLoading: true, clearError: true));

      await clearCart();
      await _refreshCart(emit);

      emit(state.copyWith(clearRecentlyRemoved: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  double get subtotal => state.cartItems.fold(
    0.0,
        (total, item) => total + item.product.price * item.quantity,
  );

  int get totalItems => state.cartItems.fold(
    0,
        (total, item) => total + item.quantity,
  );
}
