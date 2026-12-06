import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // READ (real-time)
  // ignore: non_constant_identifier_names
  Stream<QuerySnapshot> StreamUsers() {
    return users.snapshots();
  }

  // CREATE
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
