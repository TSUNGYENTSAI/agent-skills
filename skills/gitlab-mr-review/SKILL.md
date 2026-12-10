---
name: gitlab-mr-review
description: Review or re-review a GitLab merge request, verify findings and required evidence, and give an explicit merge recommendation with its gates. Use for requested MR reviews, especially another author's MR; excludes implementing fixes, merging, and general architecture or planning reviews.
---

# GitLab MR Review

Complete each review with a decision the owner can act on: **CAN MERGE** or
**CANNOT MERGE YET**, tied to an exact reviewed HEAD and the actual merge gates.
The recommendation expresses the review decision; report CI progress separately.
Pending or running CI alone is not a reason for **CANNOT MERGE YET**.

## Establish scope and authority

Read the repository's applicable instructions and GitLab workflow. Use its
approved API wrapper or available connector for credentials and API operations;
keep project URLs and tokens out of this reusable skill.

Read the MR's current HEAD, target/base, diff, pipeline, discussion and relevant
work-item acceptance criteria and dependencies. A linked item alone does not
make it a prerequisite. Treat author reports and automated review comments as
claims to verify, not as established findings or evidence of completed tests.

A review does not grant universal permission to publish comments, edit code,
approve, merge, or deploy. Follow the current user's and repository's explicit
authorization; reuse authorization already given. Respect a chat-only request.
A merge recommendation never performs or authorizes the merge itself.

## Review the change and its evidence

Establish the current supported operating model, guarantees and trust assumptions from the repository contract, acceptance criteria and actual consumers. For each potential defect, identify the required behavior or invariant violated, a credible trigger within supported usage, and the material consequence. Do not treat an explicitly unsupported workflow or violation of a trusted-input assumption as a defect merely because it can be constructed. If an assumption is unsafe, contradicted by actual use, or conflicts with material security, safety or external obligations, surface that risk as an explicit scope/architecture decision; do not silently expand the implementation contract.

Review unnecessary complexity as well as missing behavior: duplicate validation, speculative compatibility, new infrastructure or authority without a current need. A material violation of an agreed architecture or contract may block merge. Optional hardening and simplification suggestions belong outside merge gates.

For an initial review, inspect the proposed change and the owning code/contracts.
For a re-review, identify changes since the previous reviewed revision, check
prior blockers, and inspect affected interactions, including rebase changes.
State which previous findings are resolved, remain, or are superseded.

Report concrete defects with a triggering condition, practical consequence,
priority, and tight file/line references from the reviewed revision. Verify a
suspected issue with owning code and a focused reproduction or test when useful.
Do not create findings merely to extend the review or repeat resolved issues.

Run checks proportionate to the change and reuse valid existing evidence. Do not
silently start expensive GPU, benchmark, or deployment work. Distinguish local
checks, CI, author-supplied results, static inference, and synthetic reproductions.
State their tested revision and material limitations. Do not claim an entire
workflow was tested when only one component or a mocked boundary was exercised.

## Determine the merge gate

Identify the applicable requirements and their sources before deciding readiness:

- Unresolved defects that must be fixed before merge.
- Required checks/CI and whether they passed for the relevant revision.
- Explicit prerequisites, mergeability constraints, and required owner decisions.
- Validation or acceptance evidence that is explicitly required before merge.

Use **PASS**, **FAIL**, or **UNVERIFIED** for each applicable gate; report CI
that is queued, pending or running as **PENDING**. Name the specific evidence or
action needed for a non-passing gate. Pending CI does not itself change the review
recommendation. Scale the presentation to the MR; a small change may need only a
sentence.

Separate merge gates from post-merge rollout/acceptance, work-item closure,
optional improvements, and limitations of this particular review. An unrun
local test is not a missing gate if valid required CI already establishes it.
Do not promote every work-item acceptance criterion into a pre-merge gate or
invent a new validation requirement. If a criterion's timing or a waiver is
unclear and materially affects readiness, identify the exact owner decision
needed; do not silently assert either that it blocks merge or that it is waived.

**CAN MERGE** means no unresolved merge-blocking findings and all applicable
non-pending pre-merge gates are supported by current evidence or an explicit
authorized waiver. If required CI is still queued, pending or running, give
**CAN MERGE** with its current status and state that actual merging remains subject
to required CI passing. Do not wait for CI solely to finish the review or treat
this recommendation as a CI pass or waiver. Name the passing gates and keep
optional follow-ups separate.

**CANNOT MERGE YET** requires a concrete blocker: a material defect within the applicable contract or a consequential unresolved scope/safety decision, a failed required
check, missing required evidence other than CI still in progress, or an unresolved
material gate decision. Name the blocker and the minimum changes/evidence that
would permit merge. For example, no findings with CI running is **CAN MERGE — CI
pending**; a failed required CI job is **CANNOT MERGE YET**. Do not claim passing
CI proves domain correctness or deployment readiness.

## Publish a fresh conclusion

Re-check the MR HEAD and required check status before publishing. If HEAD changed,
review the affected delta before giving a current merge recommendation; otherwise
mark the review as applying only to the old revision and current readiness as
unverified. Do not carry a passing verdict across an unreviewed revision.

When publication is authorized, append a new review comment on every review or
re-review, including no-finding and unchanged-HEAD reviews. Preserve earlier
verdicts. Include:

- MR identity, exact reviewed HEAD and target/base.
- Explicit **CAN MERGE** or **CANNOT MERGE YET**, with its reason.
- Actionable findings with file/line references, or an explicit absence of findings.
- Gate status and the remaining required fixes, evidence, or owner decisions.
- Validation evidence and material limitations; optional follow-ups separately.
- Any difference between the reviewed HEAD and the HEAD checked before posting.

The final chat response must also give the recommendation and remaining gates
for each MR, plus links to any posted comments. Do not make the reader infer merge
readiness from test counts, a review label, or "merge remains manual."
