import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/academics/presentation/cubit/academics_cubit.dart';
import '../../features/academics/presentation/pages/academics_page.dart';
import '../../features/assignments/presentation/cubit/assignments_cubit.dart';
import '../../features/assignments/presentation/pages/assignments_page.dart';
import '../../features/attendance/presentation/cubit/attendance_cubit.dart';
import '../../features/attendance/presentation/pages/attendance_page.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/events/presentation/cubit/events_cubit.dart';
import '../../features/events/presentation/pages/events_page.dart';
import '../../features/messaging/presentation/cubit/messaging_cubit.dart';
import '../../features/messaging/presentation/pages/messaging_page.dart';
import '../../features/navigation/presentation/pages/main_navigation_shell.dart';
import '../../features/notices/presentation/cubit/notices_cubit.dart';
import '../../features/notices/presentation/pages/notices_page.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/routine/presentation/cubit/routine_cubit.dart';
import '../../features/services/presentation/cubit/services_cubit.dart';
import '../../features/services/presentation/pages/services_page.dart';
import '../../injection_container.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String mainShell = '/main';
  static const String attendance = '/attendance';
  static const String assignments = '/assignments';
  static const String academics = '/academics';
  static const String events = '/events';
  static const String services = '/services';
  static const String notices = '/notices';
  static const String routine = '/routine';
  static const String profile = '/profile';
  static const String messaging = '/messaging';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
      case onboarding:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<OnboardingCubit>()..loadOnboarding(),
            child: const OnboardingPage(),
          ),
          settings: settings,
        );
      case login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<AuthCubit>(),
            child: const LoginPage(),
          ),
          settings: settings,
        );
      case mainShell:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => sl<DashboardCubit>()..loadDashboard(),
              ),
              BlocProvider(
                create: (_) => sl<RoutineCubit>()..loadWeeklyRoutine(),
              ),
              BlocProvider(
                create: (_) => sl<NoticesCubit>()..loadNotices(),
              ),
              BlocProvider(
                create: (_) => sl<MessagingCubit>()..loadChannels(),
              ),
              BlocProvider(
                create: (_) => sl<ProfileCubit>()..loadProfile(),
              ),
            ],
            child: const MainNavigationShell(),
          ),
          settings: settings,
        );
      case academics:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<AcademicsCubit>()..loadAcademics(),
            child: const AcademicsPage(),
          ),
          settings: settings,
        );
      case assignments:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<AssignmentsCubit>()..loadAssignments(),
            child: const AssignmentsPage(),
          ),
          settings: settings,
        );
      case events:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<EventsCubit>()..loadEvents(),
            child: const EventsPage(),
          ),
          settings: settings,
        );
      case services:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<ServicesCubit>()..loadServices(),
            child: const ServicesPage(),
          ),
          settings: settings,
        );
      case attendance:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<AttendanceCubit>()..loadAttendance(),
            child: const AttendancePage(),
          ),
          settings: settings,
        );
      case notices:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<NoticesCubit>()..loadNotices(),
            child: const NoticesPage(),
          ),
          settings: settings,
        );
      case messaging:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<MessagingCubit>()..loadChannels(),
            child: const MessagingPage(),
          ),
          settings: settings,
        );
      case profile:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<ProfileCubit>()..loadProfile(),
            child: const ProfilePage(),
          ),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Under Construction')),
            body: Center(
              child: Text(
                'Route "${settings.name}" is planned on the roadmap.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
          settings: settings,
        );
    }
  }
}
