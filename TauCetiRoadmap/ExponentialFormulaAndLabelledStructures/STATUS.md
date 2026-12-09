<!--tauceti-status:v1 {"roadmap":"ExponentialFormulaAndLabelledStructures","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the derivative form 1.2 (mul_blockProductSum, Wilf's recurrence) and its relabelling step","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"59ffc0f1744e2e117bbb2ca1faf32383e5f09bbf54213ffc8a275300995eff2c","roadmap":"ExponentialFormulaAndLabelledStructures","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ExponentialFormulaAndLabelledStructures

This file documents the status of the ExponentialFormulaAndLabelledStructures roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The exponential formula for block weights (1.1) is proved, in both its `k`-block and its full `exp` form. The derivative form (1.2) is missing, so Layer 1 is partial. Layers 2 and 3 (set partitions and permutations, and labelled graphs) have not begun.

### Named results

- **The exponential formula** — for weights `c` in a commutative `ℚ`-algebra with `c(0) = 0`, the exponential generating function of the sums over set partitions of `Fin n` of the products of block weights is `exp` of the exponential generating function of `c` ([`egf_blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_blockProductSum)).
- **The exponential formula with `k` blocks** — `k!` times the sum restricted to partitions with exactly `k` blocks is `n!` times the coefficient of `Xⁿ` in `C^k` ([`factorial_mul_coeff_egf_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow)).
- **Labelled products** — `n!` times the coefficient of `Xⁿ` in a finite product of exponential generating functions is a sum over all maps `Fin n → ι`, the ordered partitions into possibly empty blocks ([`factorial_mul_coeff_prod_egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_prod_egf)).

### Notable definitions and infrastructure

- **Exponential generating functions and block-product sums.** [`egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf) and [`blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.blockProductSum) are the roadmap's two basic objects. `egf` is injective and comes with coefficient extraction, so every later count can be stated as an identity of series and read back off coefficients.
- **Labelled partitions as surjections.** [`labelledEquivSurjective`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Surjection.html#Finpartition.labelledEquivSurjective) identifies a partition with a labelling of its blocks by `ι` with a surjection onto `ι`. Summing over labellings [produces the factor `k!`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Surjection.html#Finpartition.factorial_mul_sum_prod_parts_eq_sum_prod_fiber) between ordered and unordered partitions. This plays the role of steps 1–4 of the roadmap's route.

### Roadmap coverage

Layer 1 is partial. Its 1.1, the exponential formula, is done in the form the roadmap states, split across two theorems rather than one `exponential_formula`. Its 1.2, the derivative form `mul_blockProductSum`, has not landed: only the lemma that differentiating an exponential generating function shifts the sequence is in place. Layers 2 (the Stirling count of set partitions, the Stirling and Bell generating functions, permutations with restricted cycle lengths) and 3 (component-closed graph classes, connected, two-regular and bipartite labelled graphs) are untouched.

## The frontier

- **The derivative form (1.2).** Prove Wilf's recurrence `n·h(n) = ∑ₖ (n choose k)·k·c(k)·h(n − k)` for `h = blockProductSum c`, over any commutative semiring and with no condition on `c(0)`. Its relabelling step (partition sums over a finite set depend only on its size) is also needed by 2.3 and 3.1.
- **Stirling numbers count set partitions (2.1).** Show that the partitions of `s` with `k` blocks number `Nat.stirlingSecond #s k`, by induction on `#s`. This depends on nothing from Layer 1.
- **Stirling and Bell generating functions (2.2).** This follows from 1.1 with weights `(0, 1, 1, …)` together with 2.1, plus a chain-rule argument for `exp(eˣ − 1)` against `Nat.bell_succ`.
- **Permutations with restricted cycle lengths (2.3).** This needs the orbit decomposition of a permutation into cyclic permutations of the blocks, and the relabelling step of 1.2.
- **Component-closed graph classes (3.1).** Define `ComponentClosedGraphClass` and prove its exponential formula. This is the gateway to the connected-graph, two-regular and bipartite counts of 3.2–3.4.
