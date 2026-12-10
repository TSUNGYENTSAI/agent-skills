---
name: engineering-review
description: Judge a consequential engineering decision through scope, evidence, semantic boundaries, or exploratory PoC. Use to decide whether to proceed, revise, split, defer, pivot or stop; not a routine gate or merge review.
---

# Engineering Review

Recover the intended outcome, existing decisions and decision owner. Choose only the lens needed:

- **Scope:** challenge both over-engineering and incomplete delivery. Compare sufficient scope, reversibility, uncertainty, rework and opportunity cost.
- **Evidence:** distinguish feasibility, correctness, domain validity and readiness. Claim no more than the evidence supports; recommend the smallest additional observation that could change the decision.
- **Semantic boundary:** distinguish facts, assumptions, policy, inference and computation. Identify authority, necessary fidelity and ownership before choosing abstractions.
- **Exploratory PoC:** identify the investment decision and pivotal uncertainty. Run or recommend the closest representative experiment before building infrastructure; distinguish technical feasibility from product value. Do not recast authorized delivery as research.

Inspect only material evidence. Give a clear verdict and the changes or observations that would alter it. If adequate, say so and stop. Analysis does not authorize implementation, publication or new experiments.

Contrasting synthetic cases for evaluation (not routine review): [scope](references/scope-cases.md), [evidence](references/evidence-cases.md), [semantic boundary](references/semantic-boundary-cases.md), [PoC](references/exploratory-poc-cases.md).
