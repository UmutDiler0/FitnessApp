class Exercise {
  final String name;
  final String targetMuscle;
  final int sets;
  final int reps;
  final String? duration;

  Exercise({
    required this.name,
    required this.targetMuscle,
    this.sets = 3,
    this.reps = 12,
    this.duration,
  });
}

class WorkoutProgram {
  final String id;
  final String name;
  final String bodyRegion;
  final String description;
  final List<Exercise> exercises;
  final int estimatedDuration; // in minutes
  final String difficulty;

  WorkoutProgram({
    required this.id,
    required this.name,
    required this.bodyRegion,
    required this.description,
    required this.exercises,
    required this.estimatedDuration,
    required this.difficulty,
  });
}

class UserProgress {
  final int workoutsThisWeek;
  final int totalWorkouts;
  final int currentStreak;
  final bool hasCompletedTodayWorkout;
  final int level;
  final double weeklyProgress; // 0.0 to 1.0

  UserProgress({
    this.workoutsThisWeek = 0,
    this.totalWorkouts = 0,
    this.currentStreak = 0,
    this.hasCompletedTodayWorkout = false,
    this.level = 1,
    this.weeklyProgress = 0.0,
  });
}

// Dummy data for the app
class WorkoutDataService {
  static final UserProgress userProgress = UserProgress(
    workoutsThisWeek: 3,
    totalWorkouts: 45,
    currentStreak: 7,
    hasCompletedTodayWorkout: false,
    level: 5,
    weeklyProgress: 0.6,
  );

  static final List<WorkoutProgram> workoutPrograms = [
    // Chest Workouts
    WorkoutProgram(
      id: 'chest_1',
      name: 'Chest Power',
      bodyRegion: 'Chest',
      description: 'Build a strong and powerful chest with compound movements',
      estimatedDuration: 45,
      difficulty: 'Intermediate',
      exercises: [
        Exercise(
          name: 'Barbell Bench Press',
          targetMuscle: 'Chest (Pectoralis Major)',
          sets: 4,
          reps: 8,
        ),
        Exercise(
          name: 'Incline Dumbbell Press',
          targetMuscle: 'Upper Chest',
          sets: 3,
          reps: 10,
        ),
        Exercise(
          name: 'Cable Flyes',
          targetMuscle: 'Chest (Inner)',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Push-ups',
          targetMuscle: 'Chest, Triceps, Shoulders',
          sets: 3,
          reps: 15,
        ),
      ],
    ),
    WorkoutProgram(
      id: 'chest_2',
      name: 'Chest Pump',
      bodyRegion: 'Chest',
      description: 'High volume chest workout for muscle growth',
      estimatedDuration: 35,
      difficulty: 'Beginner',
      exercises: [
        Exercise(
          name: 'Dumbbell Bench Press',
          targetMuscle: 'Chest',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Machine Chest Press',
          targetMuscle: 'Chest',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Pec Deck Fly',
          targetMuscle: 'Chest (Inner)',
          sets: 3,
          reps: 15,
        ),
      ],
    ),

    // Back Workouts
    WorkoutProgram(
      id: 'back_1',
      name: 'Back Thickness',
      bodyRegion: 'Back',
      description: 'Develop a thick and wide back',
      estimatedDuration: 50,
      difficulty: 'Intermediate',
      exercises: [
        Exercise(
          name: 'Deadlifts',
          targetMuscle: 'Full Back, Hamstrings',
          sets: 4,
          reps: 6,
        ),
        Exercise(
          name: 'Barbell Rows',
          targetMuscle: 'Middle Back, Lats',
          sets: 4,
          reps: 8,
        ),
        Exercise(
          name: 'Pull-ups',
          targetMuscle: 'Lats, Upper Back',
          sets: 3,
          reps: 10,
        ),
        Exercise(
          name: 'Seated Cable Rows',
          targetMuscle: 'Middle Back',
          sets: 3,
          reps: 12,
        ),
      ],
    ),
    WorkoutProgram(
      id: 'back_2',
      name: 'Back Width',
      bodyRegion: 'Back',
      description: 'Focus on building wider lats',
      estimatedDuration: 40,
      difficulty: 'Beginner',
      exercises: [
        Exercise(
          name: 'Lat Pulldowns',
          targetMuscle: 'Lats',
          sets: 4,
          reps: 12,
        ),
        Exercise(
          name: 'Wide Grip Rows',
          targetMuscle: 'Lats, Upper Back',
          sets: 3,
          reps: 10,
        ),
        Exercise(
          name: 'Face Pulls',
          targetMuscle: 'Rear Delts, Upper Back',
          sets: 3,
          reps: 15,
        ),
      ],
    ),

    // Legs Workouts
    WorkoutProgram(
      id: 'legs_1',
      name: 'Leg Power',
      bodyRegion: 'Legs',
      description: 'Build powerful legs with heavy compounds',
      estimatedDuration: 55,
      difficulty: 'Advanced',
      exercises: [
        Exercise(
          name: 'Barbell Squats',
          targetMuscle: 'Quadriceps, Glutes',
          sets: 4,
          reps: 8,
        ),
        Exercise(
          name: 'Romanian Deadlifts',
          targetMuscle: 'Hamstrings, Glutes',
          sets: 4,
          reps: 10,
        ),
        Exercise(
          name: 'Leg Press',
          targetMuscle: 'Quadriceps',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Leg Curls',
          targetMuscle: 'Hamstrings',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Calf Raises',
          targetMuscle: 'Calves',
          sets: 4,
          reps: 15,
        ),
      ],
    ),

    // Arms Workouts
    WorkoutProgram(
      id: 'arms_1',
      name: 'Arm Blast',
      bodyRegion: 'Arms',
      description: 'Intense arm workout for biceps and triceps',
      estimatedDuration: 40,
      difficulty: 'Intermediate',
      exercises: [
        Exercise(
          name: 'Barbell Curls',
          targetMuscle: 'Biceps',
          sets: 4,
          reps: 10,
        ),
        Exercise(
          name: 'Close Grip Bench Press',
          targetMuscle: 'Triceps',
          sets: 4,
          reps: 10,
        ),
        Exercise(
          name: 'Hammer Curls',
          targetMuscle: 'Biceps, Forearms',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Tricep Dips',
          targetMuscle: 'Triceps',
          sets: 3,
          reps: 12,
        ),
        Exercise(
          name: 'Cable Curls',
          targetMuscle: 'Biceps',
          sets: 3,
          reps: 15,
        ),
      ],
    ),

    // Core Workouts
    WorkoutProgram(
      id: 'core_1',
      name: 'Core Strength',
      bodyRegion: 'Core',
      description: 'Build a strong and stable core',
      estimatedDuration: 30,
      difficulty: 'Beginner',
      exercises: [
        Exercise(
          name: 'Plank',
          targetMuscle: 'Full Core',
          sets: 3,
          reps: 1,
          duration: '60 seconds',
        ),
        Exercise(
          name: 'Russian Twists',
          targetMuscle: 'Obliques',
          sets: 3,
          reps: 20,
        ),
        Exercise(
          name: 'Leg Raises',
          targetMuscle: 'Lower Abs',
          sets: 3,
          reps: 15,
        ),
        Exercise(
          name: 'Mountain Climbers',
          targetMuscle: 'Full Core',
          sets: 3,
          reps: 20,
        ),
        Exercise(
          name: 'Bicycle Crunches',
          targetMuscle: 'Abs, Obliques',
          sets: 3,
          reps: 20,
        ),
      ],
    ),
  ];

  static List<String> getBodyRegions() {
    return ['Chest', 'Back', 'Legs', 'Arms', 'Core'];
  }

  static List<WorkoutProgram> getProgramsByRegion(String region) {
    return workoutPrograms.where((p) => p.bodyRegion == region).toList();
  }

  static WorkoutProgram? getProgramById(String id) {
    try {
      return workoutPrograms.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
