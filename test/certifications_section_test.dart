import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:cv_app/shared/models/resume_models.dart';
import 'package:cv_app/features/resume/pages/sections/certifications_section.dart';

void main() {
  group('CertificationsSection', () {
    testWidgets('should display empty state when no certifications', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CertificationsSection(
            certifications: [],
            resumeId: 'test-resume-id',
            onSave: (certifications) {},
          ),
        ),
      );

      expect(find.text('No certifications added yet'), findsOneWidget);
      expect(find.text('Add your professional certifications to showcase your expertise'), findsOneWidget);
      expect(find.text('Add First Certification'), findsOneWidget);
    });

    testWidgets('should display certifications list when certifications exist', (WidgetTester tester) async {
      final certifications = [
        Certification(
          id: 'cert-1',
          resumeId: 'test-resume-id',
          name: 'AWS Certified Developer',
          issuingOrganization: 'Amazon Web Services',
          issueDate: DateTime(2023, 1, 15),
          expiryDate: DateTime(2026, 1, 15),
          credentialId: 'AWS-DEV-2023-001',
          url: 'https://aws.amazon.com/certification/',
          orderIndex: 0,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: CertificationsSection(
            certifications: certifications,
            resumeId: 'test-resume-id',
            onSave: (certifications) {},
          ),
        ),
      );

      expect(find.text('AWS Certified Developer'), findsOneWidget);
      expect(find.text('Amazon Web Services'), findsOneWidget);
      expect(find.text('ID: AWS-DEV-2023-001'), findsOneWidget);
    });

    testWidgets('should show expired badge for expired certifications', (WidgetTester tester) async {
      final expiredCertification = Certification(
        id: 'cert-1',
        resumeId: 'test-resume-id',
        name: 'Expired Certification',
        issuingOrganization: 'Test Organization',
        issueDate: DateTime(2020, 1, 15),
        expiryDate: DateTime(2022, 1, 15), // Expired
        credentialId: null,
        url: null,
        orderIndex: 0,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: CertificationsSection(
            certifications: [expiredCertification],
            resumeId: 'test-resume-id',
            onSave: (certifications) {},
          ),
        ),
      );

      expect(find.text('Expired'), findsOneWidget);
    });

    testWidgets('should open form when add button is pressed', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CertificationsSection(
            certifications: [],
            resumeId: 'test-resume-id',
            onSave: (certifications) {},
          ),
        ),
      );

      await tester.tap(find.text('Add Certification'));
      await tester.pumpAndSettle();

      expect(find.text('Add Certification'), findsAtLeastNWidgets(1));
      expect(find.byType(FormBuilderTextField), findsWidgets);
    });
  });

  group('Certification Model', () {
    test('should correctly identify expired certifications', () {
      final expiredCertification = Certification(
        id: 'cert-1',
        resumeId: 'test-resume-id',
        name: 'Expired Certification',
        issuingOrganization: 'Test Organization',
        issueDate: DateTime(2020, 1, 15),
        expiryDate: DateTime(2022, 1, 15), // Expired
        credentialId: null,
        url: null,
        orderIndex: 0,
      );

      expect(expiredCertification.isExpired, isTrue);
    });

    test('should correctly identify non-expired certifications', () {
      final validCertification = Certification(
        id: 'cert-1',
        resumeId: 'test-resume-id',
        name: 'Valid Certification',
        issuingOrganization: 'Test Organization',
        issueDate: DateTime(2023, 1, 15),
        expiryDate: DateTime(2026, 1, 15), // Not expired
        credentialId: null,
        url: null,
        orderIndex: 0,
      );

      expect(validCertification.isExpired, isFalse);
    });

    test('should handle certifications without expiry date', () {
      final noExpiryCertification = Certification(
        id: 'cert-1',
        resumeId: 'test-resume-id',
        name: 'No Expiry Certification',
        issuingOrganization: 'Test Organization',
        issueDate: DateTime(2023, 1, 15),
        expiryDate: null, // No expiry date
        credentialId: null,
        url: null,
        orderIndex: 0,
      );

      expect(noExpiryCertification.isExpired, isFalse);
    });
  });
} 