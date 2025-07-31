import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../constants/app_constants.dart';

part 'database.g.dart';

// Resume table
class Resumes extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get template => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Personal Information table
class PersonalInfo extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  TextColumn get email => text()();
  TextColumn get phone => text()();
  TextColumn get address => text()();
  TextColumn get city => text()();
  TextColumn get state => text()();
  TextColumn get zipCode => text()();
  TextColumn get country => text()();
  TextColumn get summary => text()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get linkedinUrl => text().nullable()();
  TextColumn get websiteUrl => text().nullable()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Experience table
class Experience extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get companyName => text()();
  TextColumn get jobTitle => text()();
  TextColumn get location => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(false))();
  TextColumn get description => text()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Education table
class Education extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get schoolName => text()();
  TextColumn get degree => text()();
  TextColumn get fieldOfStudy => text()();
  TextColumn get location => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(false))();
  RealColumn get gpa => real().nullable()();
  TextColumn get honors => text().nullable()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Skills table
class Skills extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get name => text()();
  TextColumn get category => text()();
  IntColumn get proficiencyLevel => integer().withDefault(const Constant(3))(); // 1-5 scale
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Projects table
class Projects extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get technologies => text()();
  TextColumn get url => text().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(false))();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Certifications table
class Certifications extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get name => text()();
  TextColumn get issuingOrganization => text()();
  DateTimeColumn get issueDate => dateTime()();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  TextColumn get credentialId => text().nullable()();
  TextColumn get url => text().nullable()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Languages table
class Languages extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get name => text()();
  TextColumn get proficiency => text()(); // Basic, Intermediate, Advanced, Native
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Hobbies table
class Hobbies extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get category => text()(); // Sports, Arts, Technology, Travel, etc.
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Custom Sections table
class CustomSections extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resumes, #id)();
  TextColumn get title => text()();
  TextColumn get content => text()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Resumes,
    PersonalInfo,
    Experience,
    Education,
    Skills,
    Projects,
    Certifications,
    Languages,
    Hobbies,
    CustomSections,
  ],
)
class ResumeDatabase extends _$ResumeDatabase {
  ResumeDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Migration from version 1 to 2: Add hobbies table if it doesn't exist
        if (from < 2) {
          // Check if hobbies table exists, if not create it
          await m.createTable(hobbies);
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConstants.databaseName));
    return NativeDatabase.createInBackground(file);
  });
} 