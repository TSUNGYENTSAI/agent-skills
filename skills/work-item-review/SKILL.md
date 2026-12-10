---
name: work-item-review
description: Run a Goldfish review of a work item with a fresh CLI reviewer, preferably from another model family. Check readiness before implementation or conformance after implementation. Use only when explicitly asked for this workflow or invoked by name. Merge recommendations and single design decisions have separate review workflows.
---

# Work Item Review (Goldfish)

Send the work item to a fresh CLI session without the current conversation or
prior assessment. The calling agent (the **elephant**) collects source material,
runs the bundled prompt unchanged, and verifies the returned findings afterward.
The user owns material severity changes and decisions about scope or follow-up. The calling agent verifies both factual accuracy and applicability to the supported contract.

## Modes

| Mode | When | Reviewer sees |
| --- | --- | --- |
| `pre` | Before implementation (a Ready gate) | Work item, linked docs, repository |
| `post` | Before merge or closing the item | The above plus the implementing change |

Respect an explicitly requested mode. Otherwise use `post` when the intended review is implementation conformance and a relevant implementing change is available; use `pre` for readiness. A linked MR or commit alone does not establish implementation.
Not every item needs this; it pays off on items with rules, data semantics,
edge cases or several acceptance criteria.

## 1. Collect raw material

Use `.review/<id>/` at the repository root (`WI_REVIEW_DIR` overrides `.review`).
Before saving tracker data, ensure Git ignores the entire review directory,
including its contents, and check that existing review files are untracked.
Use a local exclude rule if needed. Use only a reviewer provider approved to
process the work item and repository contents. The reviewer CLI sends this
material to its vendor; unless the user or repository instructions have already
approved that provider for this repository, ask before the first run.

- `workitem.md` — the tracker output with title, description, acceptance
  criteria, comments and links. Preserve it verbatim. If the tracker exposes
  those fields separately, combine the raw outputs without rewriting them.
- `refs.md` — paths to repository documents linked by the item or change.
- `post` only — `impl.md` with the MR/PR identifier, base and head hashes, and
  changed files, plus `diff.patch` with the full diff for those revisions. Find
  the change from the item's links or matching commit references. Use a checkout
  at the reviewed head for repository context.
- `missing.md` — identify unavailable comments, linked sources or other
  evidence. If the work item or required post-mode change is missing, report
  the blocker before launching the reviewer.

## 2. Run the reviewer

From the repository root:

```sh
WI_REVIEWER=codex <this-skill>/scripts/run-goldfish.sh post 334
```

Prefer a model family other than your own when an approved CLI is available
(`codex` from Claude Code, `claude` from Codex). The runner uses a bundled
template and writes each run's report and log under the item directory. Codex
runs with a read-only sandbox. Claude uses restricted mode and file-reading
tools only. Use a current CLI version with the flags required by the runner.
Set `WI_REVIEW_LANG` only when the user specifies a report language. The default
is the work item's language.

If the run fails, use its log to diagnose the error. Retry a recoverable setup
failure once after correcting it. If the reviewer still cannot run, report the
blocker. Use the returned review as the basis for verification.

## 3. Verify each finding

Check every finding against the code and documents and mark it **Confirmed**,
**Partly confirmed** or **Rejected**, with a reason and file:line.

- **Separate applicability from severity.** Preserve the original finding and severity in the review record. If evidence shows it concerns an explicitly excluded guarantee or unsupported usage, mark it Rejected (out of scope) with the contract reference; do not treat it as a gate or ask the owner to downgrade it. If applicability is uncertain and material, identify the decision needed. For applicable findings, show any proposed severity change (`Reviewer: Blocker → Suggested: Major`) and its reason; the owner decides. Do not dismiss material safety/security risks or contradictions in the operating assumptions. Record missing consequential context; ordinary implementation discretion does not require an extra work-item specification.
- Move style and wording remarks to a short **Skipped** list.
- List **Cannot determine** items separately, naming the evidence that would
  settle each one (a test, an output file, a screenshot).
- State what you actually verified (diff and text only, or tests too). Do not
  start expensive runs without authorization.

## 4. Report

Write `summary.md` in the review directory and give the same content in chat:

1. The reviewer's verdict, in one line.
2. Confirmed and partly confirmed findings, ordered by severity.
3. Rejected or skipped findings, unresolved questions, and what you verified.
4. Proposed severity changes for the owner to decide.
5. Actions grouped by work item updates, implementation gaps and missing evidence.

Get user authorization before editing the work item, changing code, posting
comments or opening items. See [an illustrative summary](references/example-summary.md).

## Credits

Inspired by Google's [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model).
