---
name: gitlab-mr-review
description: Review or re-review a GitLab merge request and give a CAN MERGE or CANNOT MERGE YET recommendation tied to the reviewed HEAD and applicable merge gates. Does not implement fixes or merge.
---

# GitLab MR Review

## Review contract

Use the repository's authorized tools and workflow; do not expose credentials. Read the current MR HEAD, base, diff, discussions, CI, owning contracts and applicable work-item criteria. On re-review, inspect the delta (including rebase effects) and resolve or retain prior findings with evidence.

Review required behavior, supported operating conditions, meaningful risks and unnecessary complexity. A defect needs a violated contract/invariant, credible trigger and material consequence; cite the reviewed file/line. Do not expand guarantees or invent validation gates. Flag unsafe assumptions or consequential security, safety or external obligations explicitly. Reuse adequate evidence and distinguish actual runs, CI, author claims, static inference and synthetic tests. Do not start expensive runs without authorization.

## Merge decision

Identify applicable pre-merge gates and their source: defects, required CI/checks, explicit prerequisites, required acceptance evidence and owner decisions. Report PASS / FAIL / UNVERIFIED for applicable gates; queued or running CI is PENDING.

- **CAN MERGE:** no unresolved blocker; applicable non-pending gates supported by current evidence or authorized waiver. If required CI is pending, say CAN MERGE — CI pending; actual merge still requires it to pass.
- **CANNOT MERGE YET:** concrete material defect, failed required check, missing required evidence (other than CI in progress), or consequential unresolved gate decision. State the minimum fix or evidence needed.

Separate optional hardening, rollout/acceptance, work-item closure and review limitations from pre-merge gates. Pending CI alone is not a blocker; a green pipeline alone does not prove domain correctness. Do not invent prerequisites, silently waive gates, or require redundant local runs.

## Conclusion

Re-check HEAD and required status before publishing. If HEAD moved, review the relevant delta or limit the verdict to the reviewed revision.

Return the recommendation, exact reviewed HEAD/base, actionable findings or none, gates, evidence and limitations. When authorized, append a fresh MR review comment on every review or re-review, even with no findings or unchanged HEAD; preserve earlier verdicts and link the comment in chat.

A review recommendation neither authorizes nor performs merging, approval, deployment or code changes. Respect chat-only requests and existing authorization.
