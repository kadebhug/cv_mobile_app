import 'package:flutter/material.dart';

class HobbiesSection extends StatelessWidget {
  final String? initialValue;
  final Function(String)? onChanged;

  const HobbiesSection({
    super.key,
    this.initialValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hobbies & Interests',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          initialValue: initialValue,
          maxLines: 3,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: 'Describe your hobbies and interests...',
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
} 