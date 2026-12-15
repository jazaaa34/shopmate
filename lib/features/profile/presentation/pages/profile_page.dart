
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

import 'edit_profile_page.dart';
import 'address_page.dart';
import 'settings_page.dart';

import 'package:shopmate/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:shopmate/features/auth/presentation/bloc/auth_event.dart';
import 'package:shopmate/features/auth/presentation/bloc/auth_state.dart';
import '../../../orders/presentation/pages/order_history.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  @override
  void initState() {
    super.initState();

    debugPrint('PROFILE PAGE CREATED');

    context.read<ProfileBloc>().add(LoadProfileEvent());
  }


  Future<void> _confirmLogout() async {
    final authBloc = context.read<AuthBloc>();

    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (shouldLogout == true) {
      authBloc.add(LogoutEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOut) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            '/login',
                (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile'),
          centerTitle: true,
        ),

        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {

            if (state is ProfileLoading) {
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
                          LoadProfileEvent(),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is ProfileLoaded ||
                (state is AddressesLoaded && state.profile != null)) {
              final profile = state is ProfileLoaded
                  ? state.profile
                  : (state as AddressesLoaded).profile!;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    const CircleAvatar(
                      radius: 50,
                      child: Icon(
                        Icons.person,
                        size: 55,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      profile.name.isEmpty
                          ? 'Your Name'
                          : profile.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      profile.email,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 30),


                    _buildProfileTile(
                      icon: Icons.person_outline,
                      title: 'Account Details',
                      subtitle: 'Manage your personal information',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProfilePage(
                              profile: profile,
                            ),
                          ),
                        );
                      },
                    ),


                    _buildProfileTile(
                      icon: Icons.location_on_outlined,
                      title: 'Shipping Addresses',
                      subtitle: 'Manage your delivery addresses',
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider<ProfileBloc>.value(
                              value: context.read<ProfileBloc>(),
                              child: const AddressPage(),
                            ),
                          ),
                        );

                        if (!context.mounted) return;

                        context.read<ProfileBloc>().add(LoadProfileEvent());
                      },
                    ),


                    _buildProfileTile(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      subtitle: 'App preferences and notifications',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsPage(),
                          ),
                        );
                      },
                    ),

                    _buildProfileTile(
                      icon: Icons.shopping_bag_outlined,
                      title: 'My Orders',
                      subtitle: 'View your order history',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const OrderHistoryPage(),
                          ),
                        );
                      },
                    ),


                    _buildProfileTile(
                      icon: Icons.logout,
                      title: 'Logout',
                      subtitle: 'Sign out of your account',
                      onTap: _confirmLogout,
                    ),
                  ],
                ),
              );
            }

            return const Center(
              child: CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }


  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
