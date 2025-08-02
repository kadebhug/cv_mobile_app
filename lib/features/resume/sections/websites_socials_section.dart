import 'package:flutter/material.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Websites & Socials',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        _buildTextField('LinkedIn', 'linkedin.com/in/username'),
        const SizedBox(height: 12),
        _buildTextField('GitHub', 'github.com/username'),
        const SizedBox(height: 12),
        _buildTextField('Portfolio Website', 'yourwebsite.com'),
        const SizedBox(height: 12),
        _buildTextField('Twitter', '@username'),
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