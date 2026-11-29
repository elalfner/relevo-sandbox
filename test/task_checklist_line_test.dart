import 'package:flutter_test/flutter_test.dart';

import 'package:relevo_sandbox/models/task.dart';
import 'package:relevo_sandbox/models/task_checklist_line.dart';

void main() {
  group('taskChecklistLine', () {
    test('formats a done task with [x] prefix', () {
      const task = Task(
        id: 1,
        title: 'Buy milk',
        priority: TaskPriority.medium,
        done: true,
      );

      expect(taskChecklistLine(task), '[x] Buy milk');
    });

    test('formats a pending task with [ ] prefix', () {
      const task = Task(
        id: 2,
        title: 'Call home',
        priority: TaskPriority.high,
        done: false,
      );

      expect(taskChecklistLine(task), '[ ] Call home');
    });

    test('preserves leading/trailing spaces and mixed casing in title', () {
      const pendingTask = Task(
        id: 3,
        title: '  Review PR #42  ',
        priority: TaskPriority.low,
        done: false,
      );
      const doneTask = Task(
        id: 4,
        title: '  Deploy iOS & Android  ',
        priority: TaskPriority.high,
        done: true,
      );

      expect(taskChecklistLine(pendingTask), '[ ]   Review PR #42  ');
      expect(taskChecklistLine(doneTask), '[x]   Deploy iOS & Android  ');
    });
  });
}
