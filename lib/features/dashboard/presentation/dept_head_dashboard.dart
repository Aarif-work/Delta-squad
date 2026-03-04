import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/highlight_card.dart';

class DeptHeadDashboard extends StatelessWidget {
  const DeptHeadDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dept. Performance',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
          ),
          const SizedBox(height: 24),
          HighlightCard(
            title: "Department KPIs",
            subtitle: 'Academic and Staff performance is at 88% this month.',
            actionText: 'Manage Staff',
            icon: Icons.corporate_fare_rounded,
            gradient: AppColors.blueGradient,
            onAction: () {},
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Dept. Tasks',
                  value: '24',
                  icon: Icons.assignment_turned_in_rounded,
                  backgroundColor: AppColors.softBlue,
                  iconColor: AppColors.primaryBlue,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Staff Present',
                  value: '18/20',
                  icon: Icons.people_outline_rounded,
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
                  label: 'Leave Req.',
                  value: '3',
                  icon: Icons.time_to_leave_rounded,
                  backgroundColor: AppColors.softOrange,
                  iconColor: AppColors.warningOrange,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Sessions',
                  value: '12',
                  icon: Icons.history_edu_rounded,
                  backgroundColor: AppColors.lightPeach,
                  iconColor: AppColors.accentPeach,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Staff Activity Feed',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildActivityFeed(),
        ],
      ),
    );
  }

  Widget _buildActivityFeed() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final activities = [
          {'staff': 'Dr. Smith', 'action': 'Uploaded grades for CS201', 'time': '10 mins ago'},
          {'staff': 'Prof. Jones', 'action': 'Requested leave for tomorrow', 'time': '1 hour ago'},
          {'staff': 'Admin Sarah', 'action': 'Updated session schedule', 'time': '3 hours ago'},
        ];
        final activity = activities[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.softBlue,
                child: Text(activity['staff']![0], style: const TextStyle(color: AppColors.primaryBlue)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(activity['staff']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(activity['action']!, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              Text(activity['time']!, style: const TextStyle(fontSize: 11, color: AppColors.textHint)),
            ],
          ),
        );
      },
    );
  }
}
