
import '../../domain/entities/cart_item.dart';
import '../../../products/domain/entities/product.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    required super.product,
    required super.quantity,
  });

  factory CartItemModel.fromEntity(CartItem item) {
    return CartItemModel(
      product: item.product,
      quantity: item.quantity,
    );
  }

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    final productMap =
    Map<String, dynamic>.from(map['product'] as Map);

    return CartItemModel(
      quantity: (map['quantity'] as num).toInt(),
      product: Product(
        id: (productMap['id'] as num).toInt(),
        title: productMap['title'] as String,
        description: productMap['description'] as String,
        price: (productMap['price'] as num).toDouble(),
        rating: (productMap['rating'] as num).toDouble(),
        category: productMap['category'] as String,
        thumbnail: productMap['thumbnail'] as String,
        brand: productMap['brand'] as String,
        stock: (productMap['stock'] as num).toInt(),
        images: List<String>.from(productMap['images'] ?? []),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'quantity': quantity,
      'product': {
        'id': product.id,
        'title': product.title,
        'description': product.description,
        'price': product.price,
        'rating': product.rating,
        'category': product.category,
        'thumbnail': product.thumbnail,
        'brand': product.brand,
        'stock': product.stock,
        'images': product.images,
      },
    };
  }
}
