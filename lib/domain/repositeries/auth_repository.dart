import 'package:vartalap/domain/entities/user.dart';

/// Abstract auth contract — the domain layer only talks to this.
abstract class AuthRepository {
  /// Stream of the currently signed-in user (null when signed out).
  Stream<AppUser?> get authStateChanges;

  /// Returns the currently signed-in user, or null.
  AppUser? get currentUser;

  /// Sends an OTP to [phoneNumber].
  /// [onCodeSent] is called with the verificationId once the SMS is dispatched.
  /// [onError] is called on failure.
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(String verificationId) onCodeSent,
    required void Function(Exception e) onError,
  });

  /// Verifies [otp] against [verificationId] and signs the user in.
  /// Returns the signed-in [AppUser].
  Future<AppUser> verifyOtp({
    required String verificationId,
    required String otp,
  });

  /// Signs the current user out.
  Future<void> signOut();
}

