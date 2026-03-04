import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

enum UserRole {
  superAdmin,
  staff,
  cadet,
  deptHead,
  warden,
  admissions,
}

class FooterSection {
  final String title;
  final List<FooterItem> items;
  final IconData icon;
  final Color color;

  const FooterSection({
    required this.title,
    required this.items,
    required this.icon,
    required this.color,
  });
}

class FooterItem {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isExternal;

  const FooterItem({
    required this.label,
    this.onTap,
    this.icon,
    this.isExternal = false,
  });
}

class DynamicFooter extends StatefulWidget {
  final UserRole userRole;
  final bool isExpanded;

  const DynamicFooter({
    super.key,
    required this.userRole,
    this.isExpanded = false,
  });

  @override
  State<DynamicFooter> createState() => _DynamicFooterState();
}

class _DynamicFooterState extends State<DynamicFooter>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _slideAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    if (widget.isExpanded) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(DynamicFooter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<FooterSection> _getFooterSections() {
    switch (widget.userRole) {
      case UserRole.superAdmin:
        return [
          FooterSection(
            title: 'System Control',
            icon: Icons.admin_panel_settings,
            color: const Color(0xFF4A90E2),
            items: [
              const FooterItem(label: 'Admin Panel', icon: Icons.security_rounded),
              const FooterItem(label: 'User Logs', icon: Icons.history_rounded),
              const FooterItem(label: 'Main Settings', icon: Icons.settings_input_component),
            ],
          ),
          FooterSection(
            title: 'Global Analytics',
            icon: Icons.analytics_outlined,
            color: const Color(0xFF4CAF50),
            items: [
              const FooterItem(label: 'Stats Export', icon: Icons.file_download_outlined),
              const FooterItem(label: 'Live Tracker', icon: Icons.track_changes_rounded),
            ],
          ),
          FooterSection(
            title: 'Maintenance',
            icon: Icons.build_circle_outlined,
            color: const Color(0xFFF44336),
            items: [
              const FooterItem(label: 'Backups', icon: Icons.backup_rounded),
              const FooterItem(label: 'Debug Console', icon: Icons.bug_report_rounded),
            ],
          ),
        ];
      case UserRole.cadet:
        return [
          FooterSection(
            title: 'My Academy',
            icon: Icons.school_rounded,
            color: const Color(0xFFFF9800),
            items: [
              const FooterItem(label: 'Courses', icon: Icons.book_rounded),
              const FooterItem(label: 'Results', icon: Icons.assignment_turned_in_rounded),
            ],
          ),
          FooterSection(
            title: 'Cadet Services',
            icon: Icons.person_search_rounded,
            color: const Color(0xFF2196F3),
            items: [
              const FooterItem(label: 'Library', icon: Icons.local_library_rounded),
              const FooterItem(label: 'Help Desk', icon: Icons.help_center_rounded),
            ],
          ),
        ];
      case UserRole.staff:
        return [
          FooterSection(
            title: 'Teaching Tools',
            icon: Icons.assignment_rounded,
            color: const Color(0xFF4CAF50),
            items: [
              const FooterItem(label: 'Attendance', icon: Icons.check_box_outlined),
              const FooterItem(label: 'Class Materials', icon: Icons.folder_open_rounded),
            ],
          ),
          FooterSection(
            title: 'Staff Portal',
            icon: Icons.supervised_user_circle_rounded,
            color: const Color(0xFF9C27B0),
            items: [
              const FooterItem(label: 'Leave Request', icon: Icons.time_to_leave_rounded),
              const FooterItem(label: 'Reports', icon: Icons.assessment_rounded),
            ],
          ),
        ];
      default:
        return [
          const FooterSection(
            title: 'Quick Links',
            icon: Icons.link_rounded,
            color: Color(0xFF607D8B),
            items: [
              FooterItem(label: 'Privacy Policy', icon: Icons.privacy_tip_outlined),
              FooterItem(label: 'Terms of Service', icon: Icons.info_outline_rounded),
              FooterItem(label: 'Contact Support', icon: Icons.contact_support_rounded),
            ],
          ),
        ];
    }
  }

  Color _getRoleColor() {
    switch (widget.userRole) {
      case UserRole.superAdmin: return const Color(0xFF4A90E2);
      case UserRole.cadet: return const Color(0xFFFF9800);
      case UserRole.staff: return const Color(0xFF4CAF50);
      case UserRole.deptHead: return const Color(0xFF9C27B0);
      case UserRole.warden: return const Color(0xFFF44336);
      case UserRole.admissions: return const Color(0xFF00BCD4);
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final sections = _getFooterSections();
    final roleColor = _getRoleColor();
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: roleColor.withOpacity(0.05),
        border: Border(
          top: BorderSide(color: roleColor.withOpacity(0.2), width: 1.5),
        ),
      ),
      child: Column(
        children: [
          // Role-specific Header
          _buildRoleHeader(roleColor),
          
          if (widget.isExpanded)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: isDesktop 
                ? _buildDesktopLayout(sections)
                : _buildMobileLayout(sections),
            ),
          
          // Bottom Bar
          _buildBottomBar(roleColor),
        ],
      ),
    );
  }

  Widget _buildRoleHeader(Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      width: double.infinity,
      color: color.withOpacity(0.08),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shield_rounded, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            '${widget.userRole.name.toUpperCase()} COMMAND CENTER',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(List<FooterSection> sections) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: sections.map((section) => _buildSection(section)).toList(),
    );
  }

  Widget _buildMobileLayout(List<FooterSection> sections) {
    return Column(
      children: sections.map((section) => Padding(
        padding: const EdgeInsets.only(bottom: 24.0),
        child: _buildSection(section),
      )).toList(),
    );
  }

  Widget _buildSection(FooterSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(section.icon, size: 20, color: section.color),
            const SizedBox(width: 12),
            Text(
              section.title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...section.items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: InkWell(
            onTap: item.onTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item.icon != null) Icon(item.icon, size: 14, color: AppColors.textSecondary),
                if (item.icon != null) const SizedBox(width: 8),
                Text(
                  item.label,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildBottomBar(Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: color.withOpacity(0.1))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '© 2026 Delta Squad. Built with Premium Auth.',
            style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
          ),
          Row(
            children: [
              _buildFooterLink('Support', color),
              const SizedBox(width: 16),
              _buildFooterLink('Privacy', color),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
}
