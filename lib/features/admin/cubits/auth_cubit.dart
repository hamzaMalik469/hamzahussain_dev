// File: lib/features/admin/cubits/auth_cubit.dart

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/services/auth_service.dart';

// ── Auth States ───────────────────────────────────────
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final String email;
  AuthAuthenticated({required this.email});

  @override
  List<Object?> get props => [email];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ── Auth Cubit ────────────────────────────────────────
class AuthCubit extends Cubit<AuthState> {
  final AuthService authService;

  AuthCubit({required this.authService}) : super(AuthInitial()) {
    _checkAuthState();
  }

  bool get isLoggedIn => authService.isLoggedIn;

  void _checkAuthState() {
    if (authService.isLoggedIn) {
      emit(AuthAuthenticated(email: authService.currentUser!.email!));
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      await authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(AuthAuthenticated(email: email));
    } catch (e) {
      final message = e.toString().contains('firebase_auth')
          ? authService.parseAuthError(e as dynamic)
          : 'Login failed. Please try again.';
      emit(AuthError(message: message));
    }
  }

  Future<void> signOut() async {
    await authService.signOut();
    emit(AuthUnauthenticated());
  }
}
