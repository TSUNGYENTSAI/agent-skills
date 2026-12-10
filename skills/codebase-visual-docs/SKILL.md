---
name: codebase-visual-docs
description: Explain existing software through code-grounded documents and focused visualizations. Use for as-built architecture, execution flow and bounded revisions; capability-roadmap mode only when explicitly requested.
---

# Codebase Visual Docs

Optimize for reader understanding, not exhaustive documentation or impressive diagrams.

- **Reader Comprehension Contract.** Choose concrete questions the intended reader must answer. Verify those same questions against the finished default reading path, without requiring source inspection or exploratory clicks. Reorganize failed explanations before adding detail.
- **Code-grounded explanation.** Trace the relevant behavior, actual handoffs, transformations, decision owners and failure outcomes. Distinguish implemented, proposed and unknown. Do not infer integration from names or conflate semantic identity, representation, execution, acceptance and display. Keep logical responsibility, deployment, data flow and workflow distinct; label relationship semantics.
- **Information hierarchy.** Use one primary reading spine. Give each fact one main home; keep exact types, APIs and supporting references discoverable without retelling the main flow. Choose prose, tables, diagrams or interaction by reader need, not quotas. Keep key reasoning visible by default.
- **Canonical source.** Preserve the maintained source/generation chain, accepted conceptual model and existing navigation contracts. A focused revision does not authorize redesigning unrelated material or modifying product runtime.
- **Proportional verification.** Check material claims, comprehension and relevant link/build/render/interaction behavior. Label self-checks and independent reviews accurately. Mock interactions, screenshots or documentation builds do not establish runtime correctness. Stop once the requested reader questions are answered and material limits are reported.

Use the requested language, format and depth. Do not create extra frameworks, reports or review rounds. Respect authorization.

Only for an explicit capability or investment roadmap, use [capability roadmaps](references/capability-roadmaps.md); a Current/Target architecture comparison alone is not a roadmap request.

[Worked example](references/worked-example/request.md) is a synthetic evaluation fixture, not required reading.
