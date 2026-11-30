## Context

`lib/models/task.dart` defines `enum TaskPriority { high, medium, low }`. The helper lives beside it as a top-level function.

## Decisions

- A top-level function with a switch expression without a default branch, so the Dart analyzer rejects a missing case.
- Imports `task.dart` and nothing else. No new dependency.

## Assumptions

- The labels are English and not localised, as in the rest of the app.
- The helper does not need to be used by any screen in this change.
## From the issue: Constraints

- C1: No new dependency is added.
- C2: `flutter analyze` and `flutter test` pass, and no `print`, `TODO`, or `debugPrint` is left.

## From the issue: Code pointers

- `lib/models/task.dart`: defines `enum TaskPriority { high, medium, low }`.
