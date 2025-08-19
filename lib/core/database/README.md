# Database Setup

This directory contains the Drift database implementation for the CV Mobile App.

## Overview

The database is built using [Drift](https://drift.simonbinder.eu/), a powerful database library for Dart and Flutter applications. It provides type-safe SQL queries, automatic code generation, and excellent performance.

## Structure

### Tables

- **Resume**: Main resume records
- **PersonalInfo**: Personal information for each resume
- **Experience**: Work experience entries
- **Education**: Educational background
- **Skill**: Skills with proficiency levels
- **Project**: Project portfolio
- **Certification**: Professional certifications
- **Language**: Language proficiencies
- **Hobby**: Personal interests and hobbies
- **CustomSection**: Custom resume sections
- **Reference**: Professional references
- **Course**: Additional courses and training
- **WebsiteSocial**: Social media and website links

### DAOs (Data Access Objects)

Each table has its own DAO that provides type-safe methods for:
- Inserting records
- Updating records
- Deleting records
- Querying records with filters and ordering

## Usage

### Basic Setup

```dart
import 'package:cv_app/core/database/database_service.dart';

// Get the database service instance
final dbService = DatabaseService.instance;

// Access specific DAOs
final resumeDao = dbService.resumeDao;
final experienceDao = dbService.experienceDao;
```

### Creating a Resume

```dart
import 'package:uuid/uuid.dart';

final uuid = Uuid();

// Create a new resume
final resumeId = uuid.v4();
final resume = ResumeCompanion.insert(
  id: resumeId,
  title: 'My Professional Resume',
  template: 'professional',
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
  isActive: true,
);

await dbService.resumeDao.insertResume(resume);
```

### Adding Personal Information

```dart
final personalInfo = PersonalInfoCompanion.insert(
  id: uuid.v4(),
  resumeId: resumeId,
  firstName: 'John',
  lastName: 'Doe',
  email: 'john.doe@email.com',
  phone: '+1234567890',
  address: '123 Main St',
  city: 'New York',
  state: 'NY',
  zipCode: '10001',
  country: 'USA',
  summary: 'Experienced software developer...',
);

await dbService.personalInfoDao.insertPersonalInfo(personalInfo);
```

### Adding Work Experience

```dart
final experience = ExperienceCompanion.insert(
  id: uuid.v4(),
  resumeId: resumeId,
  companyName: 'Tech Corp',
  jobTitle: 'Senior Developer',
  location: 'San Francisco, CA',
  startDate: DateTime(2020, 1, 1),
  endDate: null, // null for current position
  isCurrent: true,
  description: 'Led development of key features...',
  orderIndex: 0,
);

await dbService.experienceDao.insertExperience(experience);
```

### Querying Data

```dart
// Get all resumes
final allResumes = await dbService.resumeDao.getAllResumes();

// Get active resume
final activeResume = await dbService.resumeDao.getActiveResume();

// Get experiences for a specific resume
final experiences = await dbService.experienceDao.getExperiencesByResumeId(resumeId);

// Get skills by category
final technicalSkills = await dbService.skillDao.getSkillsByCategory(resumeId, 'Technical');
```

### Updating Data

```dart
// Update a resume
final updatedResume = ResumeCompanion(
  id: resumeId,
  title: const Value('Updated Resume Title'),
  updatedAt: Value(DateTime.now()),
);

await dbService.resumeDao.updateResume(updatedResume);
```

### Deleting Data

```dart
// Delete a specific experience
await dbService.experienceDao.deleteExperience(experienceId);

// Delete an entire resume (cascades to all related data)
await dbService.resumeDao.deleteResume(resumeId);
```

### Transactions

```dart
// Perform multiple operations in a transaction
await dbService.transaction(() async {
  await dbService.resumeDao.insertResume(resume);
  await dbService.personalInfoDao.insertPersonalInfo(personalInfo);
  await dbService.experienceDao.insertExperience(experience);
});
```

### Batch Operations

```dart
// Perform multiple operations in a batch
await dbService.batch([
  () => dbService.resumeDao.insertResume(resume1),
  () => dbService.resumeDao.insertResume(resume2),
  () => dbService.personalInfoDao.insertPersonalInfo(personalInfo),
]);
```

## Database Health and Statistics

```dart
// Check if database is healthy
final isHealthy = await dbService.isHealthy();

// Get database statistics
final stats = await dbService.getDatabaseStats();
print('Total resumes: ${stats['resumes']}');
print('Total experiences: ${stats['experiences']}');
```

## Code Generation

After making changes to the database schema, run:

```bash
dart run build_runner build
```

Or for continuous generation during development:

```bash
dart run build_runner watch
```

## Migrations

The database starts with schema version 1. When you need to make schema changes:

1. Update the table definitions in `database.dart`
2. Increment the `schemaVersion` in the `ResumeDatabase` class
3. Add migration logic in the `onUpgrade` method
4. Run `dart run build_runner build`

## Best Practices

1. **Always use transactions** for multiple related operations
2. **Use the DAO methods** instead of direct table access when possible
3. **Handle errors gracefully** - database operations can fail
4. **Close the database** when the app is terminated
5. **Use proper data types** - let Drift handle the type conversions
6. **Validate data** before inserting into the database
7. **Use meaningful IDs** - consider using UUIDs for better uniqueness

## Error Handling

```dart
try {
  await dbService.resumeDao.insertResume(resume);
} catch (e) {
  print('Failed to insert resume: $e');
  // Handle the error appropriately
}
```

## Performance Tips

1. **Use indexes** for frequently queried columns
2. **Limit query results** when dealing with large datasets
3. **Use transactions** for bulk operations
4. **Avoid N+1 queries** by using joins when possible
5. **Close unused database connections**

## Testing

For testing, you can create an in-memory database:

```dart
// In your test file
final testDb = ResumeDatabase(QueryExecutor.inMemory());
```

This provides a clean database for each test without affecting the actual database file.
