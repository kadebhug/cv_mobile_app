import 'package:cv_app/shared/widgets/screens/error_screen.dart';
import 'package:flutter/material.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final savedThemeMode = await AdaptiveTheme.getThemeMode();
  
  runApp(MyApp(savedThemeMode: savedThemeMode));
}

class MyApp extends StatelessWidget {
  final AdaptiveThemeMode? savedThemeMode;
  
  const MyApp({super.key, this.savedThemeMode});

  @override
  Widget build(BuildContext context) {
    return AdaptiveTheme(
      light: AppTheme.lightTheme,
      dark: AppTheme.darkTheme,
      initial: savedThemeMode ?? AdaptiveThemeMode.system,
      builder: (theme, darkTheme) => MaterialApp.router(
        title: AppConstants.appName,
        theme: theme,
        darkTheme: darkTheme,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          // Intercept errors to show error ui
          ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
            return ErrorScreen(
              errorDetails: errorDetails,
            );
          };

          return MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.0,
            minScaleFactor: 1.0,
            child: child!,
          );
        },
      ),
    );
  }
}
