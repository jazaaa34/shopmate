import 'package:equatable/equatable.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/entities/address.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {}


class UpdateProfileEvent extends ProfileEvent {
  final UserProfile profile;

  const UpdateProfileEvent(this.profile);

  @override
  List<Object?> get props => [profile];
}


class LoadAddressesEvent extends ProfileEvent {}


class SaveAddressEvent extends ProfileEvent {
  final Address address;

  const SaveAddressEvent(this.address);

  @override
  List<Object?> get props => [address];
}


class DeleteAddressEvent extends ProfileEvent {
  final String addressId;

  const DeleteAddressEvent(this.addressId);

  @override
  List<Object?> get props => [addressId];
}