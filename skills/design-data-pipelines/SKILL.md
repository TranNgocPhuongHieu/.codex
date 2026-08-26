---
name: design-data-pipelines
description: Design, implement, review, debug, or optimize batch and streaming data pipelines. Use for ETL, ELT, CDC, Kafka, Spark, Flink, Airflow, dbt, lakehouse, warehouse, data quality, schema evolution, partitioning, replay, backfill, and pipeline reliability tasks.
---

# Design Data Pipelines

Follow the global `AGENTS.md` and repository-specific instructions.

## Workflow

1. Inspect the repository before proposing a design.
   - Identify sources, sinks, schemas, orchestration, processing engines, storage systems, deployment model, tests, and monitoring.
   - Reuse existing conventions and infrastructure before introducing new technology.

2. Define the data contract.
   - Identify event or record identity.
   - Define required fields, nullable fields, types, timestamp semantics, timezone, ownership, and compatibility policy.
   - Define expected volume, throughput, latency, freshness, retention, and recovery objectives.

3. Classify the workload.
   - Determine whether it is batch, micro-batch, streaming, CDC, backfill, or hybrid.
   - Determine ordering, duplicate-delivery, late-data, replay, and consistency requirements.
   - Do not claim exactly-once behavior unless the complete source-to-sink path guarantees it.

4. Design for correctness.
   - Make processing idempotent where retries or replays are possible.
   - Define checkpoint, offset, watermark, retry, dead-letter, and failure-recovery behavior.
   - Do not silently drop malformed records. Quarantine them with diagnostic context.
   - Define schema evolution and backward-compatibility behavior.
   - Preserve raw input when replay or auditability is important.

5. Design for scale.
   - Choose partition keys from access patterns and data distribution.
   - Check for skew, excessive shuffle, repeated scans, small files, unbounded state, and driver-side collection.
   - Estimate resource and storage cost before recommending unnecessary infrastructure.

6. Implement the smallest coherent solution.
   - Keep ingestion, validation, transformation, serving, and orchestration separated.
   - Keep business logic outside orchestration definitions when practical.
   - Make reruns and backfills safe.

7. Verify the pipeline.
   - Test representative data volume and edge cases.
   - Check row counts, duplicates, nulls, schema, freshness, reconciliation totals, and business invariants.
   - Test retries, partial failures, malformed records, restarts, replay, and backfill behavior.
   - Inspect execution plans and runtime metrics before claiming optimization.

## Technology-specific checks

### Kafka and streaming

- Treat ordering as partition-local unless proven otherwise.
- Commit offsets only after required side effects are durable.
- Define partition keys, retention, replication, schema compatibility, retries, and dead-letter handling.
- Monitor consumer lag, throughput, errors, rebalances, and partition skew.

### Spark and distributed processing

- Avoid `collect()`, `toPandas()`, and other driver-side materialization for large data.
- Prefer built-in functions over Python UDFs where practical.
- Cache only reused expensive results and release cached data afterward.
- Broadcast only after verifying size assumptions.
- Evaluate CPU, memory, spill, shuffle, I/O, task duration, and skew before tuning resources.

### Airflow and orchestration

- Keep DAG parsing lightweight.
- Avoid network or database work at module-import time.
- Make tasks idempotent, bounded, observable, and safe to retry.
- Define retry count, timeout, catchup, backfill, and failure behavior explicitly.
- Do not pass large datasets through orchestration metadata.

## Expected output

For design or review tasks, report:

- Current architecture and constraints.
- Proposed data flow.
- Correctness and failure model.
- Schema and compatibility decisions.
- Scaling and partitioning decisions.
- Observability and data-quality checks.
- Backfill, replay, and rollback approach.
- Tests and remaining risks.
