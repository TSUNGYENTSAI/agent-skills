---
name: personal-development-guideline
description: Capture or refine a concise local-only development guideline for a repository, or use it to onboard a new coding agent. Focus on durable collaboration practices, access and workflow, not project documentation or audit reports.
---

# Personal Development Guideline

Make the user's development workflow portable across agents. The guideline is an operational reference, not a session handoff or evidence report.

## Capture or refine

1. Read [the template](references/guideline-template.md). Inspect relevant existing instructions, tools, representative collaboration and issue/PR/MR history where authorized. Reuse an existing guideline if available: check any path the user names, then the default location `~/.config/agent-guidelines/<repository-name>.md`.
2. Identify practices that would help a fresh agent work correctly months from now. Keep actionable instructions, durable setup and access mechanisms, decision gates, and meaningful repository-specific exceptions. Distinguish personal preferences from project conventions; never turn historical permission or inferred preferences into standing instructions.
3. Check essential access with minimal authorized read-only probes: Git transport and hosting API separately, including issue/PR/MR and CI reads if needed. Record how to access and verify them, not the run transcript. Reading does not establish write access. Do not change credentials or permissions, publish anything, or run expensive checks.
4. Write the guideline in English using the template. Aim for one page (roughly 300–500 words); exceed it only for essential operational instructions. Omit irrelevant headings and duplicate rules. Use direct instructions, short bullets and only useful commands. Reference project-owned documentation and existing engineering skills rather than restating them.
5. Keep current branch, dirty state, commit hashes, installed versions, test results, session paths, evidence labels, timestamps, raw logs and capture-specific permissions out of the guideline. Include a version or environment constraint only when it is a lasting requirement. Keep an observed access failure out of the guideline unless it reveals a durable setup constraint; otherwise report it separately.
6. Return a brief separate review note with material uncertainties, access blockers and template feedback if any. Preserve source evidence only when needed for the user's review, outside the guideline. Do not generate a second audit document. Ask before changing approved guidance.

## Onboard

Read the local guideline and current repository instructions. Discover current state and verify only the access and tools needed for the task. Report actionable blockers or conflicts; request the minimum approved setup change if required. Do not treat a guideline as authorization or claim onboarding succeeded merely because it was read.

## Privacy

Save only to a user-approved private local path outside every Git working tree. If the user has not named one, propose `~/.config/agent-guidelines/<repository-name>.md` and ask before writing. Verify the destination and restrict access where supported (for example `chmod 600`). Never stage, commit, upload, sync or post filled content. Never expose credentials or restricted data; describe safe credential discovery, not secret values. The user may manually share a sanitized copy for review. Do not modify project or skills repositories during capture or onboarding.
