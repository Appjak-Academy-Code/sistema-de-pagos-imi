import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class GetAuthStateUseCase {
  final AuthRepository repository;

  GetAuthStateUseCase(this.repository);

  Stream<UserEntity> execute() {
    return repository.authStateChanges;
  }
}