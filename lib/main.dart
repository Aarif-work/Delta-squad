import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/navigation/presentation/main_layout.dart';
import 'features/dashboard/presentation/super_admin_dashboard.dart';
import 'features/dashboard/presentation/staff_dashboard.dart';
import 'features/dashboard/presentation/cadet_dashboard.dart';
import 'features/dashboard/presentation/dept_head_dashboard.dart';
import 'features/dashboard/presentation/warden_dashboard.dart';
import 'features/dashboard/presentation/admissions_dashboard.dart';
import 'features/profile/presentation/profile_page.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/navigation/presentation/footer_demo_page.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const DeltaSquadApp());
}

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(
          currentPath: state.uri.path,
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SuperAdminDashboard(),
        ),
        GoRoute(
          path: '/staff',
          builder: (context, state) => const StaffDashboard(),
        ),
        GoRoute(
          path: '/cadet',
          builder: (context, state) => const CadetDashboard(),
        ),
        GoRoute(
          path: '/dept-head',
          builder: (context, state) => const DeptHeadDashboard(),
        ),
        GoRoute(
          path: '/warden',
          builder: (context, state) => const WardenDashboard(),
        ),
        GoRoute(
          path: '/admissions',
          builder: (context, state) => const AdmissionsDashboard(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: '/footer-demo',
          builder: (context, state) => const FooterDemoPage(),
        ),
      ],
    ),
  ],
);

class DeltaSquadApp extends StatelessWidget {
  const DeltaSquadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Delta squad 2',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: _router,
    );
  }
}
