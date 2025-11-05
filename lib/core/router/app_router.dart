import 'package:go_router/go_router.dart';
import 'package:danngam_app/features/splash/views/splash_screen.dart';
import 'package:danngam_app/features/auth/views/login_screen.dart';
import 'package:danngam_app/features/auth/views/signup_screen.dart';
import 'package:danngam_app/features/auth/views/profile_setup_screen.dart';
import 'package:danngam_app/core/widgets/root_tab.dart';
import 'package:danngam_app/features/job_create/views/job_create_screen.dart';
import 'package:danngam_app/features/job_detail/views/job_detail_screen.dart';
import 'package:danngam_app/features/job_detail/views/received_interests_screen.dart';
import 'package:danngam_app/features/user_profile/views/user_profile_screen.dart';
import 'package:danngam_app/features/equipment/views/equipment_registration_screen.dart';
import 'package:danngam_app/features/equipment/views/equipment_registration_complete_screen.dart';
import 'package:danngam_app/features/chats/views/chat_room_screen.dart';
import 'package:danngam_app/features/partners/views/interest_jobs_list_screen.dart';
import 'package:danngam_app/features/partners/views/contract_works_list_screen.dart';
import 'package:danngam_app/features/partners/views/contract_work_detail_screen.dart';
import 'package:danngam_app/features/partners/views/work_log_create_screen.dart';
import 'package:danngam_app/features/reviews/views/review_create_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Splash
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),

    // Auth
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/profile-setup',
      name: 'profile-setup',
      builder: (context, state) => const ProfileSetupScreen(),
    ),

    // Main
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const RootTab(),
    ),

    // Job
    GoRoute(
      path: '/job-create',
      name: 'job-create',
      builder: (context, state) => const JobCreateScreen(),
    ),
    GoRoute(
      path: '/job/:jobId',
      name: 'job-detail',
      builder: (context, state) {
        final jobId = state.pathParameters['jobId']!;
        return JobDetailScreen(jobId: jobId);
      },
    ),
    GoRoute(
      path: '/job/:jobId/interests',
      name: 'received-interests',
      builder: (context, state) {
        final jobId = state.pathParameters['jobId']!;
        return ReceivedInterestsScreen(jobId: jobId);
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

    // Equipment
    GoRoute(
      path: '/equipment-registration',
      name: 'equipment-registration',
      builder: (context, state) => const EquipmentRegistrationScreen(),
    ),
    GoRoute(
      path: '/equipment-registration-complete',
      name: 'equipment-registration-complete',
      builder: (context, state) => const EquipmentRegistrationCompleteScreen(),
    ),

    // Chat
    GoRoute(
      path: '/chats/:roomId',
      name: 'chat-room',
      builder: (context, state) {
        final roomId = state.pathParameters['roomId']!;
        return ChatRoomScreen(chatRoomId: roomId);
      },
    ),

    // Partners
    GoRoute(
      path: '/partners/interests',
      name: 'interest-jobs-list',
      builder: (context, state) => const InterestJobsListScreen(),
    ),
    GoRoute(
      path: '/partners/contracts',
      name: 'contract-works-list',
      builder: (context, state) => const ContractWorksListScreen(),
    ),
    GoRoute(
      path: '/partners/contract/:jobId',
      name: 'contract-work-detail',
      builder: (context, state) {
        final jobId = state.pathParameters['jobId']!;
        return ContractWorkDetailScreen(jobId: jobId);
      },
    ),
    GoRoute(
      path: '/work-log-create/:jobId',
      name: 'work-log-create',
      builder: (context, state) {
        return const WorkLogCreateScreen();
      },
    ),

    // Review
    GoRoute(
      path: '/review-create/:workId/:revieweeId',
      name: 'review-create',
      builder: (context, state) {
        final workId = state.pathParameters['workId']!;
        final revieweeId = state.pathParameters['revieweeId']!;
        return ReviewCreateScreen(
          workId: workId,
          revieweeId: revieweeId,
        );
      },
    ),
  ],
);
