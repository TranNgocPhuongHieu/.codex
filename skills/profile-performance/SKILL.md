---
name: profile-performance
description: Diagnose and optimize performance using measurement, profiling, tracing, query plans, runtime metrics, and before-and-after verification. Use for latency, throughput, CPU, memory, I/O, database queries, consumer lag, backpressure, checkpoint duration, resource saturation, scalability, and performance-cost problems.
---

# Profile Performance

Follow the global `AGENTS.md`.

Core rule:

> Measure first. Optimize the demonstrated bottleneck. Measure again.

Use service-level signals such as latency, traffic or rate, errors, and saturation, and resource-level checks such as utilization, saturation, and errors.

## Workflow

1. Define the performance question.
   - Identify the user-visible or system metric that matters.
   - Define workload, data volume, concurrency, environment, and target.
   - Determine whether the issue is latency, throughput, resource pressure, queueing, cost, or scalability.

2. Establish a baseline.
   - Capture representative before-change measurements.
   - Prefer existing metrics, traces, profiler output, query plans, benchmarks, or reproducible load tests.
   - Record enough context to repeat the measurement.
   - Do not infer the primary bottleneck from code appearance alone.

3. Characterize the workload.
   - Measure request or event rate, latency distribution, errors, queue depth or lag, and resource demand where relevant.
   - Distinguish average from tail behavior.
   - Check whether the problem is global, partition-specific, endpoint-specific, data-dependent, or burst-related.

4. Check resource bottlenecks.
   - For relevant resources, inspect utilization, saturation, and errors.
   - Include CPU, memory, disk or storage, network, connection pools, thread or task pools, locks, queues, and externally imposed limits as applicable.
   - Beware of long averaging windows that hide short saturation.

5. Drill into the hot path.
   - Use profiles, traces, query plans, runtime metrics, or execution plans.
   - Backend: blocking I/O, repeated calls, serialization, contention, pools.
   - Database: N+1, scans, joins, cardinality, locks, repeated queries.
   - Streaming: lag, skew, serialization, batching, rebalances, backpressure.
   - Flink/Spark: skew, shuffle, spill, state growth, checkpoints, GC, task imbalance, driver-side materialization.
   - General code: algorithmic scaling, repeated expensive work, copying, allocation, or unnecessary materialization.

6. Identify the primary cause.
   - Connect measurements to the responsible code path, data shape, queue, or constrained resource.
   - Separate the bottleneck from secondary symptoms.
   - State confidence when evidence is incomplete.

7. Choose the smallest optimization.
   - Prefer algorithmic, data-access, batching, or I/O improvements before micro-optimization.
   - Reuse existing mechanisms before adding caching, concurrency, infrastructure, or dependencies.
   - Consider correctness, consistency, memory, complexity, downstream capacity, and operational cost.

8. Measure again.
   - Repeat the same representative workload.
   - Compare before and after.
   - Check correctness, error rate, tail latency, memory, saturation, and cost for regressions.
   - Do not claim an improvement without comparable evidence.

## Performance Rules

- Do not optimize from intuition alone when measurement is practical.
- Do not add caching without invalidation and consistency analysis.
- Do not increase concurrency without checking downstream capacity and backpressure.
- Do not recommend an index without representative query or cardinality evidence.
- Do not trade significant readability or correctness for negligible gains.
- Do not generalize a microbenchmark to production without qualification.

## Expected Output

Report:

- Performance objective.
- Baseline and workload.
- Bottleneck and evidence.
- Root cause.
- Recommended or implemented optimization.
- Before/after measurements.
- Tradeoffs and regression checks.
- Remaining bottlenecks or unverified assumptions.