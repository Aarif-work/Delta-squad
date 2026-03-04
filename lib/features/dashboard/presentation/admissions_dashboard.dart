import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/highlight_card.dart';

class AdmissionsDashboard extends StatelessWidget {
  const AdmissionsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Admissions Pipeline',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
          ),
          const SizedBox(height: 24),
          HighlightCard(
            title: "Pipeline Status",
            subtitle: 'You have 12 new leads and 5 follow-ups today.',
            actionText: 'Open Leads',
            icon: Icons.leaderboard_rounded,
            gradient: AppColors.blueGradient,
            onAction: () {},
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'New Leads',
                  value: '12',
                  icon: Icons.person_add_rounded,
                  backgroundColor: AppColors.softBlue,
                  iconColor: AppColors.primaryBlue,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Follow-ups',
                  value: '5',
                  icon: Icons.phone_callback_rounded,
                  backgroundColor: AppColors.lightPeach,
                  iconColor: AppColors.accentPeach,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Conv. Rate',
                  value: '18%',
                  icon: Icons.show_chart_rounded,
                  backgroundColor: AppColors.mintGreen,
                  iconColor: AppColors.successGreen,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Pending Docs',
                  value: '7',
                  icon: Icons.description_rounded,
                  backgroundColor: AppColors.softOrange,
                  iconColor: AppColors.warningOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Application Pipeline',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildPipelineOverview(),
          const SizedBox(height: 24),
          Text(
            'Recent Leads',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildLeadsList(),
        ],
      ),
    );
  }

  Widget _buildPipelineOverview() {
    final stages = [
      {'label': 'Applied', 'count': '45', 'color': AppColors.primaryBlue},
      {'label': 'Interv.', 'count': '12', 'color': AppColors.accentPeach},
      {'label': 'Review', 'count': '8', 'color': AppColors.warningOrange},
      {'label': 'Enrolled', 'count': '22', 'color': AppColors.successGreen},
    ];

    return Row(
      children: stages.map((stage) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: (stage['color'] as Color).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: (stage['color'] as Color).withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Text(
                stage['count'] as String,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: stage['color'] as Color,
                ),
              ),
              Text(
                stage['label'] as String,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildLeadsList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final leads = [
          {'name': 'James Wilson', 'program': 'Cyber Security', 'status': 'New'},
          {'name': 'Elena Rodriguez', 'program': 'Intelligence Ops', 'status': 'Called'},
          {'name': 'Marcus Chen', 'program': 'Drone Pilot', 'status': 'Meeting'},
        ];
        final lead = leads[index];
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
              const CircleAvatar(
                backgroundColor: AppColors.scaffoldBackground,
                child: Icon(Icons.person_outline, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lead['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(lead['program']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.softBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  lead['status']!,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
