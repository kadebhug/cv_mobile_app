// reusable_section_card.dart
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import 'field_builder.dart';

// Base class for section field definitions
abstract class SectionFormField {
  final String key;
  final String label;
  
  const SectionFormField({
    required this.key,
    required this.label,
  });
  
  Widget buildField(Map<String, dynamic> entry, Function(String, dynamic) onChanged);
}

// Text field implementation
class TextSectionField extends SectionFormField {
  final String? hint;
  final int maxLines;
  
  const TextSectionField({
    required super.key,
    required super.label,
    this.hint,
    this.maxLines = 1,
  });
  
  @override
  Widget buildField(Map<String, dynamic> entry, Function(String, dynamic) onChanged) {
    return Builder(
      builder: (context) => FieldBuilder.buildTextField(
        label,
        entry[key] ?? '',
        (value) => onChanged(key, value),
        hint: hint,
        maxLines: maxLines,
      ),
    );
  }
}

class LevelSelector extends SectionFormField {
  final List<String> levels;
  final List<Color> levelColors;
  final Color accentColor;

  const LevelSelector({
    required super.key,
    required super.label,
    required this.levels,
    this.levelColors = const [
      AppConstants.levelNovice, // Red for Advanced
      AppConstants.levelBeginner, // Green for Beginner
      AppConstants.levelIntermediate, // Yellow for Intermediate  
      AppConstants.levelAdvanced, // Red for Advanced
      AppConstants.levelExpert, // Purple for Expert
    ],
    this.accentColor = const Color(0xFF8B5CF6),
  });

  @override
  Widget buildField(Map<String, dynamic> entry, Function(String, dynamic) onChanged) {
    // Handle both string and integer values for backward compatibility
    final currentValue = entry[key];
    int selectedIndex;
    
    if (currentValue is int) {
      // Convert 1-5 scale to 0-4 index
      selectedIndex = (currentValue - 1).clamp(0, levels.length - 1);
    } else if (currentValue is String) {
      selectedIndex = levels.indexOf(currentValue);
      if (selectedIndex == -1) selectedIndex = 2; // Default to intermediate
    } else {
      selectedIndex = 2; // Default to intermediate (index 2)
    }
    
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
        Row(
          children: levels.asMap().entries.map((mapEntry) {
            final index = mapEntry.key;
            final level = mapEntry.value;
            final isActive = index <= selectedIndex;
            final isSelected = index == selectedIndex;
            final levelColor = levelColors[index % levelColors.length];
            
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  // For skills, we want to return the integer value (1-5 scale)
                  if (key == 'proficiencyLevel') {
                    onChanged(key, index + 1);
                  } else {
                    // For other uses, return the string value
                    onChanged(key, level);
                  }
                },
                child: Container(
                  margin: EdgeInsets.only(
                    right: index < levels.length - 1 ? 8 : 0,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                  decoration: BoxDecoration(
                    color: isActive ? levelColor.withOpacity(0.5) : Colors.grey[300],
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: levelColor.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      )
                    ] : null,
                  ),
                  child: Center(
                    child: Text(
                      level,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isActive ? Colors.white : Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// Date field implementation
class DateSectionField extends SectionFormField {
  final bool allowCurrentToggle;
  final String currentToggleLabel;
  
  const DateSectionField({
    required super.key,
    required super.label,
    this.allowCurrentToggle = false,
    this.currentToggleLabel = 'Currently here',
  });
  
  @override
  Widget buildField(Map<String, dynamic> entry, Function(String, dynamic) onChanged) {
    return Builder(
      builder: (context) => FieldBuilder.buildDateField(
        context,
        label,
        entry[key] ?? '',
        onChanged,
        entry,
        key,
        allowCurrentToggle: allowCurrentToggle,
        currentToggleLabel: currentToggleLabel,
      ),
    );
  }
}

// Row field for side-by-side fields
class RowSectionField extends SectionFormField {
  final List<SectionFormField> fields;
  
  const RowSectionField({
    required super.key,
    required super.label,
    required this.fields,
  });
  
  @override
  Widget buildField(Map<String, dynamic> entry, Function(String, dynamic) onChanged) {
    return Row(
      children: fields.asMap().entries.map((mapEntry) {
        final index = mapEntry.key;
        final field = mapEntry.value;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index < fields.length - 1 ? 12 : 0),
            child: field.buildField(entry, onChanged),
          ),
        );
      }).toList(),
    );
  }
}

// Main reusable section widget
class ReusableSectionCard extends StatefulWidget {
  final String sectionTitle;
  final List<Map<String, dynamic>>? initialEntries;
  final Function(List<Map<String, dynamic>>)? onChanged;
  final List<SectionFormField> formFields;
  final String Function(Map<String, dynamic>, int index) getEntryTitle;
  final String emptyStateMessage;
  final bool allowReordering;
  final Color? accentColor;

  const ReusableSectionCard({
    super.key,
    required this.sectionTitle,
    required this.formFields,
    required this.getEntryTitle,
    this.initialEntries,
    this.onChanged,
    this.emptyStateMessage = 'No entries added yet.\nClick the + button to add your first entry.',
    this.allowReordering = true,
    this.accentColor = const Color(0xFF8B5CF6),
  });

  @override
  State<ReusableSectionCard> createState() => _ReusableSectionCardState();
}

class _ReusableSectionCardState extends State<ReusableSectionCard> {
  List<Map<String, dynamic>> entries = [];
  Set<String> expandedEntries = {};

  @override
  void initState() {
    super.initState();
    entries = widget.initialEntries ?? [];
    expandedEntries = entries.map((e) => e['id'].toString()).toSet();
  }

  void _addEntry() {
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    final newEntry = <String, dynamic>{'id': newId};
    
    // Initialize all fields with empty values
    for (final field in widget.formFields) {
      if (field is RowSectionField) {
        for (final subField in field.fields) {
          newEntry[subField.key] = '';
        }
      } else {
        newEntry[field.key] = '';
      }
    }
    
    setState(() {
      entries.add(newEntry);
      expandedEntries.add(newId);
    });
    widget.onChanged?.call(entries);
  }

  void _removeEntry(int index) {
    final entryId = entries[index]['id'].toString();
    setState(() {
      entries.removeAt(index);
      expandedEntries.remove(entryId);
    });
    widget.onChanged?.call(entries);
  }

  void _toggleExpanded(String entryId) {
    setState(() {
      if (expandedEntries.contains(entryId)) {
        expandedEntries.remove(entryId);
      } else {
        expandedEntries.add(entryId);
      }
    });
  }

  void _updateEntry(int index, String field, dynamic value) {
    setState(() {
      entries[index][field] = value;
      
      // Handle current job logic for employment
      if (field == 'isCurrentJob' && value == true) {
        entries[index]['endDate'] = 'Present';
      }
    });
    widget.onChanged?.call(entries);
  }

  void _reorderEntries(int oldIndex, int newIndex) {
    if (!widget.allowReordering) return;
    
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final entry = entries.removeAt(oldIndex);
      entries.insert(newIndex, entry);
    });
    widget.onChanged?.call(entries);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.sectionTitle,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              onPressed: _addEntry,
              icon: const Icon(Icons.add_circle_outline),
              color: widget.accentColor,
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (entries.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Center(
              child: Column(
                children: [
                  Text(
                    widget.emptyStateMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          )
        else
          widget.allowReordering
            ? ReorderableListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                onReorder: _reorderEntries,
                buildDefaultDragHandles: false,
                children: entries.asMap().entries.map((mapEntry) {
                  final index = mapEntry.key;
                  final entry = mapEntry.value;
                  return _buildEntryCard(entry, index);
                }).toList(),
              )
            : Column(
                children: entries.asMap().entries.map((mapEntry) {
                  final index = mapEntry.key;
                  final entry = mapEntry.value;
                  return _buildEntryCard(entry, index);
                }).toList(),
              ),
      ],
    );
  }

  Widget _buildEntryCard(Map<String, dynamic> entry, int index) {
    final entryId = entry['id'].toString();
    final isExpanded = expandedEntries.contains(entryId);
    
    return Card(
      key: ValueKey(entry['id']),
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Row(
              children: [
                if (widget.allowReordering) ...[
                  ReorderableDragStartListener(
                    index: index,
                    child: const Icon(
                      Icons.drag_handle,
                      color: Colors.grey,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    widget.getEntryTitle(entry, index),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  onPressed: () => _toggleExpanded(entryId),
                  icon: Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                  ),
                  iconSize: 24,
                ),
                IconButton(
                  onPressed: () => _removeEntry(index),
                  icon: const Icon(Icons.delete_outline),
                  color: Colors.red,
                  iconSize: 20,
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded
                ? Column(
                    children: [
                      const SizedBox(height: 12),
                      ...widget.formFields.map((field) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: field.buildField(entry, (fieldKey, value) {
                            _updateEntry(index, fieldKey, value);
                          }),
                        );
                      }).toList(),
                    ],
                  )
                : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}