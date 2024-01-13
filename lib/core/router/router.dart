import 'package:cavair_descktop/core/router/app_routes.dart';
import 'package:cavair_descktop/features/auth/auth.dart';
import 'package:cavair_descktop/features/home/view/home_page.dart';
import 'package:go_router/go_router.dart';

GoRouter geRouter({String? initialRoute}) => GoRouter(
      initialLocation: initialRoute ?? '/',
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: AppRoutes.auth,
          builder: (context, state) => const AuthPage(),
        ),
      ],
    );
