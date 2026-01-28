import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:quickmind_app/core/di/locator.dart';
import 'package:quickmind_app/core/failure/failure.dart';
import 'package:quickmind_app/src/create_note/data/data_src/base_note_data_src.dart';
import 'package:quickmind_app/src/create_note/data/model/create_note/note_model.dart';

class NoteDataSrc implements BaseNoteDataSrc {
  @override
  Future<void> createNote(NoteModel note) async {
    try {
      final user = locator<FirebaseAuth>().currentUser;
      if (user != null) {
        await locator<FirebaseFirestore>()
            .collection('users')
            .doc(user.uid)
            .collection('notes')
            .add(note.toJson());
      } else {
        throw FirebaseFailure('No user signed in.');
      }
    } on FirebaseException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error in firebase while creating note',
      );
    } catch (e) {
      throw Failure(e.toString());
    }
  }

  @override
  Future<void> updateNote(NoteModel note) async {
    try {
      final user = locator<FirebaseAuth>().currentUser;
      if (user != null) {
        await locator<FirebaseFirestore>()
            .collection('users')
            .doc(user.uid)
            .collection('notes')
            .doc(note.id)
            .update(note.toJson());
      } else {
        throw FirebaseFailure('No user signed in.');
      }
    } on FirebaseException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error in firebase while updating note',
      );
    } catch (e) {
      throw Failure(e.toString());
    }
  }

  @override
  Future<bool> findNote(String id) async {
    try {
      final user = locator<FirebaseAuth>().currentUser;
      if (user != null) {
        final doc = await locator<FirebaseFirestore>()
            .collection('users')
            .doc(user.uid)
            .collection('notes')
            .doc(id)
            .get();
        if (doc.exists) {
          return true;
        } else {
          throw FirebaseFailure('Note not found');
        }
      } else {
        throw FirebaseFailure('No user signed in.');
      }
    } on FirebaseException catch (e) {
      throw FirebaseFailure(
        e.message ?? 'Error in firebase while finding note',
      );
    } catch (e) {
      throw Failure(e.toString());
    }
  }
}
