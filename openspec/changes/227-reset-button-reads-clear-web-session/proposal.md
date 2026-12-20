## Why

The button that resets the counter on the home screen reads `Reset`. For the test of the web-session path of Relevo it must read `Clear`.

## What Changes

- The label of the reset button on the home screen changes from `Reset` to `Clear`.
- The key `reset-button` and the behaviour of the button do not change.
- The test that looks for the old label is updated to the new one.

## Capabilities

### New Capabilities

### Modified Capabilities

- `counter-reset`: the label of the reset button is `Clear` instead of `Reset`.

## Impact

- `lib/main.dart`: the text of the button.
- `test/widget_test.dart`: the test that looks for the old label.
- No new dependency. Out of scope: any other label, colour or layout.
