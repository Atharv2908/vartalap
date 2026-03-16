import 'package:vartalap/data/datasources/frebase/firebase_auth_ds.dart';
import 'package:vartalap/domain/entities/user.dart';
import 'package:vartalap/domain/repositeries/auth_repository.dart';

/// Delegates entirely to [FirebaseAuthDataSource].
/// Exists as its own class so the datasource can be swapped in tests.
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource _dataSource;
  AuthRepositoryImpl(this._dataSource);

  @override
  Stream<AppUser?> get authStateChanges => _dataSource.authStateChanges;

  @override
  AppUser? get currentUser => _dataSource.currentUser;

  @override
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(String verificationId) onCodeSent,
    required void Function(Exception e) onError,
  }) =>
      _dataSource.sendOtp(
        phoneNumber: phoneNumber,
        onCodeSent: onCodeSent,
        onError: onError,
      );

  @override
  Future<AppUser> verifyOtp({
    required String verificationId,
    required String otp,
  }) =>
      _dataSource.verifyOtp(verificationId: verificationId, otp: otp);

  @override
  Future<void> signOut() => _dataSource.signOut();
}

