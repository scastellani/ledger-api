# 0002: Config from the environment; fail closed without secrets
- Status: Accepted (inherited from the golden path, pipeline-v1.0.0)
- Date: 2026-12-07

## Context
New services start secure by default. This decision comes from the platform; the full reasoning is in
[platform ADR 0002-config-from-environment-fail-closed.md](https://github.com/scastellani/security-platform/blob/main/docs/adr/0002-config-from-environment-fail-closed.md).

## Decision
All config comes from environment variables. With `APP_ENV=prod` and no `API_TOKEN`, the service refuses to start.

## Consequences
To change this for ledger-api, write a new ADR here that supersedes this one and get a security
owner's review. Don't change it in passing.
