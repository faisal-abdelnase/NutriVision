import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../models/auth_user_model.dart';
import 'auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;
  final GoogleSignIn googleSignIn;
  bool _googleInitialized = false;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
  }) : firestore = firestore ?? FirebaseFirestore.instance,
       googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  @override
  Future<AuthUserModel?> signInWithGoogle() async {
    if (kIsWeb) {
      final result = await firebaseAuth.signInWithPopup(GoogleAuthProvider());
      final user = result.user;
      if (user != null) await _ensureUserProfile(user);
      return user == null ? null : AuthUserModel.fromFirebaseUser(user);
    }

    if (!_googleInitialized) {
      await googleSignIn.initialize();
      _googleInitialized = true;
    }
    final account = await googleSignIn.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      throw FirebaseAuthException(code: 'invalid-credential');
    }
    final credential = GoogleAuthProvider.credential(idToken: idToken);
    final result = await firebaseAuth.signInWithCredential(credential);
    final user = result.user;
    if (user != null) await _ensureUserProfile(user);
    return user == null ? null : AuthUserModel.fromFirebaseUser(user);
  }

  Future<void> _ensureUserProfile(User user) async {
    final reference = firestore.collection('users').doc(user.uid);
    final existing = await reference.get();
    final existingData = existing.data() ?? const <String, dynamic>{};
    final displayName = user.displayName?.trim().isNotEmpty == true
        ? user.displayName!.trim()
        : (existingData['name'] as String? ??
              existingData['fullName'] as String?);
    final photoUrl = user.photoURL?.trim().isNotEmpty == true
        ? user.photoURL
        : (existingData['photoUrl'] as String? ??
              existingData['profilePhotoUrl'] as String?);
    final data = <String, dynamic>{
      'uid': user.uid,
      'updatedAt': FieldValue.serverTimestamp(),
      if (user.email?.isNotEmpty == true) 'email': user.email,
      if (displayName?.isNotEmpty == true) 'name': displayName,
      if (photoUrl?.isNotEmpty == true) 'photoUrl': photoUrl,
      if (!existing.exists)
        'createdAt': user.metadata.creationTime == null
            ? FieldValue.serverTimestamp()
            : Timestamp.fromDate(user.metadata.creationTime!),
    };
    await reference.set(data, SetOptions(merge: true));
  }

  @override
  Future<AuthUserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await firebaseAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'No user returned after sign in.',
      );
    }

    await _ensureUserProfile(user);

    return AuthUserModel.fromFirebaseUser(user);
  }

  @override
  Future<AuthUserModel> createUserWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  }) async {
    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'No user returned after account creation.',
      );
    }

    final cleanedName = displayName?.trim();
    if (cleanedName != null && cleanedName.isNotEmpty) {
      await user.updateDisplayName(cleanedName);
      await user.reload();
    }
    final refreshedUser = firebaseAuth.currentUser ?? user;
    await _ensureUserProfile(refreshedUser);

    return AuthUserModel.fromFirebaseUser(refreshedUser);
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
    if (_googleInitialized) await googleSignIn.signOut();
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    await firebaseAuth.sendPasswordResetEmail(email: email.trim());
  }
}
