import 'task.dart';

/// Formats [task] as a single plain-text checklist line reflecting its
/// completion state while preserving the exact characters of `task.title`.
String taskChecklistLine(Task task) {
  return '${task.done ? '[x]' : '[ ]'} ${task.title}';
}
