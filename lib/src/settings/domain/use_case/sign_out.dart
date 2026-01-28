import 'package:dartz/dartz.dart';
import 'package:quickmind_app/core/failure/failure.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class SignOutUseCase {
  final BaseSettingsRepo baseSettingsRepo;

  const SignOutUseCase({required this.baseSettingsRepo});
  Future<Either<Failure, String>> call() async {
    return await baseSettingsRepo.logOut();
  }
}
