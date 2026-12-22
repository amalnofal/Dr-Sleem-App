import '../entities/app_user.dart';

abstract interface class AuthRepository {
  Stream<String?> watchSignedInUid();

  Stream<AppUser> watchProfile(String uid);

  Future<void> signIn({required String email, required String password});

  Future<void> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  });

  Future<void> sendPasswordReset(String email);

  Future<void> confirmPasswordReset({
    required String code,
    required String newPassword,
  });

  Future<void> signOut();
}
