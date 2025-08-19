# Resume Creation BLoC

This BLoC (Business Logic Component) manages the state of resume creation in the CV mobile app. It handles all the events and state changes during the resume creation process.

## Features

- **State Management**: Tracks the current state of resume creation (initial, loading, loaded, saving, saved, error)
- **Auto-save**: Automatically saves changes after 3 seconds of inactivity
- **Validation**: Validates resume data before saving
- **CRUD Operations**: Add, update, remove, and reorder resume sections
- **Dirty State Tracking**: Tracks unsaved changes

## Usage

### 1. Initialize the BLoC

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cv_app/features/resume/bloc/bloc_exports.dart';

// In your widget or service
final resumeCreationBloc = ResumeCreationBloc(
  resumeDao: resumeDao,
  personalInfoDao: personalInfoDao,
  experienceDao: experienceDao,
  educationDao: educationDao,
  skillDao: skillDao,
);
```

### 2. Wrap your widget with BlocProvider

```dart
BlocProvider<ResumeCreationBloc>(
  create: (context) => resumeCreationBloc,
  child: ResumeBuilderScreen(),
)
```

### 3. Listen to state changes

```dart
BlocListener<ResumeCreationBloc, ResumeCreationState>(
  listener: (context, state) {
    if (state is ResumeCreationSaved) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );
    } else if (state is ResumeCreationError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );
    }
  },
  child: YourWidget(),
)
```

### 4. Access the BLoC in widgets

```dart
BlocBuilder<ResumeCreationBloc, ResumeCreationState>(
  builder: (context, state) {
    if (state is ResumeCreationLoading) {
      return CircularProgressIndicator();
    } else if (state is ResumeCreationLoaded) {
      return ResumeForm(completeResume: state.completeResume);
    } else if (state is ResumeCreationError) {
      return ErrorWidget(message: state.message);
    }
    return Container();
  },
)
```

### 5. Dispatch events

```dart
// Initialize a new resume
context.read<ResumeCreationBloc>().add(
  InitializeResumeCreation(template: 'professional'),
);

// Load existing resume
context.read<ResumeCreationBloc>().add(
  LoadExistingResume(resumeId: 'resume-id'),
);

// Update personal info
context.read<ResumeCreationBloc>().add(
  UpdatePersonalInfo(personalInfo: personalInfo),
);

// Add experience
context.read<ResumeCreationBloc>().add(
  AddExperience(experience: experience),
);

// Save resume
context.read<ResumeCreationBloc>().add(
  SaveResume(),
);
```

## Events

### Resume Management
- `InitializeResumeCreation`: Start creating a new resume
- `LoadExistingResume`: Load an existing resume from database
- `UpdateResumeMetadata`: Update resume title and template
- `SaveResume`: Save the current resume
- `ResetResumeCreation`: Reset to initial state
- `ClearResumeCreation`: Clear and reset the BLoC

### Personal Info
- `UpdatePersonalInfo`: Update personal information

### Experience
- `AddExperience`: Add a new work experience
- `UpdateExperience`: Update an existing experience
- `RemoveExperience`: Remove an experience

### Education
- `AddEducation`: Add a new education entry
- `UpdateEducation`: Update an existing education entry
- `RemoveEducation`: Remove an education entry

### Skills
- `AddSkill`: Add a new skill
- `UpdateSkill`: Update an existing skill
- `RemoveSkill`: Remove a skill

## States

- `ResumeCreationInitial`: Initial state
- `ResumeCreationLoading`: Loading state
- `ResumeCreationLoaded`: Resume data loaded with current state
- `ResumeCreationSaving`: Saving in progress
- `ResumeCreationSaved`: Successfully saved
- `ResumeCreationError`: Error occurred
- `ResumeCreationValidationError`: Validation errors
- `ResumeCreationAutoSaving`: Auto-save in progress
- `ResumeCreationAutoSaved`: Auto-save completed

## Auto-save

The BLoC automatically saves changes after 3 seconds of inactivity. This helps prevent data loss and provides a smooth user experience.

## Validation

The BLoC validates the resume before saving:
- Personal information is required
- At least one work experience is required
- At least one education entry is required
- At least one skill is required

## Database Integration

The BLoC integrates with the app's database through DAOs (Data Access Objects):
- `ResumeDao`: Resume metadata operations
- `PersonalInfoDao`: Personal information operations
- `ExperienceDao`: Work experience operations
- `EducationDao`: Education operations
- `SkillDao`: Skills operations

## Example Implementation

See `resume_builder_screen.dart` for a complete example of how to use this BLoC in a Flutter widget.



