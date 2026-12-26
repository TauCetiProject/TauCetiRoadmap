<!--tauceti-status:v1 {"roadmap":"MobiusFunctionsOfLattices","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"worked example only: μ(I, I') = (−1)^#(I' \\ I) on lower sets when I' \\ I is an antichain, 0 otherwise","state":"done"},{"id":"Layer 6","remaining":"worked example only: the lower-set labelling by ω of the added element is an R-labeling","state":"done"}],"readme_sha":"262825ec244ffd705ce51b3a13b5ea5509ed2b01c015a2611c3e8eb026850b19","roadmap":"MobiusFunctionsOfLattices","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: MobiusFunctionsOfLattices

This file documents the status of the MobiusFunctionsOfLattices roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every numbered milestone of all six layers is proved. That covers Rota's sign theorem, the closed forms for subspace, partition and distributive lattices, and both of Stanley's flag h-vector theorems: the one for R-labelings and the one for lower sets. Two of the README's worked examples are still unstated: the Möbius function of the lattice of order ideals and the lower-set R-labeling.

### Named results

- **Rota's sign theorem**: in a graded, upper semimodular, locally finite lattice, `(−1)^(ρ(t) − ρ(s)) μ(s, t) ≥ 0` ([`IncidenceAlgebra.neg_one_pow_mul_mu_nonneg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Semimodular.html#IncidenceAlgebra.neg_one_pow_mul_mu_nonneg)).
- **The Möbius function of the subspace lattice**: for subspaces `W ≤ W'` over a field with `q` elements, with `W'/W` of dimension `m`, `μ(W, W') = (−1)^m q^(m choose 2)`. The ambient space may be infinite-dimensional ([`TauCeti.mu_Icc_submodule`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Submodule.html#TauCeti.mu_Icc_submodule)).
- **The Möbius function of the partition lattice**: for partitions `σ ≤ π` of a finite set, `μ(σ, π)` is the product over the blocks of `π` of `(−1)^(k−1) (k−1)!` ([`TauCeti.mu_setoid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Setoid.html#TauCeti.mu_setoid)). The Möbius function of a distributive lattice, `(−1)^k` or `0` according to whether `t` is the join of the `k` atoms of `[s, t]`, is its companion ([`IncidenceAlgebra.mu_distribLattice`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Distributive.html#IncidenceAlgebra.mu_distribLattice)).
- **Stanley's R-labeling theorem**: for an R-labeling of a finite bounded graded poset, the flag h-vector `β(S)` counts the maximal chains whose label word has descent set `S` ([`TauCeti.flagH_eq_numChainsWithDescents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/RLabeling/Refine.html#TauCeti.flagH_eq_numChainsWithDescents)). In particular, `(−1)^n μ(0̂, 1̂)` counts the chains with strictly decreasing labels.
- **The flag h-vector of the lower-set lattice**: for a naturally labelled finite poset, `β(S)` on its lattice of lower sets counts the linear extensions with descent set `S` (EC1 Theorem 3.13.1; [`TauCeti.flagH_lowerSet_eq_natCard_linearExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/LowerSet.html#TauCeti.flagH_lowerSet_eq_natCard_linearExtension)).

### Notable definitions and infrastructure

- **Interval invariance and the product formula** ([`OrderIso.mu_eq_mu_of_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#OrderIso.mu_eq_mu_of_Icc), [`IncidenceAlgebra.mu_pi_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Pi.html#IncidenceAlgebra.mu_pi_apply)): the subspace, partition and distributive computations each identify an interval with a simpler lattice, or with a product of lattices, and read off `μ`.
- **Flag f- and h-vectors and their inversion** ([`TauCeti.flagH`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagH), [`TauCeti.flagH_eq_of_forall_flagF_eq_sum`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagH_eq_of_forall_flagF_eq_sum)): they are defined on any graded poset by counting chains. The inversion lemma turns a decomposition `α(T) = ∑_{U ⊆ T} γ(U)` into `β(S) = γ(S)`, and both of Stanley's theorems are obtained through it.
- **Philip Hall's chain formula** ([`TauCeti.altChains_eq_mu`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MobiusChains.html#TauCeti.altChains_eq_mu)): `μ(a, b)` is an alternating sum over the chains from `a` to `b`. It reduces 6.2 to 6.1 without the zeta polynomial the README had planned to use.

### Roadmap coverage

Layers 1 through 6 are done: 1.1–1.2, 2.1 with Rota's theorem, 3.1, 4.1, 5.1–5.2 and 6.1–6.3 are all in the index. What is left are worked examples outside the numbered milestones. In Layer 5, the order-ideal formula `μ(I, I') = (−1)^#(I' \ I)` is unstated. In Layer 6, the R-labeling of lower sets by `ω` of the added element is unstated. A search of the index found neither.

## The frontier

- **The order-ideal example of Layer 5**: still to state is `μ(I, I') = (−1)^#(I' \ I)` when `I' \ I` is an antichain, and `0` otherwise. It should follow quickly from the distributive-lattice formula together with the description of covers of lower sets ([`LowerSet.covBy_iff_exists_insert`](https://taucetiproject.org/docs/TauCeti/Order/UpperLower/Grade.html#LowerSet.covBy_iff_exists_insert)).
- **The lower-set R-labeling (Layer 6 example)**: still to prove is that labelling a cover `I ⋖ J` of lower sets by `ω` of the added element is an R-labeling ([`TauCeti.IsRLabeling`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/RLabeling/Basic.html#TauCeti.IsRLabeling)). Its maximal chains are the linear extensions. That would make 6.3 a special case of 6.1, rather than leaving the two as parallel results.
