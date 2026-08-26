---
name: plan-complex-change
description: Analyze and plan complex codebase changes before implementation. Use for multi-file changes, architectural changes, migrations, public contract changes, data-impacting work, production-sensitive changes, dependency sequencing, rollout planning, and verification planning.
---

# Plan Complex Change

Follow the global `AGENTS.md`. This skill defines the plan; it does not implement the change unless implementation is explicitly requested afterward.

## Workflow

1. Inspect current reality.
   - Read applicable instructions, architecture docs, relevant configuration, tests, and entrypoints.
   - Trace the affected call flow, data flow, side effects, persistence, integrations, and ownership boundaries.
   - Search for existing patterns and reusable implementations before proposing new ones.

2. Define the outcome.
   - State observable behavior and acceptance criteria.
   - Identify constraints, invariants, compatibility requirements, non-goals, and unresolved assumptions.
   - Distinguish repository evidence from inference.

3. Map impact.
   - Identify affected modules, APIs, schemas, events, database objects, configuration, tests, deployment, and observability.
   - Identify callers and downstream consumers.
   - Surface security, data, migration, reliability, and operational risks.

4. Choose the smallest coherent design.
   - Prefer `Reuse -> Modify -> Simplify -> Delete -> Add`.
   - Follow existing architecture unless the requirement proves it insufficient.
   - Avoid speculative abstractions, dependencies, infrastructure, or future-proofing.
   - Compare alternatives only when there is a meaningful design decision.

5. Sequence the work.
   - Break the change into independently verifiable outcomes.
   - Keep each step focused and reviewable.
   - Order compatibility-sensitive changes safely.
   - Separate migration, backfill, deployment, or irreversible work when needed.
   - Define rollback or recovery points for material risk.

6. Define verification.
   - Specify focused tests and checks that prove each important outcome.
   - Include relevant failure paths, edge cases, compatibility, idempotency, and data-quality checks.
   - Identify what cannot be verified locally.

## Planning Rules

- Do not plan unrelated cleanup.
- Do not invent files, APIs, schemas, or infrastructure not supported by repository evidence or the requirement.
- Do not force a redesign when the existing structure can support the change cleanly.
- Do not turn every small task into a formal architecture exercise.
- Prefer exact affected paths and interfaces when known; do not fabricate precision when they are not.
- A plan must be implementable and verifiable, not merely descriptive.

## Expected Output

Report:

- Current state.
- Goal and acceptance criteria.
- Constraints and non-goals.
- Affected components and contracts.
- Recommended design and rationale.
- Ordered implementation steps.
- Risks, compatibility, migration, and rollback considerations.
- Verification plan.
- Remaining assumptions or unknowns.