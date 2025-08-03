import 'package:flutter/material.dart';

import '../../../shared/widgets/general/reordable_card.dart';

class EmploymentHistorySection extends StatelessWidget {
  final List<Map<String, dynamic>>? initialEntries;
  final Function(List<Map<String, dynamic>>)? onChanged;

  const EmploymentHistorySection({
    super.key,
    this.initialEntries,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ReusableSectionCard(
      sectionTitle: 'Employment History',
      initialEntries: initialEntries,
      onChanged: onChanged,
      formFields: _getEmploymentFields(),
      getEntryTitle: (entry) => entry['jobTitle']?.isNotEmpty == true 
          ? entry['jobTitle'] 
          : 'Employment ${(initialEntries?.indexOf(entry) ?? 0) + 1}',
      emptyStateMessage: 'No employment history added yet.\nClick the + button to add your first entry.',
    );
  }

  List<SectionFormField> _getEmploymentFields() {
    return [
      const TextSectionField(
        key: 'jobTitle',
        label: 'Job Title',
      ),
      const TextSectionField(
        key: 'company',
        label: 'Company',
      ),
      RowSectionField(
        key: 'dates',
        label: 'Employment Period',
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
        hint: 'Job description and achievements...',
        maxLines: 3,
      ),
    ];
  }
}