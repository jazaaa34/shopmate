
import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class LoadCartEvent extends CartEvent {}

class AddProductEvent extends CartEvent {
  final Product product;

  const AddProductEvent(this.product);

  @override
  List<Object?> get props => [product];
}

class RemoveProductEvent extends CartEvent {
  final int productId;

  const RemoveProductEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class IncreaseQuantityEvent extends CartEvent {
  final int productId;

  const IncreaseQuantityEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class DecreaseQuantityEvent extends CartEvent {
  final int productId;

  const DecreaseQuantityEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class UndoRemoveEvent extends CartEvent {}

class SaveProductForLaterEvent extends CartEvent {
  final int productId;

  const SaveProductForLaterEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class MoveSavedProductToCartEvent extends CartEvent {
  final int productId;

  const MoveSavedProductToCartEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class DeleteSavedProductEvent extends CartEvent {
  final int productId;

  const DeleteSavedProductEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class EmptyCartEvent extends CartEvent {}
