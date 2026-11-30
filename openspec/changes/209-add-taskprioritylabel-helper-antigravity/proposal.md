# Proposal

## Why

Screens will need a short display label for a `TaskPriority`. A pure helper keeps that mapping in one tested place.

## What Changes

- Add `taskPriorityLabel(TaskPriority)` in `lib/models/task_priority_label.dart`, returning `'High'`, `'Medium'` or `'Low'`.
- Add `test/task_priority_label_test.dart` covering every enum value.
- No change to screens, widgets, controllers or existing tests.

## Capabilities

### New Capabilities
- `task-priority-label`: display label for a task priority.

### Modified Capabilities

## Impact

- New files `lib/models/task_priority_label.dart` and `test/task_priority_label_test.dart`.
- No new dependency. `lib/models/task.dart` is only read.
