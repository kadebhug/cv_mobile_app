import 'package:flutter/material.dart';
import '../../../shared/models/models_exports.dart';

class TemplatePreviewSection extends StatelessWidget {
  final String selectedTemplate;
  final VoidCallback onChangeTemplate;

  const TemplatePreviewSection({
    super.key,
    required this.selectedTemplate,
    required this.onChangeTemplate,
  });

  @override
  Widget build(BuildContext context) {
    final template = ResumeTemplate.getById(selectedTemplate) ?? ResumeTemplate.availableTemplates.first;
    final primaryColor = Color(template.styling['primaryColor'] ?? 0xFF2196F3);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.brush,
                color: Color(0xFF8B5CF6),
                size: 24,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Template Preview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: onChangeTemplate,
                icon: const Icon(Icons.edit, size: 16),
                label: const Text('Change'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF8B5CF6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplatePreview(template, primaryColor),
          const SizedBox(height: 16),
          _buildTemplateInfo(template, primaryColor),
        ],
      ),
    );
  }

  Widget _buildTemplatePreview(ResumeTemplate template, Color primaryColor) {
    // Create a simple preview representation of the template
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryColor.withValues(alpha: 0.3)),
      ),
      child: Stack(
        children: [
          // Header section
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: const Center(
                child: Text(
                  'JOHN DOE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
          
          // Content sections
          Positioned(
            top: 70,
            left: 20,
            child: _buildPreviewSection('EXPERIENCE', Icons.work, primaryColor),
          ),
          Positioned(
            top: 70,
            right: 20,
            child: _buildPreviewSection('EDUCATION', Icons.school, primaryColor),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: _buildPreviewSection('SKILLS', Icons.psychology, primaryColor),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: _buildPreviewSection('CONTACT', Icons.contact_mail, primaryColor),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewSection(String title, IconData icon, Color primaryColor) {
    return Column(
      children: [
        Icon(
          icon,
          color: primaryColor,
          size: 16,
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            color: primaryColor,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildTemplateInfo(ResumeTemplate template, Color primaryColor) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getTemplateIcon(template.category),
            color: primaryColor,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                template.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                template.description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  IconData _getTemplateIcon(String category) {
    switch (category) {
      case 'corporate':
        return Icons.business;
      case 'creative':
        return Icons.design_services;
      case 'minimal':
        return Icons.format_align_left;
      case 'executive':
        return Icons.work;
      case 'artistic':
        return Icons.palette;
      case 'academic':
        return Icons.school;
      default:
        return Icons.business;
    }
  }
}
