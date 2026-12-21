<!--tauceti-status:v1 {"roadmap":"ExponentialFormulaAndLabelledStructures","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the derivative form 1.2 (mul_blockProductSum, Wilf's recurrence) and its relabelling step","state":"partial"},{"id":"Layer 2","remaining":"2.3, permutations with restricted cycle lengths (egf_card_perm_cycle_lengths)","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"59ffc0f1744e2e117bbb2ca1faf32383e5f09bbf54213ffc8a275300995eff2c","roadmap":"ExponentialFormulaAndLabelledStructures","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ExponentialFormulaAndLabelledStructures

This file documents the status of the ExponentialFormulaAndLabelledStructures roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The exponential formula (1.1) is proved. So are the facts that Stirling numbers count set partitions and the generating functions of the Stirling and Bell numbers (2.1 and 2.2). Layers 1 and 2 are each partial: one item is missing from each, Wilf's derivative form (1.2) and permutations with restricted cycle lengths (2.3). Layer 3, on labelled graphs, has not begun.

### Named results

- **The exponential formula**: for weights `c` with `c(0) = 0` in a commutative `ℚ`-algebra, the exponential generating function of the sums of block-weight products over set partitions is `exp` of the generating function of the weights ([`egf_blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_blockProductSum)).
- **The exponential formula with `k` blocks**: `k!` times the same sum, restricted to partitions with exactly `k` blocks, is `n!` times the coefficient of `Xⁿ` in `C^k` ([`factorial_mul_coeff_egf_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow)).
- **Stirling numbers count set partitions**: the partitions of a finite set `s` into `k` blocks number `S(#s, k)`, Mathlib's recursively defined Stirling number of the second kind ([`card_finpartition_filter_card_parts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#Finset.card_finpartition_filter_card_parts)).
- **The Stirling generating function**: `k! ∑ₙ S(n, k) Xⁿ/n! = (eˣ − 1)^k` ([`factorial_smul_egf_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#TauCeti.factorial_smul_egf_stirlingSecond)).
- **The Bell generating function**: `∑ₙ Bₙ Xⁿ/n! = exp(eˣ − 1)` ([`egf_bell`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#TauCeti.egf_bell)).

### Notable definitions and infrastructure

- **Exponential generating functions and block-product sums.** [`egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf) and [`blockProductSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.blockProductSum) are the roadmap's basic objects. `egf` is injective and its coefficients can be extracted, so every count can be stated as an identity of series. Products of these series [are binomial convolutions](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_mul_egf) of the underlying sequences.
- **Labelled partitions as surjections.** [`labelledEquivSurjective`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Surjection.html#Finpartition.labelledEquivSurjective) identifies a partition whose blocks are labelled by `ι` with a surjection onto `ι`. This gives the factor `k!` between ordered and unordered partitions in the proof of 1.1.
- **Relabelling partitions.** [Pulling back along a map that is injective on `s`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Finpartition.html#Finpartition.comap_bijective_of_injOn) is a bijection from the partitions of `f '' s` onto those of `s`. The relabelling step of 1.2, which 2.3 and 3.1 also need, is built on a bijection of this kind. The statement of that step, that a block-product sum over a finite set depends only on the size of the set, is not in the index.

### Roadmap coverage

Layer 1 is partial. The exponential formula (1.1) is done, stated as two theorems rather than as one `exponential_formula`. The derivative form (1.2) is missing; only the lemma that [differentiating an exponential generating function shifts the sequence](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.derivative_egf) is there. Layer 2 is partial: 2.1 and 2.2 are done, with 2.2 split into a Stirling theorem and a Bell theorem, while 2.3 (permutations with restricted cycle lengths) is missing. Layer 3 is untouched. It has no `ComponentClosedGraphClass`, and none of the counts of connected, 2-regular or two-colourable labelled graphs.

## The frontier

- **The derivative form (1.2).** Prove Wilf's recurrence `n·h(n) = ∑ₖ (n choose k)·k·c(k)·h(n − k)` for `h = blockProductSum c`, with no hypothesis on `c(0)`. The first step is to show that a block-product sum over a finite set depends only on its size, using the relabelling bijection already in place.
- **Permutations with restricted cycle lengths (2.3).** Show that the permutations whose cycles, fixed points included, all have lengths satisfying `p` have generating function `exp(∑_{p(m)} Xᵐ/m)`. This needs the decomposition of a permutation into cyclic permutations of its orbits, the count `(m − 1)!` of cyclic permutations of an `m`-set, and the relabelling step of 1.2.
- **Component-closed graph classes (3.1).** Define `ComponentClosedGraphClass` and prove its exponential formula, through the partition of a graph's vertices into its connected components. This is the gateway to the rest of Layer 3.
- **Connected and 2-regular labelled graphs (3.2, 3.3).** Once 3.1 is in place: the connected graphs have generating function `log ∑ 2^(n choose 2) Xⁿ/n!`, and there are `(m − 1)!/2` connected 2-regular graphs on `m ≥ 3` vertices. The 2-regular count also needs the cyclic-permutation count from 2.3.
- **Two-colourable labelled graphs (3.4).** Prove `(egf β)² = ∑ γₙ Xⁿ/n!`, where `β(n)` counts the two-colourable graphs on `n` vertices and `γₙ = ∑ₖ (n choose k) 2^(k(n − k))`. The proof counts pairs of a graph and a proper 2-colouring. It depends on 3.1.
