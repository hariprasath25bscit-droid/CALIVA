import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/heritage_event.dart';

/// Reusable Event Card Widget
/// Displays a single heritage event with title, date, region, category, and bookmark toggle.
///
/// This widget is designed to be used in lists within the ExploreScreen and other screens.
class EventCard extends StatelessWidget {
  /// The heritage event to display
  final HeritageEvent event;

  /// Whether the event is currently bookmarked
  final bool isBookmarked;

  /// Callback when the bookmark status changes
  final VoidCallback onBookmarkToggle;

  /// Creates an [EventCard] with the given parameters.
  const EventCard({
    required this.event,
    required this.isBookmarked,
    required this.onBookmarkToggle,
    Key? key,
  }) : super(key: key);

  /// Gets an icon based on the event category
  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'festival':
        return Icons.cake;
      case 'religious':
        return Icons.church;
      case 'ancestor':
        return Icons.people;
      case 'new year':
        return Icons.party_mode;
      case 'harvest':
        return Icons.agriculture;
      default:
        return Icons.event;
    }
  }

  /// Build the subtitle showing date, region, and category
  Widget _buildSubtitle(BuildContext context, HeritageEvent event) {
    final formatter = DateFormat('MMM d');
    final dateText = formatter.format(event.date);

    return Row(
      children: [
        Icon(
          Icons.calendar_today,
          size: 12,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 4),
        Text(
          dateText,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.amber[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            event.category,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.amber[700],
            ),
          ),
        ),
      ],
    );
  }

  /// Build the bookmark action button
  Widget _buildBookmarkButton(BuildContext context, IconData icon,
      Color iconColor) {
    return IconButton(
      icon: Icon(
        icon,
        color: iconColor,
        size: 20,
      ),
      onPressed: onBookmarkToggle,
      tooltip:
          isBookmarked ? 'Remove from bookmarks' : 'Add to bookmarks',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12.0),
        leading: CircleAvatar(
          backgroundColor: Colors.amber[100],
          child: Icon(
            _getCategoryIcon(event.category),
            color: Colors.amber[700],
            size: 28,
          ),
        ),
        title: Text(
          event.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: _buildSubtitle(context, event),
        trailing: _buildBookmarkButton(
          context,
          isBookmarked ? Icons.bookmark : Icons.bookmark_border,
          isBookmarked ? Colors.amber : Colors.grey,
        ),
        onTap: () {
          // Navigate to event details (placeholder)
        },
      ),
    );
  }
}