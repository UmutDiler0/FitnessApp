import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/workout_data.dart';
import '../utils/responsive.dart';
import 'workout_detail_screen.dart';

class WorkoutOverviewScreen extends StatelessWidget {
  const WorkoutOverviewScreen({super.key});

  IconData _getBodyRegionIcon(String region) {
    switch (region) {
      case 'Chest':
        return Icons.accessibility_new;
      case 'Back':
        return Icons.recent_actors;
      case 'Legs':
        return Icons.directions_run;
      case 'Arms':
        return Icons.fitness_center;
      case 'Core':
        return Icons.circle;
      default:
        return Icons.fitness_center;
    }
  }

  Color _getBodyRegionColor(String region, bool isDark) {
    switch (region) {
      case 'Chest':
        return Colors.red;
      case 'Back':
        return Colors.blue;
      case 'Legs':
        return Colors.green;
      case 'Arms':
        return Colors.orange;
      case 'Core':
        return isDark ? AppTheme.mutedYellow : AppTheme.primaryYellow;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bodyRegions = WorkoutDataService.getBodyRegions();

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: EdgeInsets.all(responsive.basePadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Workouts',
                          style: TextStyle(
                            fontSize: responsive.sp(32),
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        SizedBox(height: responsive.baseSpacing * 0.5),
                        Text(
                          'Choose your workout program',
                          style: TextStyle(
                            fontSize: responsive.sp(16),
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Body Regions List
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(
                          horizontal: responsive.basePadding),
                      itemCount: bodyRegions.length,
                      itemBuilder: (context, index) {
                        final region = bodyRegions[index];
                        final programs =
                            WorkoutDataService.getProgramsByRegion(region);
                        final icon = _getBodyRegionIcon(region);
                        final color = _getBodyRegionColor(region, isDark);

                        return Padding(
                          padding:
                              EdgeInsets.only(bottom: responsive.baseSpacing),
                          child: _BodyRegionCard(
                            region: region,
                            programCount: programs.length,
                            icon: icon,
                            color: color,
                            isDark: isDark,
                            responsive: responsive,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => WorkoutDetailScreen(
                                    bodyRegion: region,
                                  ),
                                ),
                              );
                            },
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

class _BodyRegionCard extends StatelessWidget {
  final String region;
  final int programCount;
  final IconData icon;
  final Color color;
  final bool isDark;
  final Responsive responsive;
  final VoidCallback onTap;

  const _BodyRegionCard({
    required this.region,
    required this.programCount,
    required this.icon,
    required this.color,
    required this.isDark,
    required this.responsive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(responsive.basePadding),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(responsive.borderRadius(20)),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Icon Container
            Container(
              width: responsive.iconSize(60),
              height: responsive.iconSize(60),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius:
                    BorderRadius.circular(responsive.borderRadius(15)),
              ),
              child: Icon(
                icon,
                color: color,
                size: responsive.iconSize(32),
              ),
            ),
            SizedBox(width: responsive.baseSpacing),

            // Region Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    region,
                    style: TextStyle(
                      fontSize: responsive.sp(20),
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.25),
                  Text(
                    '$programCount workout${programCount > 1 ? 's' : ''} available',
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow
            Icon(
              Icons.arrow_forward_ios,
              color: isDark ? Colors.white70 : Colors.black54,
              size: responsive.iconSize(20),
            ),
          ],
        ),
      ),
    );
  }
}
