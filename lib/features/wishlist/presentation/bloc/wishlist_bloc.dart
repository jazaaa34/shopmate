
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/domain/entities/product.dart';
import '../../domain/usecases/add_to_wishlist.dart';
import '../../domain/usecases/remove_from_wishlist.dart';
import '../../domain/usecases/get_wishlist.dart';
import '../../domain/usecases/check_wishlist.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final AddToWishlist addToWishlist;
  final RemoveFromWishlist removeFromWishlist;
  final GetWishlist getWishlist;
  final CheckWishlist checkWishlist;

  WishlistBloc({
    required this.addToWishlist,
    required this.removeFromWishlist,
    required this.getWishlist,
    required this.checkWishlist,
  }) : super(const WishlistState()) {
    on<WatchWishlistEvent>(_onWatchWishlist);
    on<AddWishlistProductEvent>(_onAddWishlistProduct);
    on<RemoveWishlistProductEvent>(_onRemoveWishlistProduct);
  }


  Future<void> _onWatchWishlist(
      WatchWishlistEvent event,
      Emitter<WishlistState> emit,
      ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    await emit.forEach<List<Product>>(
      getWishlist(),
      onData: (products) {
        return state.copyWith(
          products: products,
          isLoading: false,
          clearError: true,
        );
      },
      onError: (error, stackTrace) {
        return state.copyWith(
          isLoading: false,
          error: 'Unable to load wishlist: $error',
        );
      },
    );
  }

  Future<void> _onAddWishlistProduct(
      AddWishlistProductEvent event,
      Emitter<WishlistState> emit,
      ) async {
    try {
      await addToWishlist(event.product);
    } catch (error) {
      emit(state.copyWith(
        error: 'Unable to add product to wishlist: $error',
      ));
    }
  }


  Future<void> _onRemoveWishlistProduct(
      RemoveWishlistProductEvent event,
      Emitter<WishlistState> emit,
      ) async {
    try {
      await removeFromWishlist(event.productId);
    } catch (error) {
      emit(state.copyWith(
        error: 'Unable to remove product from wishlist: $error',
      ));
    }
  }
}

