import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/route_constants.dart';

class ResumeTemplatesPage extends StatelessWidget {
  const ResumeTemplatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final templates = [
      {
        'id': 'chronological',
        'name': 'Chronological',
        'description': 'Traditional format with work experience listed in reverse chronological order. Perfect for candidates with a strong work history.',
        'icon': Icons.timeline,
        'color': Colors.blue,
        'features': ['Professional appearance', 'Easy to scan', 'Highlights career progression'],
        'bestFor': 'Experienced professionals',
      },
      {
        'id': 'functional',
        'name': 'Functional',
        'description': 'Focuses on skills and achievements rather than work history. Ideal for career changers or those with employment gaps.',
        'icon': Icons.psychology,
        'color': Colors.green,
        'features': ['Emphasizes skills', 'Hides employment gaps', 'Flexible format'],
        'bestFor': 'Career changers',
      },
      {
        'id': 'combination',
        'name': 'Combination',
        'description': 'Combines chronological and functional formats. Shows both skills and work history in a balanced way.',
        'icon': Icons.merge_type,
        'color': Colors.purple,
        'features': ['Balanced approach', 'Comprehensive view', 'Versatile format'],
        'bestFor': 'Mid-career professionals',
      },
      {
        'id': 'modern',
        'name': 'Modern',
        'description': 'Clean, contemporary design with visual elements. Stands out in creative and tech industries.',
        'icon': Icons.design_services,
        'color': Colors.orange,
        'features': ['Visual appeal', 'Creative layout', 'Industry-specific'],
        'bestFor': 'Creative professionals',
      },
      {
        'id': 'minimalist',
        'name': 'Minimalist',
        'description': 'Simple, clean design that focuses on content. Perfect for conservative industries.',
        'icon': Icons.format_align_left,
        'color': Colors.grey,
        'features': ['Clean design', 'Easy to read', 'Professional look'],
        'bestFor': 'Conservative industries',
      },
      {
        'id': 'executive',
        'name': 'Executive',
        'description': 'Sophisticated design for senior-level positions. Emphasizes leadership and strategic achievements.',
        'icon': Icons.work,
        'color': Colors.indigo,
        'features': ['Executive focus', 'Leadership emphasis', 'Strategic positioning'],
        'bestFor': 'Senior executives',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Templates'),
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary.withOpacity(0.1),
                  theme.colorScheme.secondary.withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.format_list_bulleted,
                  size: 48,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Your Template',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select a template that best represents your professional style and industry',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Templates Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              childAspectRatio: 1.2,
              mainAxisSpacing: 16,
            ),
            itemCount: templates.length,
            itemBuilder: (context, index) {
              final template = templates[index];
              
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: InkWell(
                  onTap: () {
                    // Navigate to create page with selected template
                    context.go(RouteConstants.resumeCreate);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Template Header
                        Row(
                          children: [
                                                         Container(
                               padding: const EdgeInsets.all(12),
                               decoration: BoxDecoration(
                                 color: (template['color'] as Color).withOpacity(0.1),
                                 borderRadius: BorderRadius.circular(12),
                               ),
                               child: Icon(
                                 template['icon'] as IconData,
                                 size: 24,
                                 color: template['color'] as Color,
                               ),
                             ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                                                     Text(
                                     template['name'] as String,
                                     style: theme.textTheme.titleLarge?.copyWith(
                                       fontWeight: FontWeight.bold,
                                     ),
                                   ),
                                   Text(
                                     template['bestFor'] as String,
                                     style: theme.textTheme.bodyMedium?.copyWith(
                                       color: template['color'] as Color,
                                       fontWeight: FontWeight.w500,
                                     ),
                                   ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: theme.colorScheme.outline,
                              size: 16,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Description
                                                 Text(
                           template['description'] as String,
                           style: theme.textTheme.bodyMedium?.copyWith(
                             color: theme.colorScheme.onSurface.withOpacity(0.7),
                           ),
                           maxLines: 3,
                           overflow: TextOverflow.ellipsis,
                         ),
                        const SizedBox(height: 16),
                        
                        // Features
                        Text(
                          'Key Features:',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: (template['features'] as List<String>).map((feature) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surfaceVariant,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                feature,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const Spacer(),
                        
                        // Use Template Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              context.go(RouteConstants.resumeCreate);
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('Use This Template'),
                                                         style: ElevatedButton.styleFrom(
                               backgroundColor: template['color'] as Color,
                               foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          // Tips Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Template Selection Tips',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTip(
                  'Consider your industry',
                  'Creative fields may prefer modern templates, while finance prefers traditional ones.',
                  theme,
                ),
                const SizedBox(height: 8),
                _buildTip(
                  'Match your experience level',
                  'Entry-level candidates might prefer chronological, while executives may choose combination.',
                  theme,
                ),
                const SizedBox(height: 8),
                _buildTip(
                  'Think about your audience',
                  'Research what hiring managers in your target companies prefer.',
                  theme,
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildTip(String title, String description, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}