import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/data/data_src/base_data_src.dart';
import 'package:quickmind_app/src/auth/domain/repo/base_auth_repo.dart';

class DataAuthRepo implements BaseAuthRepo {
  final BaseAuthDataSrc baseAuthDataSrc;

  DataAuthRepo(this.baseAuthDataSrc);

  @override
  Future<Either<Failure, String>> forgetPassword({
    required String emailAddress,
  }) async {
    try {
      await baseAuthDataSrc.forgetPassword(emailAddress: emailAddress);
      return Right('Send reset link to $emailAddress pleasae check your email');
    } on FirebaseAuthException catch (e) {
      return Left(
        FirebaseFailure(e.message ?? 'Field to send reset password link'),
      );
    } catch (e) {
      return Left(FirebaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> login({
    required String emailAddress,
    required String password,
  }) async {
    try {
      await baseAuthDataSrc.login(email: emailAddress, password: password);
      return Right('Welcome back $emailAddress to QuickMind');
    } on FirebaseAuthException catch (e) {
      return Left(FirebaseFailure(e.message ?? 'Field to login'));
    } catch (e) {
      return Left(FirebaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> register({
    required String emailAddress,
    required String password,
    required String fName,
    required String lName,
    required String phoneNumber,
  }) async {
    try {
      await baseAuthDataSrc.register(
        email: emailAddress,
        fName: fName,
        lName: lName,
        password: password,
        phoneNumber: phoneNumber,
      );
      return Right(
        'Created Account Successfully to QuickMind by $emailAddress',
      );
    } on FirebaseAuthException catch (e) {
      return Left(FirebaseFailure(e.message ?? "Failed to register"));
    } catch (e) {
      return Left(FirebaseFailure(e.toString()));
    }
  }
}
