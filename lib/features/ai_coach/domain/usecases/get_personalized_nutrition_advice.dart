import '../entities/nutrition_advice.dart';
import '../repositories/ai_coach_repository.dart';

class GetPersonalizedNutritionAdvice {
  final AiCoachRepository repository;

  GetPersonalizedNutritionAdvice(this.repository);

  Future<NutritionAdvice?> cached({required String userId}) =>
      repository.getCachedNutritionAdvice(userId: userId);

  Future<NutritionAdvice> call({
    required String userId,
    required List<String> dietaryPreferences,
    required List<String> allergies,
    required List<String> referencedMealIds,
    required String? goal,
  }) {
    return repository.getPersonalizedNutritionAdvice(
      userId: userId,
      dietaryPreferences: dietaryPreferences,
      allergies: allergies,
      referencedMealIds: referencedMealIds,
      goal: goal,
    );
  }
}
