import 'package:flutter/material.dart';

// Exercise Model
class Exercise {
  String id;
  String name;
  String description;
  String targetMuscle;
  String equipment;
  String difficulty;
  String imageUrl;
  String icon;
  int defaultDuration;
  int defaultReps;
  int defaultSets;
  int? userDuration;
  int? userReps;
  int? userSets;
  bool isCompleted;
  DateTime? completedAt;
  double? maxWeight;
  int? personalBest;
  List<double> weightHistory;
  String guideSpeech;

  Exercise({
    required this.id,
    required this.name,
    required this.description,
    required this.targetMuscle,
    required this.equipment,
    required this.difficulty,
    required this.imageUrl,
    required this.icon,
    required this.defaultDuration,
    required this.defaultReps,
    required this.defaultSets,
    required this.guideSpeech,
    this.userDuration,
    this.userReps,
    this.userSets,
    this.isCompleted = false,
    this.completedAt,
    this.maxWeight,
    this.personalBest,
    List<double>? weightHistory,
  }) : weightHistory = weightHistory ?? [];
}

// Stretching Model
class StretchingExercise {
  String name;
  String description;
  String icon;
  String targetArea;
  int duration;
  Color color;

  StretchingExercise({
    required this.name,
    required this.description,
    required this.icon,
    required this.targetArea,
    required this.duration,
    required this.color,
  });
}

// Workout Models
class WorkoutDay {
  int dayNumber;
  String focus;
  List<Exercise> exercises;
  bool isCompleted;
  DateTime? completedDate;
  int? totalDuration;
  int? totalCalories;
  double? intensity;

  WorkoutDay({
    required this.dayNumber,
    required this.focus,
    required this.exercises,
    this.isCompleted = false,
    this.completedDate,
    this.totalDuration,
    this.totalCalories,
    this.intensity,
  });

  int get totalExercises => exercises.length;
  int get completedExercises => exercises.where((e) => e.isCompleted).length;
  double get progress => totalExercises == 0 ? 0 : completedExercises / totalExercises;
}

class WorkoutPlan {
  String id;
  String name;
  String description;
  String difficulty;
  int durationWeeks;
  List<WorkoutDay> days;
  bool isActive;
  int completedCount;

  WorkoutPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.difficulty,
    required this.durationWeeks,
    required this.days,
    this.isActive = false,
    this.completedCount = 0,
  });
}

// Meal Model
class Meal {
  String type;
  String name;
  String description;
  int calories;
  int protein;
  int carbs;
  int fats;
  List<String> ingredients;
  bool isCompleted;
  String recipe;
  int prepTime;
  String icon;

  Meal({
    required this.type,
    required this.name,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.ingredients,
    required this.recipe,
    required this.prepTime,
    required this.icon,
    this.isCompleted = false,
  });
}

// Diet Model
class DietPlan {
  int dayNumber;
  String type;
  List<Meal> meals;
  bool isCompleted;
  DateTime? completedDate;
  int totalCalories;
  int totalProtein;

  DietPlan({
    required this.dayNumber,
    required this.type,
    required this.meals,
    this.isCompleted = false,
    this.completedDate,
  })  : totalCalories = meals.fold(0, (sum, m) => sum + m.calories),
        totalProtein = meals.fold(0, (sum, m) => sum + m.protein);
}

// Workout History Model
class WorkoutHistory {
  DateTime date;
  String workoutName;
  int duration;
  int caloriesBurned;
  List<String> exercisesDone;
  int dayNumber;
  double performance;

  WorkoutHistory({
    required this.date,
    required this.workoutName,
    required this.duration,
    required this.caloriesBurned,
    required this.exercisesDone,
    required this.dayNumber,
    required this.performance,
  });
}

// Achievement Model
class Achievement {
  String id;
  String title;
  String description;
  String icon;
  bool isUnlocked;
  DateTime? unlockedAt;
  int progress;
  int target;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.target,
    this.isUnlocked = false,
    this.unlockedAt,
    this.progress = 0,
  });

  double get progressPercentage => progress / target;
}

// Activity Log Model
class ActivityLog {
  DateTime timestamp;
  String activity;
  String icon;
  int value;
  String unit;

  ActivityLog({
    required this.timestamp,
    required this.activity,
    required this.icon,
    required this.value,
    required this.unit,
  });
}

// Stats Model
class GymStats {
  int totalWorkouts = 0;
  int totalMinutes = 0;
  int totalCalories = 0;
  int currentStreak = 0;
  int longestStreak = 0;
  Map<String, int> exercisesCount = {};
  List<DateTime> workoutDates = [];
  Map<String, double> personalRecords = {};
  int totalAchievements = 0;
  int completedChallenges = 0;
  List<ActivityLog> activityLogs = [];
  
  void updateStreak() {
    if (workoutDates.isEmpty) {
      currentStreak = 0;
      longestStreak = 0;
      return;
    }
    
    workoutDates.sort((a, b) => b.compareTo(a));
    
    int streak = 1;
    DateTime lastDate = workoutDates[0];
    
    for (int i = 1; i < workoutDates.length; i++) {
      DateTime currentDate = workoutDates[i];
      Duration difference = lastDate.difference(currentDate);
      
      if (difference.inDays == 1) {
        streak++;
        lastDate = currentDate;
      } else if (difference.inDays > 1) {
        break;
      }
    }
    
    currentStreak = streak;
    if (currentStreak > longestStreak) {
      longestStreak = currentStreak;
    }
  }
}