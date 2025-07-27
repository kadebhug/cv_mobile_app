import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cv_app/features/resume/pages/resume_edit_page.dart';
import 'package:cv_app/core/database/database.dart' as db;
import 'package:cv_app/shared/models/resume_models.dart';

void main() {
  group('ResumeEditPage Tests', () {
    testWidgets('should show loading initially and then complete', (WidgetTester tester) async {
      // Arrange
      const resumeId = 'test-resume-1';
      
      // Act
      await tester.pumpWidget(
        MultiRepositoryProvider(
          providers: [
            RepositoryProvider<db.ResumeDatabase>(
              create: (context) => db.ResumeDatabase(),
            ),
          ],
          child: MaterialApp(
            home: ResumeEditPage(resumeId: resumeId),
          ),
        ),
      );

      // Assert - should show loading initially
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for loading to complete (with timeout)
      await tester.pumpAndSettle(const Duration(seconds: 10));

      // Assert - loading should be complete
      expect(find.byType(CircularProgressIndicator), findsNothing);
      
      // Should show the resume edit interface
      expect(find.text('My Resume'), findsOneWidget);
    });

    testWidgets('should handle database errors gracefully', (WidgetTester tester) async {
      // Arrange
      const resumeId = 'test-resume-1';
      
      // Act
      await tester.pumpWidget(
        MultiRepositoryProvider(
          providers: [
            RepositoryProvider<db.ResumeDatabase>(
              create: (context) => db.ResumeDatabase(),
            ),
          ],
          child: MaterialApp(
            home: ResumeEditPage(resumeId: resumeId),
          ),
        ),
      );

      // Wait for loading to complete (with timeout)
      await tester.pumpAndSettle(const Duration(seconds: 10));

      // Assert - should not be stuck in loading state
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });
  });
} 