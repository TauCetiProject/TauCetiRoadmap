<!--tauceti-status:v1 {"roadmap":"LabelledPosetsAndRankSelection","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the order polynomial and Eulerian numerator (§2.2), reciprocity (§2.3), and the δ- and λ-chain conditions (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"(3.54) for every rank set S with the rank-selected subposet, the Boolean lattice (§3.2) and the subspace lattice (§3.3)","state":"partial"}],"readme_sha":"d5acfff19f5ae278870ca7baf9926f7e0b2bf15790aeec05ad8edb0a642c88f7","roadmap":"LabelledPosetsAndRankSelection","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: LabelledPosetsAndRankSelection

This file documents the status of the LabelledPosetsAndRankSelection roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: labelled posets, the complementary labelling, and the cone decomposition by linear extensions. Of Layer 2, the multivariate and principally specialized generating functions are proved, but the order polynomial, reciprocity and the chain conditions have not begun. In Layer 3 only the general flag-vector machinery is in place; rank-selected Möbius invariants and the Boolean and subspace lattices have not been reached.

### Named results

- **Stanley's theorem on P-partitions in many variables** — the series `Σ_f ∏_t x_t^(f(t))` over the `(P, γ)`-partitions is `Σ_w N_w D_w⁻¹` over the linear extensions, each cone contributing the explicit fraction of EC1 Lemma 3.15.4 ([`pPartitionMvGenFun_eq_sum_mul_invOfUnit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/MvGeneratingFunction.html#TauCeti.pPartitionMvGenFun_eq_sum_mul_invOfUnit)).
- **The principal specialization** — counting `(P, γ)`-partitions by size, the series times `∏_(k=1)^p (1 − q^k)` is a sum over linear extensions, EC1 Thm. 3.15.7; for a single labelled chain the numerator is `q^comaj` ([`pPartitionGenFun_mul_prod_one_sub_X_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/GeneratingFunction.html#TauCeti.pPartitionGenFun_mul_prod_one_sub_X_pow), [chain case](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/GeneratingFunction.html#TauCeti.pPartitionGenFun_fin_mul_prod_one_sub_X_pow)).
- **The fundamental theorem of P-partitions** — every `(P, γ)`-partition lies in the cone of exactly one linear extension, the decomposition everything else counts with ([`existsUnique_isPPartition_comp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition.html#TauCeti.existsUnique_isPPartition_comp)).
- **Labellings with the same P-partitions** — two labellings have the same `(P, γ)`-partitions exactly when they descend on the same covering pairs ([`isPPartition_congr_label_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition.html#TauCeti.isPPartition_congr_label_iff)).
- **The flag h-vector of a lattice of lower sets** — EC1 Thm. 3.13.1, counting linear extensions by descent set; this is the route to the Boolean-lattice case of Layer 3 ([`flagH_lowerSet_eq_natCard_linearExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/LowerSet.html#TauCeti.flagH_lowerSet_eq_natCard_linearExtension)).

### Notable definitions and infrastructure

- **The complementary labelling** `γ̄`, which reverses the relative order of labels and complements the descent sets of label words. It also turns Stanley's order-reversing `(P, ω)`-partitions into `(Pᵒᵈ, ω̄)`-partitions. Reciprocity will run on it ([`complLabel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/ComplLabel.html#TauCeti.complLabel)).
- **The cone parametrization**, a bijection from `ℕ^p` to the partitions compatible with one linear extension. It records the size `comaj + Σ_i (p − i) a_i` and the condition for all values to lie below `m`, which is what the order polynomial will need ([`pPartitionConeEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/Cone.html#TauCeti.pPartitionConeEquiv)).
- **Flag f- and h-vectors** of graded posets. They come with subset-transform inversion and uniqueness, (3.53) of §3.1 ([`flagH`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagH), [`flagH_eq_of_forall_flagF_eq_sum`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagH_eq_of_forall_flagF_eq_sum)).

### Roadmap coverage

**Layer 1 is done.** Every bullet of §1.1 is proved: the translation, label words, dependence on the labelling, and natural labellings. So is the cone parametrization of §1.2, with its size and bound formulas. **Layer 2 is partial.** §2.1 is done, and the size series of §2.2 is proved. The order polynomial `Ω_(P,γ)`, its binomial expansion and the Eulerian numerator `A_(P,γ)` are not in the tree, and nothing of §2.3 or §2.4 is either. **Layer 3 is partial.** Of §3.1, the flag vectors, (3.53) with uniqueness, and the behaviour at ranks `0` and `n` are present. The Möbius formula (3.54) is present only for the full rank set ([`neg_one_pow_mul_mu_eq_flagH_Ioo`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MobiusChains.html#TauCeti.neg_one_pow_mul_mu_eq_flagH_Ioo)). §3.2 and §3.3 are not stated.

## The frontier

- **The order polynomial (§2.2)** — define `Ω_(P,γ)`, prove it is a polynomial of degree `p` with leading coefficient `e(P)/p!`, and prove the cone sum `Σ_w ((m − 1 − des + p) choose p)` and EC1 Thm. 3.15.8. The cone bound is ready, and the chain case is [`natCard_isPPartition_eq_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/Chain.html#TauCeti.natCard_isPPartition_eq_choose).
- **Reciprocity (§2.3)** — `x_P F_(P,γ̄) = (−1)^p F_(P,γ)(1/x)` and the count `(−1)^p Ω_(P,γ)(−m)`. The combinatorial input, complemented descent sets, is in place. The rest needs the rational-function substitution and polynomial reciprocity of SymbolicMethodAndCombinatorialClasses §2.4, and the order polynomial above.
- **The rank-selected Möbius invariant (§3.1)** — `β(S) = −(−1)^(#S) μ(0̂, 1̂)` in `P̂_S` for every `S`. Only the full rank set is proved, and the rank-selected subposet with new bounds is not yet defined.
- **The Boolean and subspace lattices (§§3.2–3.3)** — identify `β(S)` with [the number of permutations with descent set `S`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Class.html#TauCeti.betaDescent), via the lower-set theorem on an antichain. Identify it with `Σ Q^(inv w)` over the same permutations, via [the count of partial flags](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/Flag/Card.html#TauCeti.card_partialFlag_eq_qMultinomial). Both prerequisites exist.
- **The δ- and λ-chain conditions (§2.4)** — the monic degree of `W_P`, Thm. 3.15.16 and Cor. 3.15.18. These wait on reciprocity.
