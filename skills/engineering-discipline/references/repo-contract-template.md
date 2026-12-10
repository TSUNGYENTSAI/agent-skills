# Minimal repository-owned engineering contract

Use existing README, AGENTS.md, architecture documents, code and CI as authority. Record only decisions that materially affect implementation or verification.

- **Operating model:** supported users, entrypoints, execution conditions and external obligations.
- **Guarantees and assumptions:** required behavior, invariants, failure semantics, trusted inputs and ownership/mutation assumptions. Explicitly exclude unsupported integrity, compatibility, recovery or availability guarantees where relevant.
- **Architecture:** decision owners, allowed dependencies, extension points, external interfaces and persisted formats.
- **Validation:** real trust boundaries, necessary internal invariants, independent output evaluation when required, and existing executable checks/CI gates.
- **Evolution:** consumer migration, obsolete paths, material decisions requiring authorization, and evidence retention if needed.

An assumption need not be a runtime check. Do not silently expand or weaken guarantees; revisit them when usage, risks or obligations change. Missing documentation is not permission to ignore material correctness, security or safety risks.
