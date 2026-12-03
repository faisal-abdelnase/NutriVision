import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_profile_model.dart';
import 'profile_remote_data_source.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  ProfileRemoteDataSourceImpl({required this.firestore, required this.auth});

  CollectionReference<Map<String, dynamic>> get _profiles =>
      firestore.collection('users');

  @override
  Future<UserProfileModel?> fetchUserProfile({required String userId}) async {
    final reference = _profiles.doc(userId);
    var snapshot = await reference.get();

    if (!snapshot.exists || snapshot.data() == null) {
      final user = auth.currentUser;
      if (user == null || user.uid != userId) return null;
      await reference.set({
        'uid': userId,
        'email': user.email,
        if (user.displayName?.trim().isNotEmpty == true)
          'name': user.displayName!.trim(),
        if (user.photoURL?.trim().isNotEmpty == true) 'photoUrl': user.photoURL,
        'createdAt': user.metadata.creationTime == null
            ? FieldValue.serverTimestamp()
            : Timestamp.fromDate(user.metadata.creationTime!),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      snapshot = await reference.get();
    }

    return UserProfileModel.fromJson(snapshot.data()!);
  }

  @override
  Future<UserProfileModel> updateUserProfile({
    required UserProfileModel profile,
  }) async {
    final updatedProfile = UserProfileModel(
      userId: profile.userId,
      fullName: profile.fullName,
      email: profile.email,
      phoneNumber: profile.phoneNumber,
      profilePhotoUrl: profile.profilePhotoUrl,
      bio: profile.bio,
      dateOfBirth: profile.dateOfBirth,
      gender: profile.gender,
      preferredLanguage: profile.preferredLanguage,
      preferredTheme: profile.preferredTheme,
      notificationsEnabled: profile.notificationsEnabled,
      createdAt: profile.createdAt,
      updatedAt: DateTime.now(),
    );

    final reference = _profiles.doc(profile.userId);
    final exists = (await reference.get()).exists;
    final data = <String, dynamic>{
      'uid': profile.userId,
      'updatedAt': FieldValue.serverTimestamp(),
      if (profile.fullName.trim().isNotEmpty) 'name': profile.fullName.trim(),
      if (profile.email.trim().isNotEmpty) 'email': profile.email.trim(),
      if (!exists) 'createdAt': FieldValue.serverTimestamp(),
      if (profile.phoneNumber?.trim().isNotEmpty == true)
        'phoneNumber': profile.phoneNumber!.trim(),
      if (profile.phoneNumber == null) 'phoneNumber': FieldValue.delete(),
      if (profile.bio?.trim().isNotEmpty == true) 'bio': profile.bio!.trim(),
      if (profile.bio == null) 'bio': FieldValue.delete(),
      if (profile.profilePhotoUrl?.trim().isNotEmpty == true)
        'photoUrl': profile.profilePhotoUrl,
      if (profile.profilePhotoUrl == null) 'photoUrl': FieldValue.delete(),
    };
    await reference.set(data, SetOptions(merge: true));
    final currentUser = auth.currentUser;
    if (currentUser?.uid == profile.userId) {
      if (currentUser!.displayName != profile.fullName) {
        await currentUser.updateDisplayName(profile.fullName);
      }
      if (profile.profilePhotoUrl == null && currentUser.photoURL != null) {
        await currentUser.updatePhotoURL(null);
      }
      if (profile.profilePhotoUrl?.trim().isNotEmpty == true &&
          currentUser.photoURL != profile.profilePhotoUrl) {
        await currentUser.updatePhotoURL(profile.profilePhotoUrl);
      }
    }

    return updatedProfile;
  }

  @override
  Future<void> deleteUserAccount({
    required String userId,
    required String reauthenticationToken,
  }) async {
    final currentUser = auth.currentUser;

    if (currentUser == null || currentUser.uid != userId) {
      throw FirebaseAuthException(
        code: 'user-mismatch',
        message: 'No authenticated user matches this profile.',
      );
    }

    final email = currentUser.email;

    if (email == null) {
      throw FirebaseAuthException(code: 'reauthentication-required');
    }

    final credential = EmailAuthProvider.credential(
      email: email,
      password: reauthenticationToken,
    );

    await currentUser.reauthenticateWithCredential(credential);

    await firestore.collection('nutrition_profiles').doc(userId).delete();
    await _profiles.doc(userId).delete();

    await currentUser.delete();
  }
}
