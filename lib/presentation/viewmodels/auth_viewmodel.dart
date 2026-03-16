import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vartalap/core/utils/user_preferences.dart';
import 'package:vartalap/domain/usecases/send_otp.dart';
import 'package:vartalap/domain/usecases/sign_out.dart';
import 'package:vartalap/domain/usecases/verify_otp.dart';
import 'package:vartalap/presentation/viewmodels/auth_state.dart';

class AuthViewModel extends StateNotifier<AuthState> {
  final SendOtpUseCase _sendOtp;
  final VerifyOtpUseCase _verifyOtp;
  final SignOutUseCase _signOut;

  AuthViewModel({
    required SendOtpUseCase sendOtp,
    required VerifyOtpUseCase verifyOtp,
    required SignOutUseCase signOut,
  })  : _sendOtp = sendOtp,
        _verifyOtp = verifyOtp,
        _signOut = signOut,
        super(const AuthInitial());

  // ── Send OTP ──────────────────────────────────────────────────────────────

  Future<void> sendOtp(String phoneNumber) async {
    state = const AuthLoading();
    await _sendOtp(
      phoneNumber: phoneNumber,
      onCodeSent: (verificationId) {
        state = AuthCodeSent(
          verificationId: verificationId,
          phoneNumber: phoneNumber,
        );
      },
      onError: (e) {
        state = AuthError(e.toString().replaceFirst('Exception: ', ''));
      },
    );
  }

  // ── Verify OTP ────────────────────────────────────────────────────────────

  Future<void> verifyOtp(String verificationId, String otp) async {
    state = const AuthLoading();
    try {
      final user = await _verifyOtp(
        verificationId: verificationId,
        otp: otp,
      );
      state = AuthAuthenticated(user);
    } catch (e) {
      state = AuthError(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  // ── Sign Out ──────────────────────────────────────────────────────────────

  Future<void> signOut() async {
    await _signOut();
    await UserPreferences.clearAll();
    state = const AuthInitial();
  }

  /// Clears a previous error so the UI can allow retrying.
  void clearError() => state = const AuthInitial();
}

