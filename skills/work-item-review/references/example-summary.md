# Illustrative summary (synthetic)

This example is invented. It shows the intended shape of a `post` summary and
how a severity change is proposed, not measured effectiveness.

Work item #812: "Apply the bulk discount only when every line item has the same
unit price."

**Reviewer verdict:** Inconsistent.

**Findings**

- **Partly confirmed — Reviewer: Blocker → Suggested: Major.** Unit prices are
  compared after rounding to two decimals (`pricing/discount.py:48`), so 9.994
  and 9.991 count as equal, contradicting "every line item has the same unit
  price". Suggested Major because prices are stored with two decimals today;
  that storage rule is not written in the work item, so the owner should either
  record it there or compare raw values. *Owner decides.*
- **Confirmed — Major.** A cart with one line item receives the discount
  (`pricing/discount.py:52`); the work item does not define this case.
- **Confirmed — Minor.** "Open questions: none" is outdated; a comment on the
  item reports an unresolved currency-conversion question.

**Cannot determine:** acceptance 3, "checkout total matches the old service".
The only evidence is a comment saying it was checked; a recorded comparison on
the same carts would settle it.

**Skipped:** two wording suggestions.

**Actions**

- Update the work item: define the single-item case, state how prices are
  compared, refresh the open questions.
- Implementation: compare raw unit prices if the owner keeps "same" strict.
- Evidence: attach the old-versus-new checkout comparison.

Verified against the diff and work item text only; no tests were run.
