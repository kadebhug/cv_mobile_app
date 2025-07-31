import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/route_constants.dart';
import '../../features/home/pages/home_screen.dart';
import '../../features/home/pages/resume_list_page.dart';
import '../../features/resume/pages/resume_create_page.dart';
import '../../features/resume/pages/resume_edit_page.dart';
import '../../features/resume/pages/resume_preview_page.dart';
import '../../features/resume/pages/resume_templates_page.dart';
import '../../shared/widgets/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteConstants.splash,
    redirect: (context, state) {
      // Handle back button navigation
      return null;
    },
    routes: [
      // Splash Screen
      GoRoute(
        path: RouteConstants.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Home Screen
      GoRoute(
        path: RouteConstants.home,
        builder: (context, state) => const HomeScreen(),
      ),
      
      // Resume Routes
      GoRoute(
        path: RouteConstants.resumeList,
        builder: (context, state) => const ResumeListPage(),
      ),
      
      GoRoute(
        path: RouteConstants.resumeCreate,
        builder: (context, state) => const ResumeCreatePage(),
      ),
      
      GoRoute(
        path: '${RouteConstants.resumeEdit}/:id',
        builder: (context, state) {
          final resumeId = state.pathParameters['id']!;
          return ResumeEditPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.resumePreview}/:id',
        builder: (context, state) {
          final resumeId = state.pathParameters['id']!;
          return ResumePreviewPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: RouteConstants.resumeTemplates,
        builder: (context, state) => const ResumeTemplatesPage(),
      ),
      
      // Resume Section Routes
      GoRoute(
        path: '${RouteConstants.personalInfo}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return PersonalInfoPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.experience}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return ExperiencePage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.education}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return EducationPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.skills}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return SkillsPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.projects}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return ProjectsPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.certifications}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return CertificationsPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.hobbies}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return HobbiesPage(resumeId: resumeId);
        },
      ),
      
      GoRoute(
        path: '${RouteConstants.customSections}/:resumeId',
        builder: (context, state) {
          final resumeId = state.pathParameters['resumeId']!;
          return CustomSectionsPage(resumeId: resumeId);
        },
      ),
      
      // Settings Routes
      GoRoute(
        path: RouteConstants.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      
      GoRoute(
        path: RouteConstants.themeSettings,
        builder: (context, state) => const ThemeSettingsPage(),
      ),
      
      GoRoute(
        path: RouteConstants.privacySettings,
        builder: (context, state) => const PrivacySettingsPage(),
      ),
      
      GoRoute(
        path: RouteConstants.backupSettings,
        builder: (context, state) => const BackupSettingsPage(),
      ),
      
      GoRoute(
        path: RouteConstants.about,
        builder: (context, state) => const AboutPage(),
      ),
    ],
    errorBuilder: (context, state) => const ErrorPage(),
  );
}

// Placeholder pages - these will be implemented later
class PersonalInfoPage extends StatelessWidget {
  final String resumeId;
  const PersonalInfoPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personal Information')),
      body: SafeArea(
        child: Center(child: Text('Personal Info for Resume: $resumeId')),
      ),
    );
  }
}

class ExperiencePage extends StatelessWidget {
  final String resumeId;
  const ExperiencePage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Experience')),
      body: SafeArea(
        child: Center(child: Text('Experience for Resume: $resumeId')),
      ),
    );
  }
}

class EducationPage extends StatelessWidget {
  final String resumeId;
  const EducationPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Education')),
      body: SafeArea(
        child: Center(child: Text('Education for Resume: $resumeId')),
      ),
    );
  }
}

class SkillsPage extends StatelessWidget {
  final String resumeId;
  const SkillsPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skills')),
      body: SafeArea(
        child: Center(child: Text('Skills for Resume: $resumeId')),
      ),
    );
  }
}

class ProjectsPage extends StatelessWidget {
  final String resumeId;
  const ProjectsPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: SafeArea(
        child: Center(child: Text('Projects for Resume: $resumeId')),
      ),
    );
  }
}

class CertificationsPage extends StatelessWidget {
  final String resumeId;
  const CertificationsPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Certifications')),
      body: SafeArea(
        child: Center(child: Text('Certifications for Resume: $resumeId')),
      ),
    );
  }
}

class HobbiesPage extends StatelessWidget {
  final String resumeId;
  const HobbiesPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hobbies')),
      body: SafeArea(
        child: Center(child: Text('Hobbies for Resume: $resumeId')),
      ),
    );
  }
}

class CustomSectionsPage extends StatelessWidget {
  final String resumeId;
  const CustomSectionsPage({super.key, required this.resumeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Sections')),
      body: SafeArea(
        child: Center(child: Text('Custom Sections for Resume: $resumeId')),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: const Center(child: Text('Settings Page')),
      ),
    );
  }
}

class ThemeSettingsPage extends StatelessWidget {
  const ThemeSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme Settings')),
      body: SafeArea(
        child: const Center(child: Text('Theme Settings Page')),
      ),
    );
  }
}

class PrivacySettingsPage extends StatelessWidget {
  const PrivacySettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Settings')),
      body: SafeArea(
        child: const Center(child: Text('Privacy Settings Page')),
      ),
    );
  }
}

class BackupSettingsPage extends StatelessWidget {
  const BackupSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup Settings')),
      body: SafeArea(
        child: const Center(child: Text('Backup Settings Page')),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SafeArea(
        child: const Center(child: Text('About Page')),
      ),
    );
  }
}

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: SafeArea(
        child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red),
            SizedBox(height: 16),
            Text('Page not found', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text('The page you are looking for does not exist.'),
          ],
        ),
        ),
      ),
    );
  }
} 