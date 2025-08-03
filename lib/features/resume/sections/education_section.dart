import 'package:flutter/material.dart';

import '../../../shared/widgets/general/reordable_card.dart';

class EducationSection extends StatelessWidget {
  final List<Map<String, dynamic>>? initialEntries;
  final Function(List<Map<String, dynamic>>)? onChanged;

  const EducationSection({
    super.key,
    this.initialEntries,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ReusableSectionCard(
      sectionTitle: 'Education',
      initialEntries: initialEntries,
      onChanged: onChanged,
      formFields: _getEducationFields(),
      getEntryTitle: (entry) => entry['degree']?.isNotEmpty == true 
          ? entry['degree'] 
          : 'Education ${(initialEntries?.indexOf(entry) ?? 0) + 1}',
      emptyStateMessage: 'No education added yet.\nClick the + button to add your first entry.',
    );
  }

  List<SectionFormField> _getEducationFields() {
    return [
      const TextSectionField(
        key: 'degree',
        label: 'Degree',
      ),
      const TextSectionField(
        key: 'institution',
        label: 'Institution',
      ),
      RowSectionField(
        key: 'dates',
        label: 'Education Period',
        fields: [
          const DateSectionField(
            key: 'startDate',
            label: 'Start Date',
          ),
          const DateSectionField(
            key: 'endDate',
            label: 'End Date',
            allowCurrentToggle: true,
            currentToggleLabel: 'Currently work here',
          ),
        ],
      ),
      const TextSectionField(
        key: 'city',
        label: 'City',
      ),
      const TextSectionField(
        key: 'description',
        label: 'Description',
        hint: 'Education description and achievements...',
        maxLines: 3,
      ),
    ];
  }
} 