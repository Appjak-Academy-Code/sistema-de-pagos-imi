import '../entities/user_entity.dart';

abstract class AuthRepository {
  // Stream para escuchar cambios en el estado de autenticación
  Stream<UserEntity> get authStateChanges;
  
  // Obtener usuario actual
  UserEntity get currentUser;
  
  // Iniciar sesión con email y contraseña
  Future<UserEntity> signInWithEmailAndPassword(String email, String password);
  
  // Cerrar sesión
  Future<void> signOut();
}