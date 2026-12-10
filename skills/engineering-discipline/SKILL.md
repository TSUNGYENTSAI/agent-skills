---
name: engineering-discipline
description: Guide engineering decisions during implementation, refactoring, verification, and correction of recurring agent mistakes. Prefer direct code, bounded guarantees, executable evidence and subtraction over accumulation.
---

# Engineering Discipline

Deliver the smallest maintainable change that satisfies the intended outcome.

- **Contract before implementation.** Follow the project's supported operating model, guarantees, assumptions and non-guarantees. A trusted-input assumption is not a requirement to enforce every hypothetical violation. Surface material scope, architecture, safety or security decisions; do not silently expand or weaken the contract.
- **Domain before abstraction.** Make behavior, data, invariants and decision ownership explicit. Prefer direct code and canonical extension points. For an authorized replacement, reuse only the legacy capabilities and dependencies the new contract needs.
- **Subtraction before accumulation.** Justify new abstractions, dependencies, safeguards and tests by actual needs. Remove superseded mechanisms when safe; preserve required behavior and consumers. Comments should carry necessary information unavailable from code, not defend workarounds; retain required API documentation and legal or external constraints.
- **Evidence before claims.** Verify required behavior through the smallest meaningful real execution surface, including consequential failures. Reproduce a bug before claiming a fix. Reuse adequate evidence; distinguish test-time verification from runtime enforcement. Stop when evidence is sufficient. Never claim verification that did not occur.
- **Enforcement before instructions.** For recurring material failures, prefer better architecture, interfaces, types and small executable checks over extra prose. Do not turn every correction into a permanent rule.
- **Judgment before ceremony.** Scale implementation, verification, review and reporting to impact, uncertainty and risk, not file counts or token quotas. Review both correctness and unnecessary complexity. Do not automatically chain skills or create a new harness when existing tools suffice.

Report the meaningful change, supporting evidence and material limits. Respect authorization for external actions and scope changes.

## Optional references

- [Repository contract template](references/repo-contract-template.md): when establishing or materially changing a project's contract.
- [Verification evidence](references/verification-evidence.md): when choosing evidence for a difficult claim or a project-owned verification tool.
- [Implementation examples](references/implementation-examples.md): contrasting judgments for skill evaluation, not routine reading.
- [Pilot protocol](references/pilot-protocol.md): evaluate the skill itself, not implementation work.
- [Sources and adaptation](references/source-and-adaptation.md): attribution.
