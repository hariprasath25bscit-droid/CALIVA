import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/heritage_event.dart';
import '../models/task_milestone.dart';

/// Statement Management Provider
/// Manages cultural events search queries, category filters, bookmarks,
/// and plan tasks with persistent storage via SharedPreferences.
///
/// This provider extends ChangeNotifier to support reactive UI updates
/// throughout the CALIVA application.
class StatementsProvider extends ChangeNotifier {
  // ============================================================
  // State Management
  // ============================================================

  // Search query for cultural events
  String _searchQuery = '';

  // Category filter for cultural events
  String _selectedCategory = 'All';

  // Bookmarks: list of event IDs marked as bookmarked
  final List<String> _bookmarkedEventIds = [];

  // Plan tasks: list of user-created tasks/milestones
  final List<TaskMilestone> _planTasks = [];

  // SharedPreferences instance - set via initializer
  final SharedPreferences? _prefs;

  /// Key for storing plan tasks as JSON strings in SharedPreferences
  static const String planTasksKey = 'plan_tasks_json';

  /// Key for storing bookmarked event IDs as JSON string in SharedPreferences
  final String bookmarksKey = 'bookmarked_event_ids_json';

  /// Creates a [StatementsProvider] with an optional [SharedPreferences] instance.
  ///
  /// The [prefs] parameter is required for persistence operations.
  /// Typically obtained via [SharedPreferences.getInstance] in the app root.
  StatementsProvider({SharedPreferences? prefs}) : _prefs = prefs;

  // ============================================================
  // Initialization & State Management
  // ============================================================

  /// Initializes the provider and loads persisted data from SharedPreferences.
  ///
  /// Must be called once during app startup, typically in main.dart with
  /// [SharedPreferences.getInstance()] passed in.
  factory StatementsProvider.withPrefs({SharedPreferences? prefs}) {
    return StatementsProvider(prefs: prefs);
  }

  /// Marks the provider state as saved and refreshes listeners.
  ///
  /// Persists both bookmarks and plan tasks to SharedPreferences.
  Future<void> saveState() async {
    if (_prefs != null) {
      await _saveBookmarks();
      await _savePlanTasks();
    }
    notifyListeners();
  }

  // ============================================================
  // Search Queries
  // ============================================================

  /// Returns the current search query string.
  String get searchQuery => _searchQuery;

  /// Sets the search query and notifies listeners.
  set searchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Clears the search query and notifies listeners.
  void clearSearchQuery() {
    _searchQuery = '';
    notifyListeners();
  }

  /// Returns the current category filter string.
  String get selectedCategory => _selectedCategory;

  /// Sets the category filter and notifies listeners.
  set selectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  /// Returns true if the current filter is 'All' (no category restriction).
  bool get isAllCategory => _selectedCategory == 'All';

  /// Returns true if a specific category is filtered.
  bool get isSpecificCategory => _selectedCategory != 'All';

  /// Resets category filter to 'All'.
  void resetCategoryFilter() {
    _selectedCategory = 'All';
    notifyListeners();
  }

  /// Filters a list of [HeritageEvent]s based on the current search query
  /// and category filter.
  List<HeritageEvent> filterEvents(List<HeritageEvent> allEvents) {
    // Apply category filter
    var filtered = allEvents.where((event) {
      if (isAllCategory) {
        return true;
      }
      // Match category loosely against event fields
      final categoryLower = _selectedCategory.toLowerCase();
      return event.category.toLowerCase().contains(categoryLower) ||
          event.region.toLowerCase().contains(categoryLower) ||
          event.title.toLowerCase().contains(categoryLower);
    }).toList();

    // Apply search query filter
    if (_searchQuery.isNotEmpty) {
      final queryLower = _searchQuery.toLowerCase();
      filtered = filtered.where((event) {
        return event.title.toLowerCase().contains(queryLower) ||
            event.summary.toLowerCase().contains(queryLower) ||
            event.category.toLowerCase().contains(queryLower) ||
            event.region.toLowerCase().contains(queryLower) ||
            event.traditions
                .any((t) => t.toLowerCase().contains(queryLower));
      }).toList();
    }

    return filtered;
  }

  // ============================================================
  // Bookmarks Management
  // ============================================================

  /// Returns an unmodifiable view of the bookmarked event IDs.
  List<String> get bookmarkedEventIds => List.unmodifiable(_bookmarkedEventIds);

  /// Checks if a specific event ID is bookmarked.
  bool isBookmarked(String eventId) {
    return _bookmarkedEventIds.contains(eventId);
  }

  /// Toggles the bookmark status for an event ID.
  ///
  /// If the event is already bookmarked, it will be removed from bookmarks.
  /// If not, it will be added to bookmarks.
  void toggleBookmark(String eventId) {
    if (isBookmarked(eventId)) {
      _bookmarkedEventIds.remove(eventId);
    } else {
      _bookmarkedEventIds.add(eventId);
    }
    notifyListeners();
  }

  /// Adds an event ID to bookmarks if not already present.
  void addBookmark(String eventId) {
    if (!isBookmarked(eventId)) {
      _bookmarkedEventIds.add(eventId);
      notifyListeners();
    }
  }

  /// Removes an event ID from bookmarks.
  void removeBookmark(String eventId) {
    if (isBookmarked(eventId)) {
      _bookmarkedEventIds.remove(eventId);
      notifyListeners();
    }
  }

  /// Toggles the bookmark status for a [HeritageEvent].
  void toggleBookmarkForEvent(HeritageEvent event) {
    toggleBookmark(event.id);
  }

  // ============================================================
  // Plan Tasks Management
  // ============================================================

  /// Returns an unmodifiable view of the plan tasks list.
  List<TaskMilestone> get planTasks => List.unmodifiable(_planTasks);

  /// Returns the number of plan tasks.
  int get planTasksCount => _planTasks.length;

  /// Returns the number of completed plan tasks.
  int get completedTasksCount =>
      _planTasks.where((task) => task.isCompleted).length;

  /// Returns the number of incomplete plan tasks.
  int get incompleteTasksCount =>
      _planTasks.where((task) => !task.isCompleted).length;

  /// Checks if a task with the given ID exists in the plan tasks list.
  bool taskExists(String taskId) {
    return _planTasks.any((task) => task.id == taskId);
  }

  /// Adds a new task to the plan tasks list.
  void addTask(TaskMilestone task) {
    if (!taskExists(task.id)) {
      _planTasks.add(task);
      notifyListeners();
    }
  }

  /// Edits an existing task in the plan tasks list.
  /// Finds the task by ID and replaces it with the new task data.
  void editTask(TaskMilestone updatedTask) {
    final index =
        _planTasks.indexWhere((task) => task.id == updatedTask.id);
    if (index >= 0) {
      _planTasks[index] = updatedTask;
      notifyListeners();
    }
  }

  /// Deletes a task from the plan tasks list by ID.
  void deleteTask(String taskId) {
    final index = _planTasks.indexWhere((task) => task.id == taskId);
    if (index >= 0) {
      _planTasks.removeAt(index);
      notifyListeners();
    }
  }

  /// Toggles the completion status of a task by ID.
  /// If [value] is provided, sets the status to that value.
  /// Otherwise, toggles the current status.
  void markTaskComplete(String taskId, {bool? value}) {
    final index =
        _planTasks.indexWhere((task) => task.id == taskId);
    if (index >= 0) {
      final updated = _planTasks[index].copyWith(
        isCompleted: value ?? !_planTasks[index].isCompleted,
      );
      _planTasks[index] = updated;
      notifyListeners();
    }
  }

  /// Toggles the completion status of the most recently added task.
  void toggleLastTaskCompletion() {
    if (_planTasks.isNotEmpty) {
      final lastTask = _planTasks.last;
      final index = _planTasks.length - 1;
      final updated = lastTask.copyWith(
        isCompleted: !lastTask.isCompleted,
      );
      _planTasks[index] = updated;
      notifyListeners();
    }
  }

  // ============================================================
  // JSON Serialization & SharedPreferences Storage
  // ============================================================

  /// Loads both bookmarks and plan tasks from SharedPreferences.
  Future<void> loadState() async {
    if (_prefs != null) {
      await _loadBookmarks();
      await _loadPlanTasks();
    }
  }

  /// Saves the current list of plan tasks as JSON strings to SharedPreferences.
  ///
  /// Each task is converted to a Map via [TaskMilestone.toMap()] and then
  /// encoded as a JSON string. The list of JSON strings is stored under the
  /// key [planTasksKey].
  Future<void> _savePlanTasks() async {
    final prefs = _prefs;
    if (prefs == null) return;
    final jsonStrings =
        _planTasks.map((task) => jsonEncode(task.toMap())).toList();
    await prefs.setStringList(planTasksKey, jsonStrings);
  }

  /// Loads the list of plan tasks from SharedPreferences, decoding JSON strings.
  ///
  /// If no saved data exists, initializes an empty list.
  Future<void> _loadPlanTasks() async {
    final prefs = _prefs;
    if (prefs == null) return;
    final jsonStrings = prefs.getStringList(planTasksKey) ?? <String>[];

    _planTasks.clear();
    for (final json in jsonStrings) {
      try {
        final map = jsonDecode(json) as Map<String, dynamic>;
        _planTasks.add(TaskMilestone.fromMap(map));
      } catch (e) {
        // Skip malformed entries
      }
    }
    notifyListeners();
  }

  /// Saves the current list of bookmarked event IDs as a JSON string to SharedPreferences.
  ///
  /// The list of IDs is encoded as a JSON array and stored under the key
  /// [bookmarksKey].
  Future<void> _saveBookmarks() async {
    final prefs = _prefs;
    if (prefs == null) return;
    final jsonString = jsonEncode(_bookmarkedEventIds);
    await prefs.setString(bookmarksKey, jsonString);
  }

  /// Loads the list of bookmarked event IDs from SharedPreferences by decoding
  /// the stored JSON string.
  Future<void> _loadBookmarks() async {
    final prefs = _prefs;
    if (prefs == null) return;
    final jsonString = prefs.getString(bookmarksKey);

    if (jsonString != null) {
      try {
        final decoded = jsonDecode(jsonString);
        if (decoded is List) {
          _bookmarkedEventIds.addAll(decoded.cast<String>());
        } else if (decoded is Map<String, dynamic>) {
          _bookmarkedEventIds
              .addAll(List<String>.from(decoded['eventIds'] as List? ?? []));
        }
      } catch (e) {
        // Skip malformed data
      }
    }
    notifyListeners();
  }

  // ============================================================
  // Helper Methods
  // ============================================================

  /// Returns all bookmarked [HeritageEvent]s from a provided full event list.
  List<HeritageEvent> getBookmarkedEvents(List<HeritageEvent> allEvents) {
    final bookmarkedIds =
        _bookmarkedEventIds.where((id) => id.isNotEmpty).toSet();
    return allEvents
        .where((event) => bookmarkedIds.contains(event.id))
        .toList();
  }

  /// Checks if there are any bookmarks saved.
  bool get hasBookmarks => _bookmarkedEventIds.isNotEmpty;

  /// Checks if there are any plan tasks saved.
  bool get hasPlanTasks => _planTasks.isNotEmpty;

  /// Clears all bookmarks and resets the bookmarks list.
  void clearAllBookmarks() {
    _bookmarkedEventIds.clear();
    notifyListeners();
  }

  /// Clears all plan tasks and resets the tasks list.
  void clearAllPlanTasks() {
    _planTasks.clear();
    notifyListeners();
  }
}