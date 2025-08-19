import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/skill.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import '../../../shared/services/validation_service.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  final ValidationService _validationService = ValidationService();
  final Map<String, ValidationResult> _validationResults = {};
  final Set<String> _duplicateSkills = {};

  // Predefined skill categories for better organization
  static const List<String> _skillCategories = [
    'Programming Languages',
    'Frameworks & Libraries',
    'Databases',
    'Tools & Technologies',
    'Cloud Platforms',
    'Soft Skills',
    'Languages',
    'Design',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final skills = state.completeResume.skills;
          final skillEntries = skills.map((skill) => _skillToMap(skill)).toList();
          
          // Update duplicate detection
          _updateDuplicateDetection(skills);
          
          return ReusableSectionCard(
            sectionTitle: 'Skills',
            initialEntries: skillEntries,
            formFields: _getSkillFields(),
            getEntryTitle: (entry, index) => _getSkillTitle(entry, index),
            emptyStateMessage: 'No skills added yet.\nClick the + button to add your first skill.',
            onChanged: (entries) => _onSkillsChanged(context, entries, skills),
            allowReordering: true,
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getSkillFields() {
    return [
      TextSectionField(
        key: 'name',
        label: 'Skill Name',
        hint: 'e.g., JavaScript, Project Management',
      ),
      DropdownSectionField(
        key: 'category',
        label: 'Category',
        options: _skillCategories,
        hint: 'Select a category',
      ),
      const LevelSelector(
        key: 'proficiencyLevel',
        label: 'Proficiency Level',
        levels: ['Beginner', 'Elementary', 'Intermediate', 'Advanced', 'Expert'],
      ),
    ];
  }

  String _getSkillTitle(Map<String, dynamic> entry, int index) {
    final name = entry['name']?.toString() ?? '';
    final category = entry['category']?.toString() ?? '';
    final proficiencyLevel = entry['proficiencyLevel'] as int? ?? 3;
    
    if (name.isEmpty) {
      return 'Skill ${index + 1}';
    }
    
    final proficiencyText = _getProficiencyText(proficiencyLevel);
    final categoryText = category.isNotEmpty ? ' ($category)' : '';
    
    // Show validation indicator
    final skillId = entry['id']?.toString() ?? '';
    final hasValidationError = _validationResults[skillId]?.hasErrors ?? false;
    final isDuplicate = _duplicateSkills.contains(name.toLowerCase());
    
    String title = '$name - $proficiencyText$categoryText';
    
    if (hasValidationError || isDuplicate) {
      title = '⚠️ $title';
    }
    
    return title;
  }

  String _getProficiencyText(int level) {
    switch (level) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Elementary';
      case 3:
        return 'Intermediate';
      case 4:
        return 'Advanced';
      case 5:
        return 'Expert';
      default:
        return 'Intermediate';
    }
  }

  Map<String, dynamic> _skillToMap(Skill skill) {
    return {
      'id': skill.id,
      'name': skill.name,
      'category': skill.category,
      'proficiencyLevel': skill.proficiencyLevel,
      'orderIndex': skill.orderIndex,
    };
  }

  Skill _mapToSkill(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return Skill(
      id: entry['id']?.toString() ?? const Uuid().v4(),
      resumeId: resumeId,
      name: entry['name']?.toString() ?? '',
      category: entry['category']?.toString() ?? 'Other',
      proficiencyLevel: entry['proficiencyLevel'] as int? ?? 3,
      orderIndex: orderIndex,
    );
  }

  void _onSkillsChanged(BuildContext context, List<Map<String, dynamic>> entries, List<Skill> currentSkills) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is! ResumeCreationLoaded) return;
    
    final resumeId = state.completeResume.resume.id;
    final newSkills = <Skill>[];
    
    // Convert entries to skills and validate
    for (int i = 0; i < entries.length; i++) {
      final entry = entries[i];
      final skill = _mapToSkill(entry, resumeId, i);
      
      // Validate the skill
      final validationResult = _validationService.validateSkill(skill);
      _validationResults[skill.id] = validationResult;
      
      newSkills.add(skill);
    }
    
    // Update duplicate detection
    _updateDuplicateDetection(newSkills);
    
    // Check if skills have actually changed to avoid unnecessary updates
    if (!_skillsEqual(currentSkills, newSkills)) {
      _updateAllSkills(context, newSkills);
    }
  }

  void _updateAllSkills(BuildContext context, List<Skill> skills) {
    final bloc = context.read<ResumeCreationBloc>();
    
    // Use the existing BLoC events to update skills
    // First, clear existing skills by removing them
    for (int i = skills.length - 1; i >= 0; i--) {
      if (i < skills.length) {
        bloc.add(RemoveSkill(index: i));
      }
    }
    
    // Then add all new skills
    for (final skill in skills) {
      bloc.add(AddSkill(skill: skill));
    }
  }

  bool _skillsEqual(List<Skill> list1, List<Skill> list2) {
    if (list1.length != list2.length) return false;
    
    for (int i = 0; i < list1.length; i++) {
      final skill1 = list1[i];
      final skill2 = list2[i];
      
      if (skill1.name != skill2.name ||
          skill1.category != skill2.category ||
          skill1.proficiencyLevel != skill2.proficiencyLevel ||
          skill1.orderIndex != skill2.orderIndex) {
        return false;
      }
    }
    
    return true;
  }

  void _updateDuplicateDetection(List<Skill> skills) {
    _duplicateSkills.clear();
    final skillNames = <String, int>{};
    
    // Count occurrences of each skill name (case-insensitive)
    for (final skill in skills) {
      final name = skill.name.toLowerCase().trim();
      if (name.isNotEmpty) {
        skillNames[name] = (skillNames[name] ?? 0) + 1;
      }
    }
    
    // Add duplicates to the set
    skillNames.forEach((name, count) {
      if (count > 1) {
        _duplicateSkills.add(name);
      }
    });
  }
}

// Custom dropdown field for skill categories
class DropdownSectionField extends SectionFormField {
  final List<String> options;
  final String? hint;
  
  const DropdownSectionField({
    required super.key,
    required super.label,
    required this.options,
    this.hint,
  });
  
  @override
  Widget buildField(Map<String, dynamic> entry, Function(String, dynamic) onChanged) {
    final selectedValue = entry[key]?.toString();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedValue?.isNotEmpty == true ? selectedValue : null,
          hint: Text(hint ?? 'Select an option'),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          items: options.map((option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option),
            );
          }).toList(),
          onChanged: (value) {
            onChanged(key, value ?? '');
          },
        ),
      ],
    );
  }
} 