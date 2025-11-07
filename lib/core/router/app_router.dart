import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/widgets/root_tab.dart';
// Chat Room Screen will be imported after implementation
// import 'package:danngam_app/features/chats/views/chat_room_screen.dart';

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

    // Chat Room (Phase 4-1)
    // TODO: Uncomment after ChatRoomScreen implementation
    // GoRoute(
    //   path: '/chats/:roomId',
    //   name: 'chat-room',
    //   builder: (context, state) {
    //     final roomId = state.pathParameters['roomId']!;
    //     return ChatRoomScreen(roomId: roomId);
    //   },
    // ),

    // 향후 추가 예정:
    // - Auth (Splash, Login, Signup, Profile Setup)
    // - Job Detail
    // - Work Detail
    // - User Profile
    // - Equipment Registration
    // - Review
  ],
);
