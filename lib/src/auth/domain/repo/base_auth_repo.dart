import 'package:quickmind_app/core/index.dart';

abstract class BaseAuthRepo {
  Future<Either<Failure, String>> login({
    required String emailAddress,
    required String password,
  });
  Future<Either<Failure, String>> register({
    required String emailAddress,
    required String password,
    required String fName,
    required String lName,
    required String phoneNumber,
  });
  Future<Either<Failure, String>> forgetPassword({
    required String emailAddress,
  });
}
