import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_milestone.dart';

/// Local Storage Service
/// Handles persistence of user data using SharedPreferences.
///
/// Provides methods for saving, loading, and clearing task milestones
/// and other application state persistently on the device.
class LocalStorageService {
  /// SharedPreferences instance for data persistence
  final SharedPreferences _prefs;

  /// Keys for storing different data types in SharedPreferences
  static const _taskMilestonesKey = 'task_milestones';

  /// Creates a [LocalStorageService] with the given [SharedPreferences] instance.
  ///
  /// The [prefs] parameter is required and must be a valid [SharedPreferences] instance.
  /// Typically obtained via [SharedPreferences.getInstance] or passed in for testing.
  LocalStorageService({required SharedPreferences prefs}) : _prefs = prefs;

  /// Returns the current [SharedPreferences] instance.
  SharedPreferences get prefs => _prefs;

  /// Checks if the local storage service is initialized and ready.
  ///
  /// This validates that SharedPreferences is available on the current platform.
  bool get isInitialized => _prefs.getBool('initialized') ?? false;

  /// Marks the storage service as initialized.
  ///
  /// Should be called once during app startup to establish the storage session.
  Future<void> markInitialized() async {
    await _prefs.setBool('initialized', true);
  }

  /// Saves a single [TaskMilestone] to local storage.
  ///
  /// The milestone is stored in the milestones list with its unique [id].
  /// If a milestone with the same ID exists, it will be replaced.
  Future<void> saveMilestone(TaskMilestone milestone) async {
    final milestones = await getAllMilestones();
    final index = milestones.indexWhere((m) => m.id == milestone.id);

    if (index >= 0) {
      milestones[index] = milestone;
    } else {
      milestones.add(milestone);
    }

    await _saveMilestonesList(milestones);
  }

  /// Retrieves all [TaskMilestone]s from local storage.
  ///
  /// Returns an empty list if no milestones have been stored yet.
  Future<List<TaskMilestone>> getAllMilestones() async {
    final jsonString = _prefs.getStringList(_taskMilestonesKey);

    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    final List<TaskMilestone> milestones = [];
    for (final json in jsonString) {
      try {
        final map = Map<String, dynamic>.from(jsonDecode(json));
        milestones.add(TaskMilestone.fromMap(map));
      } catch (e) {
        // Skip malformed entries
      }
    }

    return milestones;
  }

  /// Removes a specific [TaskMilestone] from local storage by its [id].
  Future<void> removeMilestone(String id) async {
    final milestones = await getAllMilestones();
    milestones.removeWhere((m) => m.id == id);
    await _saveMilestonesList(milestones);
  }

  /// Clears all [TaskMilestone]s from local storage.
  Future<void> clearAllMilestones() async {
    await _prefs.remove(_taskMilestonesKey);
  }

  /// Checks if a milestone with the given [id] exists in local storage.
  Future<bool> milestoneExists(String id) async {
    final milestones = await getAllMilestones();
    return milestones.any((m) => m.id == id);
  }

  /// Updates the completion status of a milestone.
  ///
  /// Finds the milestone by [id] and toggles or sets the [isCompleted] flag.
  Future<void> updateCompletionStatus(
      String id, {bool? value}) async {
    final milestones = await getAllMilestones();
    final index = milestones.indexWhere((m) => m.id == id);

    if (index >= 0) {
      final updated = milestones[index].copyWith(
        isCompleted: value ?? !milestones[index].isCompleted,
      );
      milestones[index] = updated;
      await _saveMilestonesList(milestones);
    }
  }

  /// Saves a list of [TaskMilestone]s to local storage.
  ///
  /// Internal method that converts milestones to JSON strings and stores
  /// them via SharedPreferences string list storage.
  Future<void> _saveMilestonesList(List<TaskMilestone> milestones) async {
    final jsonStrings =
        milestones.map((milestone) => jsonEncode(milestone.toMap())).toList();
    await _prefs.setStringList(_taskMilestonesKey, jsonStrings);
  }
}