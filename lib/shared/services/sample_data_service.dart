import '../models/resume_models.dart';
import 'resume_dao.dart';
import '../../core/database/database.dart' as db;
import 'package:drift/drift.dart';

class SampleDataService {
  final ResumeService _resumeService;

  SampleDataService(this._resumeService);
  static ResumeData getSampleResumeData() {
    return ResumeData(
      personalInfo: PersonalInfo(
        id: 'sample-personal',
        resumeId: 'sample-resume',
        firstName: 'John',
        lastName: 'Doe',
        jobTitle: 'Senior Mobile Developer',
        email: 'john.doe@email.com',
        phone: '+1 (555) 123-4567',
        address: '123 Main Street',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        country: 'USA',
        summary: 'Experienced software developer with 5+ years of expertise in mobile app development, specializing in Flutter and React Native. Passionate about creating user-friendly applications and solving complex technical challenges.',
        linkedinUrl: 'linkedin.com/in/johndoe',
        websiteUrl: 'johndoe.dev',
      ),
      experiences: [
        Experience(
          id: 'sample-exp-1',
          resumeId: 'sample-resume',
          companyName: 'TechCorp Inc.',
          jobTitle: 'Senior Mobile Developer',
          location: 'New York, NY',
          startDate: DateTime(2022, 1),
          endDate: null,
          isCurrent: true,
          description: 'Lead mobile development team of 5 developers. Developed and maintained 3 Flutter applications with over 100k downloads. Implemented CI/CD pipeline reducing deployment time by 60%.',
          orderIndex: 0,
        ),
        Experience(
          id: 'sample-exp-2',
          resumeId: 'sample-resume',
          companyName: 'StartupXYZ',
          jobTitle: 'Mobile Developer',
          location: 'San Francisco, CA',
          startDate: DateTime(2020, 3),
          endDate: DateTime(2021, 12),
          isCurrent: false,
          description: 'Built and launched 2 React Native applications. Collaborated with design team to implement pixel-perfect UI. Reduced app crash rate by 40% through improved error handling.',
          orderIndex: 1,
        ),
        Experience(
          id: 'sample-exp-3',
          resumeId: 'sample-resume',
          companyName: 'Digital Solutions',
          jobTitle: 'Junior Developer',
          location: 'Boston, MA',
          startDate: DateTime(2019, 6),
          endDate: DateTime(2020, 2),
          isCurrent: false,
          description: 'Developed web applications using React and Node.js. Participated in code reviews and agile development processes. Contributed to 4 major project releases.',
          orderIndex: 2,
        ),
      ],
      education: [
        Education(
          id: 'sample-edu-1',
          resumeId: 'sample-resume',
          schoolName: 'University of Technology',
          degree: 'Bachelor of Science',
          fieldOfStudy: 'Computer Science',
          location: 'Boston, MA',
          startDate: DateTime(2016, 9),
          endDate: DateTime(2020, 5),
          isCurrent: false,
          gpa: 3.8,
          honors: 'Magna Cum Laude',
          orderIndex: 0,
        ),
        Education(
          id: 'sample-edu-2',
          resumeId: 'sample-resume',
          schoolName: 'Tech Bootcamp',
          degree: 'Certificate',
          fieldOfStudy: 'Full Stack Development',
          location: 'Online',
          startDate: DateTime(2019, 1),
          endDate: DateTime(2019, 6),
          isCurrent: false,
          gpa: null,
          honors: null,
          orderIndex: 1,
        ),
      ],
      skills: [
        // Mobile Development
        Skill(
          id: 'sample-skill-1',
          resumeId: 'sample-resume',
          name: 'Flutter',
          category: 'Mobile Development',
          proficiencyLevel: 5,
          orderIndex: 0,
        ),
        Skill(
          id: 'sample-skill-2',
          resumeId: 'sample-resume',
          name: 'React Native',
          category: 'Mobile Development',
          proficiencyLevel: 4,
          orderIndex: 1,
        ),
        Skill(
          id: 'sample-skill-3',
          resumeId: 'sample-resume',
          name: 'iOS Development',
          category: 'Mobile Development',
          proficiencyLevel: 3,
          orderIndex: 2,
        ),
        // Programming Languages
        Skill(
          id: 'sample-skill-4',
          resumeId: 'sample-resume',
          name: 'Dart',
          category: 'Programming Languages',
          proficiencyLevel: 5,
          orderIndex: 3,
        ),
        Skill(
          id: 'sample-skill-5',
          resumeId: 'sample-resume',
          name: 'JavaScript',
          category: 'Programming Languages',
          proficiencyLevel: 4,
          orderIndex: 4,
        ),
        Skill(
          id: 'sample-skill-6',
          resumeId: 'sample-resume',
          name: 'TypeScript',
          category: 'Programming Languages',
          proficiencyLevel: 4,
          orderIndex: 5,
        ),
        Skill(
          id: 'sample-skill-7',
          resumeId: 'sample-resume',
          name: 'Python',
          category: 'Programming Languages',
          proficiencyLevel: 3,
          orderIndex: 6,
        ),
        // Tools & Technologies
        Skill(
          id: 'sample-skill-8',
          resumeId: 'sample-resume',
          name: 'Git',
          category: 'Tools & Technologies',
          proficiencyLevel: 4,
          orderIndex: 7,
        ),
        Skill(
          id: 'sample-skill-9',
          resumeId: 'sample-resume',
          name: 'Firebase',
          category: 'Tools & Technologies',
          proficiencyLevel: 4,
          orderIndex: 8,
        ),
        Skill(
          id: 'sample-skill-10',
          resumeId: 'sample-resume',
          name: 'Docker',
          category: 'Tools & Technologies',
          proficiencyLevel: 3,
          orderIndex: 9,
        ),
        // Methodologies
        Skill(
          id: 'sample-skill-11',
          resumeId: 'sample-resume',
          name: 'Agile',
          category: 'Methodologies',
          proficiencyLevel: 4,
          orderIndex: 10,
        ),
        Skill(
          id: 'sample-skill-12',
          resumeId: 'sample-resume',
          name: 'Scrum',
          category: 'Methodologies',
          proficiencyLevel: 4,
          orderIndex: 11,
        ),
        // Soft Skills
        Skill(
          id: 'sample-skill-13',
          resumeId: 'sample-resume',
          name: 'Team Leadership',
          category: 'Soft Skills',
          proficiencyLevel: 4,
          orderIndex: 12,
        ),
        Skill(
          id: 'sample-skill-14',
          resumeId: 'sample-resume',
          name: 'Problem Solving',
          category: 'Soft Skills',
          proficiencyLevel: 5,
          orderIndex: 13,
        ),
        Skill(
          id: 'sample-skill-15',
          resumeId: 'sample-resume',
          name: 'Communication',
          category: 'Soft Skills',
          proficiencyLevel: 4,
          orderIndex: 14,
        ),
      ],
      projects: [
        Project(
          id: 'sample-project-1',
          resumeId: 'sample-resume',
          name: 'E-commerce Mobile App',
          description: 'Built a full-featured e-commerce app using Flutter with Firebase backend. Features include user authentication, product catalog, shopping cart, and payment integration with Stripe. Achieved 4.5-star rating on app stores.',
          technologies: 'Flutter, Dart, Firebase, Stripe, Provider',
          url: 'github.com/johndoe/ecommerce-app',
          startDate: DateTime(2023, 1),
          endDate: DateTime(2023, 6),
          isCurrent: false,
          orderIndex: 0,
        ),
        Project(
          id: 'sample-project-2',
          resumeId: 'sample-resume',
          name: 'Task Management App',
          description: 'Developed a collaborative task management application with real-time updates and team collaboration features. Implemented push notifications and offline functionality.',
          technologies: 'React Native, Node.js, Socket.io, MongoDB, Redux',
          url: 'github.com/johndoe/task-app',
          startDate: DateTime(2022, 8),
          endDate: DateTime(2022, 12),
          isCurrent: false,
          orderIndex: 1,
        ),
        Project(
          id: 'sample-project-3',
          resumeId: 'sample-resume',
          name: 'Weather Dashboard',
          description: 'Created a weather dashboard web application with interactive charts and real-time weather data. Features include location-based forecasts and historical weather analysis.',
          technologies: 'React, TypeScript, Chart.js, OpenWeather API',
          url: 'github.com/johndoe/weather-dashboard',
          startDate: DateTime(2022, 3),
          endDate: DateTime(2022, 7),
          isCurrent: false,
          orderIndex: 2,
        ),
      ],
      certifications: [
        Certification(
          id: 'sample-cert-1',
          resumeId: 'sample-resume',
          name: 'Flutter Development Certification',
          issuingOrganization: 'Google',
          issueDate: DateTime(2022, 6),
          expiryDate: DateTime(2025, 6),
          credentialId: 'FLUTTER-2022-001',
          url: 'developers.google.com/certification/flutter',
          orderIndex: 0,
        ),
        Certification(
          id: 'sample-cert-2',
          resumeId: 'sample-resume',
          name: 'AWS Certified Developer',
          issuingOrganization: 'Amazon Web Services',
          issueDate: DateTime(2021, 12),
          expiryDate: DateTime(2024, 12),
          credentialId: 'AWS-DEV-2021-123',
          url: 'aws.amazon.com/certification',
          orderIndex: 1,
        ),
        Certification(
          id: 'sample-cert-3',
          resumeId: 'sample-resume',
          name: 'React Native Certification',
          issuingOrganization: 'Meta',
          issueDate: DateTime(2021, 8),
          expiryDate: DateTime(2024, 8),
          credentialId: 'RN-META-2021-456',
          url: 'reactnative.dev/certification',
          orderIndex: 2,
        ),
      ],
      languages: [
        Language(
          id: 'sample-lang-1',
          resumeId: 'sample-resume',
          name: 'English',
          proficiency: 'Native',
          orderIndex: 0,
        ),
        Language(
          id: 'sample-lang-2',
          resumeId: 'sample-resume',
          name: 'Spanish',
          proficiency: 'Intermediate',
          orderIndex: 1,
        ),
        Language(
          id: 'sample-lang-3',
          resumeId: 'sample-resume',
          name: 'French',
          proficiency: 'Basic',
          orderIndex: 2,
        ),
      ],
      hobbies: [
        Hobby(
          id: 'sample-hobby-1',
          resumeId: 'sample-resume',
          name: 'Open Source Contribution',
          description: 'Active contributor to Flutter and React Native communities. Maintained 3 popular packages with over 10k downloads.',
          category: 'Technology',
          orderIndex: 0,
        ),
        Hobby(
          id: 'sample-hobby-2',
          resumeId: 'sample-resume',
          name: 'Hiking',
          description: 'Weekend hiking trips and nature photography. Completed 15+ trails in the Northeast region.',
          category: 'Outdoor Activities',
          orderIndex: 1,
        ),
        Hobby(
          id: 'sample-hobby-3',
          resumeId: 'sample-resume',
          name: 'Chess',
          description: 'Rated 1800+ player. Participate in local tournaments and online competitions.',
          category: 'Games',
          orderIndex: 2,
        ),
      ],
      customSections: [
        CustomSection(
          id: 'sample-custom-1',
          resumeId: 'sample-resume',
          title: 'Awards & Recognition',
          content: '• Employee of the Year 2022 - TechCorp Inc.\n• Best Mobile App Award - Developer Conference 2023\n• Dean\'s List - University of Technology (2017-2020)',
          orderIndex: 0,
        ),
        CustomSection(
          id: 'sample-custom-2',
          resumeId: 'sample-resume',
          title: 'Volunteer Experience',
          content: '• Code Mentor - Local High School (2021-Present)\n• Open Source Maintainer - Flutter Community (2020-Present)\n• Tech Workshop Instructor - Community Center (2019-2021)',
          orderIndex: 1,
        ),
      ],
    );
  }

  // Get minimal sample data for testing
  static ResumeData getMinimalSampleData() {
    return ResumeData(
      personalInfo: PersonalInfo(
        id: 'minimal-personal',
        resumeId: 'minimal-resume',
        firstName: 'Jane',
        lastName: 'Smith',
        jobTitle: 'UI/UX Designer',
        email: 'jane.smith@email.com',
        phone: '+1 (555) 987-6543',
        address: '456 Oak Avenue',
        city: 'Los Angeles',
        state: 'CA',
        zipCode: '90210',
        country: 'USA',
        summary: 'Creative designer with a passion for user experience and visual storytelling.',
        linkedinUrl: 'linkedin.com/in/janesmith',
        websiteUrl: 'janesmith.design',
      ),
      experiences: [
        Experience(
          id: 'minimal-exp-1',
          resumeId: 'minimal-resume',
          companyName: 'Design Studio',
          jobTitle: 'UI/UX Designer',
          location: 'Los Angeles, CA',
          startDate: DateTime(2021, 3),
          endDate: null,
          isCurrent: true,
          description: 'Lead designer for mobile and web applications. Created user-centered designs that improved user engagement by 35%.',
          orderIndex: 0,
        ),
      ],
      education: [
        Education(
          id: 'minimal-edu-1',
          resumeId: 'minimal-resume',
          schoolName: 'Art Institute',
          degree: 'Bachelor of Fine Arts',
          fieldOfStudy: 'Graphic Design',
          location: 'Los Angeles, CA',
          startDate: DateTime(2017, 9),
          endDate: DateTime(2021, 5),
          isCurrent: false,
          gpa: 3.9,
          honors: 'Summa Cum Laude',
          orderIndex: 0,
        ),
      ],
      skills: [
        Skill(
          id: 'minimal-skill-1',
          resumeId: 'minimal-resume',
          name: 'Figma',
          category: 'Design Tools',
          proficiencyLevel: 5,
          orderIndex: 0,
        ),
        Skill(
          id: 'minimal-skill-2',
          resumeId: 'minimal-resume',
          name: 'Adobe Creative Suite',
          category: 'Design Tools',
          proficiencyLevel: 4,
          orderIndex: 1,
        ),
        Skill(
          id: 'minimal-skill-3',
          resumeId: 'minimal-resume',
          name: 'User Research',
          category: 'UX Skills',
          proficiencyLevel: 4,
          orderIndex: 2,
        ),
      ],
    );
  }

  // Get sample data for different career levels
  static ResumeData getEntryLevelSampleData() {
    return ResumeData(
      personalInfo: PersonalInfo(
        id: 'entry-personal',
        resumeId: 'entry-resume',
        firstName: 'Alex',
        lastName: 'Johnson',
        jobTitle: 'Software Developer',
        email: 'alex.johnson@email.com',
        phone: '+1 (555) 456-7890',
        address: '789 Pine Street',
        city: 'Chicago',
        state: 'IL',
        zipCode: '60601',
        country: 'USA',
        summary: 'Recent graduate with strong foundation in computer science and passion for software development.',
        linkedinUrl: 'linkedin.com/in/alexjohnson',
        websiteUrl: 'alexjohnson.dev',
      ),
      experiences: [
        Experience(
          id: 'entry-exp-1',
          resumeId: 'entry-resume',
          companyName: 'Tech Internship Program',
          jobTitle: 'Software Development Intern',
          location: 'Chicago, IL',
          startDate: DateTime(2023, 5),
          endDate: DateTime(2023, 8),
          isCurrent: false,
          description: 'Developed features for web applications using React and Node.js. Collaborated with senior developers on code reviews and testing.',
          orderIndex: 0,
        ),
      ],
      education: [
        Education(
          id: 'entry-edu-1',
          resumeId: 'entry-resume',
          schoolName: 'University of Illinois',
          degree: 'Bachelor of Science',
          fieldOfStudy: 'Computer Science',
          location: 'Chicago, IL',
          startDate: DateTime(2019, 9),
          endDate: DateTime(2023, 5),
          isCurrent: false,
          gpa: 3.7,
          honors: 'Dean\'s List',
          orderIndex: 0,
        ),
      ],
      skills: [
        Skill(
          id: 'entry-skill-1',
          resumeId: 'entry-resume',
          name: 'Java',
          category: 'Programming Languages',
          proficiencyLevel: 3,
          orderIndex: 0,
        ),
        Skill(
          id: 'entry-skill-2',
          resumeId: 'entry-resume',
          name: 'Python',
          category: 'Programming Languages',
          proficiencyLevel: 3,
          orderIndex: 1,
        ),
        Skill(
          id: 'entry-skill-3',
          resumeId: 'entry-resume',
          name: 'React',
          category: 'Web Development',
          proficiencyLevel: 2,
          orderIndex: 2,
        ),
      ],
      projects: [
        Project(
          id: 'entry-project-1',
          resumeId: 'entry-resume',
          name: 'Student Management System',
          description: 'Built a web application for managing student records and course registration using Java Spring Boot and React.',
          technologies: 'Java, Spring Boot, React, MySQL',
          url: 'github.com/alexjohnson/student-system',
          startDate: DateTime(2023, 1),
          endDate: DateTime(2023, 4),
          isCurrent: false,
          orderIndex: 0,
        ),
      ],
    );
  }

  Future<bool> hasSampleData() async {
    // Check if any sample data exists in the database
    final resumesStream = _resumeService.resumeDao.getAllResumes();
    final resumes = await resumesStream.first;
    return resumes.isNotEmpty;
  }

  Future<void> generateSampleData() async {
    // Create a sample resume with all sections
    final sampleData = getSampleResumeData();
    
    // Create the resume
    final resumeCompanion = db.ResumesCompanion.insert(
      id: 'sample-resume',
      title: 'Sample Resume',
      template: 'modern',
      isActive: const Value(true),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    await _resumeService.resumeDao.createResume(resumeCompanion);
    
    // Add all the sample data sections
    if (sampleData.personalInfo != null) {
      final personalInfoCompanion = db.PersonalInfoCompanion.insert(
        id: sampleData.personalInfo!.id,
        resumeId: sampleData.personalInfo!.resumeId,
        firstName: sampleData.personalInfo!.firstName,
        lastName: sampleData.personalInfo!.lastName,
        email: sampleData.personalInfo!.email,
        phone: sampleData.personalInfo!.phone,
        address: sampleData.personalInfo!.address,
        city: sampleData.personalInfo!.city,
        state: sampleData.personalInfo!.state,
        zipCode: sampleData.personalInfo!.zipCode,
        country: sampleData.personalInfo!.country,
        summary: sampleData.personalInfo!.summary,
        linkedinUrl: Value(sampleData.personalInfo!.linkedinUrl),
        websiteUrl: Value(sampleData.personalInfo!.websiteUrl),
      );
      
    }
    
    for (final experience in sampleData.experiences) {
      final experienceCompanion = db.ExperienceCompanion.insert(
        id: experience.id,
        resumeId: experience.resumeId,
        companyName: experience.companyName,
        jobTitle: experience.jobTitle,
        location: experience.location,
        startDate: experience.startDate,
        endDate: Value(experience.endDate),
        isCurrent: Value(experience.isCurrent),
        description: experience.description,
        orderIndex: experience.orderIndex,
      );
      await _resumeService.experienceDao.createExperience(experienceCompanion);
    }
    
    for (final education in sampleData.education) {
      final educationCompanion = db.EducationCompanion.insert(
        id: education.id,
        resumeId: education.resumeId,
        schoolName: education.schoolName,
        degree: education.degree,
        fieldOfStudy: education.fieldOfStudy,
        location: education.location,
        startDate: education.startDate,
        endDate: Value(education.endDate),
        isCurrent: Value(education.isCurrent),
        gpa: Value(education.gpa),
        honors: Value(education.honors),
        orderIndex: education.orderIndex,
      );
      await _resumeService.educationDao.createEducation(educationCompanion);
    }
    
    for (final skill in sampleData.skills) {
      final skillCompanion = db.SkillsCompanion.insert(
        id: skill.id,
        resumeId: skill.resumeId,
        name: skill.name,
        category: skill.category,
        proficiencyLevel: Value(skill.proficiencyLevel),
        orderIndex: skill.orderIndex,
      );
      await _resumeService.skillsDao.createSkill(skillCompanion);
    }
    
    for (final project in sampleData.projects) {
      final projectCompanion = db.ProjectsCompanion.insert(
        id: project.id,
        resumeId: project.resumeId,
        name: project.name,
        description: project.description,
        technologies: project.technologies,
        url: Value(project.url),
        startDate: project.startDate,
        endDate: Value(project.endDate),
        isCurrent: Value(project.isCurrent),
        orderIndex: project.orderIndex,
      );
      await _resumeService.projectsDao.createProject(projectCompanion);
    }
    
    for (final certification in sampleData.certifications) {
      final certificationCompanion = db.CertificationsCompanion.insert(
        id: certification.id,
        resumeId: certification.resumeId,
        name: certification.name,
        issuingOrganization: certification.issuingOrganization,
        issueDate: certification.issueDate,
        expiryDate: Value(certification.expiryDate),
        credentialId: Value(certification.credentialId),
        url: Value(certification.url),
        orderIndex: certification.orderIndex,
      );
      await _resumeService.certificationsDao.createCertification(certificationCompanion);
    }
    
    for (final hobby in sampleData.hobbies) {
      final hobbyCompanion = db.HobbiesCompanion.insert(
        id: hobby.id,
        resumeId: hobby.resumeId,
        name: hobby.name,
        description: hobby.description,
        category: hobby.category,
        orderIndex: hobby.orderIndex,
      );
      await _resumeService.hobbiesDao.createHobby(hobbyCompanion);
    }
  }
} 