
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../products/domain/entities/product.dart';

class WishlistRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  WishlistRemoteDataSource({
    required this.firestore,
    required this.auth,
  });

  CollectionReference<Map<String, dynamic>> get _wishlistCollection {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    return firestore
        .collection('users')
        .doc(user.uid)
        .collection('wishlist');
  }

  Future<void> addToWishlist(Product product) async {
    await _wishlistCollection.doc(product.id.toString()).set({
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
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFromWishlist(int productId) async {
    await _wishlistCollection.doc(productId.toString()).delete();
  }

  Stream<List<Product>> getWishlist() {
    return _wishlistCollection
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();

        return Product(
          id: data['id'],
          title: data['title'],
          description: data['description'],
          price: (data['price'] as num).toDouble(),
          rating: (data['rating'] as num).toDouble(),
          category: data['category'],
          thumbnail: data['thumbnail'],
          brand: data['brand'],
          stock: data['stock'],
          images: List<String>.from(data['images'] ?? []),
          reviews: const [],
        );
      }).toList();
    });
  }

  Future<bool> isInWishlist(int productId) async {
    final document = await _wishlistCollection
        .doc(productId.toString())
        .get();

    return document.exists;
  }
}
