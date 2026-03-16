import 'package:vartalap/domain/entities/user.dart';
import 'package:vartalap/domain/repositeries/auth_repository.dart';

class VerifyOtpUseCase {
  final AuthRepository _repository;
  const VerifyOtpUseCase(this._repository);

  Future<AppUser> call({
    required String verificationId,
    required String otp,
  }) {
    return _repository.verifyOtp(
      verificationId: verificationId,
      otp: otp,
    );
  }
}

