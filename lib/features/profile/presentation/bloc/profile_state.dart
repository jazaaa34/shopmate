import 'package:equatable/equatable.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/entities/address.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserProfile profile;

  const ProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileUpdatedSuccess extends ProfileState {}

class AddressesLoaded extends ProfileState {
  final List<Address> addresses;
  final UserProfile? profile;

  const AddressesLoaded(
      this.addresses, {
        this.profile,
      });

  @override
  List<Object?> get props => [addresses, profile];
}

class ProfileActionSuccess extends ProfileState {
  final String message;

  const ProfileActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ProfileFailure extends ProfileState {
  final String message;

  const ProfileFailure(this.message);

  @override
  List<Object?> get props => [message];
}