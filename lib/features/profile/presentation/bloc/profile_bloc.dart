import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/update_profile.dart';
import '../../domain/usecases/get_addresses.dart';
import '../../domain/usecases/save_address.dart';
import '../../domain/usecases/delete_address.dart';

import 'profile_event.dart';
import 'profile_state.dart';
import '../../domain/entities/user_profile.dart';
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfile getProfile;
  final UpdateProfile updateProfile;
  final GetAddresses getAddresses;
  final SaveAddress saveAddress;
  final DeleteAddress deleteAddress;

  UserProfile? _cachedProfile;

  ProfileBloc({
    required this.getProfile,
    required this.updateProfile,
    required this.getAddresses,
    required this.saveAddress,
    required this.deleteAddress,

  }) : super(ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<LoadAddressesEvent>(_onLoadAddresses);
    on<SaveAddressEvent>(_onSaveAddress);
    on<DeleteAddressEvent>(_onDeleteAddress);
  }


  Future<void> _onLoadProfile(
      LoadProfileEvent event,
      Emitter<ProfileState> emit,
      ) async {
    emit(ProfileLoading());

    try {
      final profile = await getProfile();

      _cachedProfile = profile;

      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }


  Future<void> _onUpdateProfile(UpdateProfileEvent event,
      Emitter<ProfileState> emit,) async {
    emit(ProfileLoading());

    try {
      await updateProfile(event.profile);
      emit(ProfileUpdatedSuccess());
      emit(ProfileLoaded(event.profile));
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }


  Future<void> _onLoadAddresses(
      LoadAddressesEvent event,
      Emitter<ProfileState> emit,
      ) async {
    emit(ProfileLoading());

    try {
      final addresses = await getAddresses().first;

      emit(
        AddressesLoaded(
          addresses,
          profile: _cachedProfile,
        ),
      );
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }

  Future<void> _onSaveAddress(SaveAddressEvent event,
      Emitter<ProfileState> emit,) async {
    emit(ProfileLoading());

    try {
      await saveAddress(event.address);

      emit(const ProfileActionSuccess('Address saved successfully'));

      final addresses = await getAddresses().first;
      emit(AddressesLoaded(addresses));
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }

  Future<void> _onDeleteAddress(DeleteAddressEvent event,
      Emitter<ProfileState> emit,) async {
    emit(ProfileLoading());

    try {
      await deleteAddress(event.addressId);

      emit(const ProfileActionSuccess('Address deleted successfully'));

      final addresses = await getAddresses().first;
      emit(AddressesLoaded(addresses));
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }
}