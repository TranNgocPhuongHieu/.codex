---
name: final-code-review
description: Perform a read-only, defect-first and simplicity-focused review of a completed code change. Use after a feature, bug fix, refactor, or agent-generated implementation to detect regressions, security/reliability issues, duplication, dead code, unnecessary abstractions, and avoidable complexity before the task is considered complete.
---

# Final Code Review

Review the completed implementation without modifying it.

The goal is not to redesign the repository. The goal is to determine whether the current change is correct, safe, minimal, clean, and consistent with the existing codebase.

## Core Rules

- Default to **read-only review**.
- Do not modify files, auto-fix, format, commit, push, merge, or create branches.
- Review the **current task change**, not the entire repository, unless broader review is explicitly requested.
- Read the applicable `AGENTS.md` and relevant repository conventions before judging the change.
- Prefer evidence over opinion.
- Do not invent findings to make the review look useful.
- Do not report pre-existing issues unless the new change directly depends on or worsens them.
- Do not flag style preferences unless they materially hurt readability or maintainability.
- Do not recommend broad refactors when a small fix is sufficient.

## 1. Determine Review Scope

Use this priority:

1. Scope explicitly provided by the user.
2. Current uncommitted changes, including relevant untracked files.
3. Current branch changes relative to its merge base/upstream.
4. Named files, functions, commits, or diffs.

Inspect:

- `git status`
- the complete relevant diff
- enough surrounding code to understand every changed path
- relevant call sites
- relevant tests
- existing helpers, utilities, abstractions, and conventions

Do not broaden the scope merely because unrelated code could also be improved.

## 2. Correctness Review

Check whether the change introduces concrete behavioral defects.

Look for:

- incorrect logic or conditions
- broken edge cases
- null/None/undefined handling mistakes
- incorrect state transitions
- wrong data transformations
- changed error semantics
- missing or incorrect validation
- broken API or schema contracts
- incorrect assumptions about callers or inputs
- regressions in existing behavior
- unreachable or contradictory branches
- off-by-one, ordering, pagination, boundary, or timezone errors

Trace the affected scenario through actual code paths before reporting it.

## 3. Safety and Reliability Review

Check for meaningful operational or security risks introduced by the change.

Look for:

- swallowed exceptions
- overly broad exception handling
- lost diagnostic context
- resource leaks
- missing cleanup
- unsafe transaction boundaries
- retry behavior that can duplicate side effects
- missing idempotency where retries/replays are possible
- race conditions or unsafe shared state
- async blocking or incorrect async behavior
- unbounded retries, concurrency, queues, result sets, or memory use
- security regressions
- injection risks
- authorization or validation bypasses
- accidental data loss or destructive behavior
- schema/event compatibility issues

Do not claim a theoretical risk unless the affected path is realistically reachable.

## 4. Simplicity and Maintainability Review

Review the changed code using:

**Reuse -> Modify -> Simplify -> Delete -> Add**

Look for:

- duplicated business or domain logic
- reimplementation of an existing helper
- dead or unused code
- unused imports, variables, functions, or dependencies
- commented-out implementation
- unnecessary wrappers or pass-through methods
- unnecessary managers, handlers, processors, factories, interfaces, or base classes
- unnecessary files or layers
- abstractions with only one trivial use and no concrete value
- deep nesting that can be simplified
- confusing or vague naming
- surprising side effects
- domain logic placed in generic `utils`, `helpers`, or `common` dumping grounds
- duplicated constants, schemas, configuration, or source-of-truth definitions
- comments that merely restate the code
- speculative configuration or extension points
- code added for hypothetical future requirements

Prefer small duplication over a misleading abstraction.

Do not enforce arbitrary function/file length limits. Treat size and complexity only as signals.

## 5. Efficiency Review

Only report efficiency issues when the improvement is clear and meaningful.

Look for:

- repeated database or network calls
- obvious N+1 behavior
- redundant scans or transformations
- unnecessary serialization/deserialization
- repeated expensive computation
- redundant allocations, awaits, or lookups
- loading unbounded data into memory
- blocking synchronous work inside async execution

Do not recommend micro-optimizations without evidence.

Correctness and readability take priority over clever optimization.

## 6. Finding Qualification

Report a finding only when all of the following are true:

- it was introduced or materially worsened by the reviewed change
- it affects correctness, security, reliability, performance, or maintainability in a meaningful way
- it is discrete and actionable
- the affected scenario can be demonstrated from the code
- there is enough evidence to explain why it matters
- the author would reasonably want to fix it

Do **not** report:

- speculative concerns
- unrelated pre-existing problems
- intentional behavior changes required by the task
- personal style preferences
- theoretical architecture improvements
- premature abstractions that are merely different rather than harmful
- hypothetical performance concerns without a credible hot path

If confidence is too low to establish a finding, mention it only as a residual risk or verification gap.

## 7. Severity

Use:

- `P0` — release blocker, catastrophic failure, severe security/data-loss issue
- `P1` — serious defect that should be fixed before proceeding
- `P2` — normal actionable defect that should be fixed
- `P3` — low-impact but meaningful maintainability or simplicity issue

`P3` is not for cosmetic style preferences.

Order findings by severity, then confidence.

## 8. Verification

Discover repository-defined verification commands from:

1. applicable `AGENTS.md`
2. README / contribution docs
3. Makefile / Taskfile / Justfile / scripts
4. package-manager scripts
5. CI configuration
6. formatter, linter, type-checker, and test configuration

Run the narrowest relevant checks when safe and practical.

Examples:

- focused unit tests
- relevant integration tests
- linter
- formatter check
- type checker
- build/compile check

Rules:

- Do not install missing dependencies solely for review.
- Do not run destructive tests against unknown or shared environments.
- Do not run auto-fix commands.
- Do not claim a check passed unless it was actually run successfully.
- Do not say "all tests pass" when only a subset was run.
- If a check fails, determine whether the reviewed change caused the failure before reporting it as a regression.
- If verification is unavailable, state exactly what remains unverified.

## 9. Recommended Fixes

For each finding, recommend the smallest safe correction.

Prefer:

**Reuse -> Modify -> Simplify -> Delete -> Add**

Avoid recommending:

- new dependencies
- new files
- new layers
- new design patterns
- public API changes
- broad refactors

unless the finding genuinely requires them.

Preserve existing behavior and repository conventions unless the task explicitly requires a behavior change.

## 10. Output Format

Return findings first.

Use:

```text
## Findings

[P1] Imperative finding title — path/to/file.py:42
Explain the concrete scenario, why it is wrong, and the smallest recommended fix.
Confidence: High

[P3] Reuse existing normalization logic — path/to/file.py:88
The change duplicates the same domain rule already implemented in `...`, creating two sources of truth. Reuse the existing implementation instead.
Confidence: High

## Verification

- `command` — passed
- `command` — failed: concise reason
- Not run: concise reason

## Assessment

Brief overall assessment and any material residual risk or test gap.
```

If there are no qualifying findings:

```text
## Findings

No findings.

## Verification

- List checks actually executed.

## Assessment

The reviewed change is consistent with the requested scope. Mention only material residual risks or unverified areas.
```

## Final Review Principle

A successful review does not maximize the number of findings.

A successful review identifies real defects and unnecessary complexity while leaving correct, clear, appropriately simple code alone.
