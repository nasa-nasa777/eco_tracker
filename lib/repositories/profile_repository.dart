import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_profile.dart';
import '../utils/firestore_write.dart';

class ProfileRepository {
  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      FirebaseFirestore.instance.collection('users').doc(uid);

  Stream<UserProfile> watch(String uid) =>
      _doc(uid).snapshots().map((doc) => UserProfile.fromMap(doc.data()));

  Future<WriteResult> save(String uid, UserProfile profile) =>
      awaitWrite(_doc(uid).set(profile.toMap(), SetOptions(merge: true)));

  Future<WriteResult> saveToken(String uid, String token) => awaitWrite(
        _doc(uid).set({'fcmToken': token}, SetOptions(merge: true)),
      );

  Future<WriteResult> removeToken(String uid) => awaitWrite(
        _doc(uid).set(
          {'fcmToken': FieldValue.delete()},
          SetOptions(merge: true),
        ),
      );
}
