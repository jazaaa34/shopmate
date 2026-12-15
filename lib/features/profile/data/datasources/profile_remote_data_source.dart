import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_profile_model.dart';
import '../models/address_model.dart';

class ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  ProfileRemoteDataSource({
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


  Future<UserProfileModel> getProfile() async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final doc = await firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (doc.exists && doc.data() != null) {
      return UserProfileModel.fromMap({
        ...doc.data()!,
        'uid': user.uid,
      });
    }

    return UserProfileModel(
      uid: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      phone: user.phoneNumber ?? '',
    );
  }


  Future<void> updateProfile(UserProfileModel profile) async {
    await firestore
        .collection('users')
        .doc(_userId)
        .set(profile.toMap(), SetOptions(merge: true));
  }


  Stream<List<AddressModel>> getAddresses() {
    return firestore
        .collection('users')
        .doc(_userId)
        .collection('addresses')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return AddressModel.fromMap({
          ...doc.data(),
          'id': doc.id,
        });
      }).toList();
    });
  }


  Future<void> saveAddress(AddressModel address) async {
    final addresses = firestore
        .collection('users')
        .doc(_userId)
        .collection('addresses');

    final batch = firestore.batch();

    if (address.isDefault) {
      final existing = await addresses.get();

      for (final doc in existing.docs) {
        batch.update(doc.reference, {'isDefault': false});
      }
    }

    batch.set(
      addresses.doc(address.id),
      address.toMap(),
    );

    await batch.commit();
  }


  Future<void> deleteAddress(String addressId) async {
    await firestore
        .collection('users')
        .doc(_userId)
        .collection('addresses')
        .doc(addressId)
        .delete();
  }
}