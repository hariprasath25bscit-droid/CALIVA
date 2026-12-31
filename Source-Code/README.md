# CALIVA - Cultural Calendar

A Flutter application for managing cultural heritage events and milestones.

## Features

- **Material 3 Theme**: Warm heritage color palette (deep terracotta primary, gold secondary)
- **Heritage Events**: Cultural event data model with JSON serialization
- **Task Milestones**: User-created tasks with due dates and completion tracking
- **Local Storage**: SharedPreferences persistence for user data
- **State Management**: Provider for reactive UI updates
- **Internationalization**: intl package for localization support

## Project Structure

```
lib/
├── main.dart          - Application entry point with Material 3 theme
├── models/
│   ├── heritage_event.dart  - Cultural event data model
│   └── task_milestone.dart  - User milestone data model
├── provider/
│   └── statements_provider.dart  - State management for filters, bookmarks, and tasks
├── screens/
│   ├── calendar_screen.dart  - Monthly calendar grid with events and tasks sections
│   └── saved_screen.dart     - Bookmarked cultural events list with instant removal
└── services/
    └── local_storage_service.dart  - SharedPreferences persistence

Dependencies

- provider: ^6.0.0  (state management)
- intl: ^0.20.0     (internationalization)
- shared_preferences: ^2.5.6  (local storage)