import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/hobby.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class HobbiesSection extends StatelessWidget {
  const HobbiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final hobbies = state.completeResume.hobbies;
          
          return ReusableSectionCard(
            sectionTitle: 'Hobbies & Interests',
            formFields: _getHobbyFields(),
            initialEntries: hobbies.map((hobby) => _hobbyToMap(hobby)).toList(),
            getEntryTitle: (entry, index) => entry['name']?.isNotEmpty == true
                ? '${entry['name']}'
                : 'Hobby ${index + 1}',
            emptyStateMessage: 'No hobbies added yet.\nClick the + button to add your first hobby.',
            onChanged: (entries) => _onHobbiesChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getHobbyFields() {
    return [
      const TextSectionField(
        key: 'name',
        label: 'Hobby/Interest Name',
      ),
      const TextSectionField(
        key: 'description',
        label: 'Description',
        maxLines: 2,
        hint: 'Brief description of your hobby or interest',
      ),
      const TextSectionField(
        key: 'category',
        label: 'Category',
        hint: 'e.g., Sports, Arts, Technology, Travel',
      ),
    ];
  }

  Map<String, dynamic> _hobbyToMap(Hobby hobby) {
    return {
      'id': hobby.id,
      'name': hobby.name,
      'description': hobby.description,
      'category': hobby.category,
    };
  }

  Hobby _mapToHobby(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Hobby(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      name: entry['name'] ?? '',
      description: entry['description'] ?? '',
      category: entry['category'] ?? '',
      orderIndex: orderIndex,
    );
  }

  void _onHobbiesChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final hobbies = entries.asMap().entries.map((entry) {
        return _mapToHobby(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing hobbies and add new ones
      final currentHobbies = state.completeResume.hobbies;
      
      // Remove all current hobbies
      for (int i = currentHobbies.length - 1; i >= 0; i--) {
        bloc.add(RemoveHobby(index: i));
      }
      
      // Add new hobbies
      for (final hobby in hobbies) {
        bloc.add(AddHobby(hobby: hobby));
      }
    }
  }
} 