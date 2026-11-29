# Tasks

## 1. Implement taskChecklistLine helper and unit tests

- [ ] 1.1 Create `lib/models/task_checklist_line.dart` exporting `String taskChecklistLine(Task task)` returning `'[x] <title>'` when `task.done` is `true` and `'[ ] <title>'` when `task.done` is `false` without trimming or altering `task.title`, and verify `flutter analyze --no-pub` passes with no warnings.
- [ ] 1.2 Create `test/task_checklist_line_test.dart` covering a done task (`Buy milk` -> `'[x] Buy milk'`), a pending task (`Call home` -> `'[ ] Call home'`), and exact preservation of `task.title` characters (leading/trailing spaces and mixed casing), and verify `flutter test --reporter=compact --no-pub` passes.
