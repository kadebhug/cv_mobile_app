import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A fallback UI that's shown when an unrecoverable error occurs.
class ErrorScreen extends StatelessWidget {
  final FlutterErrorDetails? errorDetails;
  final String? errorMessage;

  const ErrorScreen({
    super.key,
    this.errorDetails,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    final error = errorDetails?.exception ?? errorMessage ?? 'Unknown error';
    
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 80,
              ),
              const SizedBox(height: 16),
              Text(
                'Something went wrong',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                kReleaseMode
                    ? 'We apologize for the inconvenience. The app encountered an unexpected error.'
                    : 'Error: ${error.toString().substring(0, error.toString().length.clamp(0, 300))}',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: (){
                  context.pop();
                },
                child: const Text('Go Back'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: (){
                  // TODO: Report to crashlytics
                  // if (errorDetails != null) {
                  //   FirebaseCrashlytics.instance.recordError(
                  //     errorDetails!.exception,
                  //     errorDetails!.stack,
                  //     reason: 'User reported from error screen',
                  //     fatal: false,
                  //   );
                  // } else if (errorMessage != null) {
                  //   FirebaseCrashlytics.instance.recordError(
                  //     Exception(errorMessage),
                  //     StackTrace.current,
                  //     reason: 'User reported from error screen',
                  //     fatal: false,
                  //   );
                  // }
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thank you for reporting this issue.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  
                  Future.delayed(const Duration(seconds: 2), () {
                    if (context.mounted) {
                      context.pop();
                    }
                  });
                },
                child: const Text('Report Problem'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}