import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/custom_section.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class CustomSectionWidget extends StatelessWidget {
  const CustomSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final customSections = state.completeResume.customSections;
          
          return ReusableSectionCard(
            sectionTitle: 'Custom Sections',
            formFields: _getCustomSectionFields(),
            initialEntries: customSections.map((section) => _customSectionToMap(section)).toList(),
            getEntryTitle: (entry, index) => entry['title']?.isNotEmpty == true
                ? '${entry['title']}'
                : 'Custom Section ${index + 1}',
            emptyStateMessage: 'No custom sections added yet.\nClick the + button to add your first custom section.',
            onChanged: (entries) => _onCustomSectionsChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getCustomSectionFields() {
    return [
      const TextSectionField(
        key: 'title',
        label: 'Section Title',
        hint: 'e.g., Awards & Achievements, Publications',
      ),
      const TextSectionField(
        key: 'content',
        label: 'Content',
        maxLines: 4,
        hint: 'Enter your custom content...',
      ),
    ];
  }

  Map<String, dynamic> _customSectionToMap(CustomSection customSection) {
    return {
      'id': customSection.id,
      'title': customSection.title,
      'content': customSection.content,
    };
  }

  CustomSection _mapToCustomSection(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return CustomSection(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      title: entry['title'] ?? '',
      content: entry['content'] ?? '',
      orderIndex: orderIndex,
    );
  }

  void _onCustomSectionsChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final customSections = entries.asMap().entries.map((entry) {
        return _mapToCustomSection(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing custom sections and add new ones
      final currentCustomSections = state.completeResume.customSections;
      
      // Remove all current custom sections
      for (int i = currentCustomSections.length - 1; i >= 0; i--) {
        bloc.add(RemoveCustomSection(index: i));
      }
      
      // Add new custom sections
      for (final customSection in customSections) {
        bloc.add(AddCustomSection(customSection: customSection));
      }
    }
  }
} 