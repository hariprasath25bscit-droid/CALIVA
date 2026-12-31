import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/task_milestone.dart';
import '../provider/statements_provider.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/task_form_sheet.dart';

/// Displays user-created tasks/milestones with a progress summary card at the top,
/// completion checkboxes with strike-through text for finished items, and
/// swipe-to-delete with an Undo SnackBar.
class MyPlanScreen extends StatelessWidget {
  const MyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StatementsProvider>();
    final tasks = provider.planTasks;
    final totalCount = provider.planTasksCount;
    final completedCount = provider.completedTasksCount;
    final remainingCount = provider.incompleteTasksCount;
    final progress = totalCount == 0 ? 0.0 : completedCount / totalCount;

    return Scaffold(
      backgroundColor: const Color(0xFFF5EDE3),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF6B4210),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
        onPressed: () {
          TaskFormSheet.show(
            context,
            onSave: (task) {
              provider.addTask(task);
              provider.saveState();
            },
          );
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: _ProgressSummaryCard(
              totalCount: totalCount,
              completedCount: completedCount,
              remainingCount: remainingCount,
              progress: progress,
            ),
          ),
          Expanded(
            child: tasks.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return _DismissibleTaskCard(
                        task: task,
                        onTap: () {
                          TaskFormSheet.show(
                            context,
                            existingTask: task,
                            onSave: (updatedTask) {
                              provider.editTask(updatedTask);
                              provider.saveState();
                            },
                          );
                        },
                        onToggleComplete: (value) {
                          provider.markTaskComplete(task.id, value: value);
                          provider.saveState();
                        },
                        onDelete: () {
                          final deletedTask = task;
                          provider.deleteTask(deletedTask.id);
                          provider.saveState();

                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text('Deleted "${deletedTask.title}"'),
                                backgroundColor: const Color(0xFF6B4210),
                                duration: const Duration(seconds: 4),
                                action: SnackBarAction(
                                  label: 'UNDO',
                                  textColor: const Color(0xFFD4A853),
                                  onPressed: () {
                                    provider.addTask(deletedTask);
                                    provider.saveState();
                                  },
                                ),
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
    return const EmptyStateWidget(
      icon: Icons.checklist,
      title: 'No plan tasks yet',
      message:
          'Add cultural event milestones or personal reminders to track your progress here.',
    );
  }
}

class _ProgressSummaryCard extends StatelessWidget {
  final int totalCount;
  final int completedCount;
  final int remainingCount;
  final double progress;

  const _ProgressSummaryCard({
    required this.totalCount,
    required this.completedCount,
    required this.remainingCount,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: const Color(0xFFD4A853).withValues(alpha: 0.45)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'My Plan Progress',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D1B00),
                  ),
                ),
                Text(
                  '$percent%',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B4210),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: const Color(0xFFF5EDE3),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFF6B4210)),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _SummaryStat(
                    label: 'Total',
                    value: '$totalCount',
                    color: const Color(0xFF2D1B00),
                  ),
                ),
                Expanded(
                  child: _SummaryStat(
                    label: 'Completed',
                    value: '$completedCount',
                    color: Colors.green.shade700,
                  ),
                ),
                Expanded(
                  child: _SummaryStat(
                    label: 'Remaining',
                    value: '$remainingCount',
                    color: const Color(0xFF6B4210),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF4A3728),
          ),
        ),
      ],
    );
  }
}

class _DismissibleTaskCard extends StatelessWidget {
  final TaskMilestone task;
  final VoidCallback onTap;
  final ValueChanged<bool?> onToggleComplete;
  final VoidCallback onDelete;

  const _DismissibleTaskCard({
    required this.task,
    required this.onTap,
    required this.onToggleComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDueDate = DateFormat('MMM d, y').format(task.dueDate);

    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, color: Colors.white),
            SizedBox(width: 6),
            Text(
              'Delete',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      onDismissed: (_) => onDelete(),
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: task.isCompleted
                ? Colors.green.withValues(alpha: 0.35)
                : const Color(0xFF6B4210).withValues(alpha: 0.2),
          ),
        ),
        child: ListTile(
          onTap: onTap,
          leading: Checkbox(
            value: task.isCompleted,
            activeColor: const Color(0xFF6B4210),
            onChanged: onToggleComplete,
          ),
          title: Text(
            task.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: task.isCompleted
                  ? Colors.grey.shade600
                  : const Color(0xFF2D1B00),
              decoration:
                  task.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              task.notes.isNotEmpty
                  ? '$formattedDueDate • ${task.eventName}\n${task.notes}'
                  : '$formattedDueDate • ${task.eventName}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: task.isCompleted
                    ? Colors.grey.shade500
                    : const Color(0xFF4A3728),
                decoration:
                    task.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          isThreeLine: task.notes.isNotEmpty,
        ),
      ),
    );
  }
}
