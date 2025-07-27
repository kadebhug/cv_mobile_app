# Resume Builder App

A professional resume builder application built with Flutter, featuring modern UI design, multiple templates, and powerful editing capabilities.

## Features

- **Professional Templates**: Multiple resume templates for different industries
- **Easy Editing**: Intuitive form-based editing for all resume sections
- **Real-time Preview**: Live preview of your resume as you edit
- **PDF Export**: Export your resume as a professional PDF
- **Dark/Light Theme**: Adaptive theme support
- **Local Storage**: All data stored locally on your device
- **Cross-platform**: Works on Android, iOS, and Windows

## Project Structure

```
lib/
├── core/                    # Core functionality
│   ├── constants/          # App constants and configurations
│   ├── database/           # Database schema and configuration
│   ├── routing/            # Navigation and routing
│   ├── theme/              # App theming
│   └── utils/              # Utility functions
├── features/               # Feature modules
│   └── resume/             # Resume feature
│       ├── data/           # Data layer
│       ├── domain/         # Business logic
│       └── presentation/   # UI layer
└── shared/                 # Shared components
    ├── models/             # Shared data models
    ├── services/           # Shared services
    └── widgets/            # Reusable widgets
```

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd cv_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate code (for database):
```bash
flutter packages pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

### Development Setup

1. **Code Generation**: The project uses Drift for database management. Run the following command whenever you modify the database schema:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

2. **Linting**: The project uses Flutter lints for code quality:
```bash
flutter analyze
```

3. **Testing**: Run tests with:
```bash
flutter test
```

## Architecture

The app follows Clean Architecture principles with the following layers:

- **Presentation Layer**: UI components, BLoC state management
- **Domain Layer**: Business logic, entities, use cases
- **Data Layer**: Repositories, data sources, models

### State Management

The app uses **BLoC (Business Logic Component)** pattern for state management, providing:
- Predictable state changes
- Separation of concerns
- Testable business logic

### Database

The app uses **Drift** (formerly Moor) for local database management:
- Type-safe database operations
- Reactive queries
- SQLite backend

### Navigation

The app uses **Go Router** for navigation:
- Declarative routing
- Deep linking support
- Type-safe navigation

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Roadmap

- [ ] ATS optimization features
- [ ] LinkedIn profile import
- [ ] Cloud backup integration
- [ ] Resume sharing functionality
- [ ] Advanced template customization
- [ ] Multi-language support

