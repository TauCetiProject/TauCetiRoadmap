<!--tauceti-status:v1 {"roadmap":"MobiusFunctionsOfLattices","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.1: μ(W, W') = (−1)^m q^(m choose 2) on subspace intervals over a finite field, via the coatom recurrence","state":"untouched"},{"id":"Layer 4","remaining":"4.1: the blockwise formula for μ(σ, π) on set partitions (Setoid α)","state":"untouched"},{"id":"Layer 5","remaining":"5.2, the distributive formula μ(s, t) = (−1)^k; 5.1 exists only at ⊥ (P. Hall's theorem), not for a general interval","state":"partial"},{"id":"Layer 6","remaining":"6.1–6.3: R-labelings, flag h-vectors and descent sets; zeta polynomial and chain counts from EulerianPosetsAndCdIndex not found","state":"untouched"}],"readme_sha":"45a23fd2b65d0bebfd913256d27b55d7b9289f24308fee4f99b357d0b124c50d","roadmap":"MobiusFunctionsOfLattices","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MobiusFunctionsOfLattices

This file documents the status of the MobiusFunctionsOfLattices roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (intervals and products) and Layer 2 (semimodular lattices, up to Rota's sign theorem) are done. Layer 5 is partial: the vanishing half is in place for intervals that start at the bottom element. The closed forms for subspace and partition lattices and the R-labeling layer have not begun.

### Named results

- **Rota's sign theorem**: in a graded, upper semimodular, locally finite lattice, `(−1)^(ρ(t) − ρ(s)) μ(s, t) ≥ 0`, so the Möbius function alternates in sign with the rank ([`IncidenceAlgebra.neg_one_pow_mul_mu_nonneg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Semimodular.html#IncidenceAlgebra.neg_one_pow_mul_mu_nonneg)).
- **The coatom recurrence**: if `s ⋖ a ≤ u` in an upper semimodular lattice, then `μ(s, u)` is minus the sum of `μ(s, t)` over the coatoms `t` of `[s, u]` not above `a`. It is derived from Tau Ceti's Weisner theorem and will also drive the subspace computation ([`IncidenceAlgebra.mu_eq_neg_sum_filter_covBy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Semimodular.html#IncidenceAlgebra.mu_eq_neg_sum_filter_covBy)).
- **Stanley's semimodularity is upper semimodularity**: for locally finite lattices, Stanley's definition is equivalent to Mathlib's `IsUpperModularLattice` ([`TauCeti.isUpperModularLattice_iff_isWeakUpperModularLattice`](https://taucetiproject.org/docs/TauCeti/Order/ModularLattice/LocallyFinite.html#TauCeti.isUpperModularLattice_iff_isWeakUpperModularLattice)).
- **Invariance under interval isomorphism**: `μ(a, b) = μ(c, d)` whenever `[a, b]` and `[c, d]` are order-isomorphic ([`OrderIso.mu_eq_mu_of_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#OrderIso.mu_eq_mu_of_Icc)).
- **The product formula**: on a finite product of locally finite posets, `μ(x, y) = ∏ᵢ μ(xᵢ, yᵢ)` ([`IncidenceAlgebra.mu_pi_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Pi.html#IncidenceAlgebra.mu_pi_apply)). Combined with the previous result, it gives `μ(s, t) = (−1)^#(t \ s)` on finite subsets ([`Finset.mu_eq_neg_one_pow_card_sdiff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Finset.html#Finset.mu_eq_neg_one_pow_card_sdiff)).

### Notable definitions and infrastructure

- **The product of incidence algebras** ([`IncidenceAlgebra.pi`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Pi.html#IncidenceAlgebra.pi)): it is multiplicative and sends deltas to the delta and zetas to the zeta, so any Möbius computation on a product reduces to its factors. The boolean-algebra step of the distributive-lattice formula needs exactly this.
- **Restriction to order-connected subsets** ([`IncidenceAlgebra.mu_subtype`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#IncidenceAlgebra.mu_subtype)): the Möbius function of an interval, viewed as a poset in its own right, is the restriction of the ambient one. Statements proved at `⊥` or on `[0̂, 1̂]` can be transported to arbitrary intervals this way.

### Roadmap coverage

Layers 1 and 2 are done: 1.1, 1.2, the boolean example, and 2.1–2.3 are all in the tree. Layer 5 is partial. P. Hall's theorem ([`TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero)) gives `μ(⊥, x) = 0` when the atoms below `x` have a join strictly below `x`, which is 5.1 for intervals that start at the bottom. The general-interval statement is not stated separately. The distributive formula 5.2 was not found. Layers 3, 4 and 6 are untouched. The index has no Möbius value for subspace lattices or for the full set-partition lattice. The Möbius function of the noncrossing-partition lattice is present, but that is a different lattice. There are no R-labelings, descent sets or flag h-vectors.

## The frontier

- **Distributive lattices (5.2)**: still to prove are that `[s, t]` is boolean when `t` is the join of its atoms, and hence that `μ(s, t) = (−1)^k`. The 5.1 vanishing also has to be moved from `⊥` to a general interval `[s, t]`. Every ingredient (1.1, 1.2, P. Hall's theorem and restriction to intervals) is already present.
- **The subspace lattice (3.1)**: still to prove is `μ(W, W') = (−1)^m q^(m choose 2)`. This needs a count of the coatoms of `[W, W']` not above a fixed line, fed into the coatom recurrence, which is now available.
- **The partition lattice (4.1)**: still to prove is the blockwise formula `∏ (−1)^(k−1) (k−1)!` for `μ(σ, π)` on `Setoid α`. Weisner's theorem ([`IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero)) and the product formula are in place. Nothing specific to partitions has landed.
- **R-labelings (6.1–6.3)**: not begun. Before 6.1 can be stated, the flag f- and h-vectors and the descent sets have to be written down. For 6.2, the zeta polynomial and chain counts from EulerianPosetsAndCdIndex are also needed, and I found neither in the tree index.
