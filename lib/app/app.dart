
import 'package:flutter/material.dart';
import 'package:shopmate/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:shopmate/features/auth/presentation/pages/login_page.dart';
import 'routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopmate/injection_container.dart';
import '../features/products/presentation/bloc/product_bloc.dart';
import '../features/navigation/main_navigation_page.dart';
import '../features/cart/presentation/bloc/cart_bloc.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import 'package:shopmate/features/auth/presentation/pages/register_page.dart';

import '../features/vouchers/presentation/bloc/voucher_bloc.dart';
import 'package:shopmate/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import '../features/orders/presentation/bloc/order_bloc.dart';
import '../features/profile/presentation/bloc/profile_bloc.dart';

import '../core/theme/theme_cubit.dart';
import '../features/ai_assistant/presentation/pages/ai_assistant_page.dart';
import '../features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart';


class ShopMateApp extends StatelessWidget {
  const ShopMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider<CartBloc>(
            create: (context) => sl<CartBloc>(),
          ),
          BlocProvider<VoucherBloc>(
            create: (context) => sl<VoucherBloc>(),
          ),
          BlocProvider<WishlistBloc>(
            create: (context) => sl<WishlistBloc>(),
          ),
          BlocProvider<OrderBloc>(
            create: (context) => sl<OrderBloc>(),
          ),
          BlocProvider<ProfileBloc>(
            create: (context) => sl<ProfileBloc>(),
          ),
        ],
child: BlocBuilder<ThemeCubit, ThemeMode>(
builder: (context, themeMode) {
  return MaterialApp(
    title: 'ShopMate',
    debugShowCheckedModeBanner: false,

    themeMode: themeMode,

    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.indigo,
      brightness: Brightness.light,
    ),

    darkTheme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.indigo,
      brightness: Brightness.dark,
    ),

    initialRoute: AppRoutes.splash,


    routes: {
      AppRoutes.splash: (context) => const SplashPage(),

      AppRoutes.login: (context) =>
          BlocProvider(
            create: (context) => sl<AuthBloc>(),
            child: const LoginPage(),
          ),
      AppRoutes.register: (context) =>
          BlocProvider(
            create: (context) => sl<AuthBloc>(),
            child: const RegisterPage(),
          ),

      AppRoutes.home: (context) =>
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => sl<ProductBloc>(),
              ),
              BlocProvider(
                create: (context) => sl<AuthBloc>(),
              ),
            ],
            child: const MainNavigationPage(),
          ),

              AppRoutes.aiAssistant: (context) => BlocProvider<AiAssistantBloc>(
      create: (context) => sl<AiAssistantBloc>(),
  child: const AiAssistantPage(),
  ),

    },
  );
},
    ),
    );
  }
  }

