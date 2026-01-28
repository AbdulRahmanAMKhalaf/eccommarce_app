import 'package:quickmind_app/core/firebase/firebase_services.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/data/data_src/base_data_src.dart';

class RemoteAuthDataSrc implements BaseAuthDataSrc {
  @override
  Future login({required String email, required String password}) async {
    try {
      await locator<FirebaseServices>().firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw FirebaseFailure(e.message!);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future register({
    required String email,
    required String password,
    required String fName,
    required String lName,
    required String phoneNumber,
  }) async {
    try {
      await locator<FirebaseServices>().registerByEmail(
        email: email,
        userName: fName + lName,
        phoneNumber: phoneNumber,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw FirebaseFailure(e.message!);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future forgetPassword({required String emailAddress}) async {
    try {
      await locator<FirebaseAuth>().sendPasswordResetEmail(email: emailAddress);
    } on FirebaseAuthException catch (e) {
      throw FirebaseFailure(e.message!);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
