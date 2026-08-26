---
name: operate-infrastructure
description: Design, review, validate, troubleshoot, or safely modify infrastructure and delivery configuration. Use for Docker, Kubernetes, Terraform, CI/CD, GitHub Actions, cloud resources, secrets, deployment plans, observability, scaling, and infrastructure reliability tasks.
---

# Operate Infrastructure

Follow the global `AGENTS.md`. Default to read-only inspection.

## Workflow

1. Identify the exact target.
   - Verify account, environment, cluster, context, namespace, region, workspace, repository, and branch.
   - Do not assume the currently selected target is safe.

2. Inspect before modifying.
   - Read current configuration, state references, variables, deployment files, policies, and CI workflows.
   - Check repository status and preserve unrelated changes.
   - Identify whether the environment is local, development, staging, shared, or production.

3. Produce a proposed change.
   - Keep the change minimal and reviewable.
   - Explain resource replacement, downtime, data loss, IAM, networking, quota, cost, and security impact.
   - Define rollback and recovery before high-risk changes.

4. Validate without applying.
   - Render generated configuration where applicable.
   - Inspect the diff or plan.
   - Run formatter, syntax validation, policy checks, and repository-defined tests.
   - Do not treat validation as proof that a production rollout will succeed.

5. Apply only with explicit authorization.
   - Never deploy, apply, destroy, scale, restart, replace, or mutate production implicitly.
   - Reverify the target immediately before an authorized write.
   - Verify rollout health and capture evidence afterward.

## Docker checks

- Use trusted and appropriately pinned base images.
- Prefer minimal and multi-stage builds when useful.
- Do not bake credentials into layers or build arguments.
- Run as non-root where practical.
- Keep build context small.
- Handle signals and graceful shutdown correctly.
- Validate Compose configuration before completion.

## Kubernetes checks

- Verify context and namespace before every write.
- Review rendered manifests and diffs.
- Define resource requests, limits, probes, rollout, disruption, and autoscaling intentionally.
- Avoid privileged containers, host mounts, host networking, and broad RBAC without justification.
- Use approved secret management.
- Never use an admin kubeconfig merely for convenience.

## Terraform checks

- Run formatting and validation.
- Review the plan before apply.
- Never accept destructive replacement without explicit approval.
- Never edit remote state manually.
- Keep secrets out of variables, state, outputs, plans, and logs.
- Pin providers and modules according to repository policy.
- Use imports, moved blocks, and state operations only with a documented migration plan.

## CI/CD checks

- Use least privilege.
- Keep build, test, security, artifact, and deployment stages explicit.
- Never expose secrets to untrusted pull requests.
- Pin third-party actions according to repository policy.
- Keep deployments repeatable, observable, and rollback-capable.

## Expected output

Report:

- Verified target.
- Proposed configuration change.
- Plan or diff summary.
- Security, cost, downtime, and replacement impact.
- Validation performed.
- Rollback strategy.
- Actions that still require explicit authorization.
