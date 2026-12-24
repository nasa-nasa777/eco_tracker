import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/eco_action.dart';
import '../utils/firestore_write.dart';

/// CRUD основной сущности в users/{uid}/actions.
class ActionRepository {
  CollectionReference<Map<String, dynamic>> _actions(String uid) =>
      FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('actions');

  Stream<List<EcoAction>> watch(String uid) => _actions(uid)
      .orderBy('date', descending: true)
      .snapshots()
      .map(
        (snapshot) => [
          for (final doc in snapshot.docs) EcoAction.fromMap(doc.id, doc.data()),
        ],
      );

  /// Пустой id означает новую запись.
  Future<WriteResult> save(String uid, EcoAction action) {
    final doc = action.id.isEmpty
        ? _actions(uid).doc()
        : _actions(uid).doc(action.id);
    return awaitWrite(doc.set(action.toMap()));
  }

  Future<WriteResult> delete(String uid, String id) =>
      awaitWrite(_actions(uid).doc(id).delete());
}
