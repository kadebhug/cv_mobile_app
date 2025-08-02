import 'package:flutter/material.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Education',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              onPressed: () {
                // Add new education entry
              },
              icon: const Icon(Icons.add_circle_outline),
              color: const Color(0xFF8B5CF6),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            children: [
              _buildTextField('Degree', 'Bachelor of Science in Computer Science'),
              const SizedBox(height: 12),
              _buildTextField('Institution', 'University of Technology'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildTextField('Start Date', '2016-09')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildTextField('End Date', '2020-05')),
                ],
              ),
            ],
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
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 8),
          ),
        ),
      ],
    );
  }
} 