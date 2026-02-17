import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../providers/auth_providers.dart';

// Estados para el controlador de autenticación
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final UserEntity? user;
  final String? errorMessage;

  AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserEntity? user,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class AuthController extends StateNotifier<AuthState> {
  final SignInUseCase signInUseCase;
  final SignOutUseCase signOutUseCase;

  AuthController({
    required this.signInUseCase,
    required this.signOutUseCase,
  }) : super(AuthState());

  // Actualizar estado de autenticación
  void updateAuthState({
    required AuthStatus status,
    UserEntity? user,
    String? errorMessage,
  }) {
    state = state.copyWith(
      status: status,
      user: user,
      errorMessage: errorMessage,
    );
  }

  // Iniciar sesión con email y contraseña
  Future<void> signIn(String email, String password) async {
    try {
      updateAuthState(status: AuthStatus.loading);
      final user = await signInUseCase.execute(email, password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', jsonEncode(user.toJson()));
      updateAuthState(
        status: AuthStatus.authenticated,
        user: user,
      );
    } catch (e) {
      updateAuthState(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  // Cargar usuario desde SharedPreferences
  Future<void> loadUser() async {
    try {
      updateAuthState(status: AuthStatus.loading);
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user');
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        final user = UserEntity.fromJson(userMap);
        updateAuthState(status: AuthStatus.authenticated, user: user);
      } else {
        updateAuthState(status: AuthStatus.unauthenticated);
      }
    } catch (e) {
      updateAuthState(status: AuthStatus.unauthenticated);
    }
  }

  // Cerrar sesión
  Future<void> signOut() async {
    try {
      updateAuthState(status: AuthStatus.loading);
      await signOutUseCase.execute();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user');
      updateAuthState(status: AuthStatus.unauthenticated);
    } catch (e) {
      updateAuthState(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
  }
}

// Controlador de autenticación con Riverpod
final authControllerProvider = StateNotifierProvider<AuthController, AuthState>((ref) {
  final signInUseCase = ref.watch(signInUseCaseProvider);
  final signOutUseCase = ref.watch(signOutUseCaseProvider);
  
  return AuthController(
    signInUseCase: signInUseCase,
    signOutUseCase: signOutUseCase,
  );
});