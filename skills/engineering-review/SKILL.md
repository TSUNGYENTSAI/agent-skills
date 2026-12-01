---
name: engineering-review
description: Judge a consequential engineering decision through one focused lens — scope (is proposed work sized to the intended outcome), evidence (what tests, benchmarks, demos or completion claims actually establish), semantic boundary (what facts exist, who owns them, what may be inferred or lost), or exploratory PoC (what a research spike must learn to change an investment decision). Use when deciding to proceed, revise, split, defer, pivot or stop. Not a routine gate for every change, and not for GitLab/GitHub merge reviews.
---

# Engineering Review

Give a decision the owner can act on, calibrated to the evidence. Pick the **one lens** that matches the question; use another only when its distinct question is consequential. Do not chain all lenses or turn a review into a report campaign.

| Question | Lens |
| --- | --- |
| Is this work item, plan, migration or refactor the right size for the agreed outcome? | [Scope](references/scope.md) |
| What do these tests, benchmarks, demos or "done" claims actually prove? | [Evidence](references/evidence.md) |
| What does this data/API/rule mean, who has authority over it, and what fidelity must survive? | [Semantic boundary](references/semantic-boundary.md) |
| What must this spike or feasibility study learn to change an investment decision? | [Exploratory PoC](references/exploratory-poc.md) |

Read only the selected lens. Each has synthetic contrasting cases (`references/<lens>-cases.md`); read them when a judgment is borderline, not by default.

## Shared rules

- **Recover the decision first.** Identify what the user already decided, the intended outcome, and who acts on the conclusion. Respect explicit scope and authorization.
- **Claim strength never exceeds evidence.** Separate confirmed facts, assumptions, observed results and proposed criteria. Name what remains unknown.
- **Challenge both directions.** Over-engineering and artificial minimalism are both failures. A smaller plan or fewer tests is not automatically better; more is not automatically safer.
- **Inspect only what the decision needs.** Read the owning contracts, consumers and evidence required to test material claims; do not convert a review into an implementation audit.
- **Make it executable.** Return a concise verdict (for example Go / Revise / Split / Defer, or supported / conditional / not established) and only the changes or observations that would alter it. When the proposal is adequate, say so and stop.
- **Grant nothing.** Do not create tickets, modify code or schemas, or start experiments unless the request authorizes it. Repository instructions own project facts and gates.
