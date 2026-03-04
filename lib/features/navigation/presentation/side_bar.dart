import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/role_service.dart';
import 'dynamic_footer.dart'; // For UserRole enum if not elsewhere

class CustomSidebar extends StatelessWidget {
  final String currentPath;

  const CustomSidebar({super.key, required this.currentPath});

  @override
  Widget build(BuildContext context) {
    final role = RoleService.getCurrentUserRole(currentPath);
    final roleColor = RoleService.getRolePrimaryColor(role);

    return Drawer(
      child: Container(
        color: AppColors.background,
        child: Column(
          children: [
            _SidebarHeader(role: role, roleColor: roleColor),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: _buildMenuItems(context, role, roleColor),
              ),
            ),
            const Divider(height: 1),
            _SidebarItem(
              icon: Icons.logout_rounded,
              label: 'Sign Out',
              isActive: false,
              color: AppColors.alertRed,
              onTap: () => context.go('/login'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems(BuildContext context, UserRole role, Color roleColor) {
    List<Widget> items = [];

    // Common Dashboard link based on role
    items.add(_SidebarItem(
      icon: Icons.dashboard_rounded,
      label: 'Home Dashboard',
      isActive: currentPath == _getRolePath(role),
      color: roleColor,
      onTap: () => context.go(_getRolePath(role)),
    ));

    // Role specific items
    switch (role) {
      case UserRole.superAdmin:
        items.addAll([
          _SidebarItem(
            icon: Icons.people_alt_rounded,
            label: 'System Users',
            isActive: currentPath == '/users',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.security_rounded,
            label: 'Security Center',
            isActive: currentPath == '/security',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.analytics_rounded,
            label: 'Global Reports',
            isActive: currentPath == '/reports',
            color: roleColor,
            onTap: () {},
          ),
        ]);
        break;
      case UserRole.staff:
        items.addAll([
          _SidebarItem(
            icon: Icons.class_rounded,
            label: 'My Classes',
            isActive: currentPath == '/classes',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.assignment_rounded,
            label: 'Grading',
            isActive: currentPath == '/grading',
            color: roleColor,
            onTap: () {},
          ),
        ]);
        break;
      case UserRole.cadet:
        items.addAll([
          _SidebarItem(
            icon: Icons.menu_book_rounded,
            label: 'Learning Center',
            isActive: currentPath == '/learning',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.fitness_center_rounded,
            label: 'PT Schedule',
            isActive: currentPath == '/pt',
            color: roleColor,
            onTap: () {},
          ),
        ]);
        break;
      case UserRole.warden:
        items.addAll([
          _SidebarItem(
            icon: Icons.hotel_rounded,
            label: 'Room Management',
            isActive: currentPath == '/rooms',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.inventory_2_rounded,
            label: 'Inventory',
            isActive: currentPath == '/inventory',
            color: roleColor,
            onTap: () {},
          ),
        ]);
        break;
      case UserRole.deptHead:
        items.addAll([
          _SidebarItem(
            icon: Icons.group_work_rounded,
            label: 'Dept Strategy',
            isActive: currentPath == '/strategy',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.account_balance_wallet_rounded,
            label: 'Budgets',
            isActive: currentPath == '/budgets',
            color: roleColor,
            onTap: () {},
          ),
        ]);
        break;
      case UserRole.admissions:
        items.addAll([
          _SidebarItem(
            icon: Icons.contact_mail_rounded,
            label: 'Leads Pipeline',
            isActive: currentPath == '/leads',
            color: roleColor,
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.campaign_rounded,
            label: 'Marketing',
            isActive: currentPath == '/marketing',
            color: roleColor,
            onTap: () {},
          ),
        ]);
        break;
    }

    items.add(const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Divider(color: AppColors.softBlue, height: 1),
    ));

    items.add(_SidebarItem(
      icon: Icons.person_rounded,
      label: 'My Profile',
      isActive: currentPath == '/profile',
      color: roleColor,
      onTap: () => context.go('/profile'),
    ));

    items.add(_SidebarItem(
      icon: Icons.settings_rounded,
      label: 'App Settings',
      isActive: currentPath == '/settings',
      color: roleColor,
      onTap: () {},
    ));

    return items;
  }

  String _getRolePath(UserRole role) {
    switch (role) {
      case UserRole.superAdmin: return '/';
      case UserRole.staff: return '/staff';
      case UserRole.cadet: return '/cadet';
      case UserRole.deptHead: return '/dept-head';
      case UserRole.warden: return '/warden';
      case UserRole.admissions: return '/admissions';
    }
  }
}

class _SidebarHeader extends StatelessWidget {
  final UserRole role;
  final Color roleColor;

  const _SidebarHeader({required this.role, required this.roleColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
      decoration: BoxDecoration(
        color: roleColor.withOpacity(0.05),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: roleColor, width: 2),
                ),
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.softBlue,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=${role.name}'),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: roleColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.shield_rounded, size: 12, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _getRoleUserName(role),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: roleColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              RoleService.getRoleDisplayName(role).toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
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

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final Color color;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: isActive ? color.withOpacity(0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isActive ? color.withOpacity(0.24) : Colors.transparent,
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          size: 20,
          color: isActive ? color : AppColors.textSecondary,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? color : AppColors.textPrimary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        minLeadingWidth: 0,
      ),
    );
  }
}

