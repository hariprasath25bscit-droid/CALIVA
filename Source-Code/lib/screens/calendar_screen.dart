import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../data/calendar_events.dart';
import '../models/heritage_event.dart';
import '../models/task_milestone.dart';
import '../provider/statements_provider.dart';

/// Displays a monthly calendar grid and, below it, separate sections
/// for cultural events and user tasks matching the selected date.
class CalendarScreen extends StatefulWidget {
  final List<HeritageEvent>? events;
  final DateTime? initialDate;

  const CalendarScreen({
    super.key,
    this.events,
    this.initialDate,
  });

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  static const List<String> _weekdays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  late DateTime _selectedDate;
  late DateTime _focusedMonth;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialDate ?? DateTime.now();
    _selectedDate = DateTime(initial.year, initial.month, initial.day);
    _focusedMonth = DateTime(initial.year, initial.month, 1);
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void _previousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    });
  }

  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = DateTime(date.year, date.month, date.day);
      _focusedMonth = DateTime(date.year, date.month, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StatementsProvider>();
    final allEvents = widget.events ?? CalendarEvents.getAllEvents();
    final allTasks = provider.planTasks;

    final selectedEvents = allEvents
        .where((e) => _isSameDay(e.date, _selectedDate))
        .toList();
    final selectedTasks = allTasks
        .where((t) => _isSameDay(t.dueDate, _selectedDate))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5EDE3),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCalendarCard(allEvents, allTasks),
            const SizedBox(height: 16),
            Text(
              DateFormat('EEEE, MMMM d, y').format(_selectedDate),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D1B00),
              ),
            ),
            const SizedBox(height: 16),
            _buildSectionHeader(
              icon: Icons.celebration,
              title: 'Cultural Events',
              count: selectedEvents.length,
            ),
            const SizedBox(height: 8),
            if (selectedEvents.isEmpty)
              _buildEmptySectionCard('No cultural events on this date.')
            else
              ...selectedEvents.map(
                (event) => _CalendarEventCard(
                  event: event,
                  isBookmarked: provider.isBookmarked(event.id),
                  onToggleBookmark: () {
                    provider.toggleBookmark(event.id);
                    provider.saveState();
                  },
                ),
              ),
            const SizedBox(height: 20),
            _buildSectionHeader(
              icon: Icons.checklist,
              title: 'User Tasks',
              count: selectedTasks.length,
            ),
            const SizedBox(height: 8),
            if (selectedTasks.isEmpty)
              _buildEmptySectionCard('No tasks scheduled for this date.')
            else
              ...selectedTasks.map(
                (task) => _CalendarTaskCard(
                  task: task,
                  onToggleComplete: (value) {
                    provider.markTaskComplete(task.id, value: value);
                    provider.saveState();
                  },
                  onDelete: () {
                    provider.deleteTask(task.id);
                    provider.saveState();
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarCard(
    List<HeritageEvent> allEvents,
    List<TaskMilestone> allTasks,
  ) {
    final firstDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final daysInMonth =
        DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;
    final startOffset = firstDayOfMonth.weekday % 7; // Sunday = 0
    final totalCells = ((startOffset + daysInMonth + 6) ~/ 7) * 7;
    final today = DateTime.now();

    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  tooltip: 'Previous month',
                  onPressed: _previousMonth,
                  icon: const Icon(Icons.chevron_left, color: Color(0xFF6B4210)),
                ),
                GestureDetector(
                  onTap: () => _selectDate(today),
                  child: Text(
                    DateFormat('MMMM y').format(_focusedMonth),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D1B00),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Next month',
                  onPressed: _nextMonth,
                  icon:
                      const Icon(Icons.chevron_right, color: Color(0xFF6B4210)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: _weekdays
                  .map(
                    (day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B4210),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: totalCells,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
              ),
              itemBuilder: (context, index) {
                final dayNumber = index - startOffset + 1;
                if (dayNumber < 1 || dayNumber > daysInMonth) {
                  return const SizedBox.shrink();
                }

                final cellDate = DateTime(
                  _focusedMonth.year,
                  _focusedMonth.month,
                  dayNumber,
                );
                final isSelected = _isSameDay(cellDate, _selectedDate);
                final isToday = _isSameDay(cellDate, today);
                final hasEvent = allEvents.any((e) => _isSameDay(e.date, cellDate));
                final hasTask = allTasks.any((t) => _isSameDay(t.dueDate, cellDate));

                return InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => _selectDate(cellDate),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF6B4210)
                          : isToday
                              ? const Color(0xFFD4A853).withValues(alpha: 0.25)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$dayNumber',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected || isToday
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF2D1B00),
                          ),
                        ),
                        if (hasEvent || hasTask) const SizedBox(height: 3),
                        if (hasEvent || hasTask)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (hasEvent)
                                Container(
                                  width: 5,
                                  height: 5,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 1),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFFD4A853)
                                        : const Color(0xFFD4A853),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              if (hasTask)
                                Container(
                                  width: 5,
                                  height: 5,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 1),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF6B4210),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _LegendDot(color: Color(0xFFD4A853), label: 'Cultural event'),
                SizedBox(width: 16),
                _LegendDot(color: Color(0xFF6B4210), label: 'User task'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required int count,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF6B4210)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D1B00),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFF6B4210).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$count',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B4210),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptySectionCard(String message) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: const Color(0xFF6B4210).withValues(alpha: 0.15)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.info_outline, size: 18, color: Colors.grey),
            const SizedBox(width: 10),
            Text(
              message,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF4A3728)),
        ),
      ],
    );
  }
}

class _CalendarEventCard extends StatelessWidget {
  final HeritageEvent event;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  const _CalendarEventCard({
    required this.event,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: const Color(0xFFD4A853).withValues(alpha: 0.5)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        title: Text(
          event.title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF2D1B00),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${event.category} • ${event.region}\n${event.summary}',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, color: Color(0xFF4A3728)),
          ),
        ),
        isThreeLine: true,
        trailing: IconButton(
          tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark event',
          icon: Icon(
            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: const Color(0xFF6B4210),
          ),
          onPressed: onToggleBookmark,
        ),
      ),
    );
  }
}

class _CalendarTaskCard extends StatelessWidget {
  final TaskMilestone task;
  final ValueChanged<bool?> onToggleComplete;
  final VoidCallback onDelete;

  const _CalendarTaskCard({
    required this.task,
    required this.onToggleComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: const Color(0xFF6B4210).withValues(alpha: 0.2)),
      ),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          activeColor: const Color(0xFF6B4210),
          onChanged: onToggleComplete,
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: const Color(0xFF2D1B00),
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          task.notes.isNotEmpty
              ? '${task.eventName} • ${task.notes}'
              : task.eventName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 13, color: Color(0xFF4A3728)),
        ),
        trailing: IconButton(
          tooltip: 'Delete task',
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
