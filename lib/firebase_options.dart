
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDyrlNrGhB_hXDBuauhYRP0XMHtnENa4gQ',
    appId: '1:233483532233:web:fbb8c49d480d8ca2fe9a18',
    messagingSenderId: '233483532233',
    projectId: 'shopmate-c54ae',
    authDomain: 'shopmate-c54ae.firebaseapp.com',
    storageBucket: 'shopmate-c54ae.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC-nieFYDQLydnN3MsPrgBxgQsRUkkjW7o',
    appId: '1:233483532233:android:9629d7163eb6b244fe9a18',
    messagingSenderId: '233483532233',
    projectId: 'shopmate-c54ae',
    storageBucket: 'shopmate-c54ae.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBdVrT5GCSN5BoNC-Y1ALucnIm31Akkigg',
    appId: '1:233483532233:ios:00edd538e7c854d0fe9a18',
    messagingSenderId: '233483532233',
    projectId: 'shopmate-c54ae',
    storageBucket: 'shopmate-c54ae.firebasestorage.app',
    iosBundleId: 'com.example.shopmate',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBdVrT5GCSN5BoNC-Y1ALucnIm31Akkigg',
    appId: '1:233483532233:ios:00edd538e7c854d0fe9a18',
    messagingSenderId: '233483532233',
    projectId: 'shopmate-c54ae',
    storageBucket: 'shopmate-c54ae.firebasestorage.app',
    iosBundleId: 'com.example.shopmate',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDyrlNrGhB_hXDBuauhYRP0XMHtnENa4gQ',
    appId: '1:233483532233:web:8e03e988965e7939fe9a18',
    messagingSenderId: '233483532233',
    projectId: 'shopmate-c54ae',
    authDomain: 'shopmate-c54ae.firebaseapp.com',
    storageBucket: 'shopmate-c54ae.firebasestorage.app',
  );
}
