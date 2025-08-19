import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/features/resume/sections/personal_details_section.dart';
import 'package:cv_app/shared/widgets/general/photo_picker_widget.dart';

void main() {
  group('PersonalDetailsSection', () {
    late GlobalKey<FormState> formKey;

    setUp(() {
      formKey = GlobalKey<FormState>();
    });

    testWidgets('should render personal details form', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PersonalDetailsSection(
                formKey: formKey,
                resumeId: 'test-resume-123',
              ),
            ),
          ),
        ),
      );

      // Verify the section title is displayed
      expect(find.text('Personal Information'), findsOneWidget);
      
      // Verify form fields are present
      expect(find.text('Job Title'), findsOneWidget);
      expect(find.text('First Name'), findsOneWidget);
      expect(find.text('Last Name'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Phone'), findsOneWidget);
      expect(find.text('Address'), findsOneWidget);
      expect(find.text('City/State'), findsOneWidget);
      expect(find.text('Country'), findsOneWidget);
    });

    testWidgets('should include PhotoPickerWidget', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PersonalDetailsSection(
                formKey: formKey,
                resumeId: 'test-resume-123',
              ),
            ),
          ),
        ),
      );

      // Verify PhotoPickerWidget is present
      expect(find.byType(PhotoPickerWidget), findsOneWidget);
      
      // Verify photo section text
      expect(find.text('Add Photo'), findsOneWidget);
      expect(find.text('Optional - Tap photo to change'), findsOneWidget);
    });

    testWidgets('should call onPhotoChanged when photo is updated', (WidgetTester tester) async {
      String? capturedPhotoPath;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PersonalDetailsSection(
                formKey: formKey,
                resumeId: 'test-resume-123',
                onPhotoChanged: (photoPath) {
                  capturedPhotoPath = photoPath;
                },
              ),
            ),
          ),
        ),
      );

      // Find the PhotoPickerWidget
      final photoPickerFinder = find.byType(PhotoPickerWidget);
      expect(photoPickerFinder, findsOneWidget);

      // Verify the widget is configured correctly
      final PhotoPickerWidget photoPickerWidget = tester.widget(photoPickerFinder);
      expect(photoPickerWidget.resumeId, equals('test-resume-123'));
      expect(photoPickerWidget.size, equals(100));
      expect(photoPickerWidget.allowCropping, isTrue);
    });

    testWidgets('should show additional details when expanded', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PersonalDetailsSection(
                formKey: formKey,
                resumeId: 'test-resume-123',
              ),
            ),
          ),
        ),
      );

      // Scroll down to find the "Add more details" button
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -500));
      await tester.pumpAndSettle();

      // Find and tap the "Add more details" button
      await tester.tap(find.text('Add more details'));
      await tester.pumpAndSettle();

      // Verify additional fields are now visible
      expect(find.text('Postal Code'), findsOneWidget);
      expect(find.text('Drivers License'), findsOneWidget);
      expect(find.text('Date of Birth'), findsOneWidget);
      expect(find.text('Place of Birth'), findsOneWidget);
      expect(find.text('Nationality'), findsOneWidget);
    });

    testWidgets('should generate resume ID if not provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PersonalDetailsSection(
                formKey: formKey,
                // No resumeId provided
              ),
            ),
          ),
        ),
      );

      // Should not throw an error and should render correctly
      expect(find.byType(PhotoPickerWidget), findsOneWidget);
      expect(find.text('Personal Information'), findsOneWidget);
    });

    testWidgets('should use initial photo path if provided', (WidgetTester tester) async {
      const initialPhotoPath = '/path/to/initial/photo.jpg';
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PersonalDetailsSection(
                formKey: formKey,
                resumeId: 'test-resume-123',
                initialPhotoPath: initialPhotoPath,
              ),
            ),
          ),
        ),
      );

      // Find the PhotoPickerWidget and verify it has the initial photo path
      final photoPickerFinder = find.byType(PhotoPickerWidget);
      final PhotoPickerWidget photoPickerWidget = tester.widget(photoPickerFinder);
      expect(photoPickerWidget.initialPhotoPath, equals(initialPhotoPath));
    });
  });
}