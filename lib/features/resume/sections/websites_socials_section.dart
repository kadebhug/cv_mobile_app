import 'package:flutter/material.dart';

import '../../../shared/widgets/general/reordable_card.dart';

class WebsitesSocialsSection extends StatelessWidget {
  final Map<String, String>? initialData;
  final Function(Map<String, String>)? onChanged;

  const WebsitesSocialsSection({
    super.key,
    this.initialData,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ReusableSectionCard(
      sectionTitle: 'Websites & Socials',
      formFields: _getSkillFields(),
      getEntryTitle: (entry, index) => entry['label']?.isNotEmpty == true
          ? '${entry['label']}'
          : 'Website ${index + 1}',
      emptyStateMessage: 'No websites & socials added yet.\nClick the + button to add your first website & social.',
    );
  }

  List<SectionFormField> _getSkillFields() {
    return [
      const TextSectionField(
        key: 'lavel',
        label: 'Label',
      ),
      const TextSectionField(
        key: 'url',
        label: 'URL',
      ),
    ];
  }
} 