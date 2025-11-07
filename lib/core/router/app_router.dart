import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/widgets/root_tab.dart';

/// App Router (Wireframe Phase)
/// 최소한의 라우트만 포함
/// 나머지 기능은 Phase 3 이후 추가 예정
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Main (RootTab with 5 tabs)
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const RootTab(),
    ),

    // 향후 추가 예정:
    // - Auth (Splash, Login, Signup, Profile Setup)
    // - Job Detail
    // - Chat Room
    // - Work Detail
    // - User Profile
    // - Equipment Registration
    // - Review
  ],
);
