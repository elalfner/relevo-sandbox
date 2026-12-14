# Proposal

## Why

The button that resets the counter on the home screen must read `Restart` instead of `Reset`.

## What Changes

- The label of the button with the key `reset-button` becomes `Restart`.
- The tests that look for the old label are updated to the new one.
- The key and the behaviour of the button do not change.

## Capabilities

### New Capabilities

### Modified Capabilities
- `counter-reset`: the label of the reset button changes from "Reset" to "Restart".

## Impact

`lib/main.dart` (one string) and `test/widget_test.dart`. No dependency is added. Out of scope: any other label, colour or layout.
