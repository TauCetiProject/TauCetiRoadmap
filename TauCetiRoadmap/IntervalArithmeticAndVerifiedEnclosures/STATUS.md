<!--tauceti-status:v1 {"roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.1: linear overestimation of the natural extension (LipschitzOnEnclosures, exists_enclosure_width_le)","state":"partial"},{"id":"Layer 4","remaining":"outward rounding, rounded evaluation and width bounds; needs FloatingPointArithmetic §§1.1–2.1","state":"untouched"},{"id":"Layer 5","remaining":"5.2 interval matrix products and the interior-inclusion spectral bound; 5.3 verified point and interval linear systems","state":"partial"},{"id":"Layer 6","remaining":"univariate interval Newton, interval mean value theorem, multivariate interval Newton and Krawczyk tests","state":"untouched"},{"id":"Layer 7","remaining":"Plum's existence theorem (dense-range and compact cases) and the constructive Aubin–Nitsche and h/π bounds","state":"untouched"}],"readme_sha":"7d634686df9d5edcd2985cd0a71bb4d462b910de8748441c64cca35397f178f9","roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: IntervalArithmeticAndVerifiedEnclosures

This file documents the status of the IntervalArithmeticAndVerifiedEnclosures roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the exact endpoint rules and the fundamental theorem of interval arithmetic. Layer 3 has the mean-value form but not the linear bound for the natural extension. Layer 5 has its norm and spectral tests but no interval matrix products and no verified solver. Outward rounding (Layer 4), the nonlinear tests (Layer 6) and Plum's theorem (Layer 7) have not begun.

### Named results

- **The fundamental theorem of interval arithmetic.** Every value of an expression at a point of the box lies in its natural extension ([`IntervalExpr.eval_mem_enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.eval_mem_enclosure)), even without admissibility. Under admissibility, that extension is a nonempty compact interval ([`IntervalExpr.exists_coe_eq_enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.exists_coe_eq_enclosure)).
- **Exactness for single occurrences.** If no variable occurs twice, the natural extension equals the range of the expression on the box ([`IntervalExpr.enclosure_eq_image_of_nodup`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.enclosure_eq_image_of_nodup)).
- **The interval product rule.** The set of products of two intervals is exactly the interval between the least and greatest corner products, for every sign pattern including intervals that contain zero ([`NonemptyInterval.coe_cornerHull_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Interval/CornerHull.html#NonemptyInterval.coe_cornerHull_mul)). The quotient rule under `0 ∉ Y` is its companion ([`NonemptyInterval.coe_cornerHull_div`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Interval/CornerHull.html#NonemptyInterval.coe_cornerHull_div)).
- **Quadratic overestimation of the mean-value form.** If the derivative enclosures shrink linearly with the box, the mean-value form overestimates the range by a term quadratic in the box width ([`meanValueForm_excess_le`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/MeanValueForm.html#TauCeti.meanValueForm_excess_le)). It always contains the range ([`image_subset_meanValueForm`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/MeanValueForm.html#TauCeti.image_subset_meanValueForm)).
- **The approximate-inverse residual bound.** If `‖I − RA‖ < 1` in an induced norm on a finite-dimensional space, then `A` and `R` are invertible and `‖A⁻¹b − x̃‖ ≤ ‖R(b − Ax̃)‖/(1 − ‖I − RA‖)` ([`ContinuousLinearMap.isUnit_and_norm_inverse_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/ApproximateInverse.html#ContinuousLinearMap.isUnit_and_norm_inverse_sub_le)). There is an `∞`-norm matrix form ([`Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le)) and a spectral-radius test for nonsingularity ([`Matrix.det_ne_zero_of_spectralRadius_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.det_ne_zero_of_spectralRadius_lt_one)).

### Notable definitions and infrastructure

- **Expressions and their natural extension.** [`IntervalExpr`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr) builds expressions from variables, constants, the four operations and continuous standard functions with domains. [`IntervalExpr.enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.enclosure) takes exact set images at each node, and [`IntervalExpr.Admissible`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.Admissible) is the hypothesis under which that extension is an interval. Rounded evaluation (Layer 4) and the 3.1 width bound will both be stated over this.
- **The corner hull.** [`cornerHull`](https://taucetiproject.org/docs/TauCeti/Order/Interval/CornerHull.html#TauCeti.cornerHull) is the least interval containing the four corner values of a binary operation. It comes with a general criterion ([`coe_cornerHull_eq_image2`](https://taucetiproject.org/docs/TauCeti/Order/Interval/CornerHull.html#TauCeti.coe_cornerHull_eq_image2)) saying when it equals the exact image. That criterion is what makes product and quotient endpoint arithmetic exact, and it is ready for the entrywise products of 5.2.
- **A mean value theorem on a box.** For a scalar function whose partial derivatives on the box lie in given intervals, the theorem writes `f x − f y = ∑ aᵢ (xᵢ − yᵢ)` with `a` in the derivative box ([`exists_mem_box_sub_eq_sum_mul`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/MeanValueForm.html#TauCeti.exists_mem_box_sub_eq_sum_mul)). Applied row by row, this is the argument the interval mean value theorem of 6.2 needs.

### Roadmap coverage

Layers 1 and 2 are done.

- **Layer 2 targets in split form.** Some of the roadmap's combined targets landed as pairs of lemmas. Inclusion is `eval_mem_enclosure` with `definedAt_of_admissible`, and isotonicity is `Admissible.mono` with `enclosure_mono`.
- **Layer 3 is partial.** The mean-value form of 3.2 is done. The natural-extension bound of 3.1 (`LipschitzOnEnclosures`, `exists_enclosure_width_le`) is missing.
- **Layer 5 is partial.** The norm and spectral tests of 5.1 are done. Interval matrices, the interior-inclusion spectral bound (5.2) and verified solution of point and interval systems (5.3) are missing.
- **Layers 4, 6 and 7 are untouched.**

## The frontier

- **Linear overestimation of the natural extension (3.1).** Prove that the width of the natural extension is at most `L ‖w(X)‖` on sub-boxes of a reference box. This needs only Layer 2 and Lipschitz bounds on the standard functions, and it closes Layer 3.
- **Univariate interval Newton test (6.1).** This needs only the Layer 1 quotient rule and the mean value and intermediate value theorems, so nothing blocks it now.
- **Interval matrix products and verified linear systems (5.2–5.3).** Three steps remain: define `intervalMatrix` and `intervalMulVec`, prove that mapping a box into its interior forces spectral radius below one (through a gauge norm), then derive the verified solver. The multivariate interval Newton and Krawczyk tests (6.2–6.3) wait on this, and on Brouwer's theorem.
- **Outward rounding (Layer 4).** Nothing has landed. It needs the floating-point format and directed roundings of the FloatingPointArithmetic roadmap.
- **Plum's existence theorem (7.1).** This is independent of the finite-dimensional layers. The dense-range case needs only a contraction argument. The compact case uses Tau Ceti's Schauder theorem and Fredholm index zero.
