import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/theme_cubit.dart';

// Dashboard feature
import 'features/dashboard/data/datasources/dashboard_local_data_source.dart';
import 'features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/repositories/dashboard_repository.dart';
import 'features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import 'features/dashboard/domain/usecases/register_event_usecase.dart';
import 'features/dashboard/presentation/cubit/dashboard_cubit.dart';

// Routine feature
import 'features/routine/data/datasources/routine_local_data_source.dart';
import 'features/routine/data/datasources/routine_remote_data_source.dart';
import 'features/routine/data/repositories/routine_repository_impl.dart';
import 'features/routine/domain/repositories/routine_repository.dart';
import 'features/routine/domain/usecases/get_weekly_routine_usecase.dart';
import 'features/routine/domain/usecases/select_routine_day_usecase.dart';
import 'features/routine/presentation/cubit/routine_cubit.dart';

// Attendance feature
import 'features/attendance/data/datasources/attendance_local_data_source.dart';
import 'features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'features/attendance/data/repositories/attendance_repository_impl.dart';
import 'features/attendance/domain/repositories/attendance_repository.dart';
import 'features/attendance/domain/usecases/get_attendance_data_usecase.dart';
import 'features/attendance/domain/usecases/simulate_absence_usecase.dart';
import 'features/attendance/presentation/cubit/attendance_cubit.dart';

// Profile feature
import 'features/profile/data/datasources/profile_local_data_source.dart';
import 'features/profile/data/datasources/profile_remote_data_source.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_student_profile_usecase.dart';
import 'features/profile/domain/usecases/toggle_settings_usecases.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';

// Auth feature
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/biometric_login_usecase.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/domain/usecases/login_with_credentials_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

// Onboarding feature
import 'features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'features/onboarding/domain/repositories/onboarding_repository.dart';
import 'features/onboarding/domain/usecases/check_onboarding_status_usecase.dart';
import 'features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
import 'features/onboarding/domain/usecases/get_onboarding_items_usecase.dart';
import 'features/onboarding/presentation/cubit/onboarding_cubit.dart';

// Splash & Lifecycle Router feature
import 'features/splash/data/datasources/splash_local_data_source.dart';
import 'features/splash/data/repositories/splash_repository_impl.dart';
import 'features/splash/domain/repositories/splash_repository.dart';
import 'features/splash/domain/usecases/resolve_initial_route_usecase.dart';

// Notices feature
import 'features/notices/data/datasources/notices_local_data_source.dart';
import 'features/notices/data/datasources/notices_remote_data_source.dart';
import 'features/notices/data/repositories/notices_repository_impl.dart';
import 'features/notices/domain/repositories/notices_repository.dart';
import 'features/notices/domain/usecases/get_notices_usecase.dart';
import 'features/notices/domain/usecases/mark_notice_read_usecase.dart';
import 'features/notices/presentation/cubit/notices_cubit.dart';

// Messaging feature
import 'features/messaging/data/datasources/messaging_local_data_source.dart';
import 'features/messaging/data/datasources/messaging_remote_data_source.dart';
import 'features/messaging/data/repositories/messaging_repository_impl.dart';
import 'features/messaging/domain/repositories/messaging_repository.dart';
import 'features/messaging/domain/usecases/get_channels_usecase.dart';
import 'features/messaging/domain/usecases/mark_channel_read_usecase.dart';
import 'features/messaging/domain/usecases/send_message_usecase.dart';
import 'features/messaging/presentation/cubit/messaging_cubit.dart';

// Assignments feature
import 'features/assignments/data/datasources/assignments_local_data_source.dart';
import 'features/assignments/data/datasources/assignments_remote_data_source.dart';
import 'features/assignments/data/repositories/assignments_repository_impl.dart';
import 'features/assignments/domain/repositories/assignments_repository.dart';
import 'features/assignments/domain/usecases/get_assignments_usecase.dart';
import 'features/assignments/domain/usecases/submit_assignment_usecase.dart';
import 'features/assignments/presentation/cubit/assignments_cubit.dart';

// Events feature
import 'features/events/data/datasources/events_local_data_source.dart';
import 'features/events/data/datasources/events_remote_data_source.dart';
import 'features/events/data/repositories/events_repository_impl.dart';
import 'features/events/domain/repositories/events_repository.dart';
import 'features/events/domain/usecases/get_events_usecase.dart';
import 'features/events/domain/usecases/toggle_event_registration_usecase.dart';
import 'features/events/presentation/cubit/events_cubit.dart';

// Services feature
import 'features/services/data/datasources/services_remote_data_source.dart';
import 'features/services/data/repositories/services_repository_impl.dart';
import 'features/services/domain/repositories/services_repository.dart';
import 'features/services/domain/usecases/get_services_usecase.dart';
import 'features/services/presentation/cubit/services_cubit.dart';

// Academics feature
import 'features/academics/data/datasources/academics_remote_data_source.dart';
import 'features/academics/data/repositories/academics_repository_impl.dart';
import 'features/academics/domain/repositories/academics_repository.dart';
import 'features/academics/domain/usecases/get_academics_data_usecase.dart';
import 'features/academics/presentation/cubit/academics_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  //! Core
  sl.registerFactory<ThemeCubit>(() => ThemeCubit(sharedPreferences: sl()));

  //! Feature: Dashboard
  sl.registerLazySingleton<DashboardRemoteDataSource>(
    () => DashboardRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<DashboardLocalDataSource>(
    () => DashboardLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetDashboardDataUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => RegisterEventUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => DashboardCubit(
      getDashboardDataUseCase: sl(),
      registerEventUseCase: sl(),
    ),
  );

  //! Feature: Routine
  sl.registerLazySingleton<RoutineRemoteDataSource>(
    () => RoutineRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<RoutineLocalDataSource>(
    () => RoutineLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<RoutineRepository>(
    () => RoutineRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetWeeklyRoutineUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => SelectRoutineDayUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => RoutineCubit(
      getWeeklyRoutineUseCase: sl(),
      selectRoutineDayUseCase: sl(),
    ),
  );

  //! Feature: Attendance
  sl.registerLazySingleton<AttendanceRemoteDataSource>(
    () => AttendanceRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<AttendanceLocalDataSource>(
    () => AttendanceLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<AttendanceRepository>(
    () => AttendanceRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetAttendanceDataUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => SimulateAbsenceUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => AttendanceCubit(
      getAttendanceDataUseCase: sl(),
      simulateAbsenceUseCase: sl(),
    ),
  );

  //! Feature: Profile
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetStudentProfileUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => ToggleBiometricsUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => ToggleNotificationsUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => ProfileCubit(
      getStudentProfileUseCase: sl(),
      toggleBiometricsUseCase: sl(),
      toggleNotificationsUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  //! Feature: Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => LoginWithCredentialsUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => BiometricLoginUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => GetCurrentUserUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => LogoutUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => AuthCubit(
      loginWithCredentialsUseCase: sl(),
      biometricLoginUseCase: sl(),
      getCurrentUserUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  //! Feature: Onboarding
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(
    () => CheckOnboardingStatusUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => CompleteOnboardingUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => GetOnboardingItemsUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => OnboardingCubit(
      getOnboardingItemsUseCase: sl(),
      completeOnboardingUseCase: sl(),
    ),
  );

  //! Feature: Splash & Lifecycle Router
  sl.registerLazySingleton<SplashLocalDataSource>(
    () => SplashLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<SplashRepository>(
    () => SplashRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(
    () => ResolveInitialRouteUseCase(repository: sl()),
  );

  //! Feature: Notices
  sl.registerLazySingleton<NoticesRemoteDataSource>(
    () => NoticesRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<NoticesLocalDataSource>(
    () => NoticesLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<NoticesRepository>(
    () => NoticesRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetNoticesUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => MarkNoticeReadUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => NoticesCubit(
      getNoticesUseCase: sl(),
      markNoticeReadUseCase: sl(),
    ),
  );

  //! Feature: Messaging
  sl.registerLazySingleton<MessagingRemoteDataSource>(
    () => MessagingRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<MessagingLocalDataSource>(
    () => MessagingLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<MessagingRepository>(
    () => MessagingRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetChannelsUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => SendMessageUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => MarkChannelReadUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => MessagingCubit(
      getChannelsUseCase: sl(),
      sendMessageUseCase: sl(),
      markChannelReadUseCase: sl(),
    ),
  );

  //! Feature: Assignments
  sl.registerLazySingleton<AssignmentsRemoteDataSource>(
    () => AssignmentsRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<AssignmentsLocalDataSource>(
    () => AssignmentsLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<AssignmentsRepository>(
    () => AssignmentsRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetAssignmentsUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => SubmitAssignmentUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => AssignmentsCubit(
      getAssignmentsUseCase: sl(),
      submitAssignmentUseCase: sl(),
    ),
  );

  //! Feature: Events
  sl.registerLazySingleton<EventsRemoteDataSource>(
    () => EventsRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<EventsLocalDataSource>(
    () => EventsLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<EventsRepository>(
    () => EventsRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetEventsUseCase(repository: sl()),
  );
  sl.registerLazySingleton(
    () => ToggleEventRegistrationUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => EventsCubit(
      getEventsUseCase: sl(),
      toggleEventRegistrationUseCase: sl(),
    ),
  );

  //! Feature: Services
  sl.registerLazySingleton<ServicesRemoteDataSource>(
    () => ServicesRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<ServicesRepository>(
    () => ServicesRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(
    () => GetServicesUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => ServicesCubit(getServicesUseCase: sl()),
  );

  //! Feature: Academics
  sl.registerLazySingleton<AcademicsRemoteDataSource>(
    () => AcademicsRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<AcademicsRepository>(
    () => AcademicsRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(
    () => GetAcademicsDataUseCase(repository: sl()),
  );
  sl.registerFactory(
    () => AcademicsCubit(getAcademicsDataUseCase: sl()),
  );
}


