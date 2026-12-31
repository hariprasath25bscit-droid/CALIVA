# CALIVA

## Application Name
**CALIVA — Cultural Calendar**

A warm, heritage-inspired Material 3 Flutter application for discovering, bookmarking, and planning around cultural heritage events throughout the year.

## Application ID
`caliva_app` (defined in `Source-Code/pubspec.yaml`, version `1.0.0+1`)

## Application Features
- **Explore / Search**: Discover cultural events with search and category filtering and a friendly empty state (`EmptyStateWidget`) when no matches are found.
- **Calendar Screen (`CalendarScreen`)**: Clean monthly calendar grid with month navigation, selected/today highlights, indicator dots for events and tasks, and separate **Cultural Events** and **User Tasks** sections below the grid.
- **My Plan Screen (`MyPlanScreen`)**:
  - Progress summary card at the top showing completion percentage, `LinearProgressIndicator`, and Total / Completed / Remaining counts.
  - Completion checkboxes with strike-through text for finished tasks.
  - Swipe-to-delete (`Dismissible`) with an **Undo** `SnackBar`.
  - Modal bottom sheet form (`TaskFormSheet`) for adding and editing plan tasks with validation and a due-date picker.
- **Saved Screen (`SavedScreen`)**: Displays all bookmarked cultural events and updates immediately whenever a bookmark is removed.
- **Dark Mode Toggle**: Light/dark theme switch in the top `AppBar` of `CALIVAHome`.
- **Local Persistence**: Bookmarks and plan tasks are serialized as JSON and stored via `shared_preferences`.

## End Users
- **Students & Educators**: Learning about global cultural traditions, festivals, and historical context.
- **Cultural Enthusiasts & Travelers**: Tracking heritage celebrations across all 12 months and saving favorite events.
- **Event Planners & Families**: Organizing personal preparation tasks and milestones tied to upcoming cultural dates.

## Technical Flow

The application uses `provider` (`StatementsProvider`) as the central state layer connecting the Flutter UI screens, static cultural event data (`CalendarEvents`), and persistent local storage (`SharedPreferences` / `LocalStorageService`).

```mermaid
flowchart TD
    UI["Flutter UI Screens (Explore, Calendar, My Plan, Saved)"]
    Form["TaskFormSheet (Add / Edit Task Modal)"]
    Provider["StatementsProvider (AppProvider / ChangeNotifier)"]
    Data["CalendarEvents (12-Month Heritage Event Data)"]
    Storage["Local Storage (SharedPreferences / JSON)"]

    UI -->|"User actions (bookmark, filter, toggle task, delete)"| Provider
    Form -->|"Submit TaskMilestone"| Provider
    Provider -->|"notifyListeners() rebuilds UI"| UI
    Data -->|"Provides HeritageEvent list"| UI
    Provider -->|"Filters & matches bookmarked IDs"| Data
    Provider -->|"saveState() serializes JSON"| Storage
    Storage -->|"loadState() restores bookmarks & tasks"| Provider
```
