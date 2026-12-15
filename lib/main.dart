import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'injection_container.dart' as di;
import 'app/app.dart';
import 'firebase_options.dart';
import 'core/theme/theme_cubit.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'core/notifications/notification_service.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(

    options: DefaultFirebaseOptions.currentPlatform,
  );
  if (kIsWeb) {
    await FirebaseAuth.instance.setPersistence(
      Persistence.LOCAL,
    );
  }

  if (!kIsWeb) {
    await FirebaseAppCheck.instance.activate(
      providerAndroid: const AndroidDebugProvider(
        debugToken: '451b12ec-2fac-4fcf-91ad-c34d5eb6aae4',
      ),
    );
  }

  await di.init();
  await NotificationService().initialize();

  runApp(
    BlocProvider<ThemeCubit>(
      create: (context) => ThemeCubit(),
      child: const ShopMateApp(),
    ),
  );
}