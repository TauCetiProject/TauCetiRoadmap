<!--tauceti-status:v1 {"roadmap":"DistinctDistances","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: the square-grid bound C N / √(log N), which needs the Landau–Ramanujan count","state":"partial"},{"id":"Layer 2","remaining":"§2.3: at most N Elekes–Sharir lines in a plane and 6N in an irreducible quadric","state":"partial"},{"id":"Layer 3","remaining":"incidences by projection, degree reduction, rich-point bounds for two, three and k lines","state":"untouched"},{"id":"Layer 4","remaining":"the C N³ log N quadruple bound and the c N / log N distinct distances theorem","state":"untouched"}],"readme_sha":"d15dc8ac6e980e2d9bd1a65ed704bcad01254b0bdda97f456b959451fe8fedb1","roadmap":"DistinctDistances","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: DistinctDistances

This file documents the status of the DistinctDistances roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The reduction of Elekes and Sharir is proved: distance quadruples are now bounded by `N³` plus a weighted count of rich points of `N²` lines in `ℝ³`. Layer 1 is done except for the square grid, and Layer 2 is done except for the plane and quadric bounds. Nothing has begun on the incidence theory of lines in `ℝ³` (Layer 3) or on the Guth–Katz theorem itself (Layer 4).

### Named results

- **The reduction of Elekes and Sharir** — for `N` points of the plane, the number of quadruples `(p, q, r, s)` with `|p − q| = |r − s| ≠ 0` is at most `N³ + ∑_{k=2}^{N} (2k − 2) · #P_k`, where `P_k` is the set of points on at least `k` of the lines `esLine p q` ([`card_distanceQuadruples_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/ElekesSharir/Lines.html#Finset.card_distanceQuadruples_le)).
- **Rotations as points on lines** — Guth–Katz Proposition 2.7: the coordinate of a rotation lies on `esLine p q` exactly when the rotation sends `p` to `q`. Consequently, rotations moving `k` points of `P` into `P` correspond bijectively to points on `k` lines ([`rotationCoord_mem_esLine_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/ElekesSharir/Lines.html#Circle.rotationCoord_mem_esLine_iff), [`bijOn_rotationCoord_richMotions`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/ElekesSharir/Lines.html#Finset.bijOn_rotationCoord_richMotions)).
- **The quadruple identity** — `#Q(P) = ∑_{k=2}^{N} (2k − 2) · #(richMotions P k)`, which comes from the unique rigid motion through each quadruple and the fibre count `m (m − 1)` ([`card_distanceQuadruples_eq_sum`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/ElekesSharir/RichMotions.html#Finset.card_distanceQuadruples_eq_sum)).
- **The Guth–Katz Cauchy–Schwarz inequality** — `(N² − N)²` is at most the number of distinct distances times the number of distance quadruples. This is the step that will turn a quadruple bound into a distance bound ([`sq_le_card_distinctDistances_mul_card_distanceQuadruples`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.sq_le_card_distinctDistances_mul_card_distanceQuadruples)).
- **Erdős's bound** — `N` points of the Euclidean plane determine at least `√((N − 2)/2)` distances, that is `N − 2 ≤ 2 · #D²` ([`card_sub_two_le_two_mul_card_distinctDistances_sq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/DistinctDistances.html#Finset.card_sub_two_le_two_mul_card_distinctDistances_sq)).

### Notable definitions and infrastructure

- **The Elekes–Sharir lines**, one line of `ℝ³` for each ordered pair of points, with exactly `N²` of them. All of Layers 3 and 4 is about this family ([`Finset.esLines`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/ElekesSharir/Lines.html#Finset.esLines)).
- **Coordinates on rotations**, the fixed point together with `cot (θ/2)`. They identify the rotations of the plane with `ℝ³` and translate counts of motions into counts of incidences ([`Circle.rotationCoord`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/ElekesSharir/Lines.html#Circle.rotationCoord)).
- **Rich points of a finite family**, the points lying on at least `k` members. They are stated for arbitrary families of sets with finiteness under a degrees-of-freedom hypothesis, ready for the line bounds of Layer 3 ([`Finset.richPoints`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.richPoints)).

### Roadmap coverage

**Layer 1** is partial.
- §1.1 and §1.2 are done: the elementary lemmas, isometry invariance, Erdős's bound and the Cauchy–Schwarz inequality.
- §1.3, the bound `C N / √(log N)` for the square grid, is missing. The index has no Landau–Ramanujan count.

**Layer 2** is partial.
- §2.1 (rigid motions, the quadruple identity, the translation bound) and §2.2 (rotation coordinates, the lines, Proposition 2.7, the reduction) are done.
- §2.3 is missing: the disjointness of `esLine p q` and `esLine p q'`, at most `N` lines in a plane, the tangent field `V_p`, and at most `6N` lines in an irreducible quadric.

**Layers 3 and 4** are untouched. The index holds no projection bound for incidences of lines in `ℝ³`, no degree reduction, no bounds for points on two, three or `k` lines, no `C N³ log N` quadruple bound and no distinct distances theorem.

## The frontier

- **The plane bound (§2.3)** — at most `N` of the lines lie in any plane, because lines with the same `p` are pairwise disjoint and not parallel. This is elementary and can start now.
- **The quadric bound (§2.3)** — at most `6N` lines in the zero set of an irreducible quadric, using the field `V_p` and the corrected degree argument of the README. It needs the Bézout bound for lines, which is present ([`MvPolynomial.dvd_of_lines_subset`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Bezout/Lines.html#MvPolynomial.dvd_of_lines_subset)). It also needs the critical-or-flat lemma of LinesOnSurfacesInThreeSpace §2.1, which the index does not show.
- **Degree reduction (§3.2)** — first a polynomial of degree `4 √L` vanishing on `L` lines, then the probabilistic induction to degree `C L / A`. Its Tau Ceti suppliers are present: [`Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#Finset.exists_ne_zero_totalDegree_le_eval_eq_zero) and vanishing along a line.
- **Incidences by projection (§3.1)** — this waits on the incidence theorem for lines in the plane from PolynomialPartitioningAndIncidences, which the index does not show. The index does have that roadmap's partitioning theorem ([`exists_partitioning_polynomials_finset`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#Finset.exists_partitioning_polynomials_finset)), which §3.4 needs.
- **The square grid (§1.3)** — blocked on the Landau–Ramanujan count from AnalyticNumberTheoryPartI.
