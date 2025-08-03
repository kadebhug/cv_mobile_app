import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Resume Builder';
  static const String appVersion = '1.0.0';
  
  // Theme Colors
  static const Color primaryColor = Color(0xFF2563EB);
  static const Color secondaryColor = Color(0xFF3B82F6);
  static const Color accentColor = Color(0xFF60A5FA);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);

  // Level Colors
  static const Color levelNovice = Colors.redAccent;
  static const Color levelBeginner = Colors.orangeAccent;
  static const Color levelIntermediate = Colors.amberAccent;
  static const Color levelAdvanced = Colors.greenAccent;
  static const Color levelExpert = Colors.teal;
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color.fromARGB(255, 134, 180, 235),
      Color.fromARGB(255, 100, 150, 200),
      Color.fromARGB(255, 243, 124, 183),
      Color.fromARGB(255, 236, 72, 153),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  
  // Border Colors
  static const Color borderColor = Color(0xFFE5E7EB);
  static const Color borderColorLight = Color(0xFFF3F4F6);
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  
  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;
  
  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  
  // File Paths
  static const String databaseName = 'resume_builder.db';
  static const String backupFolder = 'resume_backups';
  
  // Validation
  static const int maxNameLength = 100;
  static const int maxSummaryLength = 500;
  static const int maxCompanyNameLength = 100;
  static const int maxJobTitleLength = 100;
  static const int maxSchoolNameLength = 100;
  static const int maxDegreeLength = 100;
  static const int maxSkillLength = 50;
  
  // Export Formats
  static const List<String> exportFormats = [
    'PDF',
    'DOCX',
    'TXT'
  ];
} 