import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/domain/repo/base_auth_repo.dart';

class LoginUseCase {
  final BaseAuthRepo baseAuthRepo;

  LoginUseCase(this.baseAuthRepo);
  Future<Either<Failure, String>> call({
    required String email,
    required String password,
  }) async {
    return await baseAuthRepo.login(emailAddress: email, password: password);
  }
}
