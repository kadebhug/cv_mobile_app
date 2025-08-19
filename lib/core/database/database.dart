import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';
import 'package:sqlite3/sqlite3.dart';
import '../constants/app_constants.dart';



part 'database.g.dart';

// Data classes for better type safety
class Resume extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get template => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {id};
}

class PersonalInfo extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  TextColumn get jobTitle => text().nullable()();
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

class Experience extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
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

class Education extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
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

class Skill extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get category => text()();
  IntColumn get proficiencyLevel => integer().withDefault(const Constant(3))(); // 1-5 scale
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class Project extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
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

class Certification extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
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

class Language extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get proficiency => text()(); // Basic, Intermediate, Advanced, Native
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class Hobby extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get category => text()(); // Sports, Arts, Technology, Travel, etc.
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class CustomSection extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get content => text()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class Reference extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get position => text()();
  TextColumn get company => text()();
  TextColumn get email => text()();
  TextColumn get phone => text()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class Course extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get institution => text()();
  DateTimeColumn get completionDate => dateTime()();
  TextColumn get description => text().nullable()();
  TextColumn get certificateUrl => text().nullable()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class WebsiteSocial extends Table {
  TextColumn get id => text()();
  TextColumn get resumeId => text().references(Resume, #id, onDelete: KeyAction.cascade)();
  TextColumn get label => text()();
  TextColumn get url => text()();
  IntColumn get orderIndex => integer()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// DAOs are now in separate files in the daos/ directory

@DriftDatabase(
  tables: [
    Resume,
    PersonalInfo,
    Experience,
    Education,
    Skill,
    Project,
    Certification,
    Language,
    Hobby,
    CustomSection,
    Reference,
    Course,
    WebsiteSocial,
  ],
)
class ResumeDatabase extends _$ResumeDatabase {
  ResumeDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Future migrations will go here
        // For now, we're starting fresh with version 1
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    // Put the database file, called db.sqlite here, into the documents folder
    // for your app.
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConstants.databaseName));

    // Also work around limitations on old Android versions
    if (Platform.isAndroid) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    }

    // Make sqlite3 pick a more suitable location for temporary files - the
    // one from the system may be inaccessible due to sandboxing.
    final cachebase = (await getTemporaryDirectory()).path;
    // We can't access /tmp on Android, which sqlite3 would try by default.
    // Explicitly tell it about the correct temporary directory.
    sqlite3.tempDirectory = cachebase;

    return NativeDatabase.createInBackground(file);
  });
} 