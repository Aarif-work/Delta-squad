import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/role_service.dart';
import 'side_bar.dart';
import 'bottom_nav_bar.dart';
import 'dynamic_footer.dart';
import 'footer_toggle_button.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  final String currentPath;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentPath,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;
  bool _isFooterExpanded = false;
  late UserRole _currentUserRole;

  @override
  void initState() {
    super.initState();
    _currentUserRole = RoleService.getCurrentUserRole(widget.currentPath);
  }

  @override
  void didUpdateWidget(MainLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentPath != oldWidget.currentPath) {
      setState(() {
        _currentUserRole = RoleService.getCurrentUserRole(widget.currentPath);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Delta squad 2'),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: RoleService.getRolePrimaryColor(_currentUserRole).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: RoleService.getRolePrimaryColor(_currentUserRole).withOpacity(0.3),
                ),
              ),
              child: Text(
                RoleService.getRoleDisplayName(_currentUserRole),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: RoleService.getRolePrimaryColor(_currentUserRole),
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            onPressed: () {},
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none_rounded),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: AppColors.alertRed,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 8,
                      minHeight: 8,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=admin'),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: CustomSidebar(currentPath: widget.currentPath),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(child: widget.child),
              DynamicFooter(
                userRole: _currentUserRole,
                isExpanded: _isFooterExpanded,
              ),
            ],
          ),
          FooterToggleButton(
            isExpanded: _isFooterExpanded,
            onTap: () {
              setState(() {
                _isFooterExpanded = !_isFooterExpanded;
              });
            },
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          if (index == 0) context.go('/');
          if (index == 4) context.go('/profile');
        },
      ),
    );
  }
}
