# Design

## Context

See `proposal.md` for motivation and scope. `lib/models/task.dart` defines `class Task` with immutable fields `id`, `title` (`String`), `priority` (`TaskPriority`), and `done` (`bool`, default `false`). Pure model helpers live under `lib/models/` (following `lib/models/settings_validation.dart`) with matching unit tests in `test/`.

## Goals / Non-Goals

**Goals:**
- Provide a pure, side-effect-free top-level function `String taskChecklistLine(Task task)` in `lib/models/task_checklist_line.dart`.
- Cover done, pending, and exact title preservation in `test/task_checklist_line_test.dart` using `package:flutter_test/flutter_test.dart`.

**Non-Goals:**
- Modifying `Task`, any UI screen/widget/controller, or any existing test file.
- Adding any new package dependency.

## Decisions

- **Top-level function in `lib/models/task_checklist_line.dart`**: Keeps the helper pure and decoupled from `Task` itself (avoiding edits to `lib/models/task.dart`) and matches the top-level helper style in `lib/models/settings_validation.dart`.
- **Direct string interpolation**: Implement as `'${task.done ? '[x]' : '[ ]'} ${task.title}'` so `task.title` is never trimmed, normalized, or case-changed.
- **Unit test structure**: Place tests in `test/task_checklist_line_test.dart` importing `package:flutter_test/flutter_test.dart`, `package:relevo_sandbox/models/task.dart`, and `package:relevo_sandbox/models/task_checklist_line.dart`.

## Risks / Trade-offs

- Low risk: pure function over two non-null fields (`task.done` and `task.title`) with zero external dependencies.

## Assumptions

- `Task.priority` and `Task.id` do not affect the formatted checklist line output.
## From the issue: Constraints

- C1: No new dependency is added.
- C2: `flutter analyze` and `flutter test` pass, and no `print`, `TODO`, or `debugPrint` is left.

## From the issue: Code pointers

- `lib/models/task.dart`: defines `class Task` with `title` and `done`.
