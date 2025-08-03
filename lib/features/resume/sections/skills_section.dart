import 'package:flutter/material.dart';

import '../../../shared/widgets/general/reordable_card.dart';

class SkillsSection extends StatefulWidget {
  final List<String>? initialSkills;
  final Function(List<String>)? onChanged;

  const SkillsSection({
    super.key,
    this.initialSkills,
    this.onChanged,
  });

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  final TextEditingController _skillsController = TextEditingController();


  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ReusableSectionCard(
      sectionTitle: 'Skills',
      formFields: _getSkillFields(),
      getEntryTitle: (entry, index) => entry['skill']?.isNotEmpty == true
          ? '${entry['skill']} - ${entry['level']}'
          : 'Skill ${index + 1}',
      emptyStateMessage: 'No skills added yet.\nClick the + button to add your first skill.',
    );
  }

  List<SectionFormField> _getSkillFields() {
    return [
      const TextSectionField(
        key: 'skill',
        label: 'Skill',
      ),
      const LevelSelector(
        key: 'level',
        label: 'Level',
        levels: ['Novice', 'Beginner', 'Intermediate', 'Advanced', 'Expert'],
      ),
    ];
  }
} 