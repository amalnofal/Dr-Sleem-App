import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../mappers/auth_failure_mapper.dart';
import '../mappers/user_mapper.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  Stream<String?> watchSignedInUid() {
    return _auth.authStateChanges().map((user) => user?.uid);
  }

  @override
  Stream<AppUser> watchProfile(String uid) {
    return _users
        .doc(uid)
        .snapshots()
        .where((snapshot) => snapshot.exists)
        .map((snapshot) => UserMapper.fromMap(uid, snapshot.data()!));
  }

  @override
  Future<void> signIn({required String email, required String password}) {
    return _guard(() async {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await _ensureProfile(credential.user!);
    });
  }

  @override
  Future<void> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) {
    return _guard(() async {
      final cleanEmail = email.trim();
      final credential = await _auth.createUserWithEmailAndPassword(
        email: cleanEmail,
        password: password,
      );
      final user = credential.user!;

      try {
        await _users.doc(user.uid).set(
              UserMapper.newStudent(
                email: cleanEmail,
                displayName: name.trim(),
                phone: phone,
              ),
            );
      } catch (_) {
        await user.delete();
        rethrow;
      }
    });
  }

  @override
  Future<void> sendPasswordReset(String email) {
    return _guard(() async {
      try {
        await _auth.sendPasswordResetEmail(email: email.trim());
      } on FirebaseAuthException catch (e) {
        if (e.code != 'user-not-found') rethrow;
      }
    });
  }

  @override
  Future<void> confirmPasswordReset({
    required String code,
    required String newPassword,
  }) {
    return _guard(
      () => _auth.confirmPasswordReset(code: code, newPassword: newPassword),
    );
  }

  @override
  Future<void> signOut() => _auth.signOut();

  Future<void> _ensureProfile(User user) async {
    final doc = _users.doc(user.uid);
    if ((await doc.get()).exists) return;

    await doc.set(
      UserMapper.newStudent(
        email: user.email ?? '',
        displayName: user.displayName ?? '',
      ),
    );
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on FirebaseException catch (e) {
      throw AuthFailureMapper.fromCode(e.code);
    }
  }
}
