import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/workout_data.dart';
import '../utils/responsive.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String bodyRegion;

  const WorkoutDetailScreen({
    super.key,
    required this.bodyRegion,
  });

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final programs = WorkoutDataService.getProgramsByRegion(bodyRegion);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppTheme.darkGradient : AppTheme.lightGradient,
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: responsive.maxContentWidth),
              child: Column(
                children: [
                  // Header with back button
                  Padding(
                    padding: EdgeInsets.all(responsive.basePadding * 0.8),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.arrow_back,
                            color: isDark ? Colors.white : Colors.black87,
                            size: responsive.iconSize(24),
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                        SizedBox(width: responsive.baseSpacing * 0.5),
                        Text(
                          '$bodyRegion Workouts',
                          style: TextStyle(
                            fontSize: responsive.sp(24),
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Programs List
                  Expanded(
                    child: programs.isEmpty
                        ? Center(
                            child: Text(
                              'No workouts available',
                              style: TextStyle(
                                fontSize: responsive.sp(16),
                                color: isDark ? Colors.white70 : Colors.black54,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(
                                horizontal: responsive.basePadding),
                            itemCount: programs.length,
                            itemBuilder: (context, index) {
                              final program = programs[index];
                              return Padding(
                                padding: EdgeInsets.only(
                                    bottom: responsive.baseSpacing),
                                child: _WorkoutProgramCard(
                                  program: program,
                                  isDark: isDark,
                                  responsive: responsive,
                                  difficultyColor:
                                      _getDifficultyColor(program.difficulty),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkoutProgramCard extends StatelessWidget {
  final WorkoutProgram program;
  final bool isDark;
  final Responsive responsive;
  final Color difficultyColor;

  const _WorkoutProgramCard({
    required this.program,
    required this.isDark,
    required this.responsive,
    required this.difficultyColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(responsive.borderRadius(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Program Header
          Padding(
            padding: EdgeInsets.all(responsive.basePadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        program.name,
                        style: TextStyle(
                          fontSize: responsive.sp(22),
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: responsive.baseSpacing * 0.75,
                        vertical: responsive.baseSpacing * 0.375,
                      ),
                      decoration: BoxDecoration(
                        color: difficultyColor.withOpacity(0.2),
                        borderRadius:
                            BorderRadius.circular(responsive.borderRadius(20)),
                      ),
                      child: Text(
                        program.difficulty,
                        style: TextStyle(
                          fontSize: responsive.sp(12),
                          fontWeight: FontWeight.bold,
                          color: difficultyColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: responsive.baseSpacing * 0.5),
                Text(
                  program.description,
                  style: TextStyle(
                    fontSize: responsive.sp(14),
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                SizedBox(height: responsive.baseSpacing),
                Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: responsive.iconSize(18),
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                    SizedBox(width: responsive.baseSpacing * 0.375),
                    Text(
                      '${program.estimatedDuration} min',
                      style: TextStyle(
                        fontSize: responsive.sp(14),
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                    SizedBox(width: responsive.baseSpacing * 1.25),
                    Icon(
                      Icons.format_list_numbered,
                      size: responsive.iconSize(18),
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                    SizedBox(width: responsive.baseSpacing * 0.375),
                    Text(
                      '${program.exercises.length} exercises',
                      style: TextStyle(
                        fontSize: responsive.sp(14),
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Exercises List
          Container(
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.black.withOpacity(0.2)
                  : Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(responsive.borderRadius(20)),
                bottomRight: Radius.circular(responsive.borderRadius(20)),
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    responsive.basePadding,
                    responsive.baseSpacing,
                    responsive.basePadding,
                    responsive.baseSpacing * 0.75,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.fitness_center,
                        size: responsive.iconSize(18),
                        color: isDark
                            ? AppTheme.mutedYellow
                            : AppTheme.primaryYellow,
                      ),
                      SizedBox(width: responsive.baseSpacing * 0.5),
                      Text(
                        'Exercises',
                        style: TextStyle(
                          fontSize: responsive.sp(16),
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    responsive.basePadding,
                    0,
                    responsive.basePadding,
                    responsive.basePadding,
                  ),
                  itemCount: program.exercises.length,
                  separatorBuilder: (context, index) => Divider(
                    height: responsive.baseSpacing * 1.5,
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.black.withOpacity(0.1),
                  ),
                  itemBuilder: (context, index) {
                    final exercise = program.exercises[index];
                    return _ExerciseItem(
                      exercise: exercise,
                      isDark: isDark,
                      responsive: responsive,
                      index: index + 1,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseItem extends StatelessWidget {
  final Exercise exercise;
  final bool isDark;
  final Responsive responsive;
  final int index;

  const _ExerciseItem({
    required this.exercise,
    required this.isDark,
    required this.responsive,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Index Circle
        Container(
          width: responsive.iconSize(32),
          height: responsive.iconSize(32),
          decoration: BoxDecoration(
            color: isDark
                ? AppTheme.mutedYellow.withOpacity(0.2)
                : AppTheme.primaryYellow.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$index',
              style: TextStyle(
                fontSize: responsive.sp(14),
                fontWeight: FontWeight.bold,
                color: isDark ? AppTheme.mutedYellow : AppTheme.primaryYellow,
              ),
            ),
          ),
        ),
        SizedBox(width: responsive.baseSpacing * 0.75),

        // Exercise Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exercise.name,
                style: TextStyle(
                  fontSize: responsive.sp(16),
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              SizedBox(height: responsive.baseSpacing * 0.25),
              Row(
                children: [
                  Icon(
                    Icons.psychology_outlined,
                    size: responsive.iconSize(14),
                    color: isDark ? Colors.white60 : Colors.black45,
                  ),
                  SizedBox(width: responsive.baseSpacing * 0.25),
                  Expanded(
                    child: Text(
                      exercise.targetMuscle,
                      style: TextStyle(
                        fontSize: responsive.sp(13),
                        color: isDark ? Colors.white60 : Colors.black45,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: responsive.baseSpacing * 0.5),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: responsive.baseSpacing * 0.5,
                      vertical: responsive.baseSpacing * 0.25,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withOpacity(0.1)
                          : Colors.black.withOpacity(0.05),
                      borderRadius:
                          BorderRadius.circular(responsive.borderRadius(8)),
                    ),
                    child: Text(
                      exercise.duration != null
                          ? exercise.duration!
                          : '${exercise.sets} sets × ${exercise.reps} reps',
                      style: TextStyle(
                        fontSize: responsive.sp(12),
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
