---
name: review-database-changes
description: Design, implement, review, or optimize database schemas, SQL queries, indexes, migrations, and backfills. Use for PostgreSQL, MySQL, SQL Server, warehouse SQL, query plans, schema evolution, locking, transactions, data correction, and zero-downtime migration tasks.
---

# Review Database Changes

Follow the global `AGENTS.md` and default to read-only analysis.

## Workflow

1. Discover the database context.
   - Identify database engine and version.
   - Identify migration framework, ORM, schema ownership, replication, deployment style, and production constraints.
   - Inspect existing schema, constraints, indexes, query patterns, and migrations.

2. Classify the requested change.
   - Query correction or optimization.
   - Index change.
   - Additive schema migration.
   - Breaking schema migration.
   - Data correction or backfill.
   - Constraint or type change.

3. Analyze correctness.
   - Check null behavior, uniqueness, foreign keys, defaults, timestamps, timezones, collation, and numeric precision.
   - Check transaction boundaries and concurrent-write behavior.
   - Preserve backward compatibility during rolling deployments where required.

4. Analyze operational risk.
   - Consider table locks, table rewrites, index-build behavior, replication lag, transaction duration, disk growth, and rollback.
   - Separate large backfills from schema changes when this lowers risk.
   - Prefer expand-and-contract for breaking changes.

5. Review SQL.
   - Use parameterized queries for untrusted values.
   - Avoid accidental Cartesian joins and unbounded scans.
   - Avoid `SELECT *` in stable production interfaces.
   - Make ordering deterministic when ordering matters.
   - Check N+1 behavior and repeated queries.
   - Inspect query plans and representative cardinality before recommending an index.

6. Design safe migrations.
   - Make migrations deterministic and reviewable.
   - Define deployment order across old and new application versions.
   - Define forward, rollback, and recovery paths.
   - Never assume a migration is reversible when data has been removed or transformed.

7. Design safe backfills.
   - Use bounded batches.
   - Add checkpoints and resumability.
   - Throttle based on database load.
   - Avoid long-running transactions.
   - Reconcile counts, checksums, uniqueness, and business totals afterward.

8. Verify.
   - Run migrations against an isolated or development environment when available.
   - Test both old and new application behavior during compatibility windows.
   - Validate execution plans, locks, row counts, constraints, and representative performance.
   - State clearly when production behavior remains unverified.

## Prohibited without explicit authorization

- Production writes.
- `DROP` or `TRUNCATE`.
- Unbounded `DELETE` or `UPDATE`.
- Destructive type changes.
- Manual changes to migration history.
- Long-running production backfills.
- Manual editing of database or infrastructure state.

## Expected output

Report:

- Change classification.
- Correctness concerns.
- Locking and performance risks.
- Forward migration steps.
- Compatibility and deployment sequence.
- Rollback or recovery strategy.
- Verification queries and acceptance criteria.
