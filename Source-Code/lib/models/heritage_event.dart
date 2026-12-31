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

  /// Checks if the event date has passed.
  ///
  /// Returns `true` if the event date is before now, `false` otherwise.
  bool get isDatePast => date.isBefore(DateTime.now());

  /// Returns the season of the event based on the event date.
  ///
  /// Northern Hemisphere seasons:
  /// - Spring: March-May
  /// - Summer: June-August
  /// - Autumn: September-November
  /// - Winter: December-February
  String get eventSeason {
    final month = date.month;
    if (month >= 3 && month <= 5) return 'Spring';
    if (month >= 6 && month <= 8) return 'Summer';
    if (month >= 9 && month <= 11) return 'Autumn';
    return 'Winter';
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