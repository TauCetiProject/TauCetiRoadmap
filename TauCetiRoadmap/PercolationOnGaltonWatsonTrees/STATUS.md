<!--tauceti-status:v1 {"roadmap":"PercolationOnGaltonWatsonTrees","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"bond field (2.1), law of the cluster tree as BGW of the thinned law (2.2), annealed percolation probability (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"recursion for θ_T, inherited zero–one law, no percolation at or below 1/m, p_c = 1/m and br T = m on survival","state":"untouched"},{"id":"Layer 4","remaining":"a.s. limsup |T_n|^(1/n) ≤ m and |T_n|^(1/n) → m on survival","state":"untouched"},{"id":"Layer 5","remaining":"joint law of L and L*, the reduced tree as a BGW tree, and the d-ary subtree probability","state":"untouched"}],"readme_sha":"17348a7e7e1782d6231bec06d44d60bb5bcbe283ff56544b7d4aca2043ac62da","roadmap":"PercolationOnGaltonWatsonTrees","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: PercolationOnGaltonWatsonTrees

This file documents the status of the PercolationOnGaltonWatsonTrees roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the thinned offspring law, is done. Layers 2 to 5 have not begun: the tree index has no declaration that puts percolation on the random tree, nor the cluster tree, the inherited zero–one law, the critical point, the growth rate or the reduced tree.

### Named results

- **The mean of the thinned law** — for every offspring law `ν` of mean `m ∈ [0, ∞]`, thinning with retention probability `p` gives a law of mean `p m`, with no moment assumption and `m = ∞` allowed ([`offspringMean_thinLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.offspringMean_thinLaw)).
- **The generating function of the thinned law** — on `[-1, 1]` the thinned law has generating function `s ↦ f(1 − p + p s)`, where `f` is the generating function of `ν` ([`pgf_thinLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.pgf_thinLaw)).

### Notable definitions and infrastructure

- **Binomial thinning** — [`thinLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.thinLaw) is the law of `Bin(L, p)` with `L ~ ν`. It is the offspring law the cluster of Layer 2 is meant to have, the law of `L*` in Layer 5.1, and the law that the `d`-ary subtree recursion of Layer 5.3 thresholds at `d`. It comes with the boundary cases `p = 1` and `p = 0`, the point-mass case `thin_p δ_n = Bin(n, p)` ([`thinLaw_dirac`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.thinLaw_dirac)), and additivity and scaling in `ν`.
- **The BGW tree law** — the supplier's [`bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw), with its root-degree law and cylinder formula, is in the library. It is the space on which Layers 2 to 5 will be stated.

### Roadmap coverage

Layer 1 is done. Both its sections (1.1 and 1.2) and the bullets of 1.1 are in the library: the thinned law is a probability measure, `thin_1 ν = ν`, and `thin_0 ν = δ_0`. Layers 2 (percolation on the random tree), 3 (the critical point, Lyons's theorem for BGW trees and `br T = m`), 4 (growth of the generations) and 5 (reduced trees and `d`-ary subtrees) are untouched. A search of the tree index for the bond field, the cluster and kept trees, inherited sets, the reduced tree and law, rooted `d`-ary subtrees, and almost-sure statements about `p_c`, `br` or generation growth of BGW trees found nothing. Percolation on a fixed locally finite tree (`θ_T`, `p_c(T)`) is not in the index either. Only the lattice `ℤ^d` versions of `percolationProb` and `criticalProb` are there. The tree's [`branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber) is in the index.

## The frontier

- **One bond field for every tree (2.1)** — already proved in `Suggested.lean` and waiting to be moved into the library. It needs the fixed-tree percolation law and `θ_T` of BranchingNumberAndTreePercolation §3.1, which the index does not yet hold. The README allows copying them verbatim in the meantime.
- **The recursion over the children of the root (3.1)** — `θ_T(p) = 1 − ∏_j (1 − p θ_(T_j)(p))` on a fixed tree. It needs only fixed-tree percolation and Bernoulli-set pull-backs, not the random tree, so it can proceed in parallel with Layer 2.
- **The cluster of a BGW tree is a BGW tree (2.2)** — the law of the cluster tree is `BGW_(thin_p ν)`. Layer 1 now supplies its offspring law. It still needs the relabelled kept subtree, and the branching property and its uniqueness from BienaymeGaltonWatsonTrees §3.2, which I did not find in the tree index. Layers 2.3 and 3.3–3.6 all hang on this result.
- **`d`-ary subtrees (5.3)** — the least-fixed-point formula needs only Layer 1, the BGW law and its branching property, plus the pinned binomial stochastic-order lemma. That makes it the Layer 5 target closest to reach.
- **The upper growth bound (4.1)** — Markov's inequality and Borel–Cantelli. It is blocked on identifying the generation sizes of `bgwLaw` with a BGW process (BienaymeGaltonWatsonTrees §3.3), which the index does not show.
