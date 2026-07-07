import 'package:go_router/go_router.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/session/session_state.dart';

String? routeGuard(SessionState session, GoRouterState state) {
  final path = state.uri.path;

  if (session is SessionLoading) {
    return null;
  }

  if (session is SessionNoConnectionOnInit) {
    return null;
  }

  const authPaths = {
    AppRoutes.welcome,
    AppRoutes.login,
    AppRoutes.signup,
    AppRoutes.forgotPassword,
  };

  final isAuthPath = authPaths.contains(path);
  final isRegisterPath = path == AppRoutes.register ||
      path == AppRoutes.registerStep2 ||
      path.startsWith('${AppRoutes.register}/');

  if (session is SessionAuthenticated) {
    if (isAuthPath) {
      if (session.accountInitialized) {
        return AppRoutes.home;
      }
      // Keep auth entry screens reachable before registration completes.
      if (path == AppRoutes.welcome ||
          path == AppRoutes.login ||
          path == AppRoutes.signup ||
          path == AppRoutes.forgotPassword) {
        return null;
      }
      return AppRoutes.register;
    }
    if (!session.accountInitialized && !isRegisterPath) {
      return AppRoutes.register;
    }
    return null;
  }

  const protectedPrefixes = [
    AppRoutes.home,
    AppRoutes.assessment,
    AppRoutes.organizations,
    AppRoutes.profile,
    AppRoutes.events,
    AppRoutes.faqs,
    AppRoutes.skills,
    AppRoutes.surveysAnswer,
    AppRoutes.register,
  ];

  final isProtected = protectedPrefixes.any(
    (prefix) => path == prefix || path.startsWith('$prefix/'),
  );

  if (isProtected) {
    return AppRoutes.login;
  }

  return null;
}
