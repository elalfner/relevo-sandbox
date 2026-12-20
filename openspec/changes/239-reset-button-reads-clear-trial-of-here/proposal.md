# Proposal

## Why

The button that resets the counter on the home screen reads `Reset`. For the trial of the web-session path of Relevo it must read `Clear`.

## What Changes

- The label of the button with the key `reset-button` changes from `Reset` to `Clear`.
- The tests that look for the old label are updated to the new one.

Out of scope: any other label, colour or layout of the screen. The key `reset-button` and the behaviour of the button do not change.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `counter-reset`: the requirement "Reset button" names the label `Clear` instead of `Reset`.

## Impact

- `lib/main.dart` (the `Text` of the button) and `test/widget_test.dart` (the test that looks for the label).
- No dependency is added.
