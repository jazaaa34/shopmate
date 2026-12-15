import '../repositories/profile_repository.dart';

class DeleteAddress {
  final ProfileRepository repository;

  DeleteAddress(this.repository);

  Future<void> call(String addressId) {
    return repository.deleteAddress(addressId);
  }
}