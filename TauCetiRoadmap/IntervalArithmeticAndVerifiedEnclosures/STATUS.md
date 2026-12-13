<!--tauceti-status:v1 {"roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.3 width bounds: RU z − RD z ≤ 2u|z| and the 4u mid(X + Y) bound for a rounded sum","state":"partial"},{"id":"Layer 5","remaining":"5.2 interval matrix products and the interior-inclusion spectral bound; 5.3 verified point and interval linear systems","state":"partial"},{"id":"Layer 6","remaining":"6.2 interval mean value theorem and multivariate interval Newton test; 6.3 Krawczyk's test","state":"partial"},{"id":"Layer 7","remaining":"7.1 compact maps, compact and remainder cases of Plum's theorem; 7.2 Wirtinger, h/π and Aubin–Nitsche bounds","state":"partial"}],"readme_sha":"7d634686df9d5edcd2985cd0a71bb4d462b910de8748441c64cca35397f178f9","roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: IntervalArithmeticAndVerifiedEnclosures

This file documents the status of the IntervalArithmeticAndVerifiedEnclosures roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done: the endpoint rules, the fundamental theorem of interval arithmetic and the order of overestimation. Every later layer is partial. Outward rounding lacks its width bounds, linear systems have only the norm and spectral tests, nonlinear systems have only the univariate Newton test, and Plum's theorem has its dense-range case but no compact case.

### Named results

- **The fundamental theorem of interval arithmetic** — every value of an expression on a box lies in its natural extension ([`IntervalExpr.eval_mem_enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.eval_mem_enclosure)). Under admissibility that extension is a nonempty compact interval, and it equals the range when no variable occurs twice ([`IntervalExpr.enclosure_eq_image_of_nodup`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.enclosure_eq_image_of_nodup)).
- **The order of overestimation** — the natural extension overestimates linearly in the box width when the standard functions are Lipschitz on their argument enclosures ([`IntervalExpr.exists_enclosure_width_le`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Overestimation.html#TauCeti.IntervalExpr.exists_enclosure_width_le)). The mean-value form overestimates quadratically ([`meanValueForm_excess_le`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/MeanValueForm.html#TauCeti.meanValueForm_excess_le)).
- **The floating-point inclusion principle** — with faithful roundings and standard-function evaluators that contain the exact images, rounded evaluation contains the natural extension ([`IntervalExpr.enclosure_subset_roundedEnclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/RoundedEnclosure.html#TauCeti.IntervalExpr.enclosure_subset_roundedEnclosure)). An interval inside `[−Ω, Ω]` rounds to the least floating-point interval containing it ([`FloatingPointFormat.outward_isLeast`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/OutwardRounding.html#TauCeti.FloatingPointFormat.outward_isLeast)).
- **The univariate interval Newton test** — for a continuous `f` whose derivatives on the interior of the box lie in an enclosure avoiding zero, the Newton image certifies the zeros of `f` in the box ([`NonemptyInterval.intervalNewton_univariate`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Newton/Univariate.html#NonemptyInterval.intervalNewton_univariate)).
- **Plum's theorem, dense-range case** — if `δ ≤ α/K − ∫₀^α g` and `K g(α) < 1`, there is a zero within distance `α` of the approximate solution at which the derivative is bijective ([`exists_zero_of_plum_denseRange`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/PlumEnclosure.html#TauCeti.exists_zero_of_plum_denseRange)). It is paired with local uniqueness ([`plum_zero_subsingleton`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/PlumEnclosure.html#TauCeti.plum_zero_subsingleton)).

### Notable definitions and infrastructure

- **Expressions and their natural extension.** [`IntervalExpr`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr) and [`IntervalExpr.enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.enclosure) carry Layers 2–4. The extension, admissibility and the Lipschitz condition now all have simp lemmas for each constructor, so new statements over expressions can be proved by structural induction.
- **Outward rounding of sets.** [`outward`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/OutwardRounding.html#TauCeti.outward) rounds any set of reals by a pair of roundings without assuming it is an interval. This is what lets [`IntervalExpr.roundedEnclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/RoundedEnclosure.html#TauCeti.IntervalExpr.roundedEnclosure) round every node of an expression. The width bounds of 4.3 will be stated about it.
- **A mean value theorem on a box.** [`exists_mem_box_sub_eq_sum_mul`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/MeanValueForm.html#TauCeti.exists_mem_box_sub_eq_sum_mul) writes `f x − f y` as `∑ aᵢ (xᵢ − yᵢ)` with `a` in the derivative box. Applied row by row, it gives the interval mean value theorem of 6.2.

### Roadmap coverage

- **Done:** Layers 1, 2 and 3. The 3.1 bound landed in split form, with separate statements for diameter and for distance to the range.
- **Layer 4 is partial.** Rounding a single interval (4.1) and rounded evaluation (4.2) are done. The width bounds `2u|z|` and `4u mid(X + Y)` (4.3) are missing.
- **Layer 5 is partial.** The norm and spectral tests (5.1) are done. Interval matrix products, the interior-inclusion spectral bound (5.2) and verified linear solving (5.3) are missing.
- **Layer 6 is partial.** Only 6.1 is done.
- **Layer 7 is partial.** The dense-range case and local uniqueness of 7.1 are done. Compact maps, the compact case, the remainder form and all of 7.2 are missing.

## The frontier

- **Width bounds for rounding (4.3).** Prove `RU z − RD z ≤ 2u|z|` on the normal range and the `4u mid(X + Y)` bound for a sum. The prerequisite is the relative spacing of adjacent normal numbers from FloatingPointArithmetic §1.2. This closes Layer 4.
- **Interval matrices and verified linear systems (5.2–5.3).** Three steps remain: define interval matrix–vector products, prove through a gauge norm that a map sending a box into its interior has spectral radius below one, then derive the verified solver for point and interval data.
- **Multivariate interval Newton and Krawczyk tests (6.2–6.3).** The box mean value theorem is ready for the interval mean value theorem. The tests themselves wait on 5.2–5.3 and on Tau Ceti's Brouwer theorem.
- **Compact and remainder forms of Plum's theorem (7.1).** These need a notion of compact nonlinear map and the compactness of its derivative. They then need Fredholm index zero for the linearization and Schauder's fixed-point theorem.
- **Constructive projection constants (7.2).** Nothing has landed: Wirtinger's inequality with zero end values, the constant `h/π` and the Aubin–Nitsche bounds. The last of these consumes the Galerkin roadmap's §1.4.
