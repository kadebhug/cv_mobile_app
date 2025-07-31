# Custom Transitions and Navigation System

This enhanced routing system provides custom page transitions and page popping prevention capabilities for your Flutter app.

## Features

### 1. Custom Page Transitions
- **Fade Transition**: Smooth fade in/out effect
- **Slide From Right**: Slide in from the right side
- **Slide From Left**: Slide in from the left side
- **Slide From Bottom**: Slide up from the bottom
- **Scale Transition**: Scale and fade combination
- **Rotation Transition**: Rotate while transitioning

### 2. Page Popping Prevention
- Prevent back navigation on specific routes
- Show confirmation dialogs when users try to exit protected pages
- Configurable protection per route

### 3. GoRouter Integration
- Seamless integration with GoRouter
- Custom transitions for all routes
- Manual PageRouteBuilder creation for special cases

## Usage

### Basic Navigation with Custom Transitions

```dart
// Using GoRouter
context.go(RouteConstants.login); // Uses slide from right transition

// Navigate to nested routes
context.go('${RouteConstants.login}${RouteConstants.register}'); // Slide from bottom
context.go('${RouteConstants.login}${RouteConstants.forgotPassword}'); // Scale transition
```

### Available Transition Types

```dart
enum TransitionType {
  fade,           // Simple fade in/out
  slideFromRight, // Slide from right to left
  slideFromLeft,  // Slide from left to right
  slideFromBottom, // Slide up from bottom
  scale,          // Scale and fade
  rotation,       // Rotate while transitioning
}
```

### Protecting Routes from Back Navigation

```dart
// In your route definition
GoRoute(
  path: RouteConstants.login,
  pageBuilder: (context, state) => CustomPage(
    key: state.pageKey,
    child: const LoginScreen(),
    transitionType: TransitionType.slideFromRight,
    isProtected: true, // This prevents back navigation
  ),
),
```

### Using Transition Utilities

```dart
// Create custom transitions manually
PageRouteBuilder(
  pageBuilder: (context, animation, secondaryAnimation) {
    return const YourPage();
  },
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    return TransitionUtils.slideFromRight(animation, child);
    // or
    return TransitionUtils.fadeTransition(animation, child);
    // or
    return TransitionUtils.scaleTransition(animation, child);
  },
);
```

## Setup

### 1. Update your main.dart

```dart
import 'package:flutter/material.dart';
import 'core/routing/app_router.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'Your App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}
```



## Examples

See `navigation_examples.dart` for complete usage examples including:

1. GoRouter navigation with custom transitions
2. Manual PageRouteBuilder creation
3. Protected page implementation

## Customization

### Adding New Transition Types

1. Add the new type to the `TransitionType` enum
2. Implement the transition in `_buildTransitionStatic` method
3. Add a utility method in `TransitionUtils` if needed

### Customizing Protected Routes

Modify the `_protectedRoutes` set in `AppRouter` class:

```dart
static const Set<String> _protectedRoutes = {
  RouteConstants.login,
  RouteConstants.dashboard,
  RouteConstants.yourNewRoute, // Add your routes here
};
```

### Customizing Exit Confirmation Dialog

Modify the `_showExitConfirmation` method in `CustomPage` class to customize the dialog appearance and behavior.

## Best Practices

1. **Use GoRouter for navigation**: It's the recommended approach for Flutter apps
2. **Be consistent with transitions**: Use similar transitions for related pages
3. **Don't overuse protected routes**: Only protect routes where data loss could occur
4. **Test on different devices**: Ensure transitions work well on various screen sizes
5. **Consider accessibility**: Some users may prefer reduced motion

## Troubleshooting

### Common Issues

1. **Transition not working**: Make sure you're using `pageBuilder` instead of `builder` in GoRoute
2. **Protected route not working**: Ensure `isProtected: true` is set in CustomPage

### Performance Tips

1. Use simple transitions for frequently accessed pages
2. Avoid complex animations on low-end devices
3. Consider using `maintainState: false` for pages that don't need to preserve state 