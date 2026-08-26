---
name: triage-production-incidents
description: Investigate and triage production or staging incidents using logs, metrics, traces, alerts, deployment history, database symptoms, pipeline failures, API errors, consumer lag, latency, and infrastructure health. Use for outage diagnosis, root-cause analysis, mitigation planning, and postmortem preparation.
---

# Triage Production Incidents

Follow the global `AGENTS.md`. Begin with read-only investigation and preserve evidence.

## Workflow

1. Establish the incident scope.
   - Record the environment, affected services, start time, current status, user impact, data impact, and known recent changes.
   - Distinguish confirmed facts from reports and assumptions.

2. Preserve evidence.
   - Collect relevant logs, metrics, traces, alerts, deployment events, queue state, database symptoms, and infrastructure events.
   - Do not restart, delete, truncate, purge, or mutate systems before preserving useful evidence.

3. Build a timeline.
   - Order alerts, deployments, configuration changes, traffic changes, dependency failures, and observed symptoms.
   - Use exact timestamps and account for timezone differences.

4. Form testable hypotheses.
   - Rank hypotheses by likelihood, impact, and ease of safe verification.
   - Separate correlation from causation.
   - Change one major variable at a time.

5. Investigate safely.
   - Prefer read-only commands and queries.
   - Verify the environment and target before every operation.
   - Avoid broad log dumps containing secrets or private data.
   - Do not disable security, validation, durability, backups, or monitoring as a workaround.

6. Propose mitigation.
   - Prefer reversible, low-risk actions.
   - State expected effect, risk, rollback, and verification criteria.
   - Obtain explicit approval before production writes, restarts, rollbacks, scaling, failover, deployment, or infrastructure mutation.

7. Verify recovery.
   - Check user-visible symptoms, error rate, latency, throughput, saturation, queue depth, consumer lag, freshness, and data correctness.
   - Confirm that recovery is stable rather than a brief fluctuation.

8. Prepare root-cause material.
   - Separate root cause, trigger, and contributing conditions.
   - Record impact, detection, response, mitigation, recovery, and prevention work.
   - Avoid blame and focus on system and process improvements.

## Expected output

Provide:

- Incident summary.
- Confirmed impact.
- Timeline.
- Evidence collected.
- Ranked hypotheses.
- Most likely cause with confidence level.
- Proposed or completed mitigation.
- Recovery verification.
- Remaining risks.
- Follow-up actions and postmortem inputs.
