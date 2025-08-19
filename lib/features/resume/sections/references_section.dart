import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/reference.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class ReferencesSection extends StatelessWidget {
  const ReferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final references = state.completeResume.references;
          
          return ReusableSectionCard(
            sectionTitle: 'References',
            formFields: _getReferenceFields(),
            initialEntries: references.map((reference) => _referenceToMap(reference)).toList(),
            getEntryTitle: (entry, index) => entry['name']?.isNotEmpty == true
                ? '${entry['name']} - ${entry['position'] ?? ''}'
                : 'Reference ${index + 1}',
            emptyStateMessage: 'No references added yet.\nClick the + button to add your first reference.',
            onChanged: (entries) => _onReferencesChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getReferenceFields() {
    return [
      const TextSectionField(
        key: 'name',
        label: 'Full Name',
      ),
      const TextSectionField(
        key: 'position',
        label: 'Position/Title',
      ),
      const TextSectionField(
        key: 'company',
        label: 'Company',
      ),
      const RowSectionField(
        key: 'contact',
        label: 'Contact Information',
        fields: [
          TextSectionField(
            key: 'email',
            label: 'Email',
          ),
          TextSectionField(
            key: 'phone',
            label: 'Phone',
          ),
        ],
      ),
    ];
  }

  Map<String, dynamic> _referenceToMap(Reference reference) {
    return {
      'id': reference.id,
      'name': reference.name,
      'position': reference.position,
      'company': reference.company,
      'email': reference.email,
      'phone': reference.phone,
    };
  }

  Reference _mapToReference(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Reference(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      name: entry['name'] ?? '',
      position: entry['position'] ?? '',
      company: entry['company'] ?? '',
      email: entry['email'] ?? '',
      phone: entry['phone'] ?? '',
      orderIndex: orderIndex,
    );
  }

  void _onReferencesChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final references = entries.asMap().entries.map((entry) {
        return _mapToReference(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing references and add new ones
      final currentReferences = state.completeResume.references;
      
      // Remove all current references
      for (int i = currentReferences.length - 1; i >= 0; i--) {
        bloc.add(RemoveReference(index: i));
      }
      
      // Add new references
      for (final reference in references) {
        bloc.add(AddReference(reference: reference));
      }
    }
  }
} 