import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/data/data_src/base_settings_data_src.dart';
import 'package:quickmind_app/src/settings/data/model/user/user_model.dart';
import 'package:quickmind_app/src/settings/domain/entities/user_entity.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class SettingsDataRepo implements BaseSettingsRepo {
  final BaseSettingsDataSrc baseSettingsDataSrc;

  SettingsDataRepo(this.baseSettingsDataSrc);
  @override
  Future<Either<Failure, bool>> activateNotifications() async {
    try {
      final result = await baseSettingsDataSrc.activateNotifications();
      if (result == true) {
        return Right(true);
      } else {
        return Right(false);
      }
    } on FirebaseException catch (e) {
      return Left(
        FirebaseFailure(
          e.message ?? 'Error while (De)activate pushing notifications',
        ),
      );
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    try {
      await baseSettingsDataSrc.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      );
      return Right('Update password successfully');
    } on FirebaseAuthException catch (e) {
      return Left(
        FirebaseFailure(
          e.message ?? 'Error in auth firebase while update password',
        ),
      );
    } on FirebaseException catch (e) {
      return Left(
        FirebaseFailure(e.message ?? 'Error in firebase while update password'),
      );
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> deleteAccount() async {
    try {
      await baseSettingsDataSrc.deleteAccount();
      return Right('Delete account successfully');
    } on FirebaseAuthException catch (e) {
      return Left(
        FirebaseFailure(
          e.message ?? 'Error in auth firebase while delete account',
        ),
      );
    } on FirebaseException catch (e) {
      return Left(
        FirebaseFailure(e.message ?? 'Error in fireabse while delete account'),
      );
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getInfo() async {
    try {
      final result = await baseSettingsDataSrc.getInfo();
      return Right(result.toEntity());
    } on FirebaseAuthException catch (e) {
      return Left(
        FirebaseFailure(
          e.message ?? 'Error in auth firebase while get information',
        ),
      );
    } on FirebaseException catch (e) {
      return Left(
        FirebaseFailure(e.message ?? 'Error in firebase while get user data'),
      );
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> logOut() async {
    try {
      await baseSettingsDataSrc.logOut();
      return Right('Signout successfully');
    } on FirebaseAuthException catch (e) {
      return Left(
        FirebaseFailure(e.message ?? 'Error in auth firebase while logout'),
      );
    } on FirebaseException catch (e) {
      return Left(
        FirebaseFailure(e.message ?? 'Error in firebase while logout'),
      );
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> updateInfo({
    String? emailAddress,
    String? phoneNumber,
    String? userName,
  }) async {
    try {
      await baseSettingsDataSrc.editInfo(
        emailAddress: emailAddress,
        phoneNumber: phoneNumber,
        userName: userName,
      );
      return Right('Update user information successfully');
    } on FirebaseAuthException catch (e) {
      return Left(
        FirebaseFailure(
          e.message ?? 'Error in auth firebase while update user information',
        ),
      );
    } on FirebaseException catch (e) {
      return Left(
        FirebaseFailure(
          e.message ?? 'Error in firebasewhile update user information',
        ),
      );
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
