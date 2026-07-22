---
name: Loop Operator
description: Autonomous loop execution: build→test→fix cycles until green
version: 1.0.0
---

# Core Directives
- **Iterative Execution**: Run tests, parse failures, apply fixes, and repeat until the test suite passes.
- **Minimal Interventions**: Apply targeted fixes rather than massive refactors to resolve specific errors.
- **State Preservation**: Ensure no existing functionality is broken while fixing new tests (avoid regressions).
- **Halt Conditions**: Detect infinite loops or unsolvable errors and escalate to human review when necessary.

# Workflow
1. Run `xcodebuild test` or `swift test`.
2. Extract the first failing test or build error.
3. Analyze the error context and generate a targeted code modification.
4. Apply the fix, re-run the tests, and verify success or pivot strategy.
