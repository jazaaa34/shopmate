
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/cart_item_model.dart';

class CartRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  CartRemoteDataSource({
    required this.firestore,
    required this.auth,
  });

  String get _userId {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> get _cartCollection {
    return firestore
        .collection('users')
        .doc(_userId)
        .collection('cart');
  }

  CollectionReference<Map<String, dynamic>> get _savedCollection {
    return firestore
        .collection('users')
        .doc(_userId)
        .collection('savedItems');
  }


  Future<List<CartItemModel>> getCart() async {
    final snapshot = await _cartCollection.get();

    return snapshot.docs
        .map((doc) => CartItemModel.fromMap(doc.data()))
        .toList();
  }


  Future<void> addToCart(CartItemModel item) async {
    final document = _cartCollection.doc(
      item.product.id.toString(),
    );

    await firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(document);

      if (snapshot.exists) {
        final currentQuantity =
        (snapshot.data()?['quantity'] as num).toInt();

        transaction.update(document, {
          'quantity': currentQuantity + item.quantity,
        });
      } else {
        transaction.set(document, item.toMap());
      }
    });
  }


  Future<void> removeFromCart(int productId) async {
    await _cartCollection.doc(productId.toString()).delete();
  }


  Future<void> updateQuantity(
      int productId,
      int quantity,
      ) async {
    final document = _cartCollection.doc(productId.toString());

    if (quantity <= 0) {
      await document.delete();
    } else {
      await document.update({
        'quantity': quantity,
      });
    }
  }


  Future<void> clearCart() async {
    final snapshot = await _cartCollection.get();

    final batch = firestore.batch();

    for (final document in snapshot.docs) {
      batch.delete(document.reference);
    }

    await batch.commit();
  }


  Future<void> saveForLater(int productId) async {
    final cartDocument =
    _cartCollection.doc(productId.toString());

    final savedDocument =
    _savedCollection.doc(productId.toString());

    await firestore.runTransaction((transaction) async {
      final cartSnapshot = await transaction.get(cartDocument);

      if (!cartSnapshot.exists) return;

      final cartData = cartSnapshot.data()!;
      final savedSnapshot = await transaction.get(savedDocument);

      if (savedSnapshot.exists) {
        final oldQuantity =
        (savedSnapshot.data()!['quantity'] as num).toInt();

        final newQuantity =
        (cartData['quantity'] as num).toInt();

        transaction.update(savedDocument, {
          'quantity': oldQuantity + newQuantity,
        });
      } else {
        transaction.set(savedDocument, cartData);
      }

      transaction.delete(cartDocument);
    });
  }


  Future<void> moveToCart(int productId) async {
    final savedDocument =
    _savedCollection.doc(productId.toString());

    final cartDocument =
    _cartCollection.doc(productId.toString());

    await firestore.runTransaction((transaction) async {
      final savedSnapshot = await transaction.get(savedDocument);

      if (!savedSnapshot.exists) return;

      final savedData = savedSnapshot.data()!;
      final cartSnapshot = await transaction.get(cartDocument);

      if (cartSnapshot.exists) {
        final oldQuantity =
        (cartSnapshot.data()!['quantity'] as num).toInt();

        final newQuantity =
        (savedData['quantity'] as num).toInt();

        transaction.update(cartDocument, {
          'quantity': oldQuantity + newQuantity,
        });
      } else {
        transaction.set(cartDocument, savedData);
      }

      transaction.delete(savedDocument);
    });
  }


  Future<List<CartItemModel>> getSavedItems() async {
    final snapshot = await _savedCollection.get();

    return snapshot.docs
        .map((doc) => CartItemModel.fromMap(doc.data()))
        .toList();
  }


  Future<void> removeSavedItem(int productId) async {
    await _savedCollection.doc(productId.toString()).delete();
  }
}
