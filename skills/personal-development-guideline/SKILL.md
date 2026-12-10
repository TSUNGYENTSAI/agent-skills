---
name: personal-development-guideline
description: Capture or refine a private local development guideline for a repository, or use it to onboard a new coding agent. Preserve durable working preferences, access and decision authority.
---

# Personal Development Guideline

## Capture or refine

Use the [template](references/guideline-template.md), authorized repository/workflow evidence and any existing guideline (user-named path first, then `~/.config/agent-guidelines/<repository-name>.md`).

Write a concise English operational reference: durable collaboration preferences, environment/access mechanisms, workflow, authorization and meaningful project exceptions. Distinguish personal preference from repository convention; do not turn inferred preferences or historical permission into standing authorization. Exclude transient branches, paths, versions, results and raw logs unless a durable constraint warrants them. Reference project-owned instructions rather than copying them.

Verify essential Git transport and hosting API access separately with minimal authorized read-only probes. Record how to verify access, not credentials or transcripts. Reading does not prove write access. Report material blockers separately. Ask before changing approved guidance.

## Onboard

Read the local guideline and current repository instructions; discover current state and verify only tools/access needed for the task. Report conflicts and actionable blockers. A guideline grants no authorization.

## Privacy

Save only to a user-approved private local path outside every Git working tree. If none is named, propose `~/.config/agent-guidelines/<repository-name>.md` and ask before writing. Verify destination and restrict permissions (e.g. `chmod 600`). Never commit, upload, sync, post or expose filled guidance or secrets; describe safe credential discovery only. Do not modify project or skills repositories during capture/onboarding. Do not change credentials, permissions of external systems or publish anything without authorization.
