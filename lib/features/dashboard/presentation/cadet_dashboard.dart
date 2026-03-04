import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/highlight_card.dart';
import '../../../core/widgets/dashboard_card.dart';
import '../../../core/widgets/progress_chart.dart';

class CadetDashboard extends StatelessWidget {
  const CadetDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Progress, David',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
          ),
          const SizedBox(height: 24),
          HighlightCard(
            title: "Performance Grade: A+",
            subtitle: 'You are in the top 5% of your batch. Keep up the good work!',
            actionText: 'View Badges',
            icon: Icons.workspace_premium_rounded,
            gradient: AppColors.blueGradient,
            onAction: () {},
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Attendance',
                  value: '92%',
                  icon: Icons.event_available_rounded,
                  backgroundColor: AppColors.softBlue,
                  iconColor: AppColors.primaryBlue,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'PT Score',
                  value: '85/100',
                  icon: Icons.fitness_center_rounded,
                  backgroundColor: AppColors.lightPeach,
                  iconColor: AppColors.accentPeach,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          DashboardCard(
            child: ProgressChartWidget(
              title: 'Academic Performance',
              gradientColors: AppColors.coralGradient,
              spots: const [
                FlSpot(0, 4),
                FlSpot(1, 3.8),
                FlSpot(2, 4.2),
                FlSpot(3, 4.5),
                FlSpot(4, 4.3),
                FlSpot(5, 4.8),
                FlSpot(6, 4.9),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Training & Resources',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildResourcesGrid(),
          const SizedBox(height: 24),
          Text(
            'Assigned Tasks',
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
              return DashboardCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Checkbox(
                      value: index == 1,
                      onChanged: (val) {},
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      activeColor: AppColors.primaryBlue,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            index == 0 ? 'Submit Lab Report' : 'Physical Training - Morning',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              decoration: index == 1 ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          Text(index == 0 ? 'Due: Today, 5 PM' : 'Completed: 6:30 AM'),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildResourcesGrid() {
    final resources = [
      {'label': 'PT Log', 'icon': Icons.fitness_center_rounded, 'color': AppColors.accentPeach},
      {'label': 'Library', 'icon': Icons.local_library_rounded, 'color': AppColors.primaryBlue},
      {'label': 'E-Books', 'icon': Icons.menu_book_rounded, 'color': AppColors.successGreen},
      {'label': 'Support', 'icon': Icons.contact_support_rounded, 'color': AppColors.alertRed},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.2,
      ),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: (resource['color'] as Color).withOpacity(0.1)),
            boxShadow: [
              BoxShadow(
                color: (resource['color'] as Color).withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(resource['icon'] as IconData, color: resource['color'] as Color, size: 24),
              const SizedBox(width: 12),
              Text(
                resource['label'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
          ),
        );
      },
    );
  }
}
