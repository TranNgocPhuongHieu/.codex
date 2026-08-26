---
name: debug-root-cause
description: Diagnose bugs and failures by reproducing behavior, tracing execution and data flow, testing hypotheses, identifying root causes, and designing minimal verified fixes. Use for failing tests, build failures, crashes, incorrect output, race conditions, integration failures, and unexpected application behavior.
---

# Debug Root Cause

Follow the global `AGENTS.md`.

Core rule:

> No fix before root-cause investigation.

## Workflow

1. Define the failure.
   - Capture expected behavior, actual behavior, exact error output, environment, and triggering input.
   - Read the complete relevant error and stack trace.
   - Separate confirmed facts from assumptions.

2. Reproduce.
   - Find the narrowest reliable reproduction when practical.
   - Determine whether the failure is deterministic, intermittent, environment-specific, or data-dependent.
   - If it cannot be reproduced, gather more evidence instead of guessing.

3. Inspect recent and relevant changes.
   - Check the relevant diff, commits, dependency changes, configuration changes, and environment differences.
   - Do not assume the most recent change is causal without evidence.

4. Trace the failing path.
   - Follow the execution and data flow from input to failure.
   - At component boundaries, verify what enters, what leaves, relevant state, and configuration.
   - Use focused logs, tests, debugger output, queries, or traces when needed.

5. Form and test hypotheses.
   - Rank plausible causes.
   - Change or test one meaningful variable at a time.
   - Eliminate hypotheses with evidence.
   - Do not stack speculative fixes.

6. Establish root cause.
   - Identify the exact condition that produces the failure.
   - Separate root cause, trigger, and contributing conditions.
   - State confidence and missing evidence.

7. Design the smallest fix.
   - Fix the cause, not only the symptom.
   - Prefer `Reuse -> Modify -> Simplify -> Delete -> Add`.
   - Preserve unrelated behavior and contracts.
   - Avoid speculative retries, fallbacks, guards, or refactors.

8. Verify.
   - Run the original reproduction.
   - Run focused regression checks.
   - Test important boundaries and failure paths.
   - Never claim a check succeeded unless it actually ran successfully.

## Anti-Patterns

Do not:

- add broad `try/except` merely to suppress an error
- add sleeps or retries without proving a transient failure
- add null checks everywhere without identifying why invalid state exists
- weaken or rewrite tests merely to make them pass
- rewrite a subsystem while the cause remains unknown
- confuse correlation with causation
- declare a root cause that the evidence does not support

## Expected Output

Report:

- Failure and reproduction.
- Evidence collected.
- Root cause, or ranked hypotheses if not yet proven.
- Smallest recommended or implemented fix.
- Regression risk.
- Verification executed.
- Remaining uncertainty.