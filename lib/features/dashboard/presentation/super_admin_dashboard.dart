import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/highlight_card.dart';
import '../../../core/widgets/dashboard_card.dart';
import '../../../core/widgets/progress_chart.dart';

class SuperAdminDashboard extends StatelessWidget {
  const SuperAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hello, Admin!',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Here is what is happening across the foundation.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          HighlightCard(
            title: 'Foundation Overview',
            subtitle: 'Real-time analytics across all departments and sessions.',
            actionText: 'View Full Report',
            icon: Icons.analytics_rounded,
            gradient: AppColors.blueGradient,
            onAction: () {},
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Attendance',
                  value: '94.2%',
                  icon: Icons.people_rounded,
                  backgroundColor: AppColors.softBlue,
                  iconColor: AppColors.primaryBlue,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Tasks Cmpl',
                  value: '88%',
                  icon: Icons.task_alt_rounded,
                  backgroundColor: AppColors.mintGreen,
                  iconColor: AppColors.successGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Admissions',
                  value: '42',
                  icon: Icons.school_rounded,
                  backgroundColor: AppColors.lightPeach,
                  iconColor: AppColors.accentPeach,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Tickets',
                  value: '12',
                  icon: Icons.confirmation_number_rounded,
                  backgroundColor: AppColors.lightRed,
                  iconColor: AppColors.alertRed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          DashboardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'System Status',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.mintGreen.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.successGreen.withOpacity(0.3)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle_rounded, size: 12, color: AppColors.successGreen),
                          SizedBox(width: 4),
                          Text(
                            '99.9% Uptime',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.successGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    _HealthMetric(label: 'Sync Latency', value: '42ms', color: AppColors.primaryBlue),
                    _HealthMetric(label: 'DB Load', value: '14%', color: AppColors.accentPeach),
                    _HealthMetric(label: 'Cache Hit', value: '98%', color: AppColors.successGreen),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DashboardCard(
            child: ProgressChartWidget(
              title: 'Global Academy Performance',
              gradientColors: AppColors.blueGradient,
              spots: const [
                FlSpot(0, 3),
                FlSpot(1, 4),
                FlSpot(2, 3.5),
                FlSpot(3, 5),
                FlSpot(4, 4),
                FlSpot(5, 5.5),
                FlSpot(6, 4.5),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Critical Active Alerts',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 2,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final alerts = [
                {
                  'title': 'Server Latency: Region A',
                  'desc': 'Response time increased by 30%',
                  'icon': Icons.speed_rounded,
                  'color': AppColors.warningOrange,
                },
                {
                  'title': 'Security Drill Required',
                  'desc': 'Next drill: 14:00, tomorrow',
                  'icon': Icons.security_rounded,
                  'color': AppColors.primaryBlue,
                },
              ];
              final alert = alerts[index];
              return DashboardCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (alert['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(alert['icon'] as IconData, color: alert['color'] as Color),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            alert['title'] as String,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(alert['desc'] as String, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HealthMetric extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _HealthMetric({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
