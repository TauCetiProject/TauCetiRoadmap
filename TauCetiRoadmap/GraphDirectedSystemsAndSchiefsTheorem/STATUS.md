<!--tauceti-status:v1 {"roadmap":"GraphDirectedSystemsAndSchiefsTheorem","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bound of μH[s] on subsets of an attractor by every cover (1.2) and null overlaps of incomparable cylinders (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the strong open set condition and Schief's converse, positive measure gives the (strong) open set condition (2.1)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"40a1e90c9972ec305d26c746d3aaf382c636beda85765812ae0f7c1802aa80c2","roadmap":"GraphDirectedSystemsAndSchiefsTheorem","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: GraphDirectedSystemsAndSchiefsTheorem

This file documents the status of the GraphDirectedSystemsAndSchiefsTheorem roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One of the two headline results for ordinary self-similar sets is proved: a self-similar set of positive volume is the closure of its interior. Schief's theorem, the cover bound and null-overlap lemmas of Layer 1, and all of the graph-directed theory (Layers 3–5) have not begun.

### Named results

- **Self-similar sets of positive volume** — for similarities of an `n`-dimensional real normed space with `Σ rᵢ^n = 1`, an attractor of positive `n`-dimensional Hausdorff measure is the closure of its interior ([`closure_interior_eq_of_hausdorffMeasure_pos`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Interior.html#TauCeti.IFS.IsAttractor.closure_interior_eq_of_hausdorffMeasure_pos)). This is target 2.2, proved without an open set condition hypothesis and without Schief's theorem.
- **The interior criterion** — under the same hypotheses, the attractor has nonempty interior exactly when its `n`-dimensional Hausdorff measure is positive ([`interior_nonempty_iff_hausdorffMeasure_pos`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Interior.html#TauCeti.IFS.IsAttractor.interior_nonempty_iff_hausdorffMeasure_pos)), Bishop and Peres's Corollary 9.6.2 in its two-sided form.
- **Porous sets are null** — a porous set of a finite-dimensional real normed space, one whose small balls about its points contain balls missing it, has measure zero for every additive Haar measure ([`measure_eq_zero_of_forall_exists_ball_subset_closedBall_sdiff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/Besicovitch.html#TauCeti.measure_eq_zero_of_forall_exists_ball_subset_closedBall_sdiff)).

### Notable definitions and infrastructure

- **Similarities are onto.** In finite dimension the maps of a similarity system [are surjective](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Interior.html#TauCeti.IFS.IsSimilarity.surjective) and open, by invariance of domain. Steps (1), (2), (4) and (5) of the route to Schief's theorem depend on this.
- **The open set condition and Moran–Hutchinson** are already in Tau Ceti on `TauCeti.IFS`: [`TauCeti.IFS.OpenSetCondition`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/OpenSetCondition.html#TauCeti.IFS.OpenSetCondition), and the theorem that [the open set condition gives positive measure](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Similarity/HausdorffDimension.html#TauCeti.IFS.IsAttractor.hausdorffMeasure_pos_of_openSetCondition). So the definition of 1.1 and the easy direction of Schief's equivalence are in place.
- **The Perron–Frobenius suppliers** that Layers 4 and 5 call for are all in the tree index, as is the Hausdorff-distance bound for Lipschitz images used in 3.2. These include [the positive eigenvector of an irreducible matrix](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.html#Matrix.IsIrreducible.exists_mulVec_eq_smul) and the Collatz–Wielandt lower bound.

### Roadmap coverage

Layer 1 is partial: the open set condition of 1.1 and the word and cut-set facts it lists are present. Two targets are missing: the bound of `μH[s]` on subsets of an attractor by every cover (1.2) and the nullity of overlaps of incomparable cylinders (1.3). I searched for both and found nothing. Layer 2 is partial: 2.2 is done, but 2.1 is not. Neither the strong open set condition nor the converse (positive measure gives the open set condition) is in the index. Layers 3, 4 and 5 are untouched: no `GraphIFS` structure, weighted incidence matrix, Perron root or graph-directed open set condition appears in the tree index.

## The frontier

- **The cover bound (1.2)** — `μH[s] A ≤ Σ (diam tₙ)^s` for every `A ⊆ K` and every countable cover, with no bound on the diameters. All its suppliers, including `hK.hausdorffMeasure_le`, are present. Step (1) of Schief's theorem needs it.
- **Null overlaps of cylinders (1.3)** — `μH[s](K_σ ∩ K_τ) = 0` for incomparable words. It needs only cut-set sums and `hK.hausdorffMeasure_lt_top`, both present.
- **Schief's theorem (2.1)** — define the strong open set condition and prove the three-way equivalence. Its prerequisites are 1.2, 1.3 and the surjectivity of similarities, which is now available. The direction from the open set condition to positive measure already exists.
- **Graph-directed systems and their attractors (3.1–3.2)** — define `GraphIFS` with its attractor and similarity predicates, then prove existence and uniqueness by contraction on families of nonempty compacts. This needs nothing from Layers 1–2, and the README supplies the proof in `Suggested.lean`.
- **The Perron root and its exponent (4.1–4.2)** — the weighted incidence matrix, strong connectivity, and the strictly decreasing continuous `Φ` with a unique `s`. These follow from Layer 3 and the Collatz–Wielandt bounds already in Tau Ceti. Layer 5 (Mauldin–Williams) follows them.
