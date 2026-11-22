import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/notification_preferences.dart';
import '../models/app_notification_model.dart';

class NotificationsRemoteDataSource {
  final FirebaseFirestore firestore;
  NotificationsRemoteDataSource({required this.firestore});

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      firestore.collection('users').doc(uid);

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _user(uid).collection('notifications');

  DocumentReference<Map<String, dynamic>> _settings(String uid) =>
      _user(uid).collection('settings').doc('notifications');

  Stream<List<AppNotificationModel>> watch(String uid) => _col(uid)
      .orderBy('createdAt', descending: true)
      .limit(100)
      .snapshots()
      .map((s) => s.docs.map(AppNotificationModel.fromFirestore).toList());

  Future<bool> addIfAbsent(AppNotificationModel n) {
    final ref = _col(n.userId).doc(n.id);
    return firestore.runTransaction<bool>((tx) async {
      final snap = await tx.get(ref);
      if (snap.exists) return false;
      tx.set(ref, n.toFirestore());
      return true;
    });
  }

  Future<void> markAsRead(String uid, String id) =>
      _col(uid).doc(id).update({'isRead': true});

  Future<void> markAllAsRead(String uid) async {
    final snap = await _col(uid).where('isRead', isEqualTo: false).get();
    final batch = firestore.batch();
    for (final d in snap.docs) {
      batch.update(d.reference, {'isRead': true});
    }
    await batch.commit();
  }

  Future<void> delete(String uid, String id) => _col(uid).doc(id).delete();

  Future<void> clearAll(String uid) async {
    while (true) {
      final snap = await _col(uid).limit(400).get();
      if (snap.docs.isEmpty) break;
      final batch = firestore.batch();
      for (final d in snap.docs) {
        batch.delete(d.reference);
      }
      await batch.commit();
    }
  }

  Future<NotificationPreferences> getSettings(String uid) async {
    final snap = await _settings(uid).get();
    final data = snap.data();
    return data == null
        ? const NotificationPreferences()
        : NotificationPreferences.fromMap(data);
  }

  Future<void> saveSettings(String uid, NotificationPreferences s) =>
      _settings(uid).set(s.toMap(), SetOptions(merge: true));

  Future<void> saveFcmToken(String uid, String token) => _user(uid).set({
        'fcmTokens': FieldValue.arrayUnion([token]),
      }, SetOptions(merge: true));
}