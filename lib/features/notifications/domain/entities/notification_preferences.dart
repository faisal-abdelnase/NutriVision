/// Times are stored as minutes since midnight (e.g. 13:00 = 780).
class NotificationPreferences {
  final bool dailySummaryEnabled;
  final int summaryMinutes;
  final bool calorieGoalEnabled;
  final bool mealRemindersEnabled;
  final int breakfastMinutes;
  final int lunchMinutes;
  final int dinnerMinutes;

  const NotificationPreferences({
    this.dailySummaryEnabled = true,
    this.summaryMinutes = 21 * 60,
    this.calorieGoalEnabled = true,
    this.mealRemindersEnabled = true,
    this.breakfastMinutes = 8 * 60,
    this.lunchMinutes = 13 * 60,
    this.dinnerMinutes = 19 * 60 + 30,
  });

  NotificationPreferences copyWith({
    bool? dailySummaryEnabled,
    int? summaryMinutes,
    bool? calorieGoalEnabled,
    bool? mealRemindersEnabled,
    int? breakfastMinutes,
    int? lunchMinutes,
    int? dinnerMinutes,
  }) =>
      NotificationPreferences(
        dailySummaryEnabled: dailySummaryEnabled ?? this.dailySummaryEnabled,
        summaryMinutes: summaryMinutes ?? this.summaryMinutes,
        calorieGoalEnabled: calorieGoalEnabled ?? this.calorieGoalEnabled,
        mealRemindersEnabled: mealRemindersEnabled ?? this.mealRemindersEnabled,
        breakfastMinutes: breakfastMinutes ?? this.breakfastMinutes,
        lunchMinutes: lunchMinutes ?? this.lunchMinutes,
        dinnerMinutes: dinnerMinutes ?? this.dinnerMinutes,
      );

  factory NotificationPreferences.fromMap(Map<String, dynamic> m) {
    const d = NotificationPreferences();
    return NotificationPreferences(
      dailySummaryEnabled: m['dailySummaryEnabled'] as bool? ?? d.dailySummaryEnabled,
      summaryMinutes: (m['summaryMinutes'] as num?)?.toInt() ?? d.summaryMinutes,
      calorieGoalEnabled: m['calorieGoalEnabled'] as bool? ?? d.calorieGoalEnabled,
      mealRemindersEnabled: m['mealRemindersEnabled'] as bool? ?? d.mealRemindersEnabled,
      breakfastMinutes: (m['breakfastMinutes'] as num?)?.toInt() ?? d.breakfastMinutes,
      lunchMinutes: (m['lunchMinutes'] as num?)?.toInt() ?? d.lunchMinutes,
      dinnerMinutes: (m['dinnerMinutes'] as num?)?.toInt() ?? d.dinnerMinutes,
    );
  }

  Map<String, dynamic> toMap() => {
        'dailySummaryEnabled': dailySummaryEnabled,
        'summaryMinutes': summaryMinutes,
        'calorieGoalEnabled': calorieGoalEnabled,
        'mealRemindersEnabled': mealRemindersEnabled,
        'breakfastMinutes': breakfastMinutes,
        'lunchMinutes': lunchMinutes,
        'dinnerMinutes': dinnerMinutes,
      };
}