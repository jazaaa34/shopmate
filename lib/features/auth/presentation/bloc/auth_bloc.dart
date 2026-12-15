
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/google_sign_in_user.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUser registerUser;
  final LoginUser loginUser;
  final LogoutUser logoutUser;
  final GoogleSignInUser googleSignInUser;

  AuthBloc({
    required this.registerUser,
    required this.loginUser,
    required this.logoutUser,
    required this.googleSignInUser,
  }) : super(AuthInitial()) {

    on<RegisterEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        await registerUser(event.email, event.password);
        emit(AuthSuccess('Registration successful'));
      } on FirebaseAuthException catch (e) {
        emit(AuthError(e.message ?? 'Registration failed'));
      } catch (e) {
        emit(AuthError('Something went wrong'));
      }
    });

    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        await loginUser(event.email, event.password);
        emit(AuthSuccess('Login successful'));
      } on FirebaseAuthException catch (e) {
        emit(AuthError(e.message ?? 'Login failed'));
      } catch (e) {
        emit(AuthError('Something went wrong'));
      }
    });

    on<GoogleLoginEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        await googleSignInUser();
        emit(AuthSuccess('Google login successful'));
      } on FirebaseAuthException catch (e) {
        emit(AuthError(e.message ?? 'Google login failed'));
      } catch (e) {
        emit(AuthError('Google login failed: $e'));
      }
    });

    on<LogoutEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        await logoutUser();
        emit(AuthLoggedOut());
      } catch (e) {
        emit(AuthError('Logout failed'));
      }
    });
  }
}
