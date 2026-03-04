import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/dashboard_card.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/progress_chart.dart';
import '../../../core/services/role_service.dart';
import '../../navigation/presentation/dynamic_footer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // For manual testing, you can change the default role here
    final role = UserRole.superAdmin; 
    final roleColor = RoleService.getRolePrimaryColor(role);
    final userName = _getRoleUserName(role);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: roleColor.withOpacity(0.2), width: 8),
                ),
              ),
              CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=${role.name}'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            userName,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: roleColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: roleColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              RoleService.getRoleDisplayName(role).toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 10,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Attendance',
                  value: '94%',
                  icon: Icons.calendar_today_rounded,
                  backgroundColor: roleColor.withOpacity(0.1),
                  iconColor: roleColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Activity',
                  value: 'High',
                  icon: Icons.bolt_rounded,
                  backgroundColor: AppColors.mintGreen,
                  iconColor: AppColors.successGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          DashboardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Account Details',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                _InfoTile(
                  label: 'Official Email',
                  value: '${role.name}@deltasquad.org',
                  icon: Icons.email_rounded,
                ),
                _InfoTile(
                  label: 'Personnel ID',
                  value: 'DS-2026-${role.index + 100}',
                  icon: Icons.fingerprint_rounded,
                ),
                _InfoTile(
                  label: 'Security Clearance',
                  value: role == UserRole.superAdmin ? 'Level 5 (Max)' : 'Level 2',
                  icon: Icons.verified_user_rounded,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DashboardCard(
            child: ProgressChartWidget(
              title: 'Activity Trends',
              gradientColors: [roleColor, roleColor.withOpacity(0.5)],
              spots: const [
                FlSpot(0, 2),
                FlSpot(1, 3.5),
                FlSpot(2, 3),
                FlSpot(3, 4.5),
                FlSpot(4, 4),
                FlSpot(5, 5),
                FlSpot(6, 4.8),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DashboardCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                _SettingToggle(
                  label: 'Biometric Login',
                  value: true,
                  onChanged: (val) {},
                  activeColor: roleColor,
                ),
                const Divider(color: AppColors.softBlue),
                _SettingToggle(
                  label: 'Push Notifications',
                  value: true,
                  onChanged: (val) {},
                  activeColor: roleColor,
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  String _getRoleUserName(UserRole role) {
    switch (role) {
      case UserRole.superAdmin: return 'Command Admin';
      case UserRole.staff: return 'Prof. Henderson';
      case UserRole.cadet: return 'Cadet Mitchell';
      case UserRole.deptHead: return 'Director Vance';
      case UserRole.warden: return 'Chief Warden';
      case UserRole.admissions: return 'Sarah Jenkins';
    }
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _InfoTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingToggle extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeColor;

  const _SettingToggle({
    required this.label,
    required this.value,
    required this.onChanged,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: activeColor ?? AppColors.primaryBlue,
          activeTrackColor: (activeColor ?? AppColors.primaryBlue).withOpacity(0.5),
        ),
      ],
    );
  }
}
