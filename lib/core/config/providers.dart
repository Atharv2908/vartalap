import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vartalap/data/datasources/frebase/firebase_auth_ds.dart';
import 'package:vartalap/data/repositeries_impl/auth_repository_impl.dart';
import 'package:vartalap/domain/repositeries/auth_repository.dart';
import 'package:vartalap/domain/usecases/send_otp.dart';
import 'package:vartalap/domain/usecases/sign_out.dart';
import 'package:vartalap/domain/usecases/verify_otp.dart';
import 'package:vartalap/domain/entities/user.dart';
import 'package:vartalap/presentation/viewmodels/auth_state.dart';
import 'package:vartalap/presentation/viewmodels/auth_viewmodel.dart';

// ── Firebase ──────────────────────────────────────────────────────────────────

final firebaseAuthProvider = Provider<FirebaseAuth>(
  (_) => FirebaseAuth.instance,
);

// ── Data layer ────────────────────────────────────────────────────────────────

final firebaseAuthDataSourceProvider = Provider<FirebaseAuthDataSource>(
  (ref) => FirebaseAuthDataSource(
    firebaseAuth: ref.watch(firebaseAuthProvider),
  ),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    ref.watch(firebaseAuthDataSourceProvider),
  ),
);

// ── Use cases ─────────────────────────────────────────────────────────────────

final sendOtpUseCaseProvider = Provider<SendOtpUseCase>(
  (ref) => SendOtpUseCase(ref.watch(authRepositoryProvider)),
);

final verifyOtpUseCaseProvider = Provider<VerifyOtpUseCase>(
  (ref) => VerifyOtpUseCase(ref.watch(authRepositoryProvider)),
);

final signOutUseCaseProvider = Provider<SignOutUseCase>(
  (ref) => SignOutUseCase(ref.watch(authRepositoryProvider)),
);

// ── ViewModel ─────────────────────────────────────────────────────────────────

final authViewModelProvider =
    StateNotifierProvider<AuthViewModel, AuthState>(
  (ref) => AuthViewModel(
    sendOtp: ref.watch(sendOtpUseCaseProvider),
    verifyOtp: ref.watch(verifyOtpUseCaseProvider),
    signOut: ref.watch(signOutUseCaseProvider),
  ),
);

// ── Auth state stream (for GoRouter redirect) ──────────────────────────────────

final authStateStreamProvider = StreamProvider<AppUser?>(
  (ref) => ref.watch(authRepositoryProvider).authStateChanges,
);

