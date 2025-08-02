import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/route_constants.dart';
import 'resume_builder_screen.dart';

class ResumeDashboardScreen extends StatelessWidget {
  const ResumeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'Resume Builder',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      centerTitle: true,
      backgroundColor: AppConstants.surfaceColor,
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            // TODO: Navigate to settings
          },
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(),
          const SizedBox(height: AppConstants.spacingXL),
          _buildMyResumesSection(),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Welcome, Alex',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppConstants.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingS),
        const Text(
          'Create a professional resume in minutes with our easy-to-use builder.',
          style: TextStyle(
            fontSize: 16,
            color: AppConstants.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppConstants.spacingL),
        _buildStartNewResumeButton(),
      ],
    );
  }

  Widget _buildStartNewResumeButton() {
    return Builder(
      builder: (context) => Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppConstants.primaryGradient,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            onTap: () {
              context.go(RouteConstants.resumeBuilder);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingM,
                vertical: AppConstants.spacingM,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Start New Resume',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacingS),
                  const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMyResumesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Resumes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppConstants.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingM),
        _buildResumeList(),
      ],
    );
  }

  Widget _buildResumeList() {
    final resumes = [
      {
        'title': 'Software Engineer Resume',
        'lastEdited': '2 days ago',
        'progress': 75,
        'thumbnailColor': const Color(0xFFD1FAE5), // Light green
      },
      {
        'title': 'Product Manager Resume',
        'lastEdited': '1 week ago',
        'progress': 50,
        'thumbnailColor': Colors.white,
      },
      {
        'title': 'IT Help Desk',
        'lastEdited': '3 months ago',
        'progress': 90,
        'thumbnailColor': const Color(0xFFFEF3C7), // Light brown/beige
      },
      {
        'title': 'Product Manager Resume',
        'lastEdited': '1 year ago',
        'progress': 99,
        'thumbnailColor': Colors.white,
      },
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: resumes.length,
      separatorBuilder: (context, index) => const SizedBox(height: AppConstants.spacingM),
      itemBuilder: (context, index) {
        final resume = resumes[index];
        return _buildResumeCard(resume);
      },
    );
  }

  Widget _buildResumeCard(Map<String, dynamic> resume) {
    return Builder(
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: AppConstants.surfaceColor,
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            border: Border.all(
              color: AppConstants.borderColor,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppConstants.radiusL),
              onTap: () {
                // Navigate to resume editor in editing mode
                context.pushNamed(
                  RouteConstants.resumeBuilder,
                  extra: {
                    'mode': ResumeMode.editing,
                  },
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Last edited: ${resume['lastEdited']}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppConstants.textTertiary,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingXS),
                          Text(
                            resume['title'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingXS),
                          Text(
                            'Progress: ${resume['progress']}%',
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppConstants.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingM),
                    _buildResumeThumbnail(resume['thumbnailColor']),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildResumeThumbnail(Color backgroundColor) {
    return Container(
      width: 60,
      height: 80,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(
          color: AppConstants.borderColor,
          width: 1,
        ),
      ),
      child: Stack(
        children: [
          // Header section
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 20,
            child: Container(
              decoration: BoxDecoration(
                color: backgroundColor == Colors.white 
                    ? AppConstants.primaryColor.withOpacity(0.1)
                    : backgroundColor.withOpacity(0.7),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.radiusM - 1),
                  topRight: Radius.circular(AppConstants.radiusM - 1),
                ),
              ),
            ),
          ),
          // Profile picture (for some thumbnails)
          if (backgroundColor == Colors.white)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppConstants.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          // Content lines
          Positioned(
            top: 25,
            left: 8,
            right: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 2,
                  width: 30,
                  decoration: BoxDecoration(
                    color: AppConstants.textSecondary.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 2,
                  width: 25,
                  decoration: BoxDecoration(
                    color: AppConstants.textSecondary.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 2,
                  width: 35,
                  decoration: BoxDecoration(
                    color: AppConstants.textSecondary.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.surfaceColor,
        border: Border(
          top: BorderSide(
            color: AppConstants.borderColor,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingM,
            vertical: AppConstants.spacingS,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.home,
                label: 'Home',
                isSelected: true,
                onTap: () {},
              ),
              _buildNavItem(
                icon: Icons.description,
                label: 'Templates',
                isSelected: false,
                onTap: () {},
              ),
              _buildNavItem(
                icon: Icons.settings,
                label: 'Settings',
                isSelected: false,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? AppConstants.primaryColor : AppConstants.textTertiary,
            size: 24,
          ),
          const SizedBox(height: AppConstants.spacingXS),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? AppConstants.primaryColor : AppConstants.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
