import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/workout_data.dart';
import '../utils/responsive.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final userProgress = WorkoutDataService.userProgress;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppTheme.darkGradient : AppTheme.lightGradient,
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: responsive.maxContentWidth),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(responsive.basePadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome Back!',
                              style: TextStyle(
                                fontSize: responsive.sp(28),
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                            SizedBox(height: responsive.baseSpacing * 0.25),
                            Text(
                              'Level ${userProgress.level} Athlete',
                              style: TextStyle(
                                fontSize: responsive.sp(16),
                                color: isDark ? Colors.white70 : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding:
                              EdgeInsets.all(responsive.baseSpacing * 0.75),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppTheme.mutedYellow.withOpacity(0.2)
                                : AppTheme.primaryYellow.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(
                                responsive.borderRadius(15)),
                          ),
                          child: Icon(
                            Icons.emoji_events,
                            size: responsive.iconSize(32),
                            color: isDark
                                ? AppTheme.mutedYellow
                                : AppTheme.primaryYellow,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: responsive.baseSpacing * 1.875),

                    // Stats Cards
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.local_fire_department,
                            title: 'Streak',
                            value: '${userProgress.currentStreak} days',
                            color: Colors.orange,
                            isDark: isDark,
                          ),
                        ),
                        SizedBox(width: responsive.baseSpacing * 0.75),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.fitness_center,
                            title: 'Total',
                            value: '${userProgress.totalWorkouts}',
                            color: isDark
                                ? AppTheme.mutedYellow
                                : AppTheme.primaryYellow,
                            isDark: isDark,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: responsive.baseSpacing * 1.875),

                    // Weekly Progress
                    Container(
                      padding: EdgeInsets.all(responsive.basePadding),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withOpacity(0.05)
                            : Colors.white.withOpacity(0.7),
                        borderRadius:
                            BorderRadius.circular(responsive.borderRadius(20)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Weekly Progress',
                                style: TextStyle(
                                  fontSize: responsive.sp(16),
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              Text(
                                '${userProgress.workoutsThisWeek}/5 workouts',
                                style: TextStyle(
                                  fontSize: responsive.sp(14),
                                  color:
                                      isDark ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: responsive.baseSpacing),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                                responsive.borderRadius(10)),
                            child: LinearProgressIndicator(
                              value: userProgress.weeklyProgress,
                              minHeight: responsive.baseSpacing * 0.75,
                              backgroundColor: Colors.grey[300],
                              color: isDark
                                  ? AppTheme.mutedYellow
                                  : AppTheme.primaryYellow,
                            ),
                          ),
                          SizedBox(height: responsive.baseSpacing * 0.5),
                          Text(
                            '${(userProgress.weeklyProgress * 100).toInt()}% of weekly goal',
                            style: TextStyle(
                              fontSize: responsive.sp(12),
                              color: isDark ? Colors.white60 : Colors.black45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: responsive.baseSpacing * 1.875),

                    // Call to Action
                    if (!userProgress.hasCompletedTodayWorkout) ...[
                      Container(
                        padding: EdgeInsets.all(responsive.basePadding * 1.2),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isDark
                                ? [
                                    AppTheme.mutedYellow,
                                    AppTheme.darkYellow,
                                  ]
                                : [
                                    AppTheme.primaryYellow,
                                    AppTheme.lightYellow,
                                  ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(
                              responsive.borderRadius(20)),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark
                                      ? AppTheme.mutedYellow
                                      : AppTheme.primaryYellow)
                                  .withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.notifications_active,
                                  color: isDark ? Colors.white : Colors.black87,
                                  size: responsive.iconSize(28),
                                ),
                                SizedBox(width: responsive.baseSpacing * 0.75),
                                Expanded(
                                  child: Text(
                                    'Ready for Today\'s Workout?',
                                    style: TextStyle(
                                      fontSize: responsive.sp(20),
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: responsive.baseSpacing * 0.75),
                            Text(
                              'You haven\'t completed a workout today. Let\'s keep that streak going!',
                              style: TextStyle(
                                fontSize: responsive.sp(14),
                                color: isDark ? Colors.white70 : Colors.black54,
                              ),
                            ),
                            SizedBox(height: responsive.baseSpacing * 1.25),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Navigate to workout screen via bottom nav
                                  DefaultTabController.of(context).animateTo(1);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      isDark ? Colors.white : Colors.black87,
                                  foregroundColor:
                                      isDark ? Colors.black87 : Colors.white,
                                  padding: EdgeInsets.symmetric(
                                      vertical: responsive.baseSpacing),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        responsive.borderRadius(15)),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.play_arrow,
                                        size: responsive.iconSize(24)),
                                    SizedBox(
                                        width: responsive.baseSpacing * 0.5),
                                    Text(
                                      'Start a Workout',
                                      style: TextStyle(
                                        fontSize: responsive.sp(16),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      // Completed workout message
                      Container(
                        padding: EdgeInsets.all(responsive.basePadding),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                              responsive.borderRadius(20)),
                          border: Border.all(
                            color: Colors.green,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: responsive.iconSize(32),
                            ),
                            SizedBox(width: responsive.baseSpacing),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Workout Complete!',
                                    style: TextStyle(
                                      fontSize: responsive.sp(18),
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                  SizedBox(
                                      height: responsive.baseSpacing * 0.25),
                                  Text(
                                    'Great job! You\'ve completed today\'s workout.',
                                    style: TextStyle(
                                      fontSize: responsive.sp(14),
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(height: responsive.baseSpacing * 1.875),

                    // Quick Stats
                    Text(
                      'Your Stats',
                      style: TextStyle(
                        fontSize: responsive.sp(20),
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    SizedBox(height: responsive.baseSpacing),
                    Row(
                      children: [
                        Expanded(
                          child: _InfoCard(
                            label: 'This Week',
                            value: '${userProgress.workoutsThisWeek}',
                            isDark: isDark,
                          ),
                        ),
                        SizedBox(width: responsive.baseSpacing * 0.75),
                        Expanded(
                          child: _InfoCard(
                            label: 'Level',
                            value: '${userProgress.level}',
                            isDark: isDark,
                          ),
                        ),
                        SizedBox(width: responsive.baseSpacing * 0.75),
                        Expanded(
                          child: _InfoCard(
                            label: 'Streak',
                            value: '${userProgress.currentStreak}d',
                            isDark: isDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;
  final bool isDark;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    return Container(
      padding: EdgeInsets.all(responsive.baseSpacing),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(responsive.borderRadius(20)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: responsive.iconSize(32)),
          SizedBox(height: responsive.baseSpacing * 0.5),
          Text(
            value,
            style: TextStyle(
              fontSize: responsive.sp(20),
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          SizedBox(height: responsive.baseSpacing * 0.25),
          Text(
            title,
            style: TextStyle(
              fontSize: responsive.sp(12),
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _InfoCard({
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: responsive.baseSpacing,
        horizontal: responsive.baseSpacing * 0.75,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(responsive.borderRadius(15)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: responsive.sp(24),
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          SizedBox(height: responsive.baseSpacing * 0.25),
          Text(
            label,
            style: TextStyle(
              fontSize: responsive.sp(11),
              color: isDark ? Colors.white70 : Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
