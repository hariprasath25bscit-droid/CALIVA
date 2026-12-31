/// Task Milestone Model
/// Represents a user-created task/milestone with deadline and completion tracking.
///
/// This model supports JSON serialization/deserialization for local storage
/// via SharedPreferences, and includes a copyWith helper for immutable updates.
class TaskMilestone {
  /// Unique identifier for the task milestone
  final String id;

  /// Title of the task/milestone
  final String title;

  /// Due date for task completion
  final DateTime dueDate;

  /// Name of the associated event
  final String eventName;

  /// Additional notes about the task
  final String notes;

  /// Completion flag - true when task is completed
  final bool isCompleted;

  /// Creates a [TaskMilestone] with the given fields.
  ///
  /// All fields must be non-null. The [isCompleted] flag defaults to false
  /// but must be explicitly provided.
  const TaskMilestone({
    required this.id,
    required this.title,
    required this.dueDate,
    required this.eventName,
    required this.notes,
    this.isCompleted = false,
  });

  /// Creates a [TaskMilestone] from a [Map] of data.
  ///
  /// The [map] should contain keys matching the field names:
  /// 'id', 'title', 'dueDate', 'eventName', 'notes', and 'isCompleted'.
  factory TaskMilestone.fromMap(Map<String, dynamic> map) {
    return TaskMilestone(
      id: map['id'] as String,
      title: map['title'] as String,
      dueDate: _parseDateTime(map['dueDate']),
      eventName: map['eventName'] as String,
      notes: map['notes'] as String,
      isCompleted: map['isCompleted'] as bool? ?? false,
    );
  }

  /// Parses a date from various formats.
  ///
  /// Accepts [DateTime] objects, ISO 8601 strings, or numeric timestamps.
  static DateTime _parseDateTime(dynamic date) {
    if (date is DateTime) {
      return date;
    }
    if (date is String) {
      return DateTime.parse(date);
    }
    if (date is int || date is double) {
      return DateTime.fromMillisecondsSinceEpoch(
          date is int ? date : date.toInt());
    }
    throw ArgumentError('Cannot parse date from: $date');
  }

  /// Converts this [TaskMilestone] to a [Map] for storage or transmission.
  ///
  /// The returned map is compatible with SharedPreferences storage format.
  /// All values are converted to appropriate types for persistence.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'dueDate': dueDate.toIso8601String(),
      'eventName': eventName,
      'notes': notes,
      'isCompleted': isCompleted,
    };
  }

  /// Creates a copy of this [TaskMilestone] with specified fields replaced.
  ///
  /// Useful for modifying individual fields (especially [isCompleted])
  /// while preserving the rest of the data for local storage operations.
  TaskMilestone copyWith({
    String? id,
    String? title,
    DateTime? dueDate,
    String? eventName,
    String? notes,
    bool? isCompleted,
  }) {
    return TaskMilestone(
      id: id ?? this.id,
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      eventName: eventName ?? this.eventName,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  String toString() {
    return 'TaskMilestone(id: $id, title: $title, dueDate: $dueDate, '
        'eventName: $eventName, notes: $notes, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskMilestone && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}