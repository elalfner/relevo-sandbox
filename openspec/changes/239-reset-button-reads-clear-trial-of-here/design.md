# Design

## Context

The label of the reset button is the `Text('Reset')` child of the button with the key `reset-button` in `lib/main.dart`. One test in `test/widget_test.dart` looks for that text.

## Decisions

- Change only the string of the `Text`. The key, the handler and the position stay as they are.
- Update the test that looks for `Reset` so that it looks for `Clear`. The other tests find the button by its key and need no change.

## Assumptions

- No other screen or test shows the old label.
## From the issue: Constraints

- C1: no new dependency is added.
- C2: `flutter analyze` and `flutter test` pass, and no `print`, `TODO` or `debugPrint` is left.
- C3: the tests that look for the old label are updated to the new one.

## From the issue: Code pointers

- `a`: lib/main.dart
- `b`: test/widget_test.dart
