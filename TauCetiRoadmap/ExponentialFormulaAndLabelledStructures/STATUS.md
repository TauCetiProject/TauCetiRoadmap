<!--tauceti-status:v1 {"roadmap":"ExponentialFormulaAndLabelledStructures","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3's X_mul_egf and X_mul_derivative_egf, and 1.4's recurrences from egf h = exp (egf f) (succ_eq_sum_of_egf_eq_exp)","state":"partial"},{"id":"Layer 2","remaining":"2.3, permutations with restricted cycle lengths, and 2.4, permutations weighted by their cycles","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"2255e4d7a74f67ad86c2eb1351f5c46fff97295ffd47b625d02e22122b383bdd","roadmap":"ExponentialFormulaAndLabelledStructures","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: ExponentialFormulaAndLabelledStructures

This file documents the status of the ExponentialFormulaAndLabelledStructures roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both main theorems of Layer 1 are proved: the exponential formula (1.1) and Wilf's derivative form (1.2). The set-partition counts of Layer 2 (2.1, 2.2) are also proved. Layers 1 and 2 are still partial. Layer 1 lacks the series recurrences of 1.4 and two of the operations in 1.3. Layer 2 lacks both permutation sections, 2.3 and 2.4. Layer 3, on labelled graphs, has not begun.

### Named results

- **The exponential formula**: for weights `c` with `c(0) = 0` in a commutative `ℚ`-algebra, the exponential generating function of the block-product sums over set partitions is `exp` of the generating function of the weights ([`egf_blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_blockProductSum)). The refinement by number of blocks is [`factorial_mul_coeff_egf_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow).
- **The derivative form of the exponential formula**: Wilf's recurrence `n·h(n) = ∑ₖ (n choose k)·k·c(k)·h(n − k)` for the block-product sums `h`, proved combinatorially by marking a block ([`mul_blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.mul_blockProductSum)).
- **Stirling numbers count set partitions**: the partitions of a finite set `s` into `k` blocks number `S(#s, k)`, Mathlib's recursively defined Stirling number of the second kind ([`card_finpartition_filter_card_parts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#Finset.card_finpartition_filter_card_parts)).
- **The Stirling generating function**: `k! ∑ₙ S(n, k) Xⁿ/n! = (eˣ − 1)^k` ([`factorial_smul_egf_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#TauCeti.factorial_smul_egf_stirlingSecond)).
- **The Bell generating function**: `∑ₙ Bₙ Xⁿ/n! = exp(eˣ − 1)` ([`egf_bell`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#TauCeti.egf_bell)).

### Notable definitions and infrastructure

- **Exponential generating functions and block-product sums.** [`egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf) and [`blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.blockProductSum) are the roadmap's basic objects. `egf` is injective and its coefficients can be extracted, so every count can be stated as an identity of series. A product of two such series is [the series of a binomial convolution](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_mul_egf).
- **Relabelling partitions.** A sum over the partitions of a finite set of [any function of the multiset of block sizes](https://taucetiproject.org/docs/TauCeti/Order/Partition/Finpartition.html#Finset.sum_finpartition_eq_of_card_eq) depends only on the size of the set. This covers the README's relabelling lemma for 1.2, including the factor `g(#P.parts)`. Sections 2.3, 2.4 and 3.1 all reduce to block-product sums through it.
- **Partitions with a marked part.** [Pairs of a partition and one of its blocks](https://taucetiproject.org/docs/TauCeti/Order/Partition/MarkedPart.html#Finset.sum_finpartition_sum_parts) correspond to pairs of a nonempty subset and a partition of its complement. This bijection drives the derivative form.

### Roadmap coverage

Layer 1 is partial. 1.1 and 1.2 are done, with 1.1 stated as two theorems rather than one `exponential_formula`. In 1.3, three operations are present: [addition](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_add), differentiation ([`derivative_egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.derivative_egf)) and products of finitely many series, read coefficientwise as sums over maps ([`factorial_mul_coeff_prod_egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_prod_egf)). `X_mul_egf` and `X_mul_derivative_egf` are not in the index. 1.4 (`succ_eq_sum_of_egf_eq_exp`) is not in the index either. Layer 2 is partial: 2.1 and 2.2 are done, with 2.2 split into a Stirling theorem and a Bell theorem. Neither 2.3 (`egf_card_perm_cycle_lengths`) nor any part of 2.4 is in the index. Layer 3 is untouched: the index has no `ComponentClosedGraphClass` and none of the counts of connected, 2-regular or two-colourable labelled graphs.

## The frontier

- **Permutations with restricted cycle lengths (2.3).** Prove that the permutations whose cycles, fixed points included, all have lengths satisfying `p` have generating function `exp(∑_{p(m)} Xᵐ/m)`. The relabelling step is now in place. What remains is the decomposition of a permutation into cyclic permutations of its orbits and the count `(m − 1)!` of cyclic permutations of an `m`-set. Here [`exists_equiv_permCongr_eq_finRotate`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/OrbitCount/FinRotate.html#TauCeti.exists_equiv_permCongr_eq_finRotate) may help: it says that a permutation with one orbit is a cyclic rotation in a suitable numbering.
- **Recurrences from `egf h = exp (egf f)` (1.4), with the rest of 1.3.** Prove Stanley's two recurrences for `h` and `f`, by differentiating the composite. Also add multiplication by `X` and the pointing operation `X · d⁄dX`, both by comparing coefficients.
- **Permutations weighted by their cycles (2.4).** Prove the orbit decomposition count, the compositional form `(egf g).subst L_f` and the cycle-indicator identity. These follow from 2.3 and the relabelling lemma, and [`orbitCount_eq_card_parts_partition`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/OrbitCount/Basic.html#Equiv.Perm.orbitCount_eq_card_parts_partition) is already available.
- **Component-closed graph classes (3.1).** Define `ComponentClosedGraphClass` and prove its exponential formula, using the partition of a graph's vertices into its connected components. This is the gateway to Layer 3.
- **Connected, 2-regular and two-colourable labelled graphs (3.2–3.4).** Each depends on 3.1. The 2-regular count also needs the cyclic-permutation count from 2.3.
