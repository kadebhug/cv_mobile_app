import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/widgets/general/reordable_card.dart';
import '../../../shared/models/website_social.dart';
import '../bloc/resume_creation_bloc.dart';
import '../bloc/resume_creation_event.dart';
import '../bloc/resume_creation_state.dart';
import 'package:uuid/uuid.dart';

class WebsitesSocialsSection extends StatelessWidget {
  const WebsitesSocialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
      builder: (context, state) {
        if (state is ResumeCreationLoaded) {
          final websitesSocials = state.completeResume.websitesSocials;
          
          return ReusableSectionCard(
            sectionTitle: 'Websites & Socials',
            formFields: _getWebsiteSocialFields(),
            initialEntries: websitesSocials.map((ws) => _websiteSocialToMap(ws)).toList(),
            getEntryTitle: (entry, index) => entry['label']?.isNotEmpty == true
                ? '${entry['label']}'
                : 'Website ${index + 1}',
            emptyStateMessage: 'No websites & socials added yet.\nClick the + button to add your first website & social.',
            onChanged: (entries) => _onWebsitesSocialsChanged(context, entries),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  List<SectionFormField> _getWebsiteSocialFields() {
    return [
      const TextSectionField(
        key: 'label',
        label: 'Label',
        hint: 'e.g., LinkedIn, GitHub, Portfolio',
      ),
      const TextSectionField(
        key: 'url',
        label: 'URL',
        hint: 'https://example.com',
      ),
    ];
  }

  Map<String, dynamic> _websiteSocialToMap(WebsiteSocial websiteSocial) {
    return {
      'id': websiteSocial.id,
      'label': websiteSocial.label,
      'url': websiteSocial.url,
    };
  }

  WebsiteSocial _mapToWebsiteSocial(Map<String, dynamic> entry, String resumeId, int orderIndex) {
    return WebsiteSocial(
      id: entry['id']?.toString().isEmpty == true ? const Uuid().v4() : entry['id'],
      resumeId: resumeId,
      label: entry['label'] ?? '',
      url: entry['url'] ?? '',
      orderIndex: orderIndex,
    );
  }

  void _onWebsitesSocialsChanged(BuildContext context, List<Map<String, dynamic>> entries) {
    final bloc = context.read<ResumeCreationBloc>();
    final state = bloc.state;
    
    if (state is ResumeCreationLoaded) {
      final resumeId = state.completeResume.resume.id;
      final websitesSocials = entries.asMap().entries.map((entry) {
        return _mapToWebsiteSocial(entry.value, resumeId, entry.key);
      }).toList();

      // Clear existing websites/socials and add new ones
      final currentWebsitesSocials = state.completeResume.websitesSocials;
      
      // Remove all current websites/socials
      for (int i = currentWebsitesSocials.length - 1; i >= 0; i--) {
        bloc.add(RemoveWebsiteSocial(index: i));
      }
      
      // Add new websites/socials
      for (final websiteSocial in websitesSocials) {
        bloc.add(AddWebsiteSocial(websiteSocial: websiteSocial));
      }
    }
  }
} 