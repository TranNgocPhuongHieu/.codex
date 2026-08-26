---
name: security-audit
description: Audit application, API, data, AI, agent, and infrastructure security using evidence-based threat and control analysis. Use for authentication, authorization, trust boundaries, secrets, injection, SSRF, data exposure, prompt injection, tool permissions, insecure configuration, and exploitable security weaknesses.
---

# Security Audit

Follow the global `AGENTS.md`. Default to read-only analysis.

Use OWASP ASVS as the application-control baseline, OWASP Top 10 for common application risk prioritization, and current OWASP GenAI guidance when AI or agentic components are in scope.

## Workflow

1. Define scope and trust boundaries.
   - Identify entrypoints, identities, roles, privileges, sensitive data, external systems, and attacker-controlled input.
   - Identify authentication, authorization, tenancy, approval, and tool-execution boundaries.
   - Keep the audit within the requested scope.

2. Map attack surfaces.
   - Requests and APIs.
   - Files, paths, uploads, and parsers.
   - Database and query construction.
   - Shell/process execution.
   - URLs and outbound network calls.
   - Serialization and deserialization.
   - Queues, events, workers, and webhooks.
   - Secrets and credentials.
   - CI/CD, containers, and infrastructure.
   - AI prompts, retrieved content, embeddings, model output, tools, memory, and multi-agent boundaries.

3. Review security controls.
   - Authentication and session handling.
   - Object-, role-, and tenant-level authorization.
   - Input validation and normalization.
   - Output handling and encoding.
   - Least privilege.
   - Secret lifecycle and exposure.
   - Transport and cryptographic controls.
   - Audit logging without sensitive-data leakage.
   - Resource and abuse limits where relevant.
   - Human approval for destructive or high-impact agent actions.

4. Hunt concrete vulnerabilities.
   - Broken access control.
   - Injection.
   - SSRF and unsafe redirects.
   - Path traversal.
   - Unsafe deserialization.
   - Security misconfiguration.
   - Credential or sensitive-data exposure.
   - Supply-chain and integrity weaknesses.
   - Missing origin/signature validation.
   - Insecure exceptional-condition handling.
   - Prompt injection.
   - Improper model-output handling.
   - Excessive agency or permissions.
   - Unauthorized retrieval or tool use.
   - Vector/embedding and memory poisoning risks.
   - Unbounded AI resource consumption.

5. Qualify findings.
   - Require a realistic attack path or concrete unsafe condition.
   - Identify prerequisites and affected boundary.
   - Separate exploitable vulnerabilities from defense-in-depth suggestions.
   - Do not inflate severity or report theoretical issues as proven vulnerabilities.

6. Recommend remediation.
   - Prefer the smallest effective control.
   - Fix the trust boundary closest to the source.
   - Preserve least privilege and defense in depth.
   - Never recommend disabling authentication, authorization, TLS, validation, sandboxing, signatures, or other security controls as a shortcut.

## Severity

- `Critical` — severe compromise, destructive unauthorized action, or major sensitive-data exposure is realistically achievable.
- `High` — practical exploit with major confidentiality, integrity, or availability impact.
- `Medium` — meaningful weakness requiring realistic prerequisites.
- `Low` — limited impact or defense-in-depth improvement.

## Expected Output

For each finding:

- Severity.
- Location.
- Attack path or failure scenario.
- Evidence.
- Impact.
- Smallest remediation.
- Confidence.

Also report:

- Scope reviewed.
- Important controls observed.
- Areas not verified.
- Residual risks.

If no qualifying vulnerabilities are found, say so explicitly.