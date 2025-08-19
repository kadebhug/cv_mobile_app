import 'package:flutter/material.dart';
import '../general/date_picker_dialogs.dart';

class CustomFormFieldBuilder {
  static Widget buildTextField(
    String label,
    String initialValue,
    Function(String) onChanged, {
    String? hint,
    int maxLines = 1,
    String? errorText,
    Function(String)? onChangedCallback,
  }) {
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
          onChanged: (value) {
            onChanged(value);
            onChangedCallback?.call(value);
          },
          decoration: InputDecoration(
            hintText: hint,
            errorText: errorText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null ? Colors.red : Colors.grey[300]!,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null ? Colors.red : Colors.grey[300]!,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null ? Colors.red : const Color(0xFF8B5CF6),
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  static Widget buildDateField(
    BuildContext context,
    String label,
    String value,
    Function(String) onChanged,
    Map<String, dynamic> entry,
    String fieldKey, {
    bool allowCurrentToggle = false,
    String currentToggleLabel = 'Currently here',
    Color accentColor = const Color(0xFF8B5CF6),
    String? errorText,
  }) {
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
                  onChanged: (key, dateValue) => onChanged(dateValue),
                  entry: entry,
                  toggleLabel: currentToggleLabel,
                  accentColor: accentColor,
                )
              : DatePickerDialogs.selectDate(
                  context: context,
                  currentValue: value,
                  onChanged: (dateValue) => onChanged(dateValue),
                  accentColor: accentColor,
                ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              border: Border.all(
                color: errorText != null ? Colors.red : Colors.grey[300]!,
              ),
              borderRadius: BorderRadius.circular(8),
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
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              errorText,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}