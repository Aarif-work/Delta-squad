import 'package:flutter/material.dart';
import '../../features/navigation/presentation/dynamic_footer.dart';

class RoleService {
  static UserRole getCurrentUserRole(String route) {
    switch (route) {
      case '/':
        return UserRole.superAdmin;
      case '/staff':
        return UserRole.staff;
      case '/cadet':
        return UserRole.cadet;
      case '/dept-head':
        return UserRole.deptHead;
      case '/warden':
        return UserRole.warden;
      case '/admissions':
        return UserRole.admissions;
      default:
        return UserRole.superAdmin; // Default fallback
    }
  }

  static String getRoleDisplayName(UserRole role) {
    switch (role) {
      case UserRole.superAdmin:
        return 'Super Administrator';
      case UserRole.staff:
        return 'Staff Member';
      case UserRole.cadet:
        return 'Cadet';
      case UserRole.deptHead:
        return 'Department Head';
      case UserRole.warden:
        return 'Warden';
      case UserRole.admissions:
        return 'Admissions Officer';
    }
  }

  static Color getRolePrimaryColor(UserRole role) {
    switch (role) {
      case UserRole.superAdmin:
        return const Color(0xFF4A90E2);
      case UserRole.staff:
        return const Color(0xFF4CAF50);
      case UserRole.cadet:
        return const Color(0xFFFF9800);
      case UserRole.deptHead:
        return const Color(0xFF9C27B0);
      case UserRole.warden:
        return const Color(0xFFF44336);
      case UserRole.admissions:
        return const Color(0xFF00BCD4);
    }
  }

  static List<String> getRolePermissions(UserRole role) {
    switch (role) {
      case UserRole.superAdmin:
        return [
          'user_management',
          'system_settings',
          'audit_logs',
          'security_center',
          'full_analytics',
          'system_backup',
          'maintenance_mode',
          'emergency_alerts',
        ];
      case UserRole.staff:
        return [
          'grade_management',
          'attendance_tracking',
          'course_materials',
          'schedule_management',
          'student_records',
          'counseling_access',
          'progress_reports',
        ];
      case UserRole.cadet:
        return [
          'view_courses',
          'view_grades',
          'submit_assignments',
          'view_schedule',
          'physical_training',
          'drills_access',
          'progress_tracking',
          'library_access',
          'study_materials',
          'help_center',
        ];
      case UserRole.deptHead:
        return [
          'staff_management',
          'budget_management',
          'department_reports',
          'planning_tools',
          'workflow_management',
          'compliance_monitoring',
          'quality_control',
        ];
      case UserRole.warden:
        return [
          'room_assignments',
          'maintenance_requests',
          'inventory_management',
          'inspections',
          'resident_directory',
          'discipline_management',
          'wellness_monitoring',
        ];
      case UserRole.admissions:
        return [
          'application_management',
          'screening_tools',
          'interview_scheduling',
          'enrollment_processing',
          'event_management',
          'marketing_tools',
          'partnership_coordination',
        ];
    }
  }
}
