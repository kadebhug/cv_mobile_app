import 'package:flutter/material.dart';

import 'date_picker_dialogs.dart';

// Helper widget classes for field building
class FieldBuilder {
  static Widget buildTextField(String label, String initialValue, Function(String) onChanged, {String? hint, int maxLines = 1}) {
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
        const SizedBox(height: 4),
        TextFormField(
          initialValue: initialValue,
          maxLines: maxLines,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
          ),
        ),
      ],
    );
  }

  static Widget buildDateField(
    BuildContext context,
    String label, 
    String value, 
    Function(String, dynamic) onChanged, 
    Map<String, dynamic> entry,
    String fieldKey, // Add explicit field key parameter
    {bool allowCurrentToggle = false, String currentToggleLabel = 'Currently here', Color accentColor = const Color(0xFF8B5CF6)}
  ) {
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
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => allowCurrentToggle
              ? DatePickerDialogs.selectEndDate(
                  context: context,
                  currentValue: value,
                  onChanged: onChanged,
                  entry: entry,
                  toggleLabel: currentToggleLabel,
                  accentColor: accentColor,
                )
              : DatePickerDialogs.selectDate(
                  context: context,
                  currentValue: value,
                  onChanged: (dateValue) => onChanged(fieldKey, dateValue), // Use explicit fieldKey
                  accentColor: accentColor,
                ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value.isEmpty ? 'Select date' : value,
                  style: TextStyle(
                    color: value.isEmpty ? Colors.grey[600] : Colors.black,
                    fontSize: 16,
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Custom date field for education section that handles DateTime objects
  static Widget buildEducationDateField(
    BuildContext context,
    String label, 
    String value, 
    Function(String, dynamic) onChanged, 
    Map<String, dynamic> entry,
    String fieldKey,
    {bool allowCurrentToggle = false, String currentToggleLabel = 'Currently here', Color accentColor = const Color(0xFF8B5CF6)}
  ) {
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
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => allowCurrentToggle
              ? DatePickerDialogs.selectEndDate(
                  context: context,
                  currentValue: value,
                  onChanged: (key, dateValue) {
                    if (key == 'endDate') {
                      if (dateValue == 'Present') {
                        onChanged('isCurrent', true);
                        onChanged('endDate', null);
                      } else {
                        onChanged('isCurrent', false);
                        // Parse the MM/yyyy format and create DateTime
                        try {
                          final parts = dateValue.split('/');
                          if (parts.length == 2) {
                            final month = int.parse(parts[0]);
                            final year = int.parse(parts[1]);
                            final date = DateTime(year, month);
                            onChanged('endDate', date.toIso8601String());
                          }
                        } catch (e) {
                          // Handle parsing error
                        }
                      }
                    }
                  },
                  entry: entry,
                  toggleLabel: currentToggleLabel,
                  accentColor: accentColor,
                )
              : DatePickerDialogs.selectDate(
                  context: context,
                  currentValue: value,
                  onChanged: (dateValue) {
                    // Parse the MM/yyyy format and create DateTime
                    try {
                      final parts = dateValue.split('/');
                      if (parts.length == 2) {
                        final month = int.parse(parts[0]);
                        final year = int.parse(parts[1]);
                        final date = DateTime(year, month);
                        onChanged(fieldKey, date.toIso8601String());
                      }
                    } catch (e) {
                      // Handle parsing error
                    }
                  },
                  accentColor: accentColor,
                ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value.isEmpty ? 'Select date' : value,
                  style: TextStyle(
                    color: value.isEmpty ? Colors.grey[600] : Colors.black,
                    fontSize: 16,
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}