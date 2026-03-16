import 'package:vartalap/domain/entities/user.dart';

/// Represents all possible states of the auth flow.
sealed class AuthState {
  const AuthState();
}

/// Initial / idle state.
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Waiting for the OTP SMS / verifying credential.
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// OTP has been sent — we're waiting for the user to enter it.
class AuthCodeSent extends AuthState {
  final String verificationId;
  final String phoneNumber;
  const AuthCodeSent({
    required this.verificationId,
    required this.phoneNumber,
  });
}

/// User is fully authenticated.
class AuthAuthenticated extends AuthState {
  final AppUser user;
  const AuthAuthenticated(this.user);
}

/// Something went wrong.
class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

