import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/domain/repo/base_auth_repo.dart';

class ForgetPasswordUseCase {
  final BaseAuthRepo baseAuthRepo;

  ForgetPasswordUseCase(this.baseAuthRepo);
  Future<Either<Failure, String>> call({required String emailAddress}) async {
    return await baseAuthRepo.forgetPassword(emailAddress: emailAddress);
  }
}
