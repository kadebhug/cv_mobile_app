import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_router.dart';
import '../constants/route_constants.dart';

/// Examples of how to use custom transitions and navigation features
class NavigationExamples {
  
  /// Example 1: Navigate using GoRouter with custom transitions
  static void navigateWithCustomTransition(BuildContext context) {
    // Navigate to login with slide from right transition
    context.go(RouteConstants.login);
    
    // Navigate to register with slide from bottom transition
    context.go('${RouteConstants.login}${RouteConstants.register}');
    
    // Navigate to forgot password with scale transition
    context.go('${RouteConstants.login}${RouteConstants.forgotPassword}');
  }
  
  /// Example 2: Create custom transition widgets manually
  static PageRouteBuilder createCustomTransitionWidget() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return const Scaffold(
          body: Center(
            child: Text('Custom Transition Page'),
          ),
        );
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Use the transition utilities
        return TransitionUtils.slideFromRight(animation, child);
        
        // Or create custom transitions
        // return SlideTransition(
        //   position: animation.drive(
        //     Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
        //         .chain(CurveTween(curve: Curves.easeInOut)),
        //   ),
        //   child: child,
        // );
      },
    );
  }
  
  /// Example 3: Prevent back navigation on specific pages
  static Widget createProtectedPage(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Show confirmation dialog
        return await showDialog<bool>(
          context: context,
          builder: (BuildContext dialogContext) {
            return AlertDialog(
              title: const Text('Exit Page?'),
              content: const Text('Are you sure you want to leave this page?'),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: const Text('Exit'),
                ),
              ],
            );
          },
        ) ?? false;
      },
      child: const Scaffold(
        body: Center(
          child: Text('Protected Page - Back navigation prevented'),
        ),
      ),
    );
  }
}

/// Example widget showing how to use the navigation features
class NavigationExampleWidget extends StatelessWidget {
  const NavigationExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Examples'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => NavigationExamples.navigateWithCustomTransition(context),
              child: const Text('Navigate with GoRouter'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(NavigationExamples.createCustomTransitionWidget());
              },
              child: const Text('Custom Transition Widget'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) {
                      return NavigationExamples.createProtectedPage(context);
                    },
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return TransitionUtils.fadeTransition(animation, child);
                    },
                  ),
                );
              },
              child: const Text('Protected Page'),
            ),
          ],
        ),
      ),
    );
  }
} 