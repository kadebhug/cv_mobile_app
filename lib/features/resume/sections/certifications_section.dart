import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/certification.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final certifications = state.completeResume.certifications;
          
          return ReusableSectionCard(
            sectionTitle: 'Certifications',
            formFields: _getCertificationFields(),
            initialEntries: certifications.map((cert) => _certificationToMap(cert)).toList(),
            getEntryTitle: (entry, index) => entry['name']?.isNotEmpty == true
                ? '${entry['name']}'
                : 'Certification ${index + 1}',
            emptyStateMessage: 'No certifications added yet.\nClick the + button to add your first certification.',
            onChanged: (entries) => _onCertificationsChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getCertificationFields() {
    return [
      const TextSectionField(
        key: 'name',
        label: 'Certification Name',
      ),
      const TextSectionField(
        key: 'issuingOrganization',
        label: 'Issuing Organization',
      ),
      const RowSectionField(
        key: 'dates',
        label: 'Dates',
        fields: [
          DateSectionField(
            key: 'issueDate',
            label: 'Issue Date',
          ),
          DateSectionField(
            key: 'expiryDate',
            label: 'Expiry Date (Optional)',
          ),
        ],
      ),
      const TextSectionField(
        key: 'credentialId',
        label: 'Credential ID (Optional)',
        hint: 'e.g., AWS-DEV-2021-123',
      ),
      const TextSectionField(
        key: 'url',
        label: 'Verification URL (Optional)',
        hint: 'https://example.com/verify',
      ),
    ];
  }

  Map<String, dynamic> _certificationToMap(Certification certification) {
    return {
      'id': certification.id,
      'name': certification.name,
      'issuingOrganization': certification.issuingOrganization,
      'issueDate': certification.issueDate.toIso8601String(),
      'expiryDate': certification.expiryDate?.toIso8601String() ?? '',
      'credentialId': certification.credentialId ?? '',
      'url': certification.url ?? '',
    };
  }

  Certification _mapToCertification(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Certification(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      name: entry['name'] ?? '',
      issuingOrganization: entry['issuingOrganization'] ?? '',
      issueDate: entry['issueDate'] is String && entry['issueDate'].isNotEmpty
          ? DateTime.tryParse(entry['issueDate']) ?? DateTime.now()
          : DateTime.now(),
      expiryDate: entry['expiryDate'] is String && entry['expiryDate'].isNotEmpty
          ? DateTime.tryParse(entry['expiryDate'])
          : null,
      credentialId: entry['credentialId']?.toString().isEmpty == true ? null : entry['credentialId'],
      url: entry['url']?.toString().isEmpty == true ? null : entry['url'],
      orderIndex: orderIndex,
    );
  }

  void _onCertificationsChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final certifications = entries.asMap().entries.map((entry) {
        return _mapToCertification(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing certifications and add new ones
      final currentCertifications = state.completeResume.certifications;
      
      // Remove all current certifications
      for (int i = currentCertifications.length - 1; i >= 0; i--) {
        bloc.add(RemoveCertification(index: i));
      }
      
      // Add new certifications
      for (final certification in certifications) {
        bloc.add(AddCertification(certification: certification));
      }
    }
  }
}