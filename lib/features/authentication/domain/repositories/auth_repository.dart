import '../entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> signIn({required String email, required String password});

  Future<AuthUser?> signInWithGoogle();

  Future<AuthUser> signUp({
    required String email,
    required String password,
    String? displayName,
  });

  Future<void> signOut();

  Future<void> sendPasswordResetEmail({required String email});
}
