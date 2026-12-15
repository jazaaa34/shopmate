
import 'package:firebase_auth/firebase_auth.dart';

import '../repositories/auth_repository.dart';

class GoogleSignInUser {
  final AuthRepository repository;

  GoogleSignInUser(this.repository);

  Future<UserCredential> call() {
    return repository.signInWithGoogle();
  }
}
