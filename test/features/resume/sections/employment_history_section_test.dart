import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:cv_app/features/resume/sections/employment_history_section.dart';
import 'package:cv_app/features/resume/bloc/resume_creation_bloc.dart';
import 'package:cv_app/features/resume/bloc/resume_creation_state.dart';
import 'package:cv_app/shared/models/complete_resume.dart';
import 'package:cv_app/shared/models/resume.dart';

void main() {
  group('EmploymentHistorySection', () {
    testWidgets('displays loading state initially', (WidgetTester tester) async {
      // Create a simple test widget without BLoC provider to test loading state
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: EmploymentHistorySection(),
          ),
        ),
      );

      // Should show loading indicator when no BLoC is provided
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('displays section header', (WidgetTester tester) async {
      // Create a mock BLoC that provides a loaded state
      final resume = Resume(
        id: 'test-id',
        title: 'Test Resume',
        template: 'professional',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isActive: true,
      );
      final completeResume = CompleteResume(resume: resume);
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider<ResumeCreationBloc>.value(
              value: _MockResumeCreationBloc(ResumeCreationLoaded(completeResume: completeResume)),
              child: const EmploymentHistorySection(),
            ),
          ),
        ),
      );

      // Should show the section header
      expect(find.text('Employment History'), findsOneWidget);
      expect(find.byIcon(Icons.add_circle_outline), findsOneWidget);
    });
  });
}

// Simple mock BLoC for testing
class _MockResumeCreationBloc extends ResumeCreationBloc {
  final ResumeCreationState _state;

  _MockResumeCreationBloc(this._state) : super(
    resumeRepository: _MockResumeRepository(),
    validationService: _MockValidationService(),
  );

  @override
  ResumeCreationState get state => _state;

  @override
  Stream<ResumeCreationState> get stream => Stream.value(_state);
}

// Simple mock classes for testing
class _MockResumeRepository {
  // Empty implementation for testing
}

class _MockValidationService {
  // Empty implementation for testing
}