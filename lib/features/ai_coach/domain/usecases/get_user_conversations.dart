import '../entities/coach_conversation.dart';
import '../repositories/ai_coach_repository.dart';

class GetUserConversations {
  final AiCoachRepository repository;

  GetUserConversations(this.repository);

  Future<List<CoachConversation>> cached({required String userId}) =>
      repository.getCachedUserConversations(userId: userId);

  Future<List<CoachConversation>> call({
    required String userId,
    required int page,
    required int pageSize,
    required bool includeArchived,
  }) {
    return repository.getUserConversations(
      userId: userId,
      page: page,
      pageSize: pageSize,
      includeArchived: includeArchived,
    );
  }
}
