import '../entities/user_profile.dart';
import '../entities/address.dart';

abstract class ProfileRepository {
  Future<UserProfile> getProfile();

  Future<void> updateProfile(UserProfile profile);

  Stream<List<Address>> getAddresses();

  Future<void> saveAddress(Address address);

  Future<void> deleteAddress(String addressId);
}