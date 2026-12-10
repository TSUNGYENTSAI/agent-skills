# Minimal repo-owned engineering contract

Use existing README/architecture guide/AGENTS.md plus source and CI. Avoid a duplicate registry.

## Operating model and guarantee boundary

Record only decisions that affect implementation or verification; use existing project guidance rather than creating a parallel contract.

- Supported users, entrypoints and execution conditions (including concurrency, persistence and recovery when relevant).
- Trust assumptions: input ownership, mutation and external boundaries. Distinguish assumptions from requirements to enforce them.
- Required guarantees: domain behavior, invariants, failure semantics, applicable safety/security obligations and external contracts.
- Explicit non-guarantees: deliberately unsupported usage, integrity, availability, compatibility or recovery where relevant.
- Validation ownership: input checks at real trust boundaries, necessary internal invariants and appropriate output evaluation.

Do not implement or test excluded guarantees by default. Revisit the contract when supported usage, risks, consumer obligations or requirements change. Missing documentation is not permission to ignore a material safety, security or correctness risk.

## Architecture (only what is not mechanically discoverable)
- Core domain capabilities and decision owners: actual symbols/paths.
- Canonical extension paths and a small working example for each important capability.
- Allowed dependencies and meaningful forbidden imports (enforced if deterministic).
- Externally consumed interfaces, persisted formats and cross-repo limits.

## Verification entrypoint
- How to build/run/doctor the actual app/service/model/simulator.
- Fast local check; CI gates; meaningful end-to-end or domain proof.
- Feature map or benchmark scenarios only when needed; evidence retention location.

## Evolution and lifecycle
- How to move consumers off deprecated APIs and retire old entrypoints.
- Where disposable experiments/raw output belong.
- Which changes require explicit architecture review rather than automatic approval.

## Policy exceptions
- Required comments/docstrings and external protocol/safety constraints.
- Cases where a separate observer, harness or independent evaluator is essential and not a duplicated decision.

## One example of a good MR
- New behavior and expected failure/success evidence.
- Updated canonical path (not a parallel path).
- Tests/evidence artifact pointers.
- Architecture delta or none; remaining unverified areas.
