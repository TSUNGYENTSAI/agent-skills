# Personal Development Guideline — [local repository label]

> LOCAL ONLY — Do not stage, commit, push, upload or sync this completed file. The blank template is shareable; filled content is not. Never include secrets. Store outside Git working trees.

Status: Draft / User-approved
Last reviewed: [date]
Scope: [repository label and execution context; avoid sensitive detail in any shareable excerpt]
Evidence labels: Confirmed / Observed / Proposed / Unknown. Mark N/A where irrelevant. Use concise safe source locators and distinguish personal, repository-local and environment-specific rules.

## 1. Collaboration and decision boundaries

- How the user frames problems and prefers to discuss design before implementation:
- Expected communication, progress updates, review format and escalation:
- Actions the user has explicitly authorized; conditions and exceptions:
- Decisions requiring user approval; stop conditions:
- Representative correction or counterexample:
- Evidence / uncertainty:

## 2. Working environment and access

- Execution context, repository discovery and applicable instructions:
- Required tools and safe setup/discovery instructions:
- Git transport authentication vs. hosting API/CLI authentication:
- Credential mechanism (no values), necessary scopes, safe checks and what to do if access fails:
- Relevant skills, hooks, MCP or other harness dependencies; portable alternatives:
- Session, branch and worktree practices:
- Evidence / uncertainty:

## 3. Development lifecycle

Describe the actual workflow and the lightest valid path for different sizes of work. For each applicable stage, record trigger, action, output and decision gate.

| Stage | Actual practice / tool | Output or gate | Evidence status / locator |
| --- | --- | --- | --- |
| Problem and goal | | | |
| Context and design | | | |
| Issue / work item or direct change | | | |
| Implementation and isolation | | | |
| Verification | | | |
| PR/MR review and iteration | | | |
| Merge / release / close | | | |

Exceptions (small fixes, research experiments, urgent changes, solo vs team projects):
What remains unknown:

## 4. Engineering judgment and quality

- Personal principles that matter in this repository:
- Applicable existing skills / canonical project quality rules (references, not copies):
- What evidence is expected before claiming success:
- Review focus and definition of done; distinguish behavior proved, architecture approved and scope not tested:
- Representative examples / counterexamples, evidence and uncertainty:

## 5. Knowledge discovery and maintenance

- Current repository instructions, documentation and authoritative entrypoints (locators only):
- How to find relevant historical issues, PRs/MRs and review discussions when needed:
- How to resolve stale or conflicting decisions:
- When to update canonical project records; how to flag missing knowledge:
- Evidence / uncertainty:

Do not summarize the codebase, reproduce design documents or include active work-item details. Those have their own authoritative sources.

## 6. Onboarding capability check

| Capability | Safe check / expected result | Status (Pass / Fail / Not tested / N/A) | Evidence / limitation |
| --- | --- | --- | --- |
| Execution context and repository access | | | |
| Git remote read | | | |
| Hosting API/CLI read; issue / PR/MR / review / CI as applicable | | | |
| Required development tools and skill discovery | | | |
| Normal verification entrypoint | | | |
| Write requirements (scope/role only unless separately approved) | | | |

- Missing access or tooling:
- User action required, if any (never request credentials in this file):
- Fresh-agent onboarding result: ready / blocked / not tested
- Next authorized representative task to test portability (not active task state):

## 7. Maintenance and review

- Unresolved questions for the user:
- Proposed reusable changes vs. repository-specific exceptions:
- What was not inspected or verified:
- Potential template improvements (sanitized, no project data):
- Revision history: date, scope, reason, user approval status.

Before review: check that every asserted rule is grounded or labeled uncertain, every capability claim has appropriate evidence, project information is referenced rather than copied, and nothing is staged or uploaded. The user may manually share a separately sanitized excerpt.
