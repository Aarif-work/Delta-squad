import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/highlight_card.dart';

class WardenDashboard extends StatelessWidget {
  const WardenDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operations Status',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
          ),
          const SizedBox(height: 24),
          HighlightCard(
            title: "Facility Overview",
            subtitle: '8 open maintenance tickets require your attention.',
            actionText: 'View Tickets',
            icon: Icons.settings_remote_rounded,
            gradient: AppColors.coralGradient,
            onAction: () {},
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Open Tickets',
                  value: '8',
                  icon: Icons.bug_report_rounded,
                  backgroundColor: AppColors.lightRed,
                  iconColor: AppColors.alertRed,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Room Alloc.',
                  value: '95%',
                  icon: Icons.hotel_rounded,
                  backgroundColor: AppColors.softBlue,
                  iconColor: AppColors.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Stock Alerts',
                  value: 'Low',
                  icon: Icons.inventory_rounded,
                  backgroundColor: AppColors.softOrange,
                  iconColor: AppColors.warningOrange,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Approvals',
                  value: '5',
                  icon: Icons.verified_rounded,
                  backgroundColor: AppColors.mintGreen,
                  iconColor: AppColors.successGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Maintenance Requests',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildMaintenanceList(),
        ],
      ),
    );
  }

  Widget _buildMaintenanceList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final List<Map<String, String>> requests = [
          {'room': 'B-102', 'issue': 'Leaking Tap', 'status': 'High', 'color': 'red'},
          {'room': 'C-304', 'issue': 'Fan Repair', 'status': 'Med', 'color': 'orange'},
          {'room': 'A-005', 'issue': 'Clogged Drain', 'status': 'Low', 'color': 'blue'},
          {'room': 'B-310', 'issue': 'AC Noise', 'status': 'High', 'color': 'red'},
        ];
        final request = requests[index];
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
                backgroundColor: request['color'] == 'red' 
                  ? AppColors.lightRed 
                  : request['color'] == 'orange' 
                    ? AppColors.softOrange 
                    : AppColors.softBlue,
                child: Icon(
                  Icons.report_problem_outlined,
                  size: 18,
                  color: request['color'] == 'red' 
                  ? AppColors.alertRed 
                  : request['color'] == 'orange' 
                    ? AppColors.warningOrange 
                    : AppColors.primaryBlue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request['issue']!,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    Text(
                      'Room ${request['room']}',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: request['color'] == 'red' 
                    ? AppColors.lightRed 
                    : request['color'] == 'orange' 
                      ? AppColors.softOrange 
                      : AppColors.softBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  request['status']!,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: request['color'] == 'red' 
                    ? AppColors.alertRed 
                    : request['color'] == 'orange' 
                      ? AppColors.warningOrange 
                      : AppColors.primaryBlue,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
