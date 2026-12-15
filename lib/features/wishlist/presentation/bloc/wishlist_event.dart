
import 'package:equatable/equatable.dart';
import '../../../products/domain/entities/product.dart';

abstract class WishlistEvent extends Equatable {
  const WishlistEvent();

  @override
  List<Object?> get props => [];
}


class WatchWishlistEvent extends WishlistEvent {}


class AddWishlistProductEvent extends WishlistEvent {
  final Product product;

  const AddWishlistProductEvent(this.product);

  @override
  List<Object?> get props => [product];
}


class RemoveWishlistProductEvent extends WishlistEvent {
  final int productId;

  const RemoveWishlistProductEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}
