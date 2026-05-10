import 'package:bachat_app/core/di/injection.dart';
import 'package:bachat_app/features/auth/bloc/login_bloc.dart';
import 'package:bachat_app/features/auth/presentation/pages/home_page.dart';
import 'package:bachat_app/features/auth/presentation/pages/login_page.dart';
import 'package:bachat_app/routes/app_route_names.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: AppRouteNames.login,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<LoginBloc>(),
            child: const LoginPage(),
          );
        },
      ),
      GoRoute(
        path: '/home',
        name: AppRouteNames.home,
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
