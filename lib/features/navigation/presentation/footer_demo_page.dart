import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/role_service.dart';
import 'dynamic_footer.dart';

class FooterDemoPage extends StatefulWidget {
  const FooterDemoPage({super.key});

  @override
  State<FooterDemoPage> createState() => _FooterDemoPageState();
}

class _FooterDemoPageState extends State<FooterDemoPage> {
  UserRole _selectedRole = UserRole.superAdmin;
  bool _isFooterExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Dynamic Footer Demo'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Role Selector
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Role Selection',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: UserRole.values.map((role) {
                    final isSelected = _selectedRole == role;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRole = role;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? RoleService.getRolePrimaryColor(role)
                              : AppColors.background,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: isSelected
                                ? RoleService.getRolePrimaryColor(role)
                                : AppColors.textHint.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Text(
                          RoleService.getRoleDisplayName(role),
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.background
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Footer State: ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isFooterExpanded = !_isFooterExpanded;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _isFooterExpanded
                              ? AppColors.successGreen
                              : AppColors.textHint,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          _isFooterExpanded ? 'Expanded' : 'Collapsed',
                          style: TextStyle(
                            color: AppColors.background,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Current Role Info
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  RoleService.getRolePrimaryColor(_selectedRole).withOpacity(0.1),
                  RoleService.getRolePrimaryColor(_selectedRole).withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: RoleService.getRolePrimaryColor(_selectedRole).withOpacity(0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Role: ${RoleService.getRoleDisplayName(_selectedRole)}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: RoleService.getRolePrimaryColor(_selectedRole),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Permissions: ${RoleService.getRolePermissions(_selectedRole).length} available',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Dynamic Footer
          DynamicFooter(
            userRole: _selectedRole,
            isExpanded: _isFooterExpanded,
          ),
        ],
      ),
    );
  }
}
