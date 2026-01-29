import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> saveTouch({
    required String gameId,
    required String roundId,
    required String contestantId,
    required double x,
    required double y,
    required String imageName,
  }) async {
    DocumentReference docRef = await _firestore
        .collection('games')
        .doc(gameId)
        .collection('touches')
        .add({
      'contestant': contestantId,
      'roundId': roundId,
      'x': x,
      'y': y,
      'timestamp': Timestamp.now(),
      'status': 'pending',
      'image': imageName,
    });

    return docRef.id;
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> listenToTouch({
    required String gameId,
    required String touchId,
  }) {
    return _firestore
        .collection('games')
        .doc(gameId)
        .collection('touches')
        .doc(touchId)
        .snapshots();
  }

  Future<void> updateTouchStatus({
    required String gameId,
    required String touchId,
    required String status,
  }) async {
    await _firestore
        .collection('games')
        .doc(gameId)
        .collection('touches')
        .doc(touchId)
        .update({'status': status});
  }
}
