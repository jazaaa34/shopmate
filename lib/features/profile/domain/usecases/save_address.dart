import '../entities/address.dart';
import '../repositories/profile_repository.dart';

class SaveAddress {
  final ProfileRepository repository;

  SaveAddress(this.repository);

  Future<void> call(Address address) {
    return repository.saveAddress(address);
  }
}