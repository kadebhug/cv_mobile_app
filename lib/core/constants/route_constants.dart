class RouteConstants {
  // Main Routes
  static const String home = '/';
  static const String splash = '/splash';
  
  // Resume Routes
  static const String resumeList = '/resumes';
  static const String resumeCreate = '/resume/create';
  static const String resumeEdit = '/resume/edit';
  static const String resumePreview = '/resume/preview';
  static const String resumeExport = '/resume/export';
  static const String resumeTemplates = '/resume/templates';
  
  // Resume Section Routes
  static const String personalInfo = '/resume/personal-info';
  static const String experience = '/resume/experience';
  static const String education = '/resume/education';
  static const String skills = '/resume/skills';
  static const String projects = '/resume/projects';
  static const String certifications = '/resume/certifications';
  static const String hobbies = '/resume/hobbies';
  static const String customSections = '/resume/custom-sections';
  
  // Settings Routes
  static const String settings = '/settings';
  static const String themeSettings = '/settings/theme';
  static const String privacySettings = '/settings/privacy';
  static const String backupSettings = '/settings/backup';
  static const String about = '/settings/about';
  
  // Helper method to get route with parameters
  static String resumeEditWithId(String id) => '$resumeEdit/$id';
  static String resumePreviewWithId(String id) => '$resumePreview/$id';
  static String resumeExportWithId(String id) => '$resumeExport/$id';
} 