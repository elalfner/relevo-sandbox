## ADDED Requirements

### Requirement: Task priority display label
The system SHALL provide `taskPriorityLabel(TaskPriority priority)` returning a short display label for every `TaskPriority` value, handled exhaustively in a switch expression.

#### Scenario: High priority
- **WHEN** `taskPriorityLabel(TaskPriority.high)` is called
- **THEN** it returns `'High'`

#### Scenario: Medium priority
- **WHEN** `taskPriorityLabel(TaskPriority.medium)` is called
- **THEN** it returns `'Medium'`

#### Scenario: Low priority
- **WHEN** `taskPriorityLabel(TaskPriority.low)` is called
- **THEN** it returns `'Low'`

#### Scenario: Every priority is covered
- **WHEN** a new value is added to `TaskPriority`
- **THEN** the helper fails to compile until the new value is handled
