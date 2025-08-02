import 'package:flutter/material.dart';

class CustomSection extends StatelessWidget {
  final String? initialTitle;
  final String? initialContent;
  final Function(String, String)? onChanged;

  const CustomSection({
    super.key,
    this.initialTitle,
    this.initialContent,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Custom Section',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        _buildTextField('Section Title', 'Awards & Achievements'),
        const SizedBox(height: 12),
        TextFormField(
          initialValue: initialContent,
          maxLines: 4,
          onChanged: (value) => onChanged?.call(initialTitle ?? '', value),
          decoration: InputDecoration(
            hintText: 'Enter your custom content...',
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(String label, String initialValue) {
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
          onChanged: (value) => onChanged?.call(value, initialContent ?? ''),
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 8),
          ),
        ),
      ],
    );
  }
} 