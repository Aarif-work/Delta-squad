import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/highlight_card.dart';
import '../../../core/widgets/dashboard_card.dart';

class StaffDashboard extends StatelessWidget {
  const StaffDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=staff'),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, Sarah!',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('Staff Member • Dept. A'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          HighlightCard(
            title: "Today's Responsibilities",
            subtitle: 'You have 4 pending tasks and 2 scheduled sessions for today.',
            actionText: 'View Schedule',
            icon: Icons.calendar_today_rounded,
            gradient: AppColors.coralGradient,
            onAction: () {},
          ),
          const SizedBox(height: 24),
          Text(
            'Activity Stats',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'My Tasks',
                  value: '8',
                  icon: Icons.assignment_rounded,
                  backgroundColor: AppColors.softBlue,
                  iconColor: AppColors.primaryBlue,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  label: 'Attendance',
                  value: '98%',
                  icon: Icons.how_to_reg_rounded,
                  backgroundColor: AppColors.mintGreen,
                  iconColor: AppColors.successGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Teaching Tools',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildQuickAccessGrid(),
          const SizedBox(height: 24),
          Text(
            'Upcoming Classes',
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
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.softBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          index == 0 ? '09' : '11',
                          style: const TextStyle(
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            index == 0 ? 'Digital Forensics 101' : 'Advanced Cryptography',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text('Room 304 • Session B'),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessGrid() {
    final tools = [
      {'label': 'Mark Atten.', 'icon': Icons.how_to_reg_rounded, 'color': AppColors.primaryBlue},
      {'label': 'Enter Grades', 'icon': Icons.grade_rounded, 'color': AppColors.successGreen},
      {'label': 'Syllabus', 'icon': Icons.menu_book_rounded, 'color': AppColors.accentPeach},
      {'label': 'Exam Portal', 'icon': Icons.computer_rounded, 'color': AppColors.alertRed},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemCount: tools.length,
      itemBuilder: (context, index) {
        final tool = tools[index];
        return InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (tool['color'] as Color).withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: (tool['color'] as Color).withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Icon(tool['icon'] as IconData, color: tool['color'] as Color, size: 20),
                const SizedBox(width: 8),
                Text(
                  tool['label'] as String,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
