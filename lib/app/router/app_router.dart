import 'package:go_router/go_router.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Single-screen router configuration.
/// Per assessment requirements, there is intentionally no separate details route.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppConstants.noticesRoutePath,
    routes: <RouteBase>[
      GoRoute(
        path: AppConstants.noticesRoutePath,
        name: AppConstants.noticesRouteName,
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
  );
}
