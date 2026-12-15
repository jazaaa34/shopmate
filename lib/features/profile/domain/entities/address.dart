import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final String id;
  final String fullName;
  final String phone;
  final String houseNumber;
  final String street;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final bool isDefault;

  const Address({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.houseNumber,
    required this.street,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    this.isDefault = false,
  });

  @override
  List<Object?> get props => [
    id,
    fullName,
    phone,
    houseNumber,
    street,
    city,
    state,
    postalCode,
    country,
    isDefault,
  ];
}