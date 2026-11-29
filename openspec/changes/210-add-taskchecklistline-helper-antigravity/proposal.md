# Proposal

## Why

The codebase needs a pure helper function that formats a `Task` as a single checklist line (`[x] Title` or `[ ] Title`), with unit tests covering done and pending tasks and exact title preservation.

## What Changes

- `lib/models/task_checklist_line.dart` exports `String taskChecklistLine(Task task)` returning `'[x] <title>'` when `task.done` is true and `'[ ] <title>'` when false.
- `test/task_checklist_line_test.dart` verifies done and pending tasks.

### Out of scope

- Any change to screens, widgets, controllers, or existing tests.

## Capabilities

### New Capabilities
- `task-checklist-line`: Formats a `Task` as a single checklist line reflecting its completion state and preserving its exact title characters.

### Modified Capabilities

## Impact

- New model helper file: `lib/models/task_checklist_line.dart` (depends only on `lib/models/task.dart`).
- New unit test file: `test/task_checklist_line_test.dart`.
- No new dependencies; no changes to screens, widgets, controllers, or existing tests.
