
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/address.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class AddressPage extends StatefulWidget {
  const AddressPage({super.key});

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(LoadAddressesEvent());
  }


  Future<void> _deleteAddress(String id) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Address'),
          content: const Text(
            'Are you sure you want to delete this address?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (shouldDelete == true) {
      context.read<ProfileBloc>().add(
        DeleteAddressEvent(id),
      );
    }
  }


  void _showAddressForm({Address? existingAddress}) {
    final nameController = TextEditingController(
      text: existingAddress?.fullName ?? '',
    );

    final phoneController = TextEditingController(
      text: existingAddress?.phone ?? '',
    );

    final houseController = TextEditingController(
      text: existingAddress?.houseNumber ?? '',
    );

    final streetController = TextEditingController(
      text: existingAddress?.street ?? '',
    );

    final cityController = TextEditingController(
      text: existingAddress?.city ?? '',
    );

    final stateController = TextEditingController(
      text: existingAddress?.state ?? '',
    );

    final postalController = TextEditingController(
      text: existingAddress?.postalCode ?? '',
    );

    final countryController = TextEditingController(
      text: existingAddress?.country ?? 'India',
    );

    bool isDefault = existingAddress?.isDefault ?? false;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                existingAddress == null
                    ? 'Add New Address'
                    : 'Edit Address',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _addressField(nameController, 'Full Name'),
                    _addressField(phoneController, 'Phone Number'),
                    _addressField(
                      houseController,
                      'House / Flat Number',
                    ),
                    _addressField(streetController, 'Street'),
                    _addressField(cityController, 'City'),
                    _addressField(stateController, 'State'),
                    _addressField(postalController, 'Postal Code'),
                    _addressField(countryController, 'Country'),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Set as default address'),
                      value: isDefault,
                      onChanged: (value) {
                        setDialogState(() {
                          isDefault = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final controllers = [
                      nameController,
                      phoneController,
                      houseController,
                      streetController,
                      cityController,
                      stateController,
                      postalController,
                      countryController,
                    ];

                    if (controllers.any(
                          (controller) =>
                      controller.text.trim().isEmpty,
                    )) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill in all fields'),
                        ),
                      );
                      return;
                    }

                    final address = Address(
                      id: existingAddress?.id ??
                          DateTime.now()
                              .microsecondsSinceEpoch
                              .toString(),
                      fullName: nameController.text.trim(),
                      phone: phoneController.text.trim(),
                      houseNumber: houseController.text.trim(),
                      street: streetController.text.trim(),
                      city: cityController.text.trim(),
                      state: stateController.text.trim(),
                      postalCode: postalController.text.trim(),
                      country: countryController.text.trim(),
                      isDefault: isDefault,
                    );

                    context.read<ProfileBloc>().add(
                      SaveAddressEvent(address),
                    );

                    Navigator.pop(dialogContext);
                  },
                  child: Text(
                    existingAddress == null
                        ? 'Save Address'
                        : 'Update Address',
                  ),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      nameController.dispose();
      phoneController.dispose();
      houseController.dispose();
      streetController.dispose();
      cityController.dispose();
      stateController.dispose();
      postalController.dispose();
      countryController.dispose();
    });
  }


  Widget _addressField(
      TextEditingController controller,
      String label,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileActionSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }

        if (state is ProfileFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Shipping Addresses'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddressForm(),
          child: const Icon(Icons.add),
        ),
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading ||
                state is ProfileInitial) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is ProfileFailure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ProfileBloc>().add(
                          LoadAddressesEvent(),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is AddressesLoaded) {
              if (state.addresses.isEmpty) {
                return const Center(
                  child: Text('No saved addresses yet'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.addresses.length,
                itemBuilder: (context, index) {
                  final address = state.addresses[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(
                              Icons.location_on_outlined,
                            ),
                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    address.fullName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                if (address.isDefault)
                                  const Chip(
                                    label: Text('Default'),
                                    avatar: Icon(
                                      Icons.check_circle,
                                      size: 16,
                                      color: Colors.green,
                                    ),
                                  ),
                              ],
                            ),
                            subtitle: Text(
                              '${address.houseNumber}, ${address.street}\n'
                                  '${address.city}, ${address.state} - '
                                  '${address.postalCode}\n'
                                  '${address.country}\n'
                                  'Phone: ${address.phone}',
                            ),
                            isThreeLine: true,
                          ),

                          const Divider(),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (!address.isDefault)
                                TextButton.icon(
                                  onPressed: () {
                                    final updatedAddress = Address(
                                      id: address.id,
                                      fullName: address.fullName,
                                      phone: address.phone,
                                      houseNumber: address.houseNumber,
                                      street: address.street,
                                      city: address.city,
                                      state: address.state,
                                      postalCode: address.postalCode,
                                      country: address.country,
                                      isDefault: true,
                                    );

                                    context.read<ProfileBloc>().add(
                                      SaveAddressEvent(
                                        updatedAddress,
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.check_circle_outline,
                                  ),
                                  label: const Text('Set Default'),
                                ),
                              TextButton.icon(
                                onPressed: () {
                                  _showAddressForm(
                                    existingAddress: address,
                                  );
                                },
                                icon: const Icon(Icons.edit_outlined),
                                label: const Text('Edit'),
                              ),
                              IconButton(
                                onPressed: () {
                                  _deleteAddress(address.id);
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                tooltip: 'Delete address',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            return const Center(
              child: Text('Loading addresses...'),
            );
          },
        ),
      ),
    );
  }
}
