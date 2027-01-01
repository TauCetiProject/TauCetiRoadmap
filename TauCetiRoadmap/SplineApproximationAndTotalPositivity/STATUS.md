<!--tauceti-status:v1 {"roadmap":"SplineApproximationAndTotalPositivity","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.2 near-best approximation: ‖f − Q f‖_p ≤ (1 + C(k+1)) times the distance from f to the spline space on [t k, t n]","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"62a404a43a920a0bec8e91f90f2f17835f14d74c5d25aa1c4a349bd89fac1902","roadmap":"SplineApproximationAndTotalPositivity","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SplineApproximationAndTotalPositivity

This file documents the status of the SplineApproximationAndTotalPositivity roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Knot insertion, total positivity of collocation and variation diminution (Layers 1–3) are done. Stability and quasi-interpolants (Layer 4) are done except the near-best approximation corollary. The Jackson estimates (Layer 5) and the natural and smoothing splines of general order (Layer 6) have not begun.

### Named results

- **de Boor's stability of the B-spline basis** — for knots clamped on `[t k, t n]` and `1 ≤ p ≤ ∞`, the `Lᵖ` norm of `∑ c_j N_j` and the `coeffMeasure`-weighted `Lᵖ` norm of `c` bound each other, with constant `(2k + 3) 9^k` depending only on the degree ([`bSpline_stability`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Stability.html#TauCeti.bSpline_stability)).
- **Quasi-interpolants** — there are linear functionals on all functions, dual to the nondegenerate B-splines and locally bounded in every `Lᵖ`, whose spline `Q f` is, on each knot interval, as close to `f` as any polynomial of degree `k` on the `2k + 1` surrounding intervals, up to a constant depending only on `k` ([`exists_quasiInterpolant`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/QuasiInterpolant.html#TauCeti.exists_quasiInterpolant)).
- **Total positivity of collocation (Karlin, de Boor)** — at nondecreasing sites with increasing indices every B-spline collocation minor is nonnegative. At strictly increasing sites it is positive exactly when its diagonal entries are ([`det_bSpline_collocation_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/TotalPositivity.html#TauCeti.det_bSpline_collocation_nonneg), [`det_bSpline_collocation_pos_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/TotalPositivity.html#TauCeti.det_bSpline_collocation_pos_iff)).
- **Schoenberg's variation diminution** — at strictly increasing sites a spline changes sign no more often than its coefficients. The strong form and shape preservation follow ([`signVariations_bSpline_sum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/VariationDiminishing.html#TauCeti.signVariations_bSpline_sum_le)).
- **Boehm's knot insertion formula** — inserting a knot writes each B-spline as a combination, with weights in `[0, 1]`, of two consecutive B-splines of the refined sequence ([`bSpline_eq_boehm`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.bSpline_eq_boehm)).

### Notable definitions and infrastructure

- **Local dual functionals and the coefficient bound.** Integrals against derivatives of smoothly cut-off polynomials are [dual to the B-splines](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DualFunctional.html#Monotone.integral_iteratedDeriv_mul_bSpline) and bounded on `Lᵖ`. The result is [the coefficient bound](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DualFunctional.html#Monotone.abs_coeff_le_eLpNorm) `|c_j| ≤ (2k + 3) 9^k h_j^{−1/p} ‖s‖_{L_p(supp N_j)}`, which carries both the lower stability bound and the quasi-interpolants.
- **Induction on knot insertion.** [`insertKnot_induction`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.insertKnot_induction) reduces a property of knot sequences to sufficiently refined ones. It carries the refinement argument behind both total positivity and variation diminution.
- **The coefficient measure.** [`coeffMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Stability.html#TauCeti.coeffMeasure) puts mass `(t (j + k + 1) − t j)/(k + 1)` at each index, the integral of `N_j`. Degenerate B-splines therefore need no special case in the stability theorem.

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 2 now includes both the strict-positivity criterion of §2.2 and the [checkerboard sign pattern of the inverse collocation matrix](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/TotalPositivity.html#TauCeti.neg_one_pow_mul_inv_bSpline_collocation_nonneg), which is derived from the general fact for totally nonnegative matrices. Layer 4 is partial. §4.1 is complete: the B-spline integral, the coefficient bound, and both stability bounds (the lower one also for unclamped knots, on the union of the supports). §4.2 has the quasi-interpolant but not the near-best approximation statement, and the tree index holds nothing that realises it. Layers 5 and 6 are untouched. The index has no `taylorRep`, no local polynomial approximation and no spline Jackson estimate, although the modulus [`intervalModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Interval.html#TauCeti.intervalModulus) that §5.3 uses exists. It also has no `IsNaturalSplineDeriv`, natural-spline interpolant or smoothing spline, only the cubic minimum-curvature theorem [`bendingEnergy_cubicSpline_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_cubicSpline_le).

## The frontier

- **Near-best approximation** (§4.2). What remains is `‖f − Q f‖_p ≤ (1 + C (k + 1)) dist(f, spline space)` on `[t k, t n]`. It should follow from parts (i) and (ii) of the quasi-interpolant theorem and Lebesgue's lemma, with no new prerequisite.
- **Taylor representation and local polynomial approximation** (§5.1, `taylorRep`). This is independent of the spline layers and is the entry point to Layer 5.
- **Jackson's estimate with derivatives** (§5.2, `exists_spline_eLpNorm_iteratedDeriv_sub_le`). It needs §5.1 together with the quasi-interpolants, which are now available.
- **Steklov means and the Jackson estimate in the modulus** (§5.3). This needs §5.1 and §5.2. The interval modulus of smoothness it is stated with already exists.
- **Natural splines of order `m` and weighted smoothing splines** (§§6.1–6.3, `IsNaturalSplineDeriv`, `exists_smoothingSpline`). This is independent of the earlier layers. So far only the cubic minimum-curvature case exists.
