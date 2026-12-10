---
name: engineering-discipline
description: Apply cross-project engineering discipline to agent-assisted implementation, refactoring and iterative development. Use when starting or changing a codebase, choosing an implementation structure, simplifying hard-to-follow or over-layered code, preparing verifiable implementation evidence, or converting recurring agent mistakes into better architecture and tooling. Focus on a repeatable inner loop, sparse purposeful comments, proof-oriented review, and preventing accumulated complexity without adding ceremony.
---

# Engineering Discipline

## Purpose

Produce the **smallest maintainable, demonstrably correct change**. Improve the repository so the next agent can repeat the good behavior without having read this conversation. Prioritize **working evidence over claims**, **architecture and interfaces over prose**, and **subtraction over accumulation**.

This skill describes **personal engineering habits** and how to apply them. It does **not** set universal module boundaries, ban all comments, mandate TLA+, or replace the architecture/verification contract of the current repository. When the repository contract and this skill differ, follow the repository contract; the expectation that a claimed behavior is backed by real execution evidence still applies.

## Scope of guarantees

Define correctness against the intended outcome, supported operating model and required guarantees. Distinguish assumptions, invariants and explicit non-guarantees. A trusted-input assumption is not a mandate to detect every violation of that assumption at runtime. Do not expand the guarantee surface because a failure is imaginable; protect consequential failures within supported usage and applicable security, safety or external obligations. If an assumption is questionable or a new guarantee is needed, raise the material decision rather than silently hardening the implementation. Use the repository contract as authority; when it is incomplete, infer only reasonable, low-risk defaults and surface consequential uncertainty.

## Five durable habits

1. **Design from the domain and data.** Establish the intended behavior, inputs, invariants, owners and canonical extension point before inventing code. Challenge the premise and read the closest real implementation.
2. **Write less, clearer code.** Reuse and consolidate first; prefer simple direct control flow over one-caller wrappers, parallel pipelines, compatibility shims and speculative generality. Name the data shape and ownership. Make states that violate required domain invariants difficult to represent. Optimize for the reader's understanding, not the fewest lines; simplifying never authorizes dropping requested behavior. For a concrete structure or readability decision, read `references/readable-implementation.md` (examples in `references/implementation-examples.md`).
3. **Comments are an exception, not a solution.** Favor readable code, types, tests and executable checks over comments defending a workaround. Keep a concise comment only when it carries information not recoverable from code; `references/comment-policy.md` owns the review procedure and legitimate exceptions.
4. **Spend serious effort proving behavior.** Do not declare success because code compiles, unit tests are green, or an agent says “done.” Use the narrowest **real execution surface** that can prove the claimed behavior, then increase coverage with risk. Stop when the required behavior and consequential failure modes are sufficiently established; do not target a time/token quota or coverage count. See `references/verification-evidence.md`.
5. **Review proof and prevent recurrence.** Inspect executable results, screenshots/video, traces, replay, contract/property checks or formal models when relevant; always retain enough code/architecture review to assess responsibility and long-term maintenance. For each recurring material failure within the supported contract, improve API/design first, then the smallest useful type/lint/test/CI check, with prose last. A Skill can guide this; only tools and code enforce it.

## Relationship to other skills

This is the cross-cutting **working habit**, not a mandatory pipeline of reviews. Use the repository's own contract as authority, and invoke another skill only when its distinct question is consequential:

- `engineering-review` for judging scope, evidence behind a claim, semantic boundaries, or an exploratory PoC decision.
- `codebase-visual-docs` when producing a reader-oriented system explanation.

Do not automatically chain skills or require another document for ordinary changes. The goal is one engineering loop, not several reports.

## Choose the lightest workflow

- **Small, local edit** (one module, no change to a public interface, persisted format or user-visible behavior): inspect affected code, make focused change, run relevant fast check; no report template.
- **Feature / refactor** (anything beyond a small, local edit; this is what "nontrivial" means below): follow the full inner loop below.
- **Bug:** reproduce first; prove root cause; fix at the owning boundary; rerun the failing case and a nearby valid case.
- **PR/MR review:** review behavior evidence, then architecture delta and meaningful code risks; reject unsupported claims.
- **Repo bootstrap / major refactor:** establish project-specific architecture contract, executable verification entrypoint, and a small number of fitness functions. Reuse tooling already there.
- **Repeated issue / architectural drift:** perform the correction loop and examine several related changes, not just the latest diff.

## Inner loop for a nontrivial change

### 1. Understand

- Read repo instructions, canonical entrypoints, interfaces/schemas, consumers, and current verification tooling. Trace only the needed user-facing or domain path.
- State the behavior to preserve or add, what evidence would convince a skeptical reviewer, and what remains unknown.
- Identify the authoritative decision owner. Distinguish genuinely independent validation from duplicate implementation of one domain decision.

### 2. Shape the implementation

- Prefer **reuse → extend → consolidate**, not new runner/registry/adapter by default. For an authorized replacement, reuse only the legacy capabilities and dependencies that the new contract actually requires.
- Before a new abstraction, ask what exact responsibility cannot live at the existing owner, who calls it, and what previous path can be removed.
- Use direct names, explicit data models, bounded side effects and simple interfaces. Don't patch an architectural conflict with timers, global mutable state or workarounds merely because they make a test pass.
- Choose verification *before* coding: the required behavior, a credible failure mode and the lightest direct evidence. Reuse existing evidence when sufficient. Keep runtime validation at the owning trust boundary; a test or reproducibility receipt does not imply a new runtime check.

### 3. Implement a verifiable slice

- Make the smallest coherent change and clean up superseded code where consumer migration is safe.
- Keep exploratory scripts and raw artifacts out of product source unless they have a demonstrated durable user, reproducible input contract and owner.
- Avoid comments that narrate obvious statements or justify shortcuts; preserve essential external constraints and non-obvious invariants.
- Run focused checks after each independently verifiable slice; avoid deferring all verification to the end.

### 4. Prove it works

- Run the *actual* CLI/API/app/library/simulation path, not only a mocked or internal proxy. Verify version/commit, inputs, and output location. Reproduce the target failure before claiming a bug fix.
- Use the evidence fit for the surface: UI video or screenshots **plus** state assertions; API request/response and persisted readback; algorithm invariants and reproducible seeds; replay/geometry for spatial outputs; model checking for hard-to-reach concurrency or lifecycle properties.
- Capture the **action and its effect**, not merely a final pretty screenshot. Test meaningful failure/edge behavior when risk warrants it.
- Keep evidence reproducible and proportional. Record what was **not** verified and any stand-in environment. A green CI job does not establish the correct user intent by itself.

### 5. Review, subtract, and ship

- Review diff for redundant wrappers, duplicate domain decisions, extra scripts/flags, stale branches, unsupported assumptions and excessive comments.
- Distinguish: behavior **verified**, architecture **approved** (where needed), and scope **unverified**. Do not conflate them.
- Report concise evidence (command / commit / artifact / observed result / limitations) with links; do not paste raw logs into the MR when a durable artifact exists.
- For architectural changes, include a short delta: new/retired API, execution mode, dependency, persistent data format, long-lived tool or decision owner. An unchanged architecture needs no extra form.

## Review by proof, not just by diff

Before accepting a nontrivial change, ask:

- **Behavior:** What actual run proves the intended outcome? What input and version? What failed case was checked?
- **Verification quality:** Could the evidence pass while the actual user requirement fails? Are mocks, stale outputs or cached screenshots being mistaken for proof?
- **Architecture:** Does it reuse the canonical path? Did the change create a second decision authority or permanent one-off tool?
- **Change lifecycle:** What old callers/paths remain, who owns a necessary compatibility period, and what ends it?
- **Confidence:** Which parts are directly observed, inferred, or unverified?

Visual evidence is highly effective for UI and spatial behavior but **not a substitute** for contracts, tests, traces, or formal reasoning where those are more appropriate. Proof does not eliminate human judgment about product intent or architecture.

## Correction loop: convert lessons into environment

When an agent is corrected, especially for a recurring class of problem:

1. Establish that the prior failure violates a required behavior or consequential invariant in supported usage. Reproduce it and identify the root cause. If it exposes an unnecessary guarantee, propose retiring that guarantee instead of adding another defense.
2. Prefer removing the bad option by **better types, API or architecture**.
3. If mechanically decidable and not already adequately covered, add the **smallest** useful lint/contract/test/CI check; demonstrate one bad example fails and one legitimate example passes.
4. Improve the repo's canonical example or script so the correct path is natural; migrate known consumers and delete retired alternatives when safe.
5. Only then update brief repo guidance. Keep a trail of `problem → correction → enforcement → evidence` in the existing issue/MR system when material.
6. Occasionally inspect the same capability across successive changes for accumulated parallel paths or change amplification; no universal complexity score.

## Output for substantial work

Keep it to a short engineering receipt, not a long checklist:

- **Decision and ownership:** what was changed, why this existing path, and what was deliberately not added.
- **Evidence:** real command / action; commit and inputs; observable result; reusable artifact.
- **Architecture delta:** new or removed maintenance responsibility, or “none”.
- **Limits and follow-up:** important unverified paths and decisions requiring human approval.

For a simple edit, a one-paragraph result and actual check are enough. If only asked to analyze, do not modify source or CI without authorization. Respect repository authorization and pause at irreversible or external side effects.

## Project-owned companion

If no reliable project-local way exists to prove behavior, propose a `verify-<app>` **project-specific** skill/harness with launch, doctor, drive, evidence, cleanup and a feature map. Keep it close to the app and maintain it as code changes. See `references/verification-evidence.md` and `references/repo-contract-template.md`. Do not force UI/video workflows on backend-only systems.

## Attribution and scope

Principles informed by Lauren Tan's 2026 *All Code Is Slop (Except Mine)* talk and the official Cursor `pstack` skills (especially `correct`, `no-comments`, `create-verification-skill`, `maintain-verification-skill`, `statechart`, `principle-prove-it-works`, `reflect`). This is a selective adaptation, not a copy or a claim that the speaker mandates these defaults. See `references/source-and-adaptation.md`. To evaluate whether this skill improves outcomes on real tasks, use `references/pilot-protocol.md`; implementing agents do not need it.
