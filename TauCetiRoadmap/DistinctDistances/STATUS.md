<!--tauceti-status:v1 {"roadmap":"DistinctDistances","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 elementary lemmas, isometry invariance and Erdős's N − 2 ≤ 2·#D² bound; §1.3 grid bound (needs Landau–Ramanujan)","state":"partial"},{"id":"Layer 2","remaining":"rigid motions and the quadruple identity, rotation coordinates and esLines, the plane and quadric bounds","state":"untouched"},{"id":"Layer 3","remaining":"incidences by projection, degree reduction, rich-point bounds for two, three and k lines","state":"untouched"},{"id":"Layer 4","remaining":"the C N³ log N quadruple bound and the c N / log N distinct distances theorem","state":"untouched"}],"readme_sha":"e0d0e4cbb480184b117e1b390088885e7ba292874b9fc92e2b8daa4367a00d83","roadmap":"DistinctDistances","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: DistinctDistances

This file documents the status of the DistinctDistances roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Layer 1 has its two basic objects and the Cauchy–Schwarz inequality linking them. The rest of Layer 1 (the elementary bounds and the square grid) and all of Layers 2 to 4 (the Elekes–Sharir reduction, the incidence theory of lines in `ℝ³` and the Guth–Katz theorem) have not begun.

### Named results

**The Guth–Katz Cauchy–Schwarz inequality** — for a finite set of `N` points, `(N² − N)²` is at most the number of distinct distances times the number of distance quadruples. This is Lemma 2.1 of Guth–Katz, and it is the step that will turn the eventual `C N³ log N` bound on quadruples into the `c N / log N` bound on distances ([`sq_le_card_distinctDistances_mul_card_distanceQuadruples`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.sq_le_card_distinctDistances_mul_card_distanceQuadruples)).

### Notable definitions and infrastructure

- **The set of distinct distances** of a finite subset of a metric space, defined as the image of the off-diagonal under `dist` so that `0` never appears. It is the quantity the headline theorem bounds below ([`Finset.distinctDistances`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.distinctDistances)).
- **Distance quadruples**, the ordered `(p, q, r, s)` with `p ≠ q` and `dist p q = dist r s`. These are the objects that Layer 2 will count through rigid motions and lines in `ℝ³` ([`Finset.distanceQuadruples`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.distanceQuadruples)).

### Roadmap coverage

Layer 1 is partial. §1.2 is done: both definitions are in place, and so is the quadruple bound. §1.1 has only the definition and its membership lemma. Its elementary lemmas are missing: emptiness exactly when `#P ≤ 1`, positivity, monotonicity, the `(N choose 2)` upper bound, isometry invariance and Erdős's bound `N − 2 ≤ 2 · #D²`. §1.3, the grid bound `C N / √(log N)`, is not begun. Layers 2, 3 and 4 are untouched: the index holds no rigid-motion counts of quadruples, Elekes–Sharir lines, rich-point bounds, degree reduction or quadruple bound. Of the outside suppliers, the Bézout bound for lines ([`MvPolynomial.dvd_of_lines_subset`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/BezoutLines.html#MvPolynomial.dvd_of_lines_subset)) is present. The index shows no Landau–Ramanujan count, partitioning polynomials or exceptional-line structure theorems under the names the roadmap expects.

## The frontier

- **The rest of §1.1** — the elementary lemmas, isometry invariance (needed to move the final theorem from `ℂ` to `EuclideanSpace ℝ (Fin 2)`), and Erdős's `N − 2 ≤ 2 · #D²` via two circles meeting in at most two points. These need only Mathlib.
- **Rigid motions and quadruples (§2.1)** — the unique orientation-preserving motion taking `(p, q)` to `(r, s)`, the fibre count `m (m − 1)`, the identity `#Q = ∑ (2k − 2) · #(richMotions P k)` and the `N³` bound for translations. This is elementary and can start now.
- **Coordinates on rotations and the Elekes–Sharir lines (§2.2–2.3)** — the bijection onto `ℂ × ℝ`, the lines `esLine p q`, and the plane and quadric bounds `N` and `6N`. The quadric bound waits on the LinesOnSurfacesInThreeSpace statements beyond the Bézout bound for lines.
- **The square grid (§1.3)** — blocked on the Landau–Ramanujan count from AnalyticNumberTheoryPartI, which the index does not show.
- **Lines in `ℝ³` (Layer 3)** — incidences by projection, degree reduction and the bounds for points on two, three and `k` lines. These wait on the PolynomialPartitioningAndIncidences incidence theorem and partitioning, and on the exceptional-line theorems of LinesOnSurfacesInThreeSpace.
