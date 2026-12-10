---
name: work-item-review
description: Run a Goldfish review of a work item using a fresh CLI reviewer, preferably from another model family. Use only on explicit invocation to assess readiness or implementation conformance.
---

# Work Item Review (Goldfish)

Keep the fresh reviewer independent of the current conversation and prior assessment. The calling agent collects raw evidence, runs the bundled prompt unchanged, and verifies findings. The user owns consequential scope and severity decisions.

## Choose mode and collect

Respect the requested mode. Otherwise use `pre` for readiness and `post` for conformance when a relevant implementing change is available. A linked MR alone does not establish implementation.

Use `.review/<id>/` at the repository root (`WI_REVIEW_DIR` overrides `.review`). Before writing, verify the directory and its contents are Git-ignored and untracked; use a local exclude if needed.

- `workitem.md`: verbatim tracker title, description, acceptance criteria, comments and links. Combine raw fields without rewriting.
- `refs.md`: linked repository document paths.
- Post only: `impl.md` with MR/PR identity, base and head hashes, changed files; `diff.patch` with the full pinned diff. Use a checkout at the reviewed head.
- `missing.md`: unavailable evidence, if any.

If the item or required post-mode change is missing, report the blocker before running. Use only a reviewer provider authorized to process the repository and tracker contents; ask before first use if not approved. The CLI sends material to its vendor.

## Run

From the repository root:

```sh
WI_REVIEWER=codex <this-skill>/scripts/run-goldfish.sh post 334
```

Replace mode and ID as needed. Prefer the other approved model family (`codex` or `claude`). The runner uses the bundled templates and writes a report and log to the item directory; do not bypass its read-only/restricted execution. Use `WI_REVIEW_LANG` only when the user specifies a language; otherwise use the work item's language. Diagnose failure, retry a recoverable setup problem once, then report any blocker.

## Verify and report

Check each finding against code and contracts with file/line evidence: Confirmed, Partly confirmed, Rejected, or Cannot determine. Preserve the original reviewer verdict and severity. Distinguish applicability from severity: reject explicitly excluded scenarios with contract evidence without requiring a downgrade; surface consequential uncertainty and safety/security concerns. For applicable findings, show proposed severity changes and let the owner decide. Skip non-material style remarks.

Write `summary.md` in the review directory and report the same conclusion in chat: reviewer verdict, verified findings and evidence, rejected/unresolved items, proposed severity changes, material validation limits and grouped actions for work item, implementation or evidence. Do not run expensive checks or edit/post/create items without authorization.

[Illustrative summary](references/example-summary.md) is optional. Inspired by Google's [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model).
