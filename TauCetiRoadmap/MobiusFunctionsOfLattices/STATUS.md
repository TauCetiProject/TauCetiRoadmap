<!--tauceti-status:v1 {"roadmap":"MobiusFunctionsOfLattices","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.3: flagH of LowerSet Q at S equals the number of linear extensions with descent set S (the chain/linear-extension count is in place)","state":"partial"}],"readme_sha":"45a23fd2b65d0bebfd913256d27b55d7b9289f24308fee4f99b357d0b124c50d","roadmap":"MobiusFunctionsOfLattices","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MobiusFunctionsOfLattices

This file documents the status of the MobiusFunctionsOfLattices roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–5 are done. Every closed form the roadmap promises is proved: Rota's sign theorem, and the Möbius functions of subspace, partition and distributive lattices. In Layer 6, the R-labeling theorem and its count of decreasing chains are proved. What remains is the last step of 6.3, the flag h-vector of the lower-set lattice.

### Named results

- **Rota's sign theorem**: in a graded, upper semimodular, locally finite lattice, `(−1)^(ρ(t) − ρ(s)) μ(s, t) ≥ 0` ([`IncidenceAlgebra.neg_one_pow_mul_mu_nonneg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Semimodular.html#IncidenceAlgebra.neg_one_pow_mul_mu_nonneg)).
- **The Möbius function of the subspace lattice**: for subspaces `W ≤ W'` over a field with `q` elements, with `W'/W` of dimension `m`, `μ(W, W') = (−1)^m q^(m choose 2)`, and the ambient space may be infinite-dimensional ([`TauCeti.mu_Icc_submodule`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Submodule.html#TauCeti.mu_Icc_submodule)).
- **The Möbius function of the partition lattice**: for partitions `σ ≤ π` of a finite set, `μ(σ, π)` is the product over the blocks of `π` of `(−1)^(k−1) (k−1)!`, where `k` is the number of blocks of `σ` in that block. In particular `μ(⊥, ⊤) = (−1)^(n−1) (n−1)!` ([`TauCeti.mu_setoid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Setoid.html#TauCeti.mu_setoid)).
- **The Möbius function of a distributive lattice**: `μ(s, t) = (−1)^k` when `t` is the join of the `k` atoms of `[s, t]`, and `0` otherwise ([`IncidenceAlgebra.mu_distribLattice`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Distributive.html#IncidenceAlgebra.mu_distribLattice)).
- **Stanley's R-labeling theorem**: for an R-labeling of a finite bounded graded poset, the flag h-vector `β(S)` counts the maximal chains whose label word has descent set `S` ([`TauCeti.flagH_eq_numChainsWithDescents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/RLabeling/Refine.html#TauCeti.flagH_eq_numChainsWithDescents)).

### Notable definitions and infrastructure

- **Interval invariance and the product formula** ([`OrderIso.mu_eq_mu_of_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#OrderIso.mu_eq_mu_of_Icc), [`IncidenceAlgebra.mu_pi_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Pi.html#IncidenceAlgebra.mu_pi_apply)): the subspace, partition and distributive computations all identify an interval with a simpler lattice or with a product of lattices, and then read off `μ`.
- **Flag f- and h-vectors** ([`TauCeti.flagH`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagH)): they are defined on any graded poset by counting chains with a given set of ranks. Layer 6 is stated in these terms.
- **Philip Hall's chain formula** ([`TauCeti.altChains_eq_mu`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MobiusChains.html#TauCeti.altChains_eq_mu)): `μ(a, b)` is the alternating sum over the chains from `a` to `b`. It gives `(−1)^n μ(0̂, 1̂) = β({1, …, n − 1})`, which reduces 6.2 to 6.1 without the zeta polynomial the README had planned to use.

### Roadmap coverage

- **Layers 1 and 2** are done, as before.
- **Layer 3** (3.1) and **Layer 4** (4.1) are done, including the special values at `[0, V]` and `[⊥, ⊤]`.
- **Layer 5** is done. The vanishing 5.1 now holds on every interval ([`IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le)), and 5.2 is proved.
- **Layer 6** is partial.
  - 6.1 is done.
  - 6.2 is done ([`TauCeti.neg_one_pow_mul_mu_eq_numChainsWithDescents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/RLabeling/Mobius.html#TauCeti.neg_one_pow_mul_mu_eq_numChainsWithDescents)).
  - For 6.3, two pieces are in place: the grading of lower sets by cardinality, and the matching of chains of lower sets with linear extensions with prescribed descents ([`TauCeti.natCard_lowerSet_chain_eq_natCard_linearExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/LowerSet.html#TauCeti.natCard_lowerSet_chain_eq_natCard_linearExtension)). I found no theorem in the index that states `β(S)` for `LowerSet Q`.

## The frontier

- **The flag h-vector of the lower-set lattice (6.3)**: still to prove is that `flagH` of `LowerSet Q` at `S` equals the number of linear extensions whose `ω`-word has descent set `S`. The chain count is in place, so what should remain is the inclusion–exclusion step, which 6.1 already carries out for R-labelings.
- **The lower-set R-labeling (Layer 6 example)**: labelling a cover `I ⋖ J` of lower sets by `ω` of the added element should be shown to be an R-labeling. That would tie 6.1 to 6.3. The index has no such statement.
- **The order-ideal example of Layer 5**: `μ(I, I') = (−1)^#(I' \ I)` when `I' \ I` is an antichain, and `0` otherwise. It is now a short consequence of 5.2 together with the description of covers of lower sets ([`LowerSet.covBy_iff_exists_insert`](https://taucetiproject.org/docs/TauCeti/Order/UpperLower/Grade.html#LowerSet.covBy_iff_exists_insert)), and I found no statement of it.
