---
name: personal-development-guideline
description: Create, validate, or refine a local-only repository-specific personal development guideline from real collaboration evidence. Use when onboarding a new coding agent, switching agents, reviewing personal engineering workflows, or capturing lessons from an existing repository. Never publish the completed guideline.
---

# Personal Development Guideline

## Purpose

Make the user's development workflow portable across coding agents. Capture how the user actually works, not the previous agent's interpretation of the codebase. Use the same guideline for onboarding and offboarding. The public skill and blank template are reusable; completed guidelines are local private working documents.

## Operating boundaries

- Repository instructions and project documentation remain authoritative for project architecture, interfaces, implementation and verification. Issue trackers and PR/MR records hold project decisions and work evidence. Link or locate them; do not recreate them.
- This skill complements existing engineering skills such as engineering-discipline, readable-implementation and focused review skills. Reference their responsibilities when relevant; do not duplicate them or automatically invoke them.
- Do not mistake an agent's past behavior, a proposed workflow, or a repository-specific convention for an approved personal preference.
- A guideline is not permission to perform an operation. Current user authorization, organizational policy, repository constraints and tool permissions govern every action.
- No secrets in outputs, logs or review excerpts. Never extract, print, copy or upload credentials. Record only safe discovery methods, authentication mechanism, least-privilege requirements and status. Respect organizational data boundaries.

## Modes

### Capture (first run or offboarding)

1. Read [the blank template](references/guideline-template.md). Identify the target repository and actual execution environment without modifying them.
2. Inspect relevant repository instructions, existing personal instructions and skills, available authorized tooling, representative issue/PR/MR workflows, and accessible collaboration history. Sample representative cases and corrections, not the entire history. Do not claim inaccessible conversations were inspected.
3. For each substantive rule, label it Confirmed (explicit user direction), Observed (supported by actual behavior), Proposed (agent suggestion), or Unknown (insufficient evidence). Record a concise source locator where safe. Separate reusable personal habits from repository-local conventions and environment-specific facts.
4. Fill the template with actionable instructions, safe command examples, decision gates, and actual exceptions. Prefer concise references over copied project knowledge. Mark absent tools and inapplicable sections; never invent a workflow to fill a blank.
5. Perform only authorized, non-mutating capability checks described below. Return a review-ready guideline plus a short list of unresolved decisions.

### Onboard (existing guideline)

Read the user-provided local guideline, then reconcile it with current repository instructions and runtime. Verify environment and access before relying on them. Report what works, what differs from the document, and what requires user action. Do not rewrite the guideline or expand permissions without authorization.

### Refine (after use)

Compare actual collaboration with the existing local guideline. Propose a small evidence-backed delta, retaining user-confirmed decisions and distinguishing a project exception from a reusable improvement. Do not overwrite approved guidance without user approval. If the template itself caused confusion, report a sanitized template improvement separately; do not publish it automatically.

## Capability check

- Identify execution host/context, repository root, current branch, dirty state, applicable instructions, required tools and tool versions.
- Check Git remote access and issue/PR/MR API access separately where applicable. Use authorized read-only status checks and minimal representative reads; check review discussions and CI status if part of the workflow.
- Establish write requirements via permitted role/scope inspection. A read success is not proof of write access. Mark writes Not tested unless separately authorized and actually verified.
- Prefer the existing authorized credential mechanism. If unavailable, explain the smallest missing capability and ask the user for an approved setup action. Never create or rotate tokens, change permissions, push, create issues/PRs/MRs, or run mutating checks as part of onboarding.
- Record Pass / Fail / Not tested / N/A and the limits of the evidence. Do not run commands likely to expose secrets or trigger costly jobs.

## Output and privacy contract

- Create or update only the local Markdown guideline at a user-approved location **outside every Git working tree** (including the skills repository). Suggested location: a private directory under the user's home, with a separate file per repository. Resolve the destination and check that it is not inside a Git working tree; if uncertain, return the draft directly instead. Do not put it in a synchronized or shared directory without approval. Restrict file permissions where supported.
- Never stage, commit, push, upload, post to an issue/PR/MR, or sync the completed guideline or its excerpts. Do not modify .gitignore or the target repository to accomplish local storage.
- The user may manually share a sanitized copy for review. Remove secrets, restricted data, sensitive paths/hosts, private links and identifying details from any proposed shareable excerpt; let the user review before sharing. Keep full authorized operational context locally only.
- Return the local file location (only to the user in the local session), check outcomes, evidence limits and questions requiring approval. Do not paste full sensitive content into a shared or public channel.
- Review usefulness, accuracy, portability, minimality and data protection. A filled template is not proof of successful onboarding; the practical test is whether a fresh agent can follow it and undertake a real authorized task with minimal re-explanation.
