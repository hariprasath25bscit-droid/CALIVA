import 'dart:convert';
import 'package:intl/intl.dart';
import '../../models/task_milestone.dart';

/// Cultural Heritage Event Model
/// Represents a heritage/cultural event with title, date, region, and associated traditions.
class HeritageEvent {
  /// Unique identifier for the event
  final String id;

  /// Title of the heritage event
  final String title;

  /// Date of the event
  final DateTime date;

  /// Geographic region associated with the event
  final String region;

  /// Category classification of the event
  final String category;

  /// Brief summary of the event
  final String summary;

  /// Historical context and background
  final String history;

  /// List of traditions associated with the event
  final List<String> traditions;

  /// Creates a [HeritageEvent] with the given fields.
  ///
  /// All fields must be non-null. The [traditions] list may be empty
  /// but not null.
  const HeritageEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.region,
    required this.category,
    required this.summary,
    required this.history,
    required this.traditions,
  });

  /// Returns the number of days until the event date.
  ///
  /// Returns a positive number if the event is in the future,
  /// zero if the event is today,
  /// or a negative number if the event has already passed.
  int daysUntilDate() {
    final difference = date.difference(DateTime.now());
    return difference.inDays;
  }

  /// Formats the event date using intl package patterns.
  ///
  /// Returns a human-readable date string based on the [format] parameter:
  /// - 'full': Full date and time (e.g., "January 1, 2024 at 3:00 PM")
  /// - 'medium': Medium date format (e.g., "Jan 1, 2024")
  /// - 'short': Short date format (e.g., "1/1/2024")
  /// - 'dayOnly': Just the day (e.g., "1")
  String formatDate({String format = 'medium'}) {
    switch (format) {
      case 'full':
        return DateFormat.yMd().add_jm().format(date);
      case 'medium':
        return DateFormat.yMd().format(date);
      case 'short':
        return DateFormat.yMd().format(date);
      case 'dayOnly':
        return '${date.day}';
      default:
        return DateFormat.yMd().format(date);
    }
  }

  /// Creates a [HeritageEvent] from a [Map] of data.
  ///
  /// The [map] should contain keys matching the field names:
  /// 'id', 'title', 'date', 'region', 'category', 'summary', 'history',
  /// and 'traditions' (list of strings).
  factory HeritageEvent.fromMap(Map<String, dynamic> map) {
    return HeritageEvent(
      id: map['id'] as String,
      title: map['title'] as String,
      date: _parseDateTime(map['date']),
      region: map['region'] as String,
      category: map['category'] as String,
      summary: map['summary'] as String,
      history: map['history'] as String,
      traditions: List<String>.from(map['traditions'] ?? const []),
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
      return DateTime.fromMillisecondsSinceEpoch(date is int ? date : date.toInt());
    }
    throw ArgumentError('Cannot parse date from: $date');
  }

  /// Converts this [HeritageEvent] to a [Map] for storage or transmission.
  ///
  /// The returned map contains all fields including the [traditions] list.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date.toIso8601String(),
      'region': region,
      'category': category,
      'summary': summary,
      'history': history,
      'traditions': List<String>.from(traditions),
    };
  }

  /// Creates a copy of this [HeritageEvent] with specified fields replaced.
  ///
  /// Useful for modifying individual fields while preserving the rest.
  HeritageEvent copyWith({
    String? id,
    String? title,
    DateTime? date,
    String? region,
    String? category,
    String? summary,
    String? history,
    List<String>? traditions,
  }) {
    return HeritageEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      region: region ?? this.region,
      category: category ?? this.category,
      summary: summary ?? this.summary,
      history: history ?? this.history,
      traditions: traditions ?? this.traditions,
    );
  }

  @override
  String toString() {
    return 'HeritageEvent(id: $id, title: $title, date: $date, region: $region)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HeritageEvent && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}