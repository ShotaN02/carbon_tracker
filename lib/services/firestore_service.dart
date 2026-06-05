import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getActivities() {
    return _db.collection('activities')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> addActivity(Map<String, dynamic> data) {
    return _db.collection('activities').add({
      ...data,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateActivity(String id, Map<String, dynamic> data) {
    return _db.collection('activities').doc(id).update(data);
  }

  Future<void> deleteActivity(String id) {
    return _db.collection('activities').doc(id).delete();
  }
}