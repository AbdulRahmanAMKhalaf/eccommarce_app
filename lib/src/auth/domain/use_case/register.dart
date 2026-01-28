import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/domain/repo/base_auth_repo.dart';

class RegisterUseCase {
  final BaseAuthRepo baseAuthRepo;

  RegisterUseCase(this.baseAuthRepo);
  Future<Either<Failure, String>> call({
    required String email,
    required String password,
    required String fName,
    required String lName,
    required phoneNumber,
  }) async {
    return await baseAuthRepo.register(
      emailAddress: email,
      password: password,
      fName: fName,
      lName: lName,
      phoneNumber: phoneNumber,
    );
  }
}
