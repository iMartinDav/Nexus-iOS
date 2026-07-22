# Testing Rules

## Test-Driven Development
- Write tests to define requirements before or alongside implementation.
- Focus on testing behavior and state changes, not implementation details.

## Coverage Requirements
- Maintain a minimum of 80% code coverage for all business logic and reducers.
- View models and complex UI logic must be unit tested.

## Snapshot Testing
- Use snapshot tests for critical UI components to prevent visual regressions.
- Always run snapshot tests on a consistent simulator environment (e.g., iPhone 15 Pro, iOS 17).
- Update snapshots intentionally and commit the changes during PRs.

## Test Naming
- Use descriptive test names indicating the scenario and expected outcome: `test_loginSuccess_updatesStateToAuthenticated`.
