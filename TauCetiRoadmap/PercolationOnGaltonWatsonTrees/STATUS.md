<!--tauceti-status:v1 {"roadmap":"PercolationOnGaltonWatsonTrees","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"bond-field identification with θ_T (2.1) and the annealed formula ∫ θ_T(p) = 1 − q(thin_p ν) (2.3)","state":"partial"},{"id":"Layer 3","remaining":"no percolation for p m ≤ 1 (3.3), p_c(T) = 1/m on survival (3.4), none at p_c (3.5), and the lower half of br T = m (3.6)","state":"partial"},{"id":"Layer 4","remaining":"|T_n|^(1/n) → m almost surely on survival (4.2)","state":"partial"},{"id":"Layer 5","remaining":"the BGW law of the reduced tree given survival (5.2) and the d-ary subtree probability (5.3)","state":"partial"}],"readme_sha":"17348a7e7e1782d6231bec06d44d60bb5bcbe283ff56544b7d4aca2043ac62da","roadmap":"PercolationOnGaltonWatsonTrees","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: PercolationOnGaltonWatsonTrees

This file documents the status of the PercolationOnGaltonWatsonTrees roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done and every other layer is partial. Not yet proved: the annealed percolation probability, the critical point `p_c(T) = 1/m` and everything downstream of it, the law of the reduced tree, and `d`-ary subtrees.

### Named results

- **The cluster of a BGW tree is a BGW tree** — under a BGW tree and an independent Bernoulli(`p`) random set of non-root words, the open part of the tree, renumbered in order, is a BGW tree with the binomially thinned offspring law ([`map_keptTree_prod_setBernoulli`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ClusterTree.html#MeasureTheory.Measure.map_keptTree_prod_setBernoulli)).
- **The zero–one law for inherited properties** — a measurable set of trees that contains the finite trees and is closed under passing to root subtrees has BGW probability `q` or `1` (Lyons–Peres, Proposition 5.6; [`bgwLaw_eq_extinctionProb_or_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Inherited.html#MeasureTheory.Measure.bgwLaw_eq_extinctionProb_or_eq_one)).
- **The recursion for the percolation probability** — on every locally finite tree, `θ_T(p) = 1 − ∏_j (1 − p θ_{T_j}(p))` over the children of the root ([`percolationProb_eq_one_sub_prod`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Tree/Recursion.html#TauCeti.LocallyFiniteTree.percolationProb_eq_one_sub_prod)).
- **The upper growth bound** — almost surely `limsup |T_n|^(1/n) ≤ m`, with no moment assumption and `m = ∞` allowed ([`ae_limsup_generationSize_le`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Growth.html#MeasureTheory.Measure.ae_limsup_generationSize_le)). It gives `br T ≤ m` almost surely ([`ae_branchingNumber_le_offspringMean`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Growth.html#MeasureTheory.Measure.ae_branchingNumber_le_offspringMean)).
- **Children with an infinite line of descent** — `E[s^(L − L*) t^(L*)] = f(q s + (1 − q) t)`, so `L*` has the law of the thinning of `ν` by `1 − q`. This holds for every offspring law on `ℕ`, not only those of bounded support (Lyons–Peres, Proposition 5.28 (iii); [`integral_reducedTree_rootDegree`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ReducedTree.html#MeasureTheory.Measure.integral_reducedTree_rootDegree)).

### Notable definitions and infrastructure

- **Kept subtrees** — [`keptTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/KeptSubtree.html#TauCeti.LocallyFiniteTree.keptTree) retains the vertices whose non-root prefixes satisfy a predicate and renumbers the children. It is jointly measurable in the tree and the predicate. The cluster tree and the [reduced tree](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/ReducedTree.html#TauCeti.LocallyFiniteTree.reducedTree) are both instances of it.
- **The branching property** — [`IsBGW`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/BranchingProperty.html#MeasureTheory.Measure.IsBGW) has [uniqueness](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/BranchingProperty.html#MeasureTheory.Measure.IsBGW.unique), a test on rectangles, and the identity `P(all root subtrees in A) = f(μ A)`. These identify the cluster's law, drive the zero–one law, and are what 5.2 and 5.3 need.
- **The reduced offspring law** — [`reducedLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ReducedLaw.html#MeasureTheory.Measure.reducedLaw) is the thinning by `1 − q` conditioned to be nonzero. It is already shown to have generating function `(f(q + (1 − q)s) − q)/(1 − q)`, mean `m` and no mass at `0`, and to be zero exactly when `q = 1`.

### Roadmap coverage

Layer 1 is done.

Layer 2 has its main theorem, 2.2. In that statement the bond field is a Bernoulli random set used directly. A search found no separate identification of its probability of an infinite cluster with `θ_T(p)` (2.1), and no annealed formula `∫ θ_T(p) = 1 − q(thin_p ν)` (2.3).

Layer 3 has 3.1 and 3.2, and the inheritance of `{θ_T(p) = 0}` that 3.4 uses. From 3.6 only the upper half `br T ≤ m` is in. Sections 3.3–3.5 are not in the index.

Layer 4 has 4.1. For 4.2 only `gr T ≤ m` almost surely is in, and the limit on survival is not.

Layer 5 has 5.1 and the bullet of 5.2 on `reducedLaw`. The law of the reduced tree given survival and the `d`-ary subtree theorem 5.3 were not found.

## The frontier

- **The annealed percolation probability (2.3)** — `∫ θ_T(p) dBGW_ν = 1 − q(thin_p ν)`. This needs `T ↦ θ_T(p)` to be measurable, and the Bernoulli random set, cut down to the vertices of `T`, to be identified with [the fixed-tree percolation law](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Tree/Basic.html#TauCeti.LocallyFiniteTree.percolationProb) (2.1). The cluster theorem and [`bgwLaw_isFinite`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/GenerationSize.html#MeasureTheory.Measure.bgwLaw_isFinite) then give the formula. Everything in 3.3–3.6 waits on it.
- **Lyons's theorem for BGW trees (3.3–3.5)** — no percolation for `p m ≤ 1`, and `p_c(T) = 1/m` on survival. The recursion, the zero–one law and the inheritance of `{θ_T(p) = 0}` are in place, so only 2.3 is missing.
- **`br T = m` on survival (3.6)** — the lower half remains. It follows from 3.4 and the fixed-tree [Lyons theorem](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Tree/Lyons.html#TauCeti.LocallyFiniteTree.ofReal_criticalProb_eq_inv_branchingNumber).
- **Growth on survival (4.2)** — `|T_n|^(1/n) → m`. This needs 3.6, together with [`br T ≤ gr T`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Growth.html#TauCeti.LocallyFiniteTree.branchingNumber_le_lowerGrowth), which is already in the index.
- **The reduced tree and `d`-ary subtrees (5.2, 5.3)** — the BGW law of the reduced tree given survival, and the least-fixed-point formula for a `d`-ary subtree at the root. Neither depends on Layer 3. Both need only the branching property and its uniqueness, the reduced tree, and `reducedLaw`, all of which are now in the library.
