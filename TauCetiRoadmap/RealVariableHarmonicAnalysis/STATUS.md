<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"second growth form, metric doubling count, |f| ≤ Mf a.e., Kolmogorov on balls, dyadic cubes on X (§1.3), Calderón–Zygmund theory on X (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"classes A_p and A₁ defined; all §5.1 properties, reverse Hölder, Muckenhoupt's theorem and A∞ remain","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"weak boundedness from L² bounds is done; T1 ∈ BMO, Cotlar's inequality, paraproducts and the T(1) theorem remain","state":"partial"},{"id":"Layer 9","remaining":"Cauchy kernel is standard; accretive T(b), L² bound for the Cauchy integral, Calderón commutators and rotations remain","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"sectorial calculus (§11.1), McIntosh's theorem (§11.2), disc-algebra von Neumann, rational-function bound, maximal accretive operators and square roots","state":"partial"},{"id":"Layer 12","remaining":"only the dyadic averaging operator S_t exists; the operator L, reduction to a quadratic estimate and the principal part approximation remain","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4) remain","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's maximal theory is in place on spaces of homogeneous type, but its dyadic cubes and Calderón–Zygmund theory are not. Layer 13 has its John–Nirenberg lemma and abstract stopping time, but not the operator they apply to. Layers 5, 8, 9, 11 and 12 have first definitions or single steps. Layers 2–4, 6, 7 and 10 have not begun.

### Named results

- **The John–Nirenberg lemma for Carleson measures** — suppose every dyadic cube `Q` has disjoint subcubes leaving a fraction `η` of it uncovered, and the sawtooth `R_Q ∖ ⋃ R_{Q′}` carries at most `C₁|Q|`. Then the dyadic Carleson norm is at most `C₁/η`. This is §13.3. ([`MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth))
- **The maximal theorem on spaces of homogeneous type** — for a doubling measure with constant `D`, the uncentred maximal function satisfies `‖M_u f‖_p ≤ D^{2/p} p/(p − 1) ‖f‖_p` for `1 < p < ∞`. The [weak type `(1, 1)` bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling/Basic.html#TauCeti.mul_meas_lt_uncenteredMaximalFunction_le) has constant `D²`. ([`TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling/Strong.html#TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling))
- **The stopping-time decomposition** — take an `L²` vector field on a dyadic cube with bounded mean square, whose average points along `w`. Its stopping cubes leave a fixed fraction of the cube uncovered, and off them the dyadic averages stay in a cone around `w`. This is §13.2 in abstract form. ([`TauCeti.exists_stoppingCubes_sawtooth`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/StoppingTime.html#TauCeti.exists_stoppingCubes_sawtooth))
- **Von Neumann's inequality** — `‖p(V)‖ ≤ sup_{|z| ≤ 1} |p(z)|` for a contraction `V` on a complex inner product space and a polynomial `p`. ([`ContinuousLinearMap.norm_aeval_le_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/VonNeumann.html#ContinuousLinearMap.norm_aeval_le_of_norm_le_one))

### Notable definitions and infrastructure

- **Doubling measures.** The hypothesis of Layers 1, 2, 5 and 6, with the growth bound `μ(B(x, R)) ≤ D(R/r)^{log₂ D} μ(B(x, r))`, second countability, and finite total measure exactly when the space is bounded. ([`TauCeti.IsDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Doubling.html#TauCeti.IsDoubling))
- **The dyadic Carleson norm.** It is the supremum of `ν(R_Q)/|Q|` over dyadic cubes, with its subadditivity, a [cone reduction](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm_restrict_support_le_of_cone_cover) and a comparison with Euclidean Carleson boxes. §13.4 assembles its Carleson estimate from these, cone by cone. ([`MeasureTheory.Measure.dyadicCarlesonNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm))
- **Muckenhoupt classes.** `A_p` is defined through the ball supremum of `(⨍ w)(⨍ w^{−1/(p−1)})^{p−1}`, and `A₁` through `M_u w ≤ [w]_{A₁} w`. ([`MeasureTheory.Measure.IsMuckenhouptAp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/Basic.html#MeasureTheory.Measure.IsMuckenhouptAp))

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1 lacks only the second growth form (centre `y ∈ B(x, R)`) and the point count of metric doubling.
  - §1.2 has the weak and strong types, both centred–uncentred comparisons and lower semicontinuity. It lacks `|f| ≤ Mf` a.e. and Kolmogorov's inequality on balls.
  - §1.3 and §1.4 are not begun on general `X`. Only the standard cubes of `ℝⁿ`, with their dyadic maximal function, exist.
- **Layer 13 is partial.** §13.3 is done. §13.2 and the cone covering of §13.4 exist in abstract form. §13.1 and the theorem itself remain.
- **Layers 5, 8, 9, 11 and 12 are partial**, each with one foothold:
  - Layer 5 has the `A_p` and `A₁` classes.
  - Layer 8 has the [weak boundedness property](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/T1/Basic.html#TauCeti.HasWeakBoundedness) and the fact that `L²`-bounded forms have it.
  - Layer 9 has the Cauchy kernel of a bilipschitz curve as a [standard kernel](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/CauchyKernel.html#TauCeti.hasStandardKernel_cauchyCurveKernel).
  - Layer 11 has von Neumann's inequality for polynomials and the [Cayley contraction](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/Cayley.html#ContinuousLinearMap.norm_cayleyCoord_one_neg_le_one_of_re_inner_nonpos) for nonpositive numerical range.
  - Layer 12 has only the [dyadic averaging operator](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/StoppingTime.html#TauCeti.dyadicAverage) `S_t`.
- **Layers 2, 3, 4, 6, 7 and 10 are untouched.**

## The frontier

- **The rest of §1.1–§1.2.** Remaining: the growth bound centred at `y ∈ B(x, R)`, the count of `r`-separated points, `|f| ≤ Mf` almost everywhere, and Kolmogorov's inequality on balls. The general measure-theoretic [Kolmogorov inequality](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Integral.html#TauCeti.lintegral_rpow_le_mul_rpow_mul_measure_univ_rpow) awaits specialisation.
- **The first theorems of `A_p`.** `[w]_{A_p} ≥ 1`, the nesting `A₁ ⊆ A_p ⊆ A_q`, the duality `w ∈ A_p ⇔ σ ∈ A_{p′}`, the doubling of `w dμ`, and the weighted weak type characterisation. A [Vitali estimate for two measures](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/Vitali.html#TauCeti.mul_measure_biUnion_ball_le_lintegral) may serve the covering step.
- **Dyadic cubes on spaces of homogeneous type.** The Christ / Hytönen–Kairema system is absent; it blocks the Calderón–Zygmund decomposition and singular integrals of §1.4, and through them Layer 2.
- **The Kato operator.** `L = −div A∇`, its off-diagonal estimates and the bound for dyadic averages (Layer 12) are absent. They block §13.1, applying the stopping time to `∇f^w_{Q,ε}`, and so §13.4.
- **Accretive operators in Layer 11.** The rational-function bound needs invertibility of `1 − A` and von Neumann's inequality on the [disc algebra](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.html#TauCeti.discAlgebra), which is still open. Sectorial operators and McIntosh's theorem have not begun.
