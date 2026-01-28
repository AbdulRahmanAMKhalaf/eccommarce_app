import 'package:flutter/widgets.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/data/data_src/base_settings_data_src.dart';
import 'package:quickmind_app/src/settings/data/model/user/user_model.dart';

class SettingsDataSrc implements BaseSettingsDataSrc {
  @override
  Future<bool> activateNotifications() async {
    try {
      if (locator<CacheHelper>().getBoolData('isEnabled') == true) {
        await locator<FirebaseMessaging>().deleteToken();
        locator<CacheHelper>().setData('isEnabled', false) ;
        return false;
      } else {
        await locator<NotificationService>().init(
          navigatorKey: locator<GlobalKey<NavigatorState>>(),
        );
        locator<CacheHelper>().setData('isEnabled', true) ;
        return true;
      }
    } on FirebaseException catch (e) {
      throw e.message ?? "Error in firebase while (de)activate notifications";
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<String> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    final user = locator<FirebaseAuth>().currentUser;
    if (user == null) throw FirebaseFailure('No user signed in.');
    if (newPassword != confirmNewPassword) {
      throw Failure('Passwords do not match.');
    }

    try {
      try {
        await user.updatePassword(newPassword);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'requires-recent-login') {
          // Re-authenticate
          final cred = EmailAuthProvider.credential(
            email: user.email ?? "",
            password: oldPassword,
          );
          await user.reauthenticateWithCredential(cred);
          await user.updatePassword(newPassword);
        } else {
          throw Exception(e.message ?? "Password update error");
        }
      }
      return 'Password updated successfully';
    } on FirebaseAuthException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error in firebase auth while update password',
      );
    } on FirebaseException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error in firebase while update password',
      );
    } on Exception catch (e) {
      throw Failure(e.toString());
    }
  }

  @override
  Future<String> editInfo({
    String? emailAddress,
    String? userName,
    String? phoneNumber,
  }) async {
    try {
      final user = locator<FirebaseAuth>().currentUser;
      if (user != null) {
        if (userName != null && userName.isNotEmpty) {
          await user.updateDisplayName(userName);
        }
        if (emailAddress != null && emailAddress.isNotEmpty) {
          await user.verifyBeforeUpdateEmail(emailAddress);
        }
        if (phoneNumber != null && phoneNumber.isNotEmpty) {
          // final credential=await PhoneAuthProvider.credentialFromToken(token);
          // await user.updatePhoneNumber(phoneCredential)
        }
        return 'Update Data Successfully';
      } else {
        throw FirebaseFailure('No user signed in.');
      }
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Error in firebase auth while update user information';
    } on FirebaseException catch (e) {
      throw e.message ?? 'Error in fireabse  while update user information';
    } on Exception catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<UserModel> getInfo() async {
    try {
      final user = locator<FirebaseAuth>().currentUser;
      if (user != null && user.uid.isNotEmpty) {
        return UserModel(
          name: user.displayName ?? 'Not Avaliable',
          phoneNumber: user.phoneNumber ?? 'Not Avaliable',
          email: user.email ?? 'Not Avaliable',
        );
      } else {
        throw Failure('The user does not found');
      }
    } on FirebaseAuthException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error while retrieving information of user',
      );
    } on FirebaseException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error in firebase while retrieving user info',
      );
    } on Exception catch (e) {
      throw Failure(e.toString());
    }
  }

  @override
  Future<String> deleteAccount() async {
    try {
      final user = locator<FirebaseAuth>().currentUser;
      if (user != null && user.uid.isNotEmpty) {
        await user.delete();
      }
      return 'Delete account successfully';
    } on FirebaseAuthException catch (e) {
      throw e.message ??
          'Error in friebase auth while retrieved information of user';
    } on FirebaseException catch (e) {
      return e.message ??
          'Error in fireabse  while retrieved information of user';
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<String> logOut() async {
    try {
      await locator<FirebaseAuth>().signOut();
      return 'Signout successfully';
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Error in fireabse auth while logout';
    } on FirebaseException catch (e) {
      return e.message ?? 'Error in fireabse while logout';
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }
}
