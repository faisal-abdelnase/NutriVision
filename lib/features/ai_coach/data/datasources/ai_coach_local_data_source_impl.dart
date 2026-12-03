import 'package:hive_ce/hive.dart';

import '../models/coach_conversation_model.dart';
import '../models/coach_message_model.dart';
import '../models/nutrition_advice_model.dart';
import 'ai_coach_local_data_source.dart';

class AiCoachLocalDataSourceImpl implements AiCoachLocalDataSource {
  final Box messagesBox;
  final Box conversationsBox;
  final Box adviceBox;

  AiCoachLocalDataSourceImpl({
    required this.messagesBox,
    required this.conversationsBox,
    required this.adviceBox,
  });

  String _messagesKey(String userId, String id) =>
      'user_${userId}_conversation_$id';
  String _conversationsKey(String id) => 'user_$id';
  String _adviceKey(String id) => 'user_$id';

  @override
  Future<void> cacheConversationMessages({
    required String userId,
    required String conversationId,
    required List<CoachMessageModel> messages,
  }) async {
    await messagesBox.put(
      _messagesKey(userId, conversationId),
      messages.map((item) => item.toJson()).toList(),
    );
  }

  @override
  Future<List<CoachMessageModel>> getCachedConversationMessages({
    required String userId,
    required String conversationId,
  }) async {
    final scopedKey = _messagesKey(userId, conversationId);
    var raw = messagesBox.get(scopedKey);
    if (raw == null) {
      // Read and safely adopt the pre-user-scoped cache format for offline users.
      final legacyKey = 'conversation_$conversationId';
      final legacy = messagesBox.get(legacyKey);
      if (legacy is List) {
        final owned = _readModels(
          legacy,
          CoachMessageModel.fromJson,
        ).where((message) => message.userId == userId).toList();
        if (owned.isNotEmpty) {
          await cacheConversationMessages(
            userId: userId,
            conversationId: conversationId,
            messages: owned,
          );
          await messagesBox.delete(legacyKey);
          raw = owned.map((message) => message.toJson()).toList();
        }
      }
    }
    if (raw is! List) return [];

    return _readModels(raw, CoachMessageModel.fromJson)
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  @override
  Future<void> cacheUserConversations({
    required String userId,
    required List<CoachConversationModel> conversations,
  }) async {
    await conversationsBox.put(
      _conversationsKey(userId),
      conversations.map((item) => item.toJson()).toList(),
    );
  }

  @override
  Future<List<CoachConversationModel>> getCachedUserConversations({
    required String userId,
  }) async {
    final raw = conversationsBox.get(_conversationsKey(userId));
    if (raw is! List) return [];

    return _readModels(raw, CoachConversationModel.fromJson)
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  @override
  Future<void> cacheNutritionAdvice({
    required NutritionAdviceModel advice,
  }) async {
    await adviceBox.put(_adviceKey(advice.userId), advice.toJson());
  }

  @override
  Future<NutritionAdviceModel?> getCachedNutritionAdvice({
    required String userId,
  }) async {
    final raw = adviceBox.get(_adviceKey(userId));
    if (raw is! Map) return null;

    final NutritionAdviceModel advice;
    try {
      advice = NutritionAdviceModel.fromJson(Map<String, dynamic>.from(raw));
    } catch (_) {
      await adviceBox.delete(_adviceKey(userId));
      return null;
    }

    if (advice.expiresAt != null &&
        advice.expiresAt!.isBefore(DateTime.now())) {
      await adviceBox.delete(_adviceKey(userId));
      return null;
    }

    return advice;
  }

  @override
  Future<void> clearConversationCache({
    required String userId,
    required String conversationId,
  }) async {
    await messagesBox.delete(_messagesKey(userId, conversationId));
  }

  @override
  Future<void> clearUserCoachCache({required String userId}) async {
    final messageKeys = messagesBox.keys
        .where(
          (key) => key.toString().startsWith('user_${userId}_conversation_'),
        )
        .toList();
    await messagesBox.deleteAll(messageKeys);
    await conversationsBox.delete(_conversationsKey(userId));
    await adviceBox.delete(_adviceKey(userId));
  }

  List<T> _readModels<T>(
    List<dynamic> raw,
    T Function(Map<String, dynamic>) parse,
  ) {
    final models = <T>[];
    for (final item in raw) {
      if (item is! Map) continue;
      try {
        models.add(parse(Map<String, dynamic>.from(item)));
      } catch (_) {}
    }
    return models;
  }
}
