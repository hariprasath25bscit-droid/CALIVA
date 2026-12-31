import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../data/calendar_events.dart';
import '../models/heritage_event.dart';
import '../provider/statements_provider.dart';

/// Displays all bookmarked cultural events.
/// Updates immediately whenever a bookmark is removed.
class SavedScreen extends StatelessWidget {
  final List<HeritageEvent>? events;

  const SavedScreen({super.key, this.events});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StatementsProvider>();
    final allEvents = events ?? CalendarEvents.getAllEvents();
    final bookmarkedEvents = provider.getBookmarkedEvents(allEvents);

    return Scaffold(
      backgroundColor: const Color(0xFFF5EDE3),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Saved Events',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D1B00),
                      ),
                    ),
                    Text(
                      '${bookmarkedEvents.length} bookmarked '
                      '${bookmarkedEvents.length == 1 ? 'event' : 'events'}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B4210),
                      ),
                    ),
                  ],
                ),
                if (bookmarkedEvents.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      provider.clearAllBookmarks();
                      provider.saveState();
                    },
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: const Text('Clear all'),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF6B4210),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: bookmarkedEvents.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: bookmarkedEvents.length,
                    itemBuilder: (context, index) {
                      final event = bookmarkedEvents[index];
                      return _SavedEventCard(
                        event: event,
                        onRemoveBookmark: () {
                          provider.removeBookmark(event.id);
                          provider.saveState();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Removed "${event.title}" from saved events',
                              ),
                              duration: const Duration(seconds: 2),
                              backgroundColor: const Color(0xFF6B4210),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(
              Icons.bookmark_border,
              size: 72,
              color: Color(0xFFD4A853),
            ),
            SizedBox(height: 16),
            Text(
              'No bookmarked events yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D1B00),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Tap the bookmark icon on any cultural event to save it here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B4210),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedEventCard extends StatelessWidget {
  final HeritageEvent event;
  final VoidCallback onRemoveBookmark;

  const _SavedEventCard({
    required this.event,
    required this.onRemoveBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MMMM d, y').format(event.date);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: const Color(0xFFD4A853).withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2D1B00),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formattedDate,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6B4210),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Remove bookmark',
                  icon: const Icon(
                    Icons.bookmark,
                    color: Color(0xFF6B4210),
                  ),
                  onPressed: onRemoveBookmark,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                Chip(
                  label: Text(
                    event.category,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: const Color(0xFFF5EDE3),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  avatar: const Icon(
                    Icons.public,
                    size: 14,
                    color: Color(0xFF6B4210),
                  ),
                  label: Text(
                    event.region,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: const Color(0xFFF5EDE3),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              event.summary,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF4A3728),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
