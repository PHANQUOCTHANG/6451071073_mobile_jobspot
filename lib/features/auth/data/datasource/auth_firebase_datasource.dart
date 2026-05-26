import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:jobspot/features/auth/data/models/user_model.dart';

class AuthFirebaseDatasource {
  final firebase.FirebaseAuth _firebaseAuth;

  AuthFirebaseDatasource({firebase.FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? firebase.FirebaseAuth.instance;

  /// Stream of firebase User state changes
  Stream<firebase.User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// Sign up with email, password, and update display name
  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user == null) {
        throw firebase.FirebaseAuthException(
          code: 'user-null',
          message: 'Không thể tạo tài khoản.',
        );
      }

      // Update the display name
      await credential.user!.updateDisplayName(name);
      await credential.user!.reload();
      
      final updatedUser = _firebaseAuth.currentUser;
      return UserModel.fromFirebaseUser(updatedUser ?? credential.user!);
    } catch (e) {
      rethrow;
    }
  }

  /// Sign in with email and password
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user == null) {
        throw firebase.FirebaseAuthException(
          code: 'user-null',
          message: 'Không thể đăng nhập.',
        );
      }
      
      return UserModel.fromFirebaseUser(credential.user!);
    } catch (e) {
      rethrow;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  /// Send password reset email
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }
}
