import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/screens/dashboard_screen.dart';
import '../../shared/widgets/screens/not_found_screen.dart';
import '../constants/route_constants.dart';
import '../../features/auth/auth_exports.dart';

class AppRouter {
  // List of routes where back navigation should be prevented
  static const Set<String> _protectedRoutes = {
    RouteConstants.login,
    RouteConstants.dashboard,
    // Add more protected routes as needed
  };

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: RouteConstants.splash,
    redirect: (context, state) {
      return RouteConstants.dashboard;

      // Handle authentication and navigation logic here
      return null;
    },
    routes: [
      // Login Screen with custom transition
      GoRoute(
        path: RouteConstants.login,
        name: RouteConstants.login,
        pageBuilder: (context, state) => CustomPage(
          key: state.pageKey,
          child: const LoginScreen(),
          transitionType: TransitionType.slideFromRight,
          isProtected: true,
        ),
        routes: [
          // Register Screen with slide up transition
          GoRoute(
            path: RouteConstants.register,
            name: RouteConstants.register,
            pageBuilder: (context, state) => CustomPage(
              key: state.pageKey,
              child: const RegisterScreen(),
              transitionType: TransitionType.slideFromBottom,
            ),
          ),
          
          // Forgot Password with fade transition
          GoRoute(
            path: RouteConstants.forgotPassword,
            name: RouteConstants.forgotPassword,
            pageBuilder: (context, state) => CustomPage(
              key: state.pageKey,
              child: const ForgotPasswordScreen(),
              transitionType: TransitionType.scale,
            ),
          ),
        ],
      ),
      
      // Dashboard with scale transition
      GoRoute(
        path: RouteConstants.dashboard,
        name: RouteConstants.dashboard,
        pageBuilder: (context, state) => CustomPage(
          key: state.pageKey,
          child: const DashboardScreen(),
          transitionType: TransitionType.scale,
          isProtected: true,
        ),
      ),
      
      // Resume Dashboard with slide transition
      GoRoute(
        path: RouteConstants.resumeDashboard,
        name: RouteConstants.resumeDashboard,
        pageBuilder: (context, state) => CustomPage(
          key: state.pageKey,
          child: const Scaffold(body: Center(child: Text('Resume Dashboard'))),
          transitionType: TransitionType.slideFromLeft,
        ),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}

// Enum for different transition types
enum TransitionType {
  fade,
  slideFromRight,
  slideFromLeft,
  slideFromBottom,
  scale,
  rotation,
}

// Custom page with transitions and back navigation prevention
class CustomPage<T extends Object?> extends CustomTransitionPage<T> {
  final TransitionType transitionType;
  final bool isProtected;

  CustomPage({
    required LocalKey key,
    required Widget child,
    required this.transitionType,
    this.isProtected = false,
  }) : super(
          key: key,
          child: PopScope(
            canPop: !isProtected,
            child: child,
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return _buildTransitionStatic(animation, child, transitionType);
          },
        );


  static Widget _buildTransitionStatic(Animation<double> animation, Widget child, TransitionType transitionType) {
    switch (transitionType) {
      case TransitionType.fade:
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      
      case TransitionType.slideFromRight:
        return SlideTransition(
          position: animation.drive(
            Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                .chain(CurveTween(curve: Curves.easeInOut)),
          ),
          child: child,
        );
      
      case TransitionType.slideFromLeft:
        return SlideTransition(
          position: animation.drive(
            Tween(begin: const Offset(-1.0, 0.0), end: Offset.zero)
                .chain(CurveTween(curve: Curves.easeInOut)),
          ),
          child: child,
        );
      
      case TransitionType.slideFromBottom:
        return SlideTransition(
          position: animation.drive(
            Tween(begin: const Offset(0.0, 1.0), end: Offset.zero)
                .chain(CurveTween(curve: Curves.easeInOut)),
          ),
          child: child,
        );
      
      case TransitionType.scale:
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      
      case TransitionType.rotation:
        return RotationTransition(
          turns: animation,
          child: child,
        );
    }
  }
}

// Enhanced transition utilities for manual use
class TransitionUtils {
  // Slide transition from right
  static Widget slideFromRight(Animation<double> animation, Widget child) {
    return SlideTransition(
      position: animation.drive(
        Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeInOut)),
      ),
      child: child,
    );
  }

  // Slide transition from left
  static Widget slideFromLeft(Animation<double> animation, Widget child) {
    return SlideTransition(
      position: animation.drive(
        Tween(begin: const Offset(-1.0, 0.0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeInOut)),
      ),
      child: child,
    );
  }

  // Slide transition from bottom
  static Widget slideFromBottom(Animation<double> animation, Widget child) {
    return SlideTransition(
      position: animation.drive(
        Tween(begin: const Offset(0.0, 1.0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeInOut)),
      ),
      child: child,
    );
  }

  // Scale transition
  static Widget scaleTransition(Animation<double> animation, Widget child) {
    return ScaleTransition(
      scale: animation,
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }

  // Fade transition
  static Widget fadeTransition(Animation<double> animation, Widget child) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }

  // Rotation transition
  static Widget rotationTransition(Animation<double> animation, Widget child) {
    return RotationTransition(
      turns: animation,
      child: child,
    );
  }
}
