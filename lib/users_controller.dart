import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference _usersRef =
      FirebaseFirestore.instance.collection('users');

  // StreamUsers() → mengambil semua data users realtime
  Stream<QuerySnapshot> streamUsers() {
    return _usersRef.orderBy('createdAt', descending: false).snapshots();
  }

  // createUsers() → menambahkan data users ke database
  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _usersRef.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}