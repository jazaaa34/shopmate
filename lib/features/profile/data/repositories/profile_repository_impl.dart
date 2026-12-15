import '../../domain/entities/user_profile.dart';
import '../../domain/entities/address.dart';
import '../../domain/repositories/profile_repository.dart';

import '../datasources/profile_remote_data_source.dart';
import '../models/user_profile_model.dart';
import '../models/address_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<UserProfile> getProfile() {
    return remoteDataSource.getProfile();
  }

  @override
  Future<void> updateProfile(UserProfile profile) {
    return remoteDataSource.updateProfile(
      UserProfileModel(
        uid: profile.uid,
        name: profile.name,
        email: profile.email,
        phone: profile.phone,
      ),
    );
  }

  @override
  Stream<List<Address>> getAddresses() {
    return remoteDataSource.getAddresses();
  }

  @override
  Future<void> saveAddress(Address address) {
    return remoteDataSource.saveAddress(
      AddressModel(
        id: address.id,
        fullName: address.fullName,
        phone: address.phone,
        houseNumber: address.houseNumber,
        street: address.street,
        city: address.city,
        state: address.state,
        postalCode: address.postalCode,
        country: address.country,
        isDefault: address.isDefault,
      ),
    );
  }

  @override
  Future<void> deleteAddress(String addressId) {
    return remoteDataSource.deleteAddress(addressId);
  }
}