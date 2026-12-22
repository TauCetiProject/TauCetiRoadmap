<!--tauceti-status:v1 {"roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.3 Krawczyk's test and its interval form; the interval computation of the Newton set via 5.3","state":"partial"},{"id":"Layer 7","remaining":"7.1 compact maps, compact and remainder cases of Plum's theorem; 7.2 the interpolant as the H¹₀-projection","state":"partial"}],"readme_sha":"7d634686df9d5edcd2985cd0a71bb4d462b910de8748441c64cca35397f178f9","roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: IntervalArithmeticAndVerifiedEnclosures

This file documents the status of the IntervalArithmeticAndVerifiedEnclosures roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–5 are done. That covers interval operations, expressions and the fundamental theorem, overestimation, outward rounding with its width bounds, and verified linear systems with point and interval data. Layers 6 and 7 are partial. Krawczyk's test is missing, and so are the compact and remainder forms of Plum's theorem and the identification of interpolation as the `H¹₀`-projection.

### Named results

- **The fundamental theorem of interval arithmetic** — every value of an expression on a box lies in its natural extension ([`IntervalExpr.eval_mem_enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.eval_mem_enclosure)). The extension equals the range when no variable occurs twice ([`IntervalExpr.enclosure_eq_image_of_nodup`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.enclosure_eq_image_of_nodup)).
- **Verified solution of interval linear systems** — if the interval residual `R(b − Ax̃) + (I − RA)X` lies in the interior of `X`, then `R` and every matrix of the family are nonsingular, and all solutions lie in `x̃` plus the residual ([`verified_linearSystem`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/VerifiedLinearSystem.html#TauCeti.verified_linearSystem)).
- **The multivariate interval Newton test** — if the Jacobians on a box lie in an interval matrix of nonsingular matrices, the Newton set encloses every zero in the box, and its inclusion in the box proves exactly one zero ([`intervalNewton`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Newton/Multivariate.html#TauCeti.intervalNewton)).
- **Plum's theorem, dense-range case** — if `δ ≤ α/K − ∫₀^α g` and `K g(α) < 1`, there is a zero within `α` of the approximate solution, and the derivative is bijective there ([`exists_zero_of_plum_denseRange`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/PlumEnclosure.html#TauCeti.exists_zero_of_plum_denseRange)).
- **The constant `h/π` for piecewise linear interpolation** — the derivative of the interpolation error satisfies `‖(u − I_h u)'‖ ≤ (h/π)‖u''‖` in `L²` ([`sum_integral_sq_deriv_sub_slope_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Enclosure/ProjectionConstants.html#TauCeti.sum_integral_sq_deriv_sub_slope_le)). Its core is Wirtinger's inequality with zero end values ([`integral_sq_le_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Wirtinger.html#TauCeti.integral_sq_le_of_eq_zero)).

### Notable definitions and infrastructure

- **Boxes, interval matrices and their products.** [`box`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Box.html#TauCeti.box), [`matrixBox`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Matrix.html#TauCeti.matrixBox) and [`intervalMulVec`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Matrix.html#TauCeti.intervalMulVec) state the hypotheses of Layers 5–6 on sets of real points and matrices, and the interval computations are corollaries. The README's `intervalMatrix` appears in the library as `matrixBox`.
- **The interior-inclusion spectral bound.** [`Matrix.spectralRadius_lt_one_of_mapsTo_interior`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/InteriorInclusion.html#Matrix.spectralRadius_lt_one_of_mapsTo_interior) says that an affine map sending a box into its interior has complex spectral radius below one. It drives the linear solver and is the nonsingularity step that Krawczyk's test needs.
- **Outward rounding of sets.** [`outward`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/OutwardRounding.html#TauCeti.outward) rounds any set of reals, so the [floating-point inclusion principle](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/RoundedEnclosure.html#TauCeti.IntervalExpr.image_subset_enclosure_subset_roundedEnclosure) can round every node of an expression.

### Roadmap coverage

- **Done:** Layers 1–5.
  - Layer 3 has both overestimation orders.
  - Layer 4 has the best-possible rounded interval, the inclusion principle and both width bounds. The `4u mid` bound is stated for any nonnegative interval, which covers `X + Y`.
  - Layer 5 has the norm and spectral tests, interval products, the interior-inclusion bound and the solver for point and interval data.
- **Layer 6 is partial.**
  - Done: the univariate test (6.1), and from 6.2 the interval mean value theorem and the interval Newton test.
  - Missing: Krawczyk's test (6.3). A search found no separate corollary that computes the Newton set by the linear solver of 5.3.
- **Layer 7 is partial.**
  - Done: the dense-range case of Plum's theorem with local uniqueness; from 7.2, Wirtinger's inequality, the constant `h/π` and the constructive Aubin–Nitsche bounds ([`norm_map_sub_starProjection_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/AubinNitsche.html#ContinuousLinearMap.norm_map_sub_starProjection_le)).
  - Missing: compact nonlinear maps, the compact and remainder cases of Plum's theorem, and the identification of the interpolant as the `H¹₀`-projection.

## The frontier

- **Krawczyk's test (6.3).** The theorem and its interval form remain. The ingredients are in place: the interval mean value theorem on convex sets ([`exists_mem_matrixBox_eq_add_mulVec_of_convex`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/MeanValue/Matrix.html#TauCeti.exists_mem_matrixBox_eq_add_mulVec_of_convex)), the interior-inclusion spectral bound and Brouwer's theorem ([`brouwerFixedPoint_compactConvex_continuousOn`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.html#TauCeti.brouwerFixedPoint_compactConvex_continuousOn)).
- **Interval computation of the Newton set (6.2).** The remaining corollary encloses the Newton set by the verified linear solver. The Newton set is already characterised as a solution set ([`mem_intervalNewtonSet_iff_exists_mulVec_eq`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Newton/Multivariate.html#TauCeti.mem_intervalNewtonSet_iff_exists_mulVec_eq)), so this should be short.
- **Compact and remainder forms of Plum's theorem (7.1).** First define compact nonlinear maps and prove that their derivatives are compact operators. Then prove the compact case and the remainder form. Fredholm index zero ([`ContinuousLinearMap.index_one_add_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/CompactPerturbation.html#ContinuousLinearMap.index_one_add_eq_zero)) and a Schauder fixed-point theorem are already in the tree.
- **Interpolation as the `H¹₀`-projection (7.2).** The remaining step shows that the piecewise linear interpolant is the `H¹₀(a, b)`-orthogonal projection, so that `h/π` serves as the constant `C` in the Aubin–Nitsche bound. This needs an `H¹₀` setting in which both statements live.
