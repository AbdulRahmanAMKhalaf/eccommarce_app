import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/create_note/data/model/create_note/note_model.dart';

class FirebaseServices {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;
  final SecureStorage secureStorage;
  final FirebaseCrashlytics crashlytics;
  final FirebaseAnalytics analytics;

  FirebaseServices({
    required this.firebaseAuth,
    required this.firebaseFirestore,
    required this.secureStorage,
    required this.crashlytics,
    required this.analytics,
  });

  Future<UserCredential> loginByEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      await analytics.logLogin(loginMethod: 'email');

      secureStorage.write('userID', response.user!.uid);
      return response;
    } on FirebaseAuthException catch (e) {
      crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/loginByEmail',
      );

      throw FirebaseFailure(e.message!);
    } catch (e) {
      crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/loginByEmail',
      );

      throw FirebaseFailure(e.toString());
    }
  }

  Future<UserCredential> registerByEmail({
    required String email,
    required String userName,
    required String phoneNumber,
    required String password,
  }) async {
    try {
      final response = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await analytics.logSignUp(signUpMethod: 'email');

      firebaseFirestore.collection('users').doc(response.user!.uid).set({
        'email': email,
        'userName': userName,
        'phoneNumber': phoneNumber,
      });
      firebaseAuth.currentUser!.updateDisplayName(userName);
      firebaseAuth.currentUser!.verifyBeforeUpdateEmail(email);
      // firebaseAuth.currentUser!.updatePhoneNumber(phon);
      return response;
    } on FirebaseAuthException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/registerByEmail',
      );

      throw FirebaseFailure(e.message!);
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/registerByEmail',
      );

      throw FirebaseFailure(e.toString());
    }
  }

  Future<void> logout() async {
    try {
      await firebaseAuth.signOut();
      await analytics.logEvent(name: 'user_logout');
    } on FirebaseAuthException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/logout',
      );

      throw FirebaseFailure(e.message!);
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/logout',
      );

      throw FirebaseFailure(e.toString());
    }
  }

  Future<void> deleteAccount() async {
    try {
      await firebaseAuth.currentUser!.delete();
    } on FirebaseAuthException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/deleteAccount',
      );

      throw FirebaseFailure(
        e.message ?? 'Error when change password in firebaseAuth',
      );
    } on FirebaseException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/deleteAccount',
      );

      throw FirebaseFailure(
        e.message ?? 'Error when change password in firebase',
      );
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/deleteAccount',
      );

      throw Failure(e.toString());
    }
  }

  Future<void> changePassword({
    required String newPassword,
    required String confirmNewPassword,
    required String currentPassword,
  }) async {
    try {
      await firebaseAuth.currentUser!.updatePassword(newPassword);
      await analytics.logEvent(name: 'usr_changePassword');
    } on FirebaseAuthException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/changePassword',
      );

      throw FirebaseFailure(
        e.message ?? 'Error when change password in firebaseAuth',
      );
    } on FirebaseException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/changePassword',
      );

      throw FirebaseFailure(
        e.message ?? 'Error when change password in firebase',
      );
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'Auth/changePassword',
      );

      throw Failure(e.toString());
    }
  }

  Future<void> addNote({
    required String title,
    required String body,
    required String category,
    required String description,
  }) async {
    try {
      await firebaseFirestore.collection('notes').doc().set({
        'title': title,
        'body': body,
        'category': category,
        'description': description,
        'created_at': DateFormat(
          'yyyy-MM-d HH:mm a',
        ).format(DateTime.now()).toString(),
      });
    } on FirebaseException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/addNote',
      );

      throw FirebaseFailure(e.message ?? 'Error when add note in firebase');
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/addNote',
      );

      throw Failure(e.toString());
    }
  }

  Future<void> updateNote({
    String? title,
    String? body,
    String? category,
    String? description,
    required String noteID,
  }) async {
    try {
      await firebaseFirestore.collection('notes').doc(noteID).update({
        'title': title,
        'body': body,
        'category': category,
        'description': description,
        'updated_at': DateFormat(
          'yyyy-MM-d HH:mm a',
        ).format(DateTime.now()).toString(),
      });
    } on FirebaseException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/updateNote',
      );

      throw FirebaseFailure(e.message ?? 'Error when update note in firebase');
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/addNote',
      );

      throw Failure(e.toString());
    }
  }

  Future<void> deleteNote({required String noteID}) async {
    try {
      await firebaseFirestore.collection('notes').doc(noteID).delete();
    } on FirebaseException catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/deleteNote',
      );

      throw FirebaseFailure(e.message ?? 'Error when delete note in firebase');
    } catch (e) {
      await crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/deleteNote',
      );

      throw Failure(e.toString());
    }
  }

  Stream<List<NoteModel>> getAllNotes() {
    try {
      return firebaseFirestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('notes')
          .snapshots()
          .map((snapshot) {
            return snapshot.docs.map((doc) {
              return NoteModel.fromJson(doc.data());
            }).toList();
          });
    } on FirebaseException catch (e) {
      crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/getAllNotes',
      );

      throw FirebaseFailure(e.toString());
    } catch (e) {
      crashlytics.recordError(
        e,
        StackTrace.current,
        reason: 'fireStore/getAllNotes',
      );

      throw Failure(e.toString());
    }
  }

  // Stream<List<NotificationModel>> getAllNotifications() {
  //   try {
  //     final response = firebaseFirestore
  //         .collection('notifications')
  //         .snapshots()
  //         .map((snapshot) {
  //           return snapshot.docs.map((doc) {
  //             final data = doc.data();

  //             // ✅ Clean nulls to avoid crashing
  //             final safeData = {
  //               'title': data['title'] ?? '',
  //               'body': data['body'] ?? '',
  //               'isRead': data['isRead'] ?? false,
  //             };
  //             return NotificationModel.fromJson(safeData);
  //           }).toList();
  //         });
  //     return response;
  //   } on FirebaseException catch (e) {
  //     throw ('Erro rbecause==> ${e.message}');
  //   } catch (e) {
  //     throw ('Error because==> ${e.toString()}');
  //   }
  // }
}
