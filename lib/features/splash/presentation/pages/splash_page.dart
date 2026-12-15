
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../app/routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    checkAuthentication();
  }

  Future<void> checkAuthentication() async {
    try {

      final User? user =
      await FirebaseAuth.instance.authStateChanges().first;

      debugPrint('========== AUTH DEBUG ==========');
      debugPrint('Current user: ${FirebaseAuth.instance.currentUser}');
      debugPrint('Auth state user: $user');
      debugPrint('User UID: ${user?.uid}');
      debugPrint('================================');



      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) return;

      if (user != null) {
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.home,
        );
      } else {
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.login,
        );
      }

    } catch (e) {
      debugPrint('Authentication error: $e');

      if (!mounted) return;

      Navigator.pushReplacementNamed(
        context,
        AppRoutes.login,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF252957),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shopping_bag_rounded,
              size: 85,
              color: Colors.white,
            ),

            const SizedBox(height: 20),

            const Text(
              'SHOPMATE',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 3,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Your Shopping Companion',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 35),

            const CircularProgressIndicator(
              color: Colors.white,
            ),

            const SizedBox(height: 15),

            const Text(
              'Checking authentication...',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
