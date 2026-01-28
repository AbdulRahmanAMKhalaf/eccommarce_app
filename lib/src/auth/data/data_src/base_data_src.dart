abstract class BaseAuthDataSrc {
  Future login({required String email, required String password});
  Future register({
    required String email,
    required String password,
    required String fName,
    required String lName,
    required String phoneNumber,
  });
  Future forgetPassword({required String emailAddress});
}
