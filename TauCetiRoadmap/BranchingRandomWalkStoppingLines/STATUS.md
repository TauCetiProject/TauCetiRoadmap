<!--tauceti-status:v1 {"roadmap":"BranchingRandomWalkStoppingLines","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the line on the branching field: antichain, mask and G_B (§1.1), line ordering and exhaustion (§1.2), conditional branching (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"787576541d269d5507f2c9a365c02bd9c70a10248c63e2dd649ad794e9400e8d","roadmap":"BranchingRandomWalkStoppingLines","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: BranchingRandomWalkStoppingLines

This file documents the status of the BranchingRandomWalkStoppingLines roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the single-ray part of §1.1 exists: first-entry tests on one path, with their stopping-time property and the four standard rules. Nothing on the branching field has landed: no stopping line, no observation σ-algebra, no branching property, no marked law. Layers 2–4 have not begun.

### Named results

- **First entry is a stopping time** — for any rule and any adapted process, the first time the history passes its test is a stopping time ([`FirstEntryRule.isStoppingTime`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.isStoppingTime)).
- **Locality of first entry** — whether entry happens at time $n$ depends only on the path through $n$ ([`FirstEntryRule.time_eq_iff_of_eqOn`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.time_eq_iff_of_eqOn)). This is the single-ray form of the measurability §1.1 asks for.
- **Escape under eventual rejection** — if a sequence of rules eventually rejects each fixed finite prefix, entry eventually happens after any given horizon ([`FirstEntryRule.eventually_lt_time`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.eventually_lt_time)). This is the one-path version of the exhaustion hypothesis in §1.2.

### Notable definitions and infrastructure

- **First-entry rules** — [`TauCeti.FirstEntryRule`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule) gives a measurable acceptance set for each finite position history. Its [first entry time](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.time) counts the root and is infinite when no test succeeds. Shrinking the acceptance sets [delays entry](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.time_le_time), and this is what nested rules in Layer 3 will rely on.
- **The four standard rules** — [fixed generation](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.generation), [closed ascent](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.upper), [strict descent](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.lower) and [interval exit](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.exit). Each is identified with its prefix inequalities, root included, and agrees with the [usual hitting time](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/FirstEntryRule.html#TauCeti.FirstEntryRule.time_endpoint) as an endpoint test.

### Roadmap coverage

Layer 1 is partial. The rules of §1.1 and the single-ray first entry time are built with their measurability. The branching-field half of §1.1 is missing: the line $\mathcal L_B$, its antichain property, the mask and $\mathcal G_B$, and measurability of membership and stopped sums. §1.2 has only its single-ray monotonicity and escape lemmas; its line-level ordering and the exhaustion $\bigvee_k\mathcal G_{B^k}=\mathcal F$ are missing. §1.3, conditional branching on the line, has not begun. Layers 2, 3 and 4 are untouched: a search of the tree index found no path-weight marked law, stopped many-to-one formula, line supermartingale or additive-martingale comparison. It also found no branching-random-walk field from the supplier roadmap.

## The frontier

- **The stopping line on the field** — define $\mathcal L_B$ for the presampled field, prove it is a prefix antichain, and build the masked observation and $\mathcal G_B$ with the membership and stopped-path measurability of §1.1. Blocked on the BranchingRandomWalks field and generation filtration (its §§1.1–1.2), which the tree index does not yet hold. The Option measurable-space API this needs is in place.
- **Ordering and exhaustion (§1.2)** — lift the single-ray monotonicity and escape lemmas to unique prefixes on earlier lines, $\mathcal G_B\subseteq\mathcal G_C$, and generation of the full σ-algebra by the observations of an escaping sequence.
- **Conditional branching on the line (§1.3)** — the joint law of the subtrees at a finite set of line members and the product formula over a possibly infinite line. Layers 2–4 all depend on it.
- **Path-weight marked law (§2.1)** — the conditional sum rule and the Kolmogorov-extension construction of $\widehat Q$. This needs the field but not §1.3, so it could proceed in parallel once the supplier lands.
