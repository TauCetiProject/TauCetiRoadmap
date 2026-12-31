<!--tauceti-status:v1 {"roadmap":"AsymptoticDimension","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the squares {n²}, trees (§3.2), the covering theorem for the simplex and asdim of normed spaces and ℤⁿ (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"§4.2 (asdim ℤⁿ = n, free groups, infinite dimension) and §4.3 (hyperbolic groups have finite asymptotic dimension)","state":"partial"}],"readme_sha":"03daa7db2feecd944db81f3811c7d5ac25df896bfd5bafb086f7784af47f753d","roadmap":"AsymptoticDimension","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: AsymptoticDimension

This file documents the status of the AsymptoticDimension roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the definition and its equivalent forms) and Layer 2 (coarse invariance, finite unions, products) are done. So is the general theory of the asymptotic dimension of a finitely generated group (§4.1). What remains is computation: trees, Euclidean spaces with the covering theorem, `ℤⁿ`, free groups and hyperbolic groups have not begun.

### Named results

- **Coarse invariance** — a coarse embedding `X → Y` gives `asdim X ≤ asdim Y` ([`Metric.IsCoarseEmbedding.asdim_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/CoarseEmbedding.html#Metric.IsCoarseEmbedding.asdim_le)). Subsets, quasi-isometric spaces ([`Metric.QuasiIsometric.asdim_eq`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/CoarseEmbedding.html#Metric.QuasiIsometric.asdim_eq)) and the real line all follow from it.
- **The product theorem** — `asdim (X × Y) ≤ asdim X + asdim Y` ([`Metric.asdim_prod_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Product.html#Metric.asdim_prod_le)). It is proved through the Kolmogorov form, in which `m ≥ n + 1` bounded, separated families cover each point at least `m − n` times ([`Metric.asdimLE_iff_encard_notMem_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Kolmogorov.html#Metric.asdimLE_iff_encard_notMem_le)), and it holds for finite products too.
- **The finite union theorem** — the union of two subsets has the larger of their asymptotic dimensions ([`Metric.asdim_union`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Union.html#Metric.asdim_union)).
- **Covers of bounded multiplicity** — `asdim X ≤ n` holds exactly when every ball of radius `r` meets at most `n + 1` members of some uniformly bounded cover ([`Metric.asdimLE_iff_multiplicity`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Characterization.html#Metric.asdimLE_iff_multiplicity)). Equivalently, there are bounded covers of point multiplicity `n + 1` with arbitrarily large Lebesgue numbers ([`Metric.asdimLE_iff_lebesgue`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Characterization.html#Metric.asdimLE_iff_lebesgue)).
- **Finite groups are exactly the groups of dimension zero** — a finitely generated group has asymptotic dimension `0` if and only if it is finite ([`Group.asdim_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/AsymptoticDimension.html#Group.asdim_eq_zero_iff)).

### Notable definitions and infrastructure

- **Asymptotic dimension** ([`Metric.asdim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.asdim)) — valued in `ℕ∞`, built from dimension zero at a scale, and characterised by the chain criterion ([`Metric.hasDimZeroAtScale_iff_reflTransGen`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.hasDimZeroAtScale_iff_reflTransGen)).
- **The asymptotic dimension of a group** ([`Group.asdim`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/AsymptoticDimension.html#Group.asdim)) — the value for any finite generating family, which is well defined by [`Group.Generators.asdim_eq_asdim`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/AsymptoticDimension.html#Group.Generators.asdim_eq_asdim). Everything in Layer 4 will be stated for it.
- **Homomorphisms with finite kernel are coarse embeddings** ([`Group.Generators.isCoarseEmbedding_map`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/WordMetric/Coarse.html#Group.Generators.isCoarseEmbedding_map)) — the bridge that turns §2.1 into subgroup monotonicity ([`Group.asdim_le_of_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/AsymptoticDimension.html#Group.asdim_le_of_injective)), invariance under finite index and finite quotients, and the product bound for groups.

### Roadmap coverage

Layers 1 and 2 are done: all of §§1.1–1.2 and §§2.1–2.3 are in the tree.

Layer 3 is partial. Of §3.1, the following are proved:
- bounded spaces have asymptotic dimension `0`;
- `asdim ℤ = 1` and `asdim ℝ = 1`;
- the lower bound for unbounded coarsely connected spaces.

The lower bound is stated with chains of fixed step size, not with `Metric.ripsGraph`, which is not in the tree ([`Metric.asdim_eq_zero_iff_boundedSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.asdim_eq_zero_iff_boundedSpace)). The squares `{n²}` are still open, and trees (§3.2) and Euclidean spaces (§3.3) are untouched.

Layer 4 is partial: §4.1 is done, and both §4.2 (`ℤⁿ`, free groups, infinite dimension) and §4.3 (hyperbolic groups) are untouched.

## The frontier

- **Trees (§3.2)** — prove `AsdimLE X 1` for a tree metric by the annulus-and-branch colouring of the README. Only Mathlib's `SimpleGraph.IsTree` and `SimpleGraph.dist` are needed. This unblocks free groups in §4.2.
- **Euclidean upper bound and `ℤⁿ ≤ n` (§3.3)** — the product theorem and `asdim ℝ = 1` together already give `asdim (Fin n → ℝ) ≤ n`. What remains is stating it, transferring it to a finite-dimensional normed space, and passing to `Fin n → ℤ` by quasi-density.
- **The covering theorem and the Euclidean lower bound (§3.3)** — the simplex form of Lebesgue's covering theorem. Its input, the lemma of Knaster, Kuratowski and Mazurkiewicz, is in the tree ([`TauCeti.knaster_kuratowski_mazurkiewicz`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.knaster_kuratowski_mazurkiewicz)). It gives `asdim E ≥ finrank E`, and with it `asdim ℤⁿ = n` and infinite dimension for groups containing every `ℤⁿ` (§4.2).
- **The squares (§3.1)** — show that `{n² | n : ℕ}` is unbounded of asymptotic dimension `0`. This is a self-contained exercise.
- **Hyperbolic groups (§4.3)** — this target depends on HyperbolicGroups. Hyperbolic groups are in the tree, for instance as finitely generated groups ([`Group.instIsMulFGOfIsHyperbolic`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/Hyperbolic/Basic.html#Group.instIsMulFGOfIsHyperbolic)). A search for slim triangles, which the proof needs, found nothing. Once those exist, the cover the README sketches can then be fed to [`Metric.asdimLE_iff_multiplicity`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Characterization.html#Metric.asdimLE_iff_multiplicity).
