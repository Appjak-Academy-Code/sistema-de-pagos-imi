import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../datasources/auth_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Stream<UserEntity> get authStateChanges => 
      _authService.authStateChanges.map((user) => 
          user != null ? UserModel.fromFirebase(user) : UserEntity.empty);

  @override
  UserEntity get currentUser {
    final user = _authService.currentUser;
    return user != null ? UserModel.fromFirebase(user) : UserEntity.empty;
  }

  @override
  Future<UserEntity> signInWithEmailAndPassword(String email, String password) async {
    try {
      final result = await _authService.signInWithEmailAndPassword(email, password);
      return UserModel.fromFirebase(result.user!);
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthExceptionToMessage(e);
    } catch (e) {
      throw Exception('Error al iniciar sesión: ${e.toString()}');
    }
  }

  @override
  Future<void> signOut() async {
    await _authService.signOut();
  }

  // Mapear excepciones de Firebase a mensajes más amigables
  String _mapFirebaseAuthExceptionToMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No se encontró ningún usuario con este correo electrónico.';
      case 'wrong-password':
        return 'Contraseña incorrecta.';
      case 'invalid-email':
        return 'El formato del correo electrónico no es válido.';
      case 'user-disabled':
        return 'Este usuario ha sido deshabilitado.';
      case 'too-many-requests':
        return 'Demasiados intentos fallidos. Inténtalo más tarde.';
      default:
        return 'Error de autenticación: ${e.message}';
    }
  }
}