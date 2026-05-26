import 'package:jobspot/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  /// Stream to listen to auth state changes (logged in / logged out)
  Stream<UserEntity?> get authStateChanges;
  
  /// Register a new user
  Future<UserEntity> signUp({
    required String email,
    required String password,
    required String name,
  });

  /// Login an existing user
  Future<UserEntity> login({
    required String email,
    required String password,
  });

  /// Logout current user
  Future<void> logout();

  /// Request password reset link
  Future<void> resetPassword({required String email});
}
