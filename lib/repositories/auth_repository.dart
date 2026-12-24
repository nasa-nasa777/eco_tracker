import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_profile.dart';
import 'profile_repository.dart';

class AuthRepository {
  AuthRepository({required ProfileRepository profiles}) : _profiles = profiles;

  final ProfileRepository _profiles;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Firebase сам хранит сессию и отдаёт пользователя после перезапуска.
  Stream<User?> get userChanges => _auth.authStateChanges();

  Future<void> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  Future<void> signUp(String name, String email, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await _profiles.save(credential.user!.uid, UserProfile(name: name));
  }

  Future<void> signOut() => _auth.signOut();
}
