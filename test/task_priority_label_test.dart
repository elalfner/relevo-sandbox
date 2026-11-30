import 'package:flutter_test/flutter_test.dart';

import 'package:relevo_sandbox/models/task.dart';
import 'package:relevo_sandbox/models/task_priority_label.dart';

void main() {
  group('taskPriorityLabel', () {
    test('high priority is High', () {
      expect(taskPriorityLabel(TaskPriority.high), 'High');
    });

    test('medium priority is Medium', () {
      expect(taskPriorityLabel(TaskPriority.medium), 'Medium');
    });

    test('low priority is Low', () {
      expect(taskPriorityLabel(TaskPriority.low), 'Low');
    });

    test('every priority has a non-empty label', () {
      for (final priority in TaskPriority.values) {
        expect(taskPriorityLabel(priority), isNotEmpty);
      }
    });
  });
}
