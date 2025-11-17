import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/widgets/root_tab.dart';
import 'package:danngam_app/features/auth/views/splash_screen.dart';
import 'package:danngam_app/features/auth/views/login_screen.dart';
import 'package:danngam_app/features/auth/views/signup_screen.dart';
import 'package:danngam_app/features/auth/views/profile_setup_screen.dart';
import 'package:danngam_app/features/user_profile/views/user_profile_screen.dart';
import 'package:danngam_app/features/service_create/views/service_create_screen.dart';
import 'package:danngam_app/features/home/views/service_detail_screen.dart';
import 'package:danngam_app/features/home/views/search_screen.dart';
import 'package:danngam_app/features/home/views/categories_screen.dart';
import 'package:danngam_app/features/reservations/views/reservation_detail_screen.dart';

/// App Router (Phase 5 - Reservation Platform)
/// 예약형 플랫폼의 라우팅 설정
final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // ============================================
    // Auth Routes
    // ============================================
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),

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

    // ============================================
    // Main App (RootTab with 4 tabs)
    // ============================================
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const RootTab(),
    ),

    // ============================================
    // User Profile
    // ============================================
    GoRoute(
      path: '/user/:userId',
      name: 'user-profile',
      builder: (context, state) {
        final userId = state.pathParameters['userId']!;
        return UserProfileScreen(userId: userId);
      },
    ),

    // ============================================
    // Service Routes
    // ============================================
    GoRoute(
      path: '/search',
      name: 'search',
      builder: (context, state) => const SearchScreen(),
    ),

    GoRoute(
      path: '/categories',
      name: 'categories',
      builder: (context, state) => const CategoriesScreen(),
    ),

    GoRoute(
      path: '/service-create',
      name: 'service-create',
      builder: (context, state) => const ServiceCreateScreen(),
    ),

    GoRoute(
      path: '/service/:serviceId',
      name: 'service-detail',
      builder: (context, state) {
        final serviceId = state.pathParameters['serviceId']!;
        return ServiceDetailScreen(serviceId: serviceId);
      },
    ),

    // ============================================
    // Reservation Routes
    // ============================================
    GoRoute(
      path: '/reservation/:reservationId',
      name: 'reservation-detail',
      builder: (context, state) {
        final reservationId = state.pathParameters['reservationId']!;
        return ReservationDetailScreen(reservationId: reservationId);
      },
    ),

    // ============================================
    // TODO: Phase 5-6 추가 예정
    // ============================================
    // - Reservation Create (/service/:serviceId/reserve)
    // - Chat Room (/chats/:roomId)
    // - Settings (/settings)
    // - Profile Edit (/profile-edit)
  ],
);