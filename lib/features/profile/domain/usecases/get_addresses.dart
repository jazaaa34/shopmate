import '../entities/address.dart';
import '../repositories/profile_repository.dart';

class GetAddresses {
  final ProfileRepository repository;

  GetAddresses(this.repository);

  Stream<List<Address>> call() {
    return repository.getAddresses();
  }
}