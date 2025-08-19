import 'package:flutter_test/flutter_test.dart';
import 'package:cv_app/shared/services/validation_service.dart';
import 'package:cv_app/shared/models/models_exports.dart';

void main() {
  group('ValidationService', () {
    late ValidationService validationService;

    setUp(() {
      validationService = ValidationService();
    });

    group('Email Validation', () {
      test('should validate correct email formats', () {
        expect(ValidationService.isEmailValid('test@example.com'), isTrue);
        expect(ValidationService.isEmailValid('user.name@domain.co.uk'), isTrue);
        expect(ValidationService.isEmailValid('user+tag@example.org'), isTrue);
        expect(ValidationService.isEmailValid('123@example.com'), isTrue);
      });

      test('should reject invalid email formats', () {
        expect(ValidationService.isEmailValid(''), isFalse);
        expect(ValidationService.isEmailValid('invalid-email'), isFalse);
        expect(ValidationService.isEmailValid('test@'), isFalse);
        expect(ValidationService.isEmailValid('@example.com'), isFalse);
        expect(ValidationService.isEmailValid('test@.com'), isFalse);
        expect(ValidationService.isEmailValid('test.example.com'), isFalse);
        expect(ValidationService.isEmailValid('test@example'), isFalse);
      });

      test('should handle whitespace in email validation', () {
        expect(ValidationService.isEmailValid('  test@example.com  '), isTrue);
        expect(ValidationService.isEmailValid('   '), isFalse);
      });
    });

    group('Phone Validation', () {
      test('should validate correct phone formats', () {
        expect(ValidationService.isPhoneValid('1234567890'), isTrue);
        expect(ValidationService.isPhoneValid('+1234567890'), isTrue);
        expect(ValidationService.isPhoneValid('(123) 456-7890'), isTrue);
        expect(ValidationService.isPhoneValid('123-456-7890'), isTrue);
        expect(ValidationService.isPhoneValid('123.456.7890'), isTrue);
        expect(ValidationService.isPhoneValid('+1 (123) 456-7890'), isTrue);
      });

      test('should reject invalid phone formats', () {
        expect(ValidationService.isPhoneValid(''), isFalse);
        expect(ValidationService.isPhoneValid('123'), isFalse);
        expect(ValidationService.isPhoneValid('abc-def-ghij'), isFalse);
        expect(ValidationService.isPhoneValid('++1234567890'), isFalse);
      });

      test('should handle whitespace in phone validation', () {
        expect(ValidationService.isPhoneValid('  1234567890  '), isTrue);
        expect(ValidationService.isPhoneValid('   '), isFalse);
      });
    });

    group('URL Validation', () {
      test('should validate correct URL formats', () {
        expect(ValidationService.isUrlValid('https://example.com'), isTrue);
        expect(ValidationService.isUrlValid('http://example.com'), isTrue);
        expect(ValidationService.isUrlValid('https://www.example.com'), isTrue);
        expect(ValidationService.isUrlValid('https://example.com/path'), isTrue);
        expect(ValidationService.isUrlValid('https://example.com/path?query=1'), isTrue);
      });

      test('should reject invalid URL formats', () {
        expect(ValidationService.isUrlValid('example.com'), isFalse);
        expect(ValidationService.isUrlValid('ftp://example.com'), isFalse);
        expect(ValidationService.isUrlValid('https://'), isFalse);
        expect(ValidationService.isUrlValid('invalid-url'), isFalse);
      });

      test('should allow empty URLs (optional field)', () {
        expect(ValidationService.isUrlValid(''), isTrue);
        expect(ValidationService.isUrlValid('   '), isTrue);
      });
    });

    group('LinkedIn URL Validation', () {
      test('should validate correct LinkedIn URL formats', () {
        expect(ValidationService.isLinkedInUrlValid('https://linkedin.com/in/username'), isTrue);
        expect(ValidationService.isLinkedInUrlValid('https://www.linkedin.com/in/username'), isTrue);
        expect(ValidationService.isLinkedInUrlValid('http://linkedin.com/in/username'), isTrue);
        expect(ValidationService.isLinkedInUrlValid('https://linkedin.com/in/user-name'), isTrue);
        expect(ValidationService.isLinkedInUrlValid('https://linkedin.com/in/username/'), isTrue);
      });

      test('should reject invalid LinkedIn URL formats', () {
        expect(ValidationService.isLinkedInUrlValid('https://facebook.com/username'), isFalse);
        expect(ValidationService.isLinkedInUrlValid('https://linkedin.com/company/company-name'), isFalse);
        expect(ValidationService.isLinkedInUrlValid('linkedin.com/in/username'), isFalse);
        expect(ValidationService.isLinkedInUrlValid('https://linkedin.com/in/'), isFalse);
      });

      test('should allow empty LinkedIn URLs (optional field)', () {
        expect(ValidationService.isLinkedInUrlValid(''), isTrue);
        expect(ValidationService.isLinkedInUrlValid('   '), isTrue);
      });
    });

    group('Date Range Validation', () {
      test('should validate correct date ranges', () {
        final startDate = DateTime(2020, 1, 1);
        final endDate = DateTime(2021, 1, 1);
        
        expect(ValidationService.isDateRangeValid(startDate, endDate), isTrue);
        expect(ValidationService.isDateRangeValid(startDate, null), isTrue); // Current position
      });

      test('should reject invalid date ranges', () {
        final startDate = DateTime(2021, 1, 1);
        final endDate = DateTime(2020, 1, 1);
        
        expect(ValidationService.isDateRangeValid(startDate, endDate), isFalse);
      });

      test('should handle same dates', () {
        final date = DateTime(2020, 1, 1);
        
        expect(ValidationService.isDateRangeValid(date, date), isFalse);
      });
    });

    group('GPA Validation', () {
      test('should validate correct GPA values', () {
        expect(ValidationService.isGpaValid(3.5), isTrue);
        expect(ValidationService.isGpaValid(4.0), isTrue);
        expect(ValidationService.isGpaValid(0.0), isTrue);
        expect(ValidationService.isGpaValid(null), isTrue); // Optional field
      });

      test('should reject invalid GPA values', () {
        expect(ValidationService.isGpaValid(-1.0), isFalse);
        expect(ValidationService.isGpaValid(5.0), isFalse);
        expect(ValidationService.isGpaValid(4.1), isFalse);
      });
    });

    group('Text Length Validation', () {
      test('should validate text within length limits', () {
        expect(ValidationService.isTextLengthValid('Hello', minLength: 1, maxLength: 10), isTrue);
        expect(ValidationService.isTextLengthValid('', minLength: 0, maxLength: 10), isTrue);
        expect(ValidationService.isTextLengthValid('1234567890', minLength: 1, maxLength: 10), isTrue);
      });

      test('should reject text outside length limits', () {
        expect(ValidationService.isTextLengthValid('', minLength: 1, maxLength: 10), isFalse);
        expect(ValidationService.isTextLengthValid('12345678901', minLength: 1, maxLength: 10), isFalse);
      });

      test('should handle whitespace trimming', () {
        expect(ValidationService.isTextLengthValid('  Hello  ', minLength: 1, maxLength: 10), isTrue);
        expect(ValidationService.isTextLengthValid('   ', minLength: 1, maxLength: 10), isFalse);
      });
    });

    group('Required Field Validation', () {
      test('should validate required fields', () {
        expect(ValidationService.isRequiredFieldValid('Hello'), isTrue);
        expect(ValidationService.isRequiredFieldValid('  Hello  '), isTrue);
      });

      test('should reject empty required fields', () {
        expect(ValidationService.isRequiredFieldValid(''), isFalse);
        expect(ValidationService.isRequiredFieldValid('   '), isFalse);
        expect(ValidationService.isRequiredFieldValid(null), isFalse);
      });
    });

    group('PersonalInfo Validation', () {
      PersonalInfo createValidPersonalInfo() {
        return const PersonalInfo(
          id: '1',
          resumeId: 'resume-1',
          firstName: 'John',
          lastName: 'Doe',
          jobTitle: 'Software Developer',
          email: 'john.doe@example.com',
          phone: '1234567890',
          address: '123 Main St',
          city: 'New York',
          state: 'NY',
          zipCode: '10001',
          country: 'USA',
          summary: 'Experienced software developer with 5+ years of experience in building web applications.',
          linkedinUrl: 'https://linkedin.com/in/johndoe',
          websiteUrl: 'https://johndoe.com',
        );
      }

      test('should validate correct personal info', () {
        final personalInfo = createValidPersonalInfo();
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.isValid, isTrue);
        expect(result.fieldErrors, isEmpty);
      });

      test('should reject missing required fields', () {
        final personalInfo = createValidPersonalInfo().copyWith(
          firstName: '',
          lastName: '',
          email: '',
        );
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('firstName'), isTrue);
        expect(result.hasFieldError('lastName'), isTrue);
        expect(result.hasFieldError('email'), isTrue);
      });

      test('should reject invalid email format', () {
        final personalInfo = createValidPersonalInfo().copyWith(
          email: 'invalid-email',
        );
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('email'), isTrue);
        expect(result.getFieldErrors('email').first, contains('valid email'));
      });

      test('should reject invalid phone format', () {
        final personalInfo = createValidPersonalInfo().copyWith(
          phone: 'invalid-phone',
        );
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('phone'), isTrue);
      });

      test('should reject short summary', () {
        final personalInfo = createValidPersonalInfo().copyWith(
          summary: 'Too short',
        );
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('summary'), isTrue);
      });

      test('should reject invalid LinkedIn URL', () {
        final personalInfo = createValidPersonalInfo().copyWith(
          linkedinUrl: 'https://facebook.com/johndoe',
        );
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('linkedinUrl'), isTrue);
      });

      test('should reject invalid website URL', () {
        final personalInfo = createValidPersonalInfo().copyWith(
          websiteUrl: 'invalid-url',
        );
        final result = validationService.validatePersonalInfo(personalInfo);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('websiteUrl'), isTrue);
      });
    });

    group('Experience Validation', () {
      Experience createValidExperience() {
        return Experience(
          id: '1',
          resumeId: 'resume-1',
          companyName: 'Tech Company',
          jobTitle: 'Software Developer',
          location: 'New York, NY',
          startDate: DateTime(2020, 1, 1),
          endDate: DateTime(2021, 1, 1),
          isCurrent: false,
          description: 'Developed web applications using React and Node.js. Collaborated with cross-functional teams.',
          orderIndex: 0,
        );
      }

      test('should validate correct experience', () {
        final experience = createValidExperience();
        final result = validationService.validateExperience(experience);
        
        expect(result.isValid, isTrue);
        expect(result.fieldErrors, isEmpty);
      });

      test('should validate current position without end date', () {
        final experience = createValidExperience().copyWith(
          isCurrent: true,
          endDate: null,
        );
        final result = validationService.validateExperience(experience);
        
        expect(result.isValid, isTrue);
      });

      test('should reject missing required fields', () {
        final experience = createValidExperience().copyWith(
          companyName: '',
          jobTitle: '',
          description: '',
        );
        final result = validationService.validateExperience(experience);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('companyName'), isTrue);
        expect(result.hasFieldError('jobTitle'), isTrue);
        expect(result.hasFieldError('description'), isTrue);
      });

      test('should reject invalid date range', () {
        final experience = createValidExperience().copyWith(
          startDate: DateTime(2021, 1, 1),
          endDate: DateTime(2020, 1, 1),
        );
        final result = validationService.validateExperience(experience);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('endDate'), isTrue);
      });

      test('should reject future start date', () {
        final futureDate = DateTime.now().add(const Duration(days: 30));
        final experience = createValidExperience().copyWith(
          startDate: futureDate,
        );
        final result = validationService.validateExperience(experience);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('startDate'), isTrue);
      });

      test('should require end date for past positions', () {
        final experience = Experience(
          id: '1',
          resumeId: 'resume-1',
          companyName: 'Tech Company',
          jobTitle: 'Software Developer',
          location: 'New York, NY',
          startDate: DateTime(2020, 1, 1),
          endDate: null, // Explicitly null
          isCurrent: false,
          description: 'Developed web applications using React and Node.js. Collaborated with cross-functional teams.',
          orderIndex: 0,
        );
        final result = validationService.validateExperience(experience);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('endDate'), isTrue);
      });

      test('should reject short description', () {
        final experience = createValidExperience().copyWith(
          description: 'Too short',
        );
        final result = validationService.validateExperience(experience);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('description'), isTrue);
      });
    });

    group('Education Validation', () {
      Education createValidEducation() {
        return Education(
          id: '1',
          resumeId: 'resume-1',
          schoolName: 'University of Technology',
          degree: 'Bachelor of Science',
          fieldOfStudy: 'Computer Science',
          location: 'Boston, MA',
          startDate: DateTime(2016, 9, 1),
          endDate: DateTime(2020, 5, 1),
          isCurrent: false,
          gpa: 3.5,
          honors: 'Magna Cum Laude',
          orderIndex: 0,
        );
      }

      test('should validate correct education', () {
        final education = createValidEducation();
        final result = validationService.validateEducation(education);
        
        expect(result.isValid, isTrue);
        expect(result.fieldErrors, isEmpty);
      });

      test('should validate current education without end date', () {
        final education = createValidEducation().copyWith(
          isCurrent: true,
          endDate: null,
        );
        final result = validationService.validateEducation(education);
        
        expect(result.isValid, isTrue);
      });

      test('should reject missing required fields', () {
        final education = createValidEducation().copyWith(
          schoolName: '',
          degree: '',
          fieldOfStudy: '',
        );
        final result = validationService.validateEducation(education);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('schoolName'), isTrue);
        expect(result.hasFieldError('degree'), isTrue);
        expect(result.hasFieldError('fieldOfStudy'), isTrue);
      });

      test('should reject invalid GPA', () {
        final education = createValidEducation().copyWith(
          gpa: 5.0,
        );
        final result = validationService.validateEducation(education);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('gpa'), isTrue);
      });

      test('should reject invalid date range', () {
        final education = createValidEducation().copyWith(
          startDate: DateTime(2020, 1, 1),
          endDate: DateTime(2019, 1, 1),
        );
        final result = validationService.validateEducation(education);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('endDate'), isTrue);
      });

      test('should require end date for completed education', () {
        final education = Education(
          id: '1',
          resumeId: 'resume-1',
          schoolName: 'University of Technology',
          degree: 'Bachelor of Science',
          fieldOfStudy: 'Computer Science',
          location: 'Boston, MA',
          startDate: DateTime(2016, 9, 1),
          endDate: null, // Explicitly null
          isCurrent: false,
          orderIndex: 0,
        );
        final result = validationService.validateEducation(education);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('endDate'), isTrue);
      });
    });

    group('Skill Validation', () {
      Skill createValidSkill() {
        return const Skill(
          id: '1',
          resumeId: 'resume-1',
          name: 'JavaScript',
          category: 'Programming Languages',
          proficiencyLevel: 4,
          orderIndex: 0,
        );
      }

      test('should validate correct skill', () {
        final skill = createValidSkill();
        final result = validationService.validateSkill(skill);
        
        expect(result.isValid, isTrue);
        expect(result.fieldErrors, isEmpty);
      });

      test('should reject missing required fields', () {
        final skill = createValidSkill().copyWith(
          name: '',
          category: '',
        );
        final result = validationService.validateSkill(skill);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('name'), isTrue);
        expect(result.hasFieldError('category'), isTrue);
      });

      test('should reject invalid proficiency level', () {
        final skill = createValidSkill().copyWith(
          proficiencyLevel: 0,
        );
        final result = validationService.validateSkill(skill);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('proficiencyLevel'), isTrue);

        final skill2 = createValidSkill().copyWith(
          proficiencyLevel: 6,
        );
        final result2 = validationService.validateSkill(skill2);
        
        expect(result2.hasErrors, isTrue);
        expect(result2.hasFieldError('proficiencyLevel'), isTrue);
      });
    });

    group('Project Validation', () {
      Project createValidProject() {
        return Project(
          id: '1',
          resumeId: 'resume-1',
          name: 'E-commerce Website',
          description: 'Built a full-stack e-commerce website using React, Node.js, and MongoDB. Implemented user authentication, payment processing, and inventory management.',
          technologies: 'React, Node.js, MongoDB, Express',
          url: 'https://github.com/user/project',
          startDate: DateTime(2021, 1, 1),
          endDate: DateTime(2021, 6, 1),
          isCurrent: false,
          orderIndex: 0,
        );
      }

      test('should validate correct project', () {
        final project = createValidProject();
        final result = validationService.validateProject(project);
        
        expect(result.isValid, isTrue);
        expect(result.fieldErrors, isEmpty);
      });

      test('should validate current project without end date', () {
        final project = createValidProject().copyWith(
          isCurrent: true,
          endDate: null,
        );
        final result = validationService.validateProject(project);
        
        expect(result.isValid, isTrue);
      });

      test('should reject missing required fields', () {
        final project = createValidProject().copyWith(
          name: '',
          description: '',
          technologies: '',
        );
        final result = validationService.validateProject(project);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('name'), isTrue);
        expect(result.hasFieldError('description'), isTrue);
        expect(result.hasFieldError('technologies'), isTrue);
      });

      test('should reject invalid URL', () {
        final project = createValidProject().copyWith(
          url: 'invalid-url',
        );
        final result = validationService.validateProject(project);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('url'), isTrue);
      });

      test('should require end date for completed projects', () {
        final project = Project(
          id: '1',
          resumeId: 'resume-1',
          name: 'E-commerce Website',
          description: 'Built a full-stack e-commerce website using React, Node.js, and MongoDB. Implemented user authentication, payment processing, and inventory management.',
          technologies: 'React, Node.js, MongoDB, Express',
          url: 'https://github.com/user/project',
          startDate: DateTime(2021, 1, 1),
          endDate: null, // Explicitly null
          isCurrent: false,
          orderIndex: 0,
        );
        final result = validationService.validateProject(project);
        
        expect(result.hasErrors, isTrue);
        expect(result.hasFieldError('endDate'), isTrue);
      });
    });

    group('Complete Resume Validation', () {
      CompleteResume createValidCompleteResume() {
        return CompleteResume(
          resume: Resume(
            id: 'resume-1',
            title: 'Software Developer Resume',
            template: 'professional',
            createdAt: DateTime.parse('2023-01-01T00:00:00.000Z'),
            updatedAt: DateTime.parse('2023-01-01T00:00:00.000Z'),
          ),
          personalInfo: const PersonalInfo(
            id: '1',
            resumeId: 'resume-1',
            firstName: 'John',
            lastName: 'Doe',
            email: 'john.doe@example.com',
            phone: '1234567890',
            address: '123 Main St',
            city: 'New York',
            state: 'NY',
            zipCode: '10001',
            country: 'USA',
            summary: 'Experienced software developer with 5+ years of experience in building web applications.',
          ),
          experiences: [
            Experience(
              id: '1',
              resumeId: 'resume-1',
              companyName: 'Tech Company',
              jobTitle: 'Software Developer',
              location: 'New York, NY',
              startDate: DateTime(2020, 1, 1),
              endDate: DateTime(2021, 1, 1),
              description: 'Developed web applications using React and Node.js.',
              orderIndex: 0,
            ),
          ],
          education: [
            Education(
              id: '1',
              resumeId: 'resume-1',
              schoolName: 'University of Technology',
              degree: 'Bachelor of Science',
              fieldOfStudy: 'Computer Science',
              location: 'Boston, MA',
              startDate: DateTime(2016, 9, 1),
              endDate: DateTime(2020, 5, 1),
              orderIndex: 0,
            ),
          ],
          skills: [
            const Skill(
              id: '1',
              resumeId: 'resume-1',
              name: 'JavaScript',
              category: 'Programming Languages',
              orderIndex: 0,
            ),
            const Skill(
              id: '2',
              resumeId: 'resume-1',
              name: 'React',
              category: 'Frameworks',
              orderIndex: 1,
            ),
            const Skill(
              id: '3',
              resumeId: 'resume-1',
              name: 'Node.js',
              category: 'Backend',
              orderIndex: 2,
            ),
          ],
        );
      }

      test('should validate correct complete resume', () {
        final completeResume = createValidCompleteResume();
        final result = validationService.validateCompleteResume(completeResume);
        
        expect(result.isValid, isTrue);
        expect(result.fieldErrors, isEmpty);
        expect(result.generalErrors, isEmpty);
      });

      test('should reject resume without personal info', () {
        final validResume = createValidCompleteResume();
        final completeResume = CompleteResume(
          resume: validResume.resume,
          personalInfo: null, // Explicitly set to null
          experiences: validResume.experiences,
          education: validResume.education,
          skills: validResume.skills,
        );
        final result = validationService.validateCompleteResume(completeResume);
        
        expect(result.hasErrors, isTrue);
        expect(result.generalErrors, contains('Personal information is required'));
      });

      test('should reject resume without experiences', () {
        final completeResume = createValidCompleteResume().copyWith(
          experiences: [],
        );
        final result = validationService.validateCompleteResume(completeResume);
        
        expect(result.hasErrors, isTrue);
        expect(result.generalErrors, contains('At least one work experience is required'));
      });

      test('should reject resume without education', () {
        final completeResume = createValidCompleteResume().copyWith(
          education: [],
        );
        final result = validationService.validateCompleteResume(completeResume);
        
        expect(result.hasErrors, isTrue);
        expect(result.generalErrors, contains('At least one education entry is required'));
      });

      test('should reject resume with insufficient skills', () {
        final completeResume = createValidCompleteResume().copyWith(
          skills: [
            const Skill(
              id: '1',
              resumeId: 'resume-1',
              name: 'JavaScript',
              category: 'Programming Languages',
              orderIndex: 0,
            ),
          ],
        );
        final result = validationService.validateCompleteResume(completeResume);
        
        expect(result.hasErrors, isTrue);
        expect(result.generalErrors, contains('At least three skills are required'));
      });
    });

    group('Character Count Utilities', () {
      test('should calculate character count correctly', () {
        const text = 'Hello World';
        const maxLength = 20;
        
        final result = validationService.getCharacterCount(text, maxLength: maxLength);
        
        expect(result['current'], equals(11));
        expect(result['max'], equals(20));
        expect(result['remaining'], equals(9));
        expect(result['isValid'], isTrue);
        expect(result['percentage'], equals(55));
      });

      test('should handle text exceeding max length', () {
        const text = 'This is a very long text that exceeds the maximum length';
        const maxLength = 20;
        
        final result = validationService.getCharacterCount(text, maxLength: maxLength);
        
        expect(result['current'], equals(56));
        expect(result['max'], equals(20));
        expect(result['remaining'], equals(-36));
        expect(result['isValid'], isFalse);
        expect(result['percentage'], equals(100));
      });
    });

    group('Field Length Validation', () {
      test('should validate field length correctly', () {
        const text = 'Hello World';
        
        final result = validationService.validateFieldLength(
          text,
          minLength: 5,
          maxLength: 20,
          required: true,
        );
        
        expect(result['isValid'], isTrue);
        expect(result['errors'], isEmpty);
        expect(result['length'], equals(11));
        expect(result['remaining'], equals(9));
      });

      test('should reject text below minimum length', () {
        const text = 'Hi';
        
        final result = validationService.validateFieldLength(
          text,
          minLength: 5,
          maxLength: 20,
          required: true,
        );
        
        expect(result['isValid'], isFalse);
        expect(result['errors'], contains('Must be at least 5 characters'));
      });

      test('should reject text above maximum length', () {
        const text = 'This is a very long text that exceeds the maximum length allowed';
        
        final result = validationService.validateFieldLength(
          text,
          minLength: 5,
          maxLength: 20,
          required: true,
        );
        
        expect(result['isValid'], isFalse);
        expect(result['errors'], contains('Must be no more than 20 characters'));
      });

      test('should reject empty required field', () {
        const text = '';
        
        final result = validationService.validateFieldLength(
          text,
          minLength: 5,
          maxLength: 20,
          required: true,
        );
        
        expect(result['isValid'], isFalse);
        expect(result['errors'], contains('This field is required'));
      });

      test('should allow empty optional field', () {
        const text = '';
        
        final result = validationService.validateFieldLength(
          text,
          minLength: 5,
          maxLength: 20,
          required: false,
        );
        
        expect(result['isValid'], isTrue);
        expect(result['errors'], isEmpty);
      });
    });

    group('ValidationResult', () {
      test('should create empty validation result', () {
        const result = ValidationResult();
        
        expect(result.isValid, isTrue);
        expect(result.hasErrors, isFalse);
        expect(result.fieldErrors, isEmpty);
        expect(result.generalErrors, isEmpty);
        expect(result.allErrors, isEmpty);
      });

      test('should create validation result with errors', () {
        const result = ValidationResult(
          fieldErrors: {
            'email': ['Invalid email format'],
            'phone': ['Invalid phone format'],
          },
          generalErrors: ['General error'],
        );
        
        expect(result.isValid, isFalse);
        expect(result.hasErrors, isTrue);
        expect(result.fieldErrors.length, equals(2));
        expect(result.generalErrors.length, equals(1));
        expect(result.allErrors.length, equals(3));
      });

      test('should get field errors correctly', () {
        const result = ValidationResult(
          fieldErrors: {
            'email': ['Invalid email format', 'Email is required'],
            'phone': ['Invalid phone format'],
          },
        );
        
        expect(result.getFieldErrors('email').length, equals(2));
        expect(result.getFieldErrors('phone').length, equals(1));
        expect(result.getFieldErrors('nonexistent'), isEmpty);
        
        expect(result.hasFieldError('email'), isTrue);
        expect(result.hasFieldError('phone'), isTrue);
        expect(result.hasFieldError('nonexistent'), isFalse);
      });

      test('should copy validation result correctly', () {
        const original = ValidationResult(
          fieldErrors: {'email': ['Error']},
          generalErrors: ['General error'],
        );
        
        final copied = original.copyWith(
          fieldErrors: {'phone': ['Phone error']},
        );
        
        expect(copied.fieldErrors, equals({'phone': ['Phone error']}));
        expect(copied.generalErrors, equals(['General error']));
      });
    });
  });
}