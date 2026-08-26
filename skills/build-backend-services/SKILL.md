---
name: build-backend-services
description: Design, implement, review, debug, or test backend services and APIs. Use for FastAPI, Django, Flask, Node.js, TypeScript, NestJS, Express, REST, asynchronous workers, authentication, authorization, database access, transactions, integrations, and API reliability tasks.
---

# Build Backend Services

Follow the global `AGENTS.md` and existing repository architecture.

## Workflow

1. Inspect the service.
   - Identify framework, entrypoints, routing, service layers, persistence, schemas, authentication, tests, configuration, and deployment.
   - Search for an existing implementation pattern before adding a new abstraction.

2. Define observable behavior.
   - Specify request, response, status codes, validation, errors, side effects, compatibility, and authorization.
   - Preserve existing public contracts unless a breaking change is explicitly required.

3. Keep responsibilities separated.
   - Transport handles protocol concerns.
   - Validation handles untrusted input.
   - Business logic handles domain decisions.
   - Persistence handles database interaction.
   - Integration clients handle external services.

4. Implement reliability.
   - Set explicit dependency timeouts.
   - Retry only transient failures.
   - Use bounded retries and backoff.
   - Never retry non-idempotent writes without an idempotency mechanism.
   - Handle cancellation and resource cleanup.
   - Preserve diagnostic context without exposing internal details to clients.

5. Implement data safety.
   - Use explicit transaction boundaries.
   - Enforce tenant and object-level authorization.
   - Avoid N+1 queries and unbounded result sets.
   - Paginate potentially large responses.
   - Keep external side effects consistent with transaction outcomes.

6. Implement security.
   - Validate all external input at runtime.
   - Do not expose stack traces, credentials, internal tokens, or private implementation details.
   - Protect against injection, path traversal, unsafe redirects, SSRF, and insecure serialization.
   - Keep authentication and authorization checks separate and explicit.

7. Test.
   - Add unit tests for domain behavior.
   - Add integration or contract tests for changed API behavior.
   - Test invalid input, missing authorization, dependency failure, timeout, retry, duplicate request, and transaction rollback.
   - Update OpenAPI schemas, examples, and client contracts when needed.

## Python checks

- Use clear type hints for non-trivial interfaces.
- Do not block an async event loop with synchronous I/O or CPU-heavy work.
- Use context managers for sessions, files, connections, and transactions.
- Catch specific exceptions.
- Avoid mutable default arguments and import-time side effects.

## JavaScript and TypeScript checks

- Preserve strict typing and avoid unnecessary `any`.
- Validate runtime input even when static types exist.
- Handle promise rejection and asynchronous cleanup.
- Preserve the project’s ESM/CommonJS and package-manager conventions.
- Keep server-only and browser-only code separated.

## Expected output

Report:

- Contract and behavior changed.
- Authorization and validation decisions.
- Transaction and idempotency behavior.
- Error, timeout, and retry behavior.
- Tests executed.
- Compatibility concerns and remaining risks.
