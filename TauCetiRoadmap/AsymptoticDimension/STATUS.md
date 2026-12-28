<!--tauceti-status:v1 {"roadmap":"AsymptoticDimension","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: equivalence of AsdimLE with covers of bounded multiplicity, forms (b) and (c)","state":"partial"},{"id":"Layer 2","remaining":"coarse invariance, the finite union theorem, the Kolmogorov form and the product theorem","state":"untouched"},{"id":"Layer 3","remaining":"asdim ℝ = 1, lower bound for unbounded coarsely connected spaces, the squares, trees, the covering theorem and Euclidean spaces","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"03daa7db2feecd944db81f3811c7d5ac25df896bfd5bafb086f7784af47f753d","roadmap":"AsymptoticDimension","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: AsymptoticDimension

This file documents the status of the AsymptoticDimension roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definition of Layer 1 (§1.1) is complete, and Layer 3 has its first values: bounded spaces have asymptotic dimension zero and the integers have asymptotic dimension one. The equivalent forms by covers (§1.2) are still open, and permanence (Layer 2) and groups (Layer 4) have not begun.

### Named results

- **The asymptotic dimension of the integers** — `ℤ` has asymptotic dimension exactly `1` ([`Metric.asdim_int`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.asdim_int)), from a parity colouring at each scale for the upper bound and the failure of dimension zero at scales `r ≥ 1` for the lower.
- **The chain criterion** — a set has dimension zero at scale `r` exactly when any two of its points joined by a chain of steps at most `r` inside the set lie within a uniform distance `D` ([`Metric.hasDimZeroAtScale_iff_reflTransGen`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.hasDimZeroAtScale_iff_reflTransGen)).
- **Bounded spaces have dimension zero** — every bounded pseudometric space has asymptotic dimension `0` ([`Metric.asdim_eq_zero_of_boundedSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.asdim_eq_zero_of_boundedSpace)).

### Notable definitions and infrastructure

- **Dimension zero at a scale** ([`Metric.HasDimZeroAtScale`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.HasDimZeroAtScale)) — a cover by uniformly bounded, pairwise `r`-disjoint pieces; the single notion every later layer colours with.
- **Asymptotic dimension** ([`Metric.asdim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.asdim)) — the least `n` such that, at every scale, the space is a union of `n + 1` sets of dimension zero, valued in `ℕ∞` with `⊤` for infinite dimension, together with the bridge `asdim X ≤ n ↔ AsdimLE X n` ([`Metric.asdim_le_iff`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/AsymptoticDimension/Basic.html#Metric.asdim_le_iff)).

### Roadmap coverage

Layer 1 is partial: §1.1 is done, including antitonicity in scale and set, the chain criterion, monotonicity in `n` and the characterisation of `asdim X ≤ n`, while the equivalence with covers of bounded multiplicity (§1.2) is absent from the tree. Layer 3 is partial: of §3.1 the bounded case and `asdim ℤ = 1` are proved, but not the lower bound for unbounded coarsely connected spaces, `asdim ℝ = 1`, or the squares; trees (§3.2) and Euclidean spaces with the covering theorem (§3.3) are untouched. Layers 2 and 4 are untouched: the tree index holds no asymptotic dimension result outside the basic module.

## The frontier

- **Coarse invariance (§2.1)** — prove `asdim X ≤ asdim Y` for a coarse embedding and deduce monotonicity for subsets and invariance under quasi-isometry. The coarse embedding predicate itself is now in the tree ([`Metric.IsCoarseEmbedding`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Coarse/Embedding.html#Metric.IsCoarseEmbedding)), so the first statement is unblocked.
- **Covers of bounded multiplicity (§1.2)** — the three-way equivalence of Layer 1; the hard direction (c) ⟹ (a) needs the capped-distance functions of the README's sketch. This is what Layer 4's hyperbolic group theorem consumes.
- **The rest of the line (§3.1)** — `asdim ℝ = 1` follows from `asdim ℤ = 1` once §2.1 lands; the lower bound `1 ≤ asdim X` for unbounded spaces with a connected Rips graph needs `Metric.ripsGraph` from QuasiIsometries, which a search of the tree index did not find.
- **Finite unions and products (§§2.2–2.3)** — the union theorem and the product bound via the Kolmogorov form, both needing only §1.1.
- **Trees and Euclidean spaces (§§3.2–3.3)** — the covering theorem's input, the lemma of Knaster, Kuratowski and Mazurkiewicz, is already in the tree ([`TauCeti.knaster_kuratowski_mazurkiewicz`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.knaster_kuratowski_mazurkiewicz)); the Euclidean upper bound waits on products.
