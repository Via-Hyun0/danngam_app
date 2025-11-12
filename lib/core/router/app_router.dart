import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/widgets/root_tab.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/auth/views/splash_screen.dart';
import 'package:danngam_app/features/auth/views/login_screen.dart';
import 'package:danngam_app/features/auth/views/signup_screen.dart';
import 'package:danngam_app/features/auth/views/profile_setup_screen.dart';
import 'package:danngam_app/features/chats/views/chat_room_screen.dart';
import 'package:danngam_app/features/home/views/job_detail_screen.dart';
import 'package:danngam_app/features/home/views/job_application_screen.dart';
import 'package:danngam_app/features/home/views/search_screen.dart';
import 'package:danngam_app/features/home/views/notification_screen.dart';
import 'package:danngam_app/features/job_create/views/job_create_screen.dart';
import 'package:danngam_app/features/job_create/views/job_create_complete_screen.dart';
import 'package:danngam_app/features/partners/views/work_start_confirmation_screen.dart';
import 'package:danngam_app/features/partners/views/work_detail_screen.dart';
import 'package:danngam_app/features/user_profile/views/user_profile_screen.dart';
import 'package:danngam_app/features/my/views/profile_edit_screen.dart';
import 'package:danngam_app/features/my/views/settings_screen.dart';
import 'package:danngam_app/features/my/views/notification_settings_screen.dart';
import 'package:danngam_app/features/my/views/work_history_screen.dart';
import 'package:danngam_app/features/my/views/equipment_management_screen.dart';
import 'package:danngam_app/features/my/views/equipment_registration_screen.dart';
import 'package:danngam_app/shared/models/work.dart';

/// App Router (Wireframe Phase)
/// 최소한의 라우트만 포함
/// 나머지 기능은 Phase 3 이후 추가 예정
final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Auth - Splash
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),

    // Auth - Login
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),

    // Auth - Signup
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),

    // Auth - Profile Setup
    GoRoute(
      path: '/profile-setup',
      name: 'profile-setup',
      builder: (context, state) => const ProfileSetupScreen(),
    ),

    // Main (RootTab with 5 tabs)
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const RootTab(),
    ),

    // Job Detail
    GoRoute(
      path: '/job/:jobId',
      name: 'job-detail',
      builder: (context, state) {
        final jobId = state.pathParameters['jobId']!;
        return JobDetailScreen(jobId: jobId);
      },
    ),

    // Job Application (파트너만 접근 가능)
    GoRoute(
      path: '/job/:jobId/apply',
      name: 'job-apply',
      redirect: (context, state) {
        final user = DummyData.dummyCurrentUser;
        if (user.role != 'partner') {
          return '/home'; // 파트너가 아니면 홈으로 리다이렉트
        }
        return null; // 파트너는 통과
      },
      builder: (context, state) {
        final jobId = state.pathParameters['jobId']!;
        return JobApplicationScreen(jobId: jobId);
      },
    ),

    // Work Detail (진행 작업 상세)
    GoRoute(
      path: '/work/:workId',
      name: 'work-detail',
      builder: (context, state) {
        final workId = state.pathParameters['workId']!;
        return WorkDetailScreen(workId: workId);
      },
    ),

    // Search
    GoRoute(
      path: '/search',
      name: 'search',
      builder: (context, state) => const SearchScreen(),
    ),

    // Notifications
    GoRoute(
      path: '/notifications',
      name: 'notifications',
      builder: (context, state) => const NotificationScreen(),
    ),

    // Job Create (농가만 접근 가능)
    GoRoute(
      path: '/job-create',
      name: 'job-create',
      redirect: (context, state) {
        final user = DummyData.dummyCurrentUser;
        if (user.role != 'farm') {
          return '/home'; // 농가가 아니면 홈으로 리다이렉트
        }
        return null; // 농가는 통과
      },
      builder: (context, state) => const JobCreateScreen(),
    ),

    // Job Create Complete
    GoRoute(
      path: '/job-create-complete',
      name: 'job-create-complete',
      builder: (context, state) => const JobCreateCompleteScreen(),
    ),

    // Work Start Confirmation
    GoRoute(
      path: '/work-start-confirmation',
      name: 'work-start-confirmation',
      builder: (context, state) {
        final work = state.extra as Work;
        return WorkStartConfirmationScreen(work: work);
      },
    ),

    // Chat Room (Phase 4-1)
    GoRoute(
      path: '/chats/:roomId',
      name: 'chat-room',
      builder: (context, state) {
        final roomId = state.pathParameters['roomId']!;
        return ChatRoomScreen(roomId: roomId);
      },
    ),

    // User Profile
    GoRoute(
      path: '/user/:userId',
      name: 'user-profile',
      builder: (context, state) {
        final userId = state.pathParameters['userId']!;
        return UserProfileScreen(userId: userId);
      },
    ),

    // MY - Profile Edit
    GoRoute(
      path: '/profile-edit',
      name: 'profile-edit',
      builder: (context, state) => const ProfileEditScreen(),
    ),

    // MY - Settings
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),

    // MY - Notification Settings
    GoRoute(
      path: '/notification-settings',
      name: 'notification-settings',
      builder: (context, state) => const NotificationSettingsScreen(),
    ),

    // MY - Work History
    GoRoute(
      path: '/work-history',
      name: 'work-history',
      builder: (context, state) => const WorkHistoryScreen(),
    ),

    // MY - Equipment Management
    GoRoute(
      path: '/equipment-management',
      name: 'equipment-management',
      builder: (context, state) => const EquipmentManagementScreen(),
    ),

    // MY - Equipment Registration (파트너만 접근 가능)
    GoRoute(
      path: '/equipment-registration',
      name: 'equipment-registration',
      redirect: (context, state) {
        final user = DummyData.dummyCurrentUser;
        if (user.role != 'partner') {
          return '/home'; // 파트너가 아니면 홈으로 리다이렉트
        }
        return null; // 파트너는 통과
      },
      builder: (context, state) => const EquipmentRegistrationScreen(),
    ),

    // 향후 추가 예정:
    // - Work Detail Bottom Sheet
    // - Review
  ],
);
