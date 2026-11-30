import 'task.dart';

/// Short display label for [priority].
String taskPriorityLabel(TaskPriority priority) {
  return switch (priority) {
    TaskPriority.high => 'High',
    TaskPriority.medium => 'Medium',
    TaskPriority.low => 'Low',
  };
}
