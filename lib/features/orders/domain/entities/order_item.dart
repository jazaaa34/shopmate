
import 'package:equatable/equatable.dart';

class OrderItem extends Equatable {
  final int productId;
  final String title;
  final String thumbnail;
  final double price;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  @override
  List<Object?> get props => [
    productId,
    title,
    thumbnail,
    price,
    quantity,
  ];
}
