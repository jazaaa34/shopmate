
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<UserCredential> register(
      String email,
      String password,
      ) {
    return remoteDataSource.register(email, password);
  }

  @override
  Future<UserCredential> login(
      String email,
      String password,
      ) {
    return remoteDataSource.login(email, password);
  }

  @override
  Future<UserCredential> signInWithGoogle() {
    return remoteDataSource.signInWithGoogle();
  }

  @override
  Future<void> logout() {
    return remoteDataSource.logout();
  }

  @override
  User? get currentUser => remoteDataSource.currentUser;

  @override
  Stream<User?> get authStateChanges =>
      remoteDataSource.authStateChanges;
}
