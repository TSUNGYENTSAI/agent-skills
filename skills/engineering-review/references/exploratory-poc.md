# Exploratory PoC lens

A PoC exists to reduce uncertainty that changes a **decision**, not to accumulate demos, features, or platform scaffolding.

## Begin with the investment decision

Define the next decision and the uncertainty blocking it. Keep **technical feasibility**, **engineering suitability**, **workflow or user value**, and **market demand** separate; one does not automatically establish another.

Ask why this uncertainty deserves attention now, what existing alternatives already solve, and what the opportunity cost is. Customer proof is not a universal prerequisite for foundational research; evidence requirements depend on the type of investment.

## Run the target case first

Start with the actual target case, or the closest representative scenario that can answer the decision, and obtain a clear, observable result before expanding validation. State the assumption being tested, the observations that would discriminate the alternatives, material exclusions, and limitations of the setup.

When evaluating a published method or third-party technology, distinguish **claim → mechanism → evidence → limitations → transfer conditions**. A paper benchmark or polished demo is not proof that the method works in the intended workflow. Do not require paper reproduction unless the adoption decision depends on it.

Avoid building generic infrastructure, exhaustive evaluations, test suites around hypothetical failures, or a product-grade interface before the evidence warrants that cost. Conversely, do not choose a toy demo that cannot answer the decision. When a concrete problem appears, add the focused check that reproduces it.

## Report what would change the decision

Once observable evidence exists, report it promptly: what is supported, what remains unknown, and what result would support **proceed**, **pivot**, **stop**, or **one more focused test**. These are decision outcomes, not pre-set budgets or gates. Use time or resource limits only for a concrete operational need, such as a runaway process or shared hardware contention; never let an invented limit stop the experiment from answering its question.

Report what the PoC establishes and does not establish. Do not silently reinterpret a feasibility result as product readiness or claim unknown customer demand is proven.

## Fit the task

Use this lens for exploratory decisions. For sizing an already authorized implementation or migration, use the [scope lens](scope.md). For auditing existing results, use the [evidence lens](evidence.md).

Keep outputs concise: the decision, pivotal uncertainty, observed evidence, what would change the decision, and next action. Do not create tickets, build prototypes, or initiate external research unless the request authorizes it.

See [contrasting decision cases](exploratory-poc-cases.md) for synthetic examples.
