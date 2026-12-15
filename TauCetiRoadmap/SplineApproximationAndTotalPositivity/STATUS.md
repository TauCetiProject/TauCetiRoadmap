<!--tauceti-status:v1 {"roadmap":"SplineApproximationAndTotalPositivity","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: refined coefficients (convex combinations of neighbours) have no more sign changes than the original ones","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"62a404a43a920a0bec8e91f90f2f17835f14d74c5d25aa1c4a349bd89fac1902","roadmap":"SplineApproximationAndTotalPositivity","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: SplineApproximationAndTotalPositivity

This file documents the status of the SplineApproximationAndTotalPositivity roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Boehm's knot insertion is done, including the refined-coefficient formula, so the first half of Layer 1 is in place. The sign-change lemma that completes Layer 1 is still missing. Nothing has been started for total positivity, variation diminution, stability and quasi-interpolants, the Jackson estimates, or natural and smoothing splines.

### Named results

- **Boehm's knot insertion formula** — inserting a knot `u ∈ [t l, t (l + 1))` into a nondecreasing knot sequence writes each B-spline of degree `k` as `ω_j N'_j + (1 − ω_{j+1}) N'_{j+1}` in the B-splines of the refined sequence ([`bSpline_eq_boehm`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.bSpline_eq_boehm)).
- **Refined coefficients** — summed against coefficients `c`, the formula gives the spline's expansion in the refined basis, whose coefficients are convex combinations `ω_j c_j + (1 − ω_j) c_{j−1}` of neighbouring old ones ([`sum_mul_bSpline_eq_sum_insertKnot`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.sum_mul_bSpline_eq_sum_insertKnot)).

### Notable definitions and infrastructure

- **Knot insertion and Boehm's weights.** [`insertKnot`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.insertKnot) is the refined sequence, and it is proved to [stay monotone](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.monotone_insertKnot). [`boehmWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.boehmWeight) gives the weights, with their [bounds in `[0, 1]`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.boehmWeight_mem_Icc). This is the refinement step that the README's proofs of total positivity and variation diminution repeat.
- **The B-spline foundation.** Layers 1–3 build on the Cox–de Boor [`bSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSpline) of SplinesAndMultiresolution, which comes with nonnegativity, local support and the [partition of unity](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.sum_bSpline_eq_one).

### Roadmap coverage

Layer 1 is partial. §1.1 (insertion, weights, Boehm's formula and refined coefficients) is done. §1.2, the bound `S⁻(d) ≤ S⁻(c)` for convex combinations of consecutive coefficients (`signVariations_convexCombination_le`), does not appear in the tree index. The index has general `List.signVariations` lemmas, but none for this interleaving. Layers 2–6 are untouched: the tree index has none of their targets. That means no collocation minors, no sign-change bound for spline values, no `IsClamped`, `coeffMeasure` or `Lᵖ` stability, no quasi-interpolant, no `taylorRep` or Jackson estimate, and no natural or smoothing spline of general order.

## The frontier

- **Sign changes of refined coefficients** (§1.2). This needs the bound `S⁻(d) ≤ S⁻(c)` when each `d_j` lies between `c_{j−1}` and `c_j`. It would complete Layer 1, and it is the only missing ingredient for variation diminution besides the site-perturbation argument.
- **Variation diminution** (§3.1, `signVariations_bSpline_sum_le`). This comes from repeated insertion of each site, using §1.1 and §1.2, plus right-continuity to move sites off the knots. The strong form and shape preservation (§§3.2–3.3) follow from it.
- **Total nonnegativity of collocation minors** (§2.1, `det_bSpline_collocation_nonneg`). The route refines knots with §1.1 until consecutive sites are separated. The strict-positivity criterion (§2.2) also needs the Desnanot–Jacobi identity from TotalNonnegativityAndBidiagonalFactorization.
- **Local dual functionals and `Lᵖ` stability** (§4.1). This layer does not depend on Layers 1–3, so it can start now. It needs the integral of a B-spline and the Peano-kernel and divided-difference facts of SplinesAndMultiresolution. Quasi-interpolants and then the Jackson estimates of Layer 5 depend on it.
- **Natural splines of order `m`** (§6.1–6.2). This is also independent of the earlier layers. The cubic minimum-curvature theorem ([`bendingEnergy_cubicSpline_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_cubicSpline_le)) exists, but the general-order statement through `taylorRep` has not begun.
