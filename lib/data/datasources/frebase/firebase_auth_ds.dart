import 'package:firebase_auth/firebase_auth.dart';
import 'package:vartalap/domain/entities/user.dart';
import 'package:vartalap/domain/repositeries/auth_repository.dart';

/// Firebase implementation of [AuthRepository].
class FirebaseAuthDataSource implements AuthRepository {
  final FirebaseAuth _firebaseAuth;

  FirebaseAuthDataSource({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  // ── Helpers ───────────────────────────────────────────────────────────────

  AppUser _fromFirebaseUser(User user) => AppUser(
        uid: user.uid,
        phoneNumber: user.phoneNumber ?? '',
        displayName: user.displayName,
        photoUrl: user.photoURL,
      );

  // ── AuthRepository ────────────────────────────────────────────────────────

  @override
  Stream<AppUser?> get authStateChanges =>
      _firebaseAuth.authStateChanges().map(
            (user) => user == null ? null : _fromFirebaseUser(user),
          );

  @override
  AppUser? get currentUser {
    final user = _firebaseAuth.currentUser;
    return user == null ? null : _fromFirebaseUser(user);
  }

  @override
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(String verificationId) onCodeSent,
    required void Function(Exception e) onError,
  }) async {
    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      // Auto-retrieval timeout (Android only — instant verification on emulator)
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        // Android auto-verification: sign in immediately
        try {
          await _firebaseAuth.signInWithCredential(credential);
        } catch (e) {
          onError(Exception(e.toString()));
        }
      },
      verificationFailed: (FirebaseAuthException e) {
        onError(Exception(e.message ?? 'Verification failed'));
      },
      codeSent: (String verificationId, int? resendToken) {
        onCodeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  @override
  Future<AppUser> verifyOtp({
    required String verificationId,
    required String otp,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: otp,
    );
    final userCredential =
        await _firebaseAuth.signInWithCredential(credential);
    final user = userCredential.user;
    if (user == null) throw Exception('Sign-in succeeded but user is null');
    return _fromFirebaseUser(user);
  }

  @override
  Future<void> signOut() => _firebaseAuth.signOut();
}

