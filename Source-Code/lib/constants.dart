import 'package:flutter/material.dart';

/// Constants for CALIVA Application
/// Provides global constant values used throughout the application.
class AppConstants {
  /// Heritage theme colors
  static const Color primaryColor = Color(0xFF6B4210); // Deep terracotta
  static const Color secondaryColor = Color(0xFFD4A853); // Gold
  static const Color backgroundColor = Color(0xFFF5EDE3); // Warm off-white
  static const Color cardColor = Color(0xFFFFFFFF); // White

  /// App information
  static const String appName = 'CALIVA';
  static const String appSubtitle = 'Cultural Calendar';
  static const String appVersion = '1.0.0';

  /// SharedPreferences keys
  static const String planTasksKey = 'plan_tasks_json';
  static const String bookmarksKey = 'bookmarked_event_ids_json';
  static const String isInitializedKey = 'initialized';

  /// Date format patterns
  static const String dateFormatMedium = 'yyyy-MM-dd';
  static const String dateFormatFull = 'yyyy-MM-dd HH:mm:ss';

  /// Bottom navigation bar items
  static const List<String> bottomNavLabels = [
    'Explore',
    'Calendar',
    'My Plan',
    'Saved',
  ];

  /// Material icons for bottom navigation
  static const List<IconData> bottomNavIcons = [
    Icons.explore,
    Icons.calendar_today,
    Icons.checklist,
    Icons.bookmark,
  ];
}