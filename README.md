# Agent Skills

Personal agent skills by Tsung-Yen Tsai: reusable, judgment-oriented workflows for implementing, reviewing, and explaining engineering work. They follow the [Agent Skills](https://agentskills.io) format and work in both Codex and Claude Code.

The set is intentionally small. A skill earns its place only when it encodes a non-default procedure or output, counters a recurring model tendency (over-building, over-testing, overclaiming), or ships a tool. Detailed guidance lives in each skill's `references/` and is read only when needed.

## Available skills

| Skill | Use it for |
| --- | --- |
| [Engineering Discipline](skills/engineering-discipline/SKILL.md) | Everyday implementation and refactoring: reuse the canonical path, write readable direct code, verify on a real execution surface, and turn repeated mistakes into better tooling. |
| [Engineering Review](skills/engineering-review/SKILL.md) | Judge one consequential decision through a single lens: **scope**, **evidence**, **semantic boundary**, or **exploratory PoC**. |
| [GitLab MR Review](skills/gitlab-mr-review/SKILL.md) | Review or re-review a GitLab merge request and give an explicit CAN MERGE / CANNOT MERGE YET recommendation tied to the reviewed HEAD and merge gates. |
| [Codebase Visual Docs](skills/codebase-visual-docs/SKILL.md) | Explain an existing system through code-grounded documents, architecture diagrams, and focused flow visualizations. |
| [Personal Development Guideline](skills/personal-development-guideline/SKILL.md) | Capture, verify and refine a local-only personal development workflow for each repository, portable across coding agents. |
| [Work Item Review](skills/work-item-review/SKILL.md) | Use a fresh CLI reviewer to check a work item's readiness or an implementation's conformance. Prefer a different model family. Explicit invocation only. |

Project-specific facts (hosts, credentials, gates, paths) belong in each project's `AGENTS.md`/docs, not in these skills. Project-only skills stay in that project.

## Install (Codex and Claude Code)

Clone once and link every skill into both agents' user skill directories:

```sh
git clone https://github.com/TSUNGYENTSAI/agent-skills.git ~/dev/agent-skills
~/dev/agent-skills/install.sh
```

`install.sh` symlinks each `skills/<name>` into `~/.agents/skills/` (Codex) and `~/.claude/skills/` (Claude Code), removes links to skills deleted from this repository, and refuses to overwrite an existing non-link directory. Set `AGENT_SKILLS_DIRS` to override the targets.

- **Update:** `git -C ~/dev/agent-skills pull`. Linked skills update immediately; re-run `install.sh` only after adding, renaming or removing a skill.
- **Edit:** change files in the checkout, then commit and open a PR as usual. Do not maintain separate copies under `~/.codex/skills` — a copied skill silently stops receiving updates, and a same-named copy shadows or duplicates the linked one.
- Restart the agent if a newly linked skill does not appear.

## Examples

```text
Use $engineering-discipline to extend the existing implementation, keep the
main flow easy to follow, verify the real behavior with reproducible evidence,
and improve the repo's environment when a mistake repeats.
```

```text
Use $engineering-review to assess this work item's scope before implementation.
Use $engineering-review to judge whether these results justify the claim.
Use $engineering-review to challenge this proposed domain/API boundary.
Use $engineering-review to define what our next feasibility experiment must learn.
```

```text
Use $codebase-visual-docs to explain this system to an engineer unfamiliar
with the repository. Show the main input-to-outcome flow and important failure
boundaries, and check the finished document against the reader questions
chosen at the start. Write the result in docs/system-overview.md.
```

```text
Use $personal-development-guideline to capture my durable development workflow
in English. Keep the guideline concise, verify essential access, and report
blockers separately. Save it privately outside all Git working trees; do not
commit or upload it.
```

```text
Use $work-item-review in post mode for work item 334. Collect the raw item and
its change, run a fresh Codex reviewer, verify each finding against the code,
and report actions. Do not edit the work item.
```

Bundled illustrations are synthetic and demonstrate intended judgments, not measured effectiveness:

- Engineering Review cases: [scope](skills/engineering-review/references/scope-cases.md), [evidence](skills/engineering-review/references/evidence-cases.md), [semantic boundary](skills/engineering-review/references/semantic-boundary-cases.md), [exploratory PoC](skills/engineering-review/references/exploratory-poc-cases.md).
- Engineering Discipline [implementation examples](skills/engineering-discipline/references/implementation-examples.md).
- Codebase Visual Docs [worked example](skills/codebase-visual-docs/references/worked-example/request.md).
- Work Item Review [illustrative summary](skills/work-item-review/references/example-summary.md).

## Repository layout

```text
install.sh             Link skills into Codex and Claude Code
skills/<skill-name>/
  SKILL.md             Instructions and trigger description (name, description only)
  agents/openai.yaml   Codex display metadata and invocation policy
  references/          Detailed guidance, cases and fixtures, loaded on demand
  scripts/             Optional workflow helpers
```

Keep `SKILL.md` frontmatter to `name` and `description` so both agents accept it; put agent-specific settings in agent-specific files. Before publishing changes, resolve relative links and run any affected examples. Structural checks do not establish whether a skill makes good decisions; use real tasks to improve, merge or delete skills.

## 中文說明

這個 repository 收錄可持續修正的個人工程判斷 Skills，同時供 Codex 與 Claude Code 使用（`install.sh` 以 symlink 連結，`git pull` 即更新）。目前保留六項：`engineering-discipline`（日常實作、可讀性與實際驗證）、`engineering-review`（範圍、證據、語意邊界、探索性 PoC 四種判斷視角，一次只用一種）、`gitlab-mr-review`（明確的合併建議與 gate）、`codebase-visual-docs`（以程式為依據的架構說明）、`personal-development-guideline`（本機私人開發指引）與 `work-item-review`（用新的 reviewer 工作階段檢查 work item，開工前查缺漏，實作後比對結果。優先選用不同模型系列）。原本的 `readable-implementation` 已併入 `engineering-discipline`，四個 review skills 已併入 `engineering-review`。專案專屬的事實與 Skills 留在各專案中。Skill 指令與可重用 prompt 維持英文。

## Credits

[Work Item Review](skills/work-item-review/SKILL.md) is inspired by Google's [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model) (Apache-2.0).

## License

[MIT](LICENSE).
