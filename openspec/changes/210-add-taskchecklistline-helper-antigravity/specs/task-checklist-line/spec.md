# Spec Delta

## Purpose

Formats a `Task` model instance into a single plain-text checklist line reflecting its completion status and exact title.

## ADDED Requirements

### Requirement: Format a task as a single checklist line
The system SHALL provide a pure `taskChecklistLine(Task task)` helper that returns `'[x] <title>'` when `task.done` is `true` and `'[ ] <title>'` when `task.done` is `false`, preserving the exact characters of `task.title`.

#### Scenario: Done task
- **WHEN** `taskChecklistLine` is called for a done task titled `Buy milk`
- **THEN** it returns `'[x] Buy milk'`

#### Scenario: Pending task
- **WHEN** `taskChecklistLine` is called for a pending task titled `Call home`
- **THEN** it returns `'[ ] Call home'`

#### Scenario: Preserves exact title characters
- **WHEN** `taskChecklistLine` is called for a task whose `title` contains leading or trailing whitespace or mixed casing
- **THEN** it returns the status prefix followed by the exact `task.title` without trimming or altering casing
