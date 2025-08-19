import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/language.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class LanguagesSection extends StatelessWidget {
  const LanguagesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final languages = state.completeResume.languages;
          
          return ReusableSectionCard(
            sectionTitle: 'Languages',
            formFields: _getLanguageFields(),
            initialEntries: languages.map((language) => _languageToMap(language)).toList(),
            getEntryTitle: (entry, index) => entry['name']?.isNotEmpty == true
                ? '${entry['name']} (${entry['proficiency'] ?? 'Basic'})'
                : 'Language ${index + 1}',
            emptyStateMessage: 'No languages added yet.\nClick the + button to add your first language.',
            onChanged: (entries) => _onLanguagesChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getLanguageFields() {
    return [
      const TextSectionField(
        key: 'name',
        label: 'Language',
      ),
      const LevelSelector(
        key: 'proficiency',
        label: 'Proficiency Level',
        levels: ['Basic', 'Intermediate', 'Advanced', 'Fluent', 'Native'],
      ),
    ];
  }

  Map<String, dynamic> _languageToMap(Language language) {
    return {
      'id': language.id,
      'name': language.name,
      'proficiency': language.proficiency,
    };
  }

  Language _mapToLanguage(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Language(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      name: entry['name'] ?? '',
      proficiency: entry['proficiency'] ?? 'Basic',
      orderIndex: orderIndex,
    );
  }

  void _onLanguagesChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final languages = entries.asMap().entries.map((entry) {
        return _mapToLanguage(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing languages and add new ones
      final currentLanguages = state.completeResume.languages;
      
      // Remove all current languages
      for (int i = currentLanguages.length - 1; i >= 0; i--) {
        bloc.add(RemoveLanguage(index: i));
      }
      
      // Add new languages
      for (final language in languages) {
        bloc.add(AddLanguage(language: language));
      }
    }
  }
} 