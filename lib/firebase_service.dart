import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );
  // CREATE
  Future<void> createUser(String Name, String description) {
    return users.add({'Name': Name, 'description': description});
  }

  // READ (real-time)
  Stream<QuerySnapshot> streamUser() {
    return users.snapshots();
  }

  // UPDATE
  Future<void> updateUser(String id, String Name, String description) {
    return users.doc(id).update({'Name': Name, 'description': description});
  }

  // DELETE
  Future<void> deleteUser(String id) {
    return users.doc(id).delete();
  }
}
