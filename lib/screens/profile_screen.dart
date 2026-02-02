import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../utils/localization_helper.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
        body: Container(
      decoration: BoxDecoration(
        gradient: isDark ? AppTheme.darkGradient : AppTheme.lightGradient,
      ),
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: responsive.maxContentWidth,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(responsive.basePadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    context.l10n.t('profile'),
                    style: TextStyle(
                      fontSize: responsive.sp(32),
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  SizedBox(height: responsive.baseSpacing * 1.875),

                  // Profile Picture and Info
                  Center(
                    child: Column(
                      children: [
                        // Profile Picture
                        Container(
                          width: responsive.iconSize(120),
                          height: responsive.iconSize(120),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark
                                ? AppTheme.mutedYellow.withOpacity(0.2)
                                : AppTheme.primaryYellow.withOpacity(0.2),
                            border: Border.all(
                              color: isDark
                                  ? AppTheme.mutedYellow
                                  : AppTheme.primaryYellow,
                              width: 4,
                            ),
                          ),
                          child: Icon(
                            Icons.person,
                            size: responsive.iconSize(60),
                            color: isDark
                                ? AppTheme.mutedYellow
                                : AppTheme.primaryYellow,
                          ),
                        ),
                        SizedBox(height: responsive.baseSpacing),

                        // Name
                        Text(
                          'John Doe',
                          style: TextStyle(
                            fontSize: responsive.sp(24),
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        SizedBox(height: responsive.baseSpacing * 0.25),

                        // Email
                        Text(
                          'johndoe@gmail.com',
                          style: TextStyle(
                            fontSize: responsive.sp(14),
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: responsive.baseSpacing * 2.5),

                  // User Information Section
                  _SectionHeader(
                    title: context.l10n.t('user_information'),
                    isDark: isDark,
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.person_outline,
                    title: context.l10n.t('full_name'),
                    value: 'John Doe',
                    isDark: isDark,
                    onTap: () {
                      // Edit name
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.email_outlined,
                    title: context.l10n.t('email'),
                    value: 'johndoe@gmail.com',
                    isDark: isDark,
                    onTap: () {
                      // Edit email
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.cake_outlined,
                    title: context.l10n.t('age'),
                    value: '25 ${context.l10n.t('years')}',
                    isDark: isDark,
                    onTap: () {
                      // Edit age
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.fitness_center,
                    title: context.l10n.t('fitness_level'),
                    value: context.l10n.t('intermediate'),
                    isDark: isDark,
                    onTap: () {
                      // Edit fitness level
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 1.875),

                  // Account Settings Section
                  _SectionHeader(
                    title: context.l10n.t('account_settings'),
                    isDark: isDark,
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.language,
                    title: context.l10n.t('language'),
                    value: context.localeProvider.locale.languageCode
                        .toUpperCase(),
                    isDark: isDark,
                    showArrow: true,
                    onTap: () {
                      context.localeProvider.toggleLanguage();
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.lock_outline,
                    title: context.l10n.t('change_password'),
                    value: '',
                    isDark: isDark,
                    showArrow: true,
                    onTap: () {
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.notifications_outlined,
                    title: context.l10n.t('notifications'),
                    value: '',
                    isDark: isDark,
                    showArrow: true,
                    onTap: () {
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 0.75),
                  _ProfileItem(
                    icon: Icons.security_outlined,
                    title: context.l10n.t('privacy_security'),
                    value: '',
                    isDark: isDark,
                    showArrow: true,
                    onTap: () {
                      _showComingSoonDialog(context);
                    },
                  ),
                  SizedBox(height: responsive.baseSpacing * 1.875),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    height: responsive.buttonHeight,
                    child: ElevatedButton(
                      onPressed: () {
                        _showLogoutDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              responsive.borderRadius(15)),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout, size: responsive.iconSize(20)),
                          SizedBox(width: responsive.baseSpacing * 0.5),
                          Text(
                            context.l10n.t('logout'),
                            style: TextStyle(
                              fontSize: responsive.sp(16),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: responsive.baseSpacing * 1.25),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }

  void _showLogoutDialog(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(responsive.borderRadius(20)),
          ),
          backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
          title: Text(
            context.l10n.t('logout'),
            style: TextStyle(
              fontSize: responsive.sp(18),
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            context.l10n.t('logout_confirmation'),
            style: TextStyle(
              fontSize: responsive.sp(14),
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(context.l10n.t('cancel')),
            ),
            ElevatedButton(
              onPressed: () {
                // Close dialog
                Navigator.of(context).pop();

                // Navigate to login screen
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text(context.l10n.t('logout')),
            ),
          ],
        );
      },
    );
  }

  void _showComingSoonDialog(BuildContext context) {
    final responsive = context.responsive;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(responsive.borderRadius(20)),
          ),
          backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
          title: Text(
            context.l10n.t('coming_soon'),
            style: TextStyle(
              fontSize: responsive.sp(18),
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            context.l10n.t('feature_coming_soon'),
            style: TextStyle(
              fontSize: responsive.sp(14),
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(context.l10n.t('ok')),
            ),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isDark;

  const _SectionHeader({
    required this.title,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    return Text(
      title,
      style: TextStyle(
        fontSize: responsive.sp(20),
        fontWeight: FontWeight.bold,
        color: isDark ? Colors.white : Colors.black87,
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool isDark;
  final bool showArrow;
  final VoidCallback onTap;

  const _ProfileItem({
    required this.icon,
    required this.title,
    required this.value,
    required this.isDark,
    this.showArrow = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(responsive.basePadding * 0.8),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(responsive.borderRadius(15)),
        ),
        child: Row(
          children: [
            Container(
              width: responsive.iconSize(40),
              height: responsive.iconSize(40),
              decoration: BoxDecoration(
                color: isDark
                    ? AppTheme.mutedYellow.withOpacity(0.2)
                    : AppTheme.primaryYellow.withOpacity(0.2),
                borderRadius:
                    BorderRadius.circular(responsive.borderRadius(10)),
              ),
              child: Icon(
                icon,
                color: isDark ? AppTheme.mutedYellow : AppTheme.primaryYellow,
                size: responsive.iconSize(20),
              ),
            ),
            SizedBox(width: responsive.baseSpacing),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  if (value.isNotEmpty) ...[
                    SizedBox(height: responsive.baseSpacing * 0.25),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: responsive.sp(16),
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (showArrow || value.isNotEmpty)
              Icon(
                Icons.arrow_forward_ios,
                color: isDark ? Colors.white70 : Colors.black54,
                size: responsive.iconSize(16),
              ),
          ],
        ),
      ),
    );
  }
}
