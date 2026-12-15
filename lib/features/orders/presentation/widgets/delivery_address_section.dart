
import 'package:flutter/material.dart';

import '../../../profile/domain/entities/address.dart';
import '../../../profile/presentation/bloc/profile_state.dart';

class DeliveryAddressSection extends StatelessWidget {
  final ProfileState profileState;
  final String? selectedAddressId;
  final String manualAddressId;
  final TextEditingController addressController;
  final ValueChanged<String?> onAddressChanged;
  final String Function(Address address) formatAddress;

  const DeliveryAddressSection({
    super.key,
    required this.profileState,
    required this.selectedAddressId,
    required this.manualAddressId,
    required this.addressController,
    required this.onAddressChanged,
    required this.formatAddress,
  });

  @override
  Widget build(BuildContext context) {
    if (profileState is ProfileLoading ||
        profileState is ProfileInitial) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final state = profileState;

    if (state is AddressesLoaded) {
      final addresses = state.addresses;

      if (addresses.isEmpty) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'No saved addresses found. Enter your delivery address.',
            ),
            const SizedBox(height: 12),
            _manualAddressField(),
          ],
        );
      }

      final selectedValue =
      addresses.any((address) => address.id == selectedAddressId) ||
          selectedAddressId == manualAddressId
          ? selectedAddressId
          : addresses.first.id;

      Address? selectedAddress;

      for (final address in addresses) {
        if (address.id == selectedValue) {
          selectedAddress = address;
          break;
        }
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButtonFormField<String>(
            initialValue: selectedValue,
            decoration: const InputDecoration(
              labelText: 'Choose delivery address',
              border: OutlineInputBorder(),
            ),
            items: [
              ...addresses.map(
                    (address) => DropdownMenuItem<String>(
                  value: address.id,
                  child: Text(
                    '${address.fullName} - ${address.city}'
                        '${address.isDefault ? ' (Default)' : ''}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DropdownMenuItem<String>(
                value: manualAddressId,
                child: Text('Enter a different address'),
              ),
            ],
            onChanged: onAddressChanged,
          ),

          const SizedBox(height: 12),

          if (selectedAddress != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          selectedAddress.fullName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (selectedAddress.isDefault)
                        const Chip(
                          label: Text('Default'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(formatAddress(selectedAddress)),
                ],
              ),
            ),

          if (selectedAddressId == manualAddressId)
            _manualAddressField(),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'No saved addresses found. Enter your delivery address.',
        ),
        const SizedBox(height: 12),
        _manualAddressField(),
      ],
    );
  }

  Widget _manualAddressField() {
    return TextField(
      controller: addressController,
      maxLines: 3,
      decoration: const InputDecoration(
        hintText: 'Enter your full delivery address',
        border: OutlineInputBorder(),
      ),
    );
  }
}
