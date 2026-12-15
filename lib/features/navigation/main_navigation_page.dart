
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../products/presentation/pages/product_page.dart';
import '../cart/presentation/pages/cart_page.dart';

import '../auth/presentation/bloc/auth_bloc.dart';
import '../auth/presentation/bloc/auth_event.dart';
import '../auth/presentation/bloc/auth_state.dart';
import '../home/presentation/pages/home_page.dart';
import '../cart/presentation/bloc/cart_bloc.dart';
import '../cart/presentation/bloc/cart_event.dart';
import '../wishlist/presentation/bloc/wishlist_bloc.dart';
import '../wishlist/presentation/bloc/wishlist_event.dart';
import '../wishlist/presentation/pages/wishlist_page.dart';
import '../profile/presentation/pages/profile_page.dart';
import '../../core/utils/responsive.dart';
import '../profile/presentation/bloc/profile_bloc.dart';
import '../profile/presentation/bloc/profile_event.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() =>
      _MainNavigationPageState();
}

class _MainNavigationPageState
    extends State<MainNavigationPage> {

  @override
  void initState() {
    super.initState();


    WidgetsBinding.instance.addPostFrameCallback((_) {

      context.read<CartBloc>().add(LoadCartEvent());


      context.read<WishlistBloc>().add(WatchWishlistEvent());
    });
  }

  int selectedIndex = 0;

  late final List<Widget> pages = [
    HomePage(
      onViewAll: () {
        setState(() {
          selectedIndex = 1;
        });
      },
    ),
    const ProductPage(),
    const WishlistPage(),
    const CartPage(),
    const ProfilePage(),
  ];

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.storefront_rounded,
    Icons.favorite_rounded,
    Icons.shopping_bag_rounded,
    Icons.person_rounded,
  ];

  final List<String> labels = [
    'Home',
    'Products',
    'Wishlist',
    'Cart',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Scaffold(
     body : Row(
       children: [
         if (!isMobile)
           NavigationRail(
        selectedIndex: selectedIndex,
      labelType: NavigationRailLabelType.all,
      onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
          },
      destinations: List.generate(icons.length,
          (index) => NavigationRailDestination(
              icon: Icon(icons[index]),
              label: Text(labels[index]),
            ),
          ),
      ),
         Expanded(
           child:IndexedStack(
             index: selectedIndex,
             children: pages,
           ),
         ),
       ],
     ),

        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushNamed(context, '/ai-assistant');
          },
          icon: const Icon(Icons.auto_awesome),
          label: const Text('Ask AI'),
        ),

      bottomNavigationBar: isMobile
          ? Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.5),
        blurRadius: 15,
        offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(icons.length, (index) {

            final isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });

                if (index == 4) {
                  context.read<ProfileBloc>().add(LoadProfileEvent());
                }
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.black.withValues(alpha: 0.5)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icons[index],
                      color: isSelected
                          ? Colors.indigo
                          : Colors.grey,
                      size: 24,
                    ),

                    if (isSelected) ...[
                      const SizedBox(height: 4),
                      Text(
                        labels[index],
                        style: const TextStyle(
                          color: Colors.indigo,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      )
          : null,
    );
  }
}



class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {


        if (state is AuthLoggedOut) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            '/login',
                (route) => false,
          );
        }


        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },

      builder: (context, state) {
        return Center(
          child: ElevatedButton.icon(
            onPressed: state is AuthLoading
                ? null
                : () {
              context.read<AuthBloc>().add(
                LogoutEvent(),
              );
            },
            icon: const Icon(Icons.logout),
            label: state is AuthLoading
                ? const Text('Logging out...')
                : const Text('Logout'),
          ),
        );
      },
    );
  }
}
