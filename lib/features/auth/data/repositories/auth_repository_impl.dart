import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:jobspot/features/auth/data/datasource/auth_firebase_datasource.dart';
import 'package:jobspot/features/auth/domain/entities/user_entity.dart';
import 'package:jobspot/features/auth/domain/repositories/auth_repository.dart';
import 'package:jobspot/features/auth/data/models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthFirebaseDatasource _dataSource;

  AuthRepositoryImpl({AuthFirebaseDatasource? dataSource})
      : _dataSource = dataSource ?? AuthFirebaseDatasource();

  @override
  Stream<UserEntity?> get authStateChanges {
    return _dataSource.authStateChanges.map((firebaseUser) {
      if (firebaseUser == null) return null;
      return UserModel.fromFirebaseUser(firebaseUser);
    });
  }

  @override
  Future<UserEntity> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      return await _dataSource.signUpWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
      );
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(_translateFirebaseError(e.code, e.message));
    } catch (e) {
      throw Exception('Đã xảy ra lỗi không mong muốn khi đăng ký.');
    }
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _dataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(_translateFirebaseError(e.code, e.message));
    } catch (e) {
      throw Exception('Đã xảy ra lỗi không mong muốn khi đăng nhập.');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _dataSource.signOut();
    } catch (e) {
      throw Exception('Đã xảy ra lỗi khi đăng xuất.');
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await _dataSource.sendPasswordResetEmail(email: email);
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(_translateFirebaseError(e.code, e.message));
    } catch (e) {
      throw Exception('Đã xảy ra lỗi không mong muốn khi đặt lại mật khẩu.');
    }
  }

  /// Map Firebase error codes to user-friendly Vietnamese messages
  String _translateFirebaseError(String code, String? defaultMessage) {
    switch (code) {
      case 'invalid-email':
        return 'Địa chỉ email không hợp lệ.';
      case 'user-disabled':
        return 'Tài khoản này đã bị khóa.';
      case 'user-not-found':
        // Note: Firebase thường KHÔNG throw lỗi này cho sendPasswordResetEmail
        // vì lý do bảo mật (không tiết lộ email nào tồn tại hay không).
        // Lỗi này chủ yếu xảy ra khi đăng nhập.
        return 'Không tìm thấy tài khoản với email này.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email hoặc mật khẩu không chính xác.';
      case 'email-already-in-use':
        return 'Địa chỉ email này đã được đăng ký sử dụng.';
      case 'weak-password':
        return 'Mật khẩu quá yếu (yêu cầu ít nhất 6 ký tự).';
      case 'network-request-failed':
        return 'Lỗi kết nối mạng. Vui lòng kiểm tra lại kết nối Internet.';
      case 'too-many-requests':
        return 'Bạn đã thử quá nhiều lần. Vui lòng đợi vài phút rồi thử lại.';
      default:
        return defaultMessage ?? 'Đã xảy ra lỗi hệ thống.';
    }
  }
}
