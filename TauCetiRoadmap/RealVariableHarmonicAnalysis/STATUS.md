<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"second growth form, separated-point count, |f| ≤ Mf a.e., Kolmogorov on balls, existence of dyadic systems (§1.3), Calderón–Zygmund theory on X (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"smooth maximal function and approximate-identity bounds done; the four H¹ characterizations, Whitney decomposition, Riesz characterization and §3.3 remain","state":"partial"},{"id":"Layer 4","remaining":"stopping-radius lemmas only; John–Nirenberg on X, BMO_q, H¹–BMO duality and the sharp maximal function remain","state":"partial"},{"id":"Layer 5","remaining":"classes A_p and A₁ defined; all §5.1 properties, reverse Hölder, Muckenhoupt's theorem and A∞ remain","state":"partial"},{"id":"Layer 6","remaining":"abstract Rubio de Francia iteration done; weighted sharp-function and CZ bounds, extrapolation, Jones factorization remain","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"weak boundedness and Schwartz bilinear forms done; T1 ∈ BMO, paraproducts and the T(1) theorem remain","state":"partial"},{"id":"Layer 9","remaining":"adapted differences D_k^b, accretive T(b), L² bound for the Cauchy integral, Calderón commutators and the rotation bound remain","state":"partial"},{"id":"Layer 10","remaining":"Piola identity done; div–curl lemma, Jacobians in H¹ and Wente's inequality remain","state":"partial"},{"id":"Layer 11","remaining":"disc-algebra von Neumann, rational-function bound, sectorial calculus, McIntosh's theorem, maximal accretive operators and square roots","state":"partial"},{"id":"Layer 12","remaining":"S_t and complex W^{1,2} exist; C_c^∞ density, the operator L, off-diagonal estimates, reduction and principal part approximation remain","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4) remain","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 1's maximal theory is in place on spaces of homogeneous type, but its dyadic cubes exist only as a definition, and its Calderón–Zygmund theory has not begun. Layer 13 has its John–Nirenberg lemma and stopping time, but not the operator they apply to. Nine other layers each have first definitions or isolated steps. Layers 2 and 7 have not begun.

### Named results

- **The John–Nirenberg lemma for Carleson measures**: suppose every dyadic cube `Q` has disjoint subcubes that leave a fraction `η` of it uncovered, and the sawtooth over `Q` carries at most `C₁|Q|`. Then the dyadic Carleson norm is at most `C₁/η`. This is §13.3. ([`MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth))
- **The maximal theorem on spaces of homogeneous type**: for a doubling measure with constant `D`, `‖M_u f‖_p ≤ D^{2/p} p/(p − 1) ‖f‖_p` for `1 < p < ∞`, together with the weak type `(1, 1)` bound with constant `D²`. ([`TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling/Strong.html#TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling))
- **Von Neumann's inequality**: `‖p(V)‖ ≤ sup_{|z| ≤ 1} |p(z)|` for a contraction `V` on a complex Hilbert space and a polynomial `p`. It is proved through Egerváry's unitary dilation. ([`ContinuousLinearMap.norm_aeval_le_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/VonNeumann.html#ContinuousLinearMap.norm_aeval_le_of_norm_le_one))
- **Approximate identities are controlled by the maximal function**: if `|φ| ≤ ρ(|·|)` with `ρ` nonincreasing, then the smooth maximal function satisfies `M_φ f ≤ (∫ ρ) Mf`. A nontangential form also holds. This is the first step of §3.1. ([`TauCeti.smoothMaximalFunction_le_lintegral_mul_maximalFunction`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Smooth.html#TauCeti.smoothMaximalFunction_le_lintegral_mul_maximalFunction))

### Notable definitions and infrastructure

- **Dyadic systems on a metric measure space.** These are nested countable partitions comparable to balls of radius `δ^k`, with small boundaries, as in Christ and Hytönen–Kairema. Once their existence is proved, they will carry §1.3–§1.4 and John–Nirenberg on `X`. ([`TauCeti.DyadicSystem`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/Basic.html#TauCeti.DyadicSystem))
- **The Rubio de Francia iteration** `Rh = Σ_k (2C)^{−k} M^k h`. It dominates `h` and satisfies `M(Rh) ≤ 2C·Rh` for any subadditive, sub-homogeneous `M`. This is the engine of extrapolation and of Jones's factorization. ([`TauCeti.rubioDeFrancia`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/Algorithm.html#TauCeti.rubioDeFrancia))
- **The dyadic Carleson norm**: the supremum of `ν(R_Q)/|Q|` over dyadic cubes. Its cone reduction and comparison with Euclidean boxes are what §13.4 is to be assembled from. ([`MeasureTheory.Measure.dyadicCarlesonNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm))

### Roadmap coverage

- **Layer 1 is partial.** §1.1 lacks the growth bound centred at `y ∈ B(x, R)` and the count of separated points. §1.2 lacks `|f| ≤ Mf` a.e. and Kolmogorov's inequality on balls. §1.3 has the definition of a dyadic system but not its existence, and §1.4 has not begun.
- **Layer 13 is partial.** §13.3 is done, and the [stopping time](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/StoppingTime.html#TauCeti.exists_stoppingCubes_sawtooth) of §13.2 and the cone covering of §13.4 exist in abstract form. §13.1 and the theorem remain.
- **Layers 3, 4, 5, 6, 8, 9, 10, 11 and 12 are partial**, each with first pieces only:
  - Layer 3 has the smooth maximal function and its approximate-identity bounds.
  - Layer 4 has the ball [BMO seminorm](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/BoundedMeanOscillation.html#TauCeti.bmoSeminorm) and two stopping-radius lemmas on doubling spaces.
  - Layer 5 has the [`A_p` and `A₁` classes](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/Basic.html#MeasureTheory.Measure.IsMuckenhouptAp).
  - Layer 6 has the Rubio de Francia iteration.
  - Layer 8 has the [weak boundedness property](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/T1/Basic.html#TauCeti.HasWeakBoundedness) and the Schwartz bilinear form of an `L²` operator.
  - Layer 9 has the Cauchy kernel as a [standard kernel](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/CauchyKernel.html#TauCeti.hasStandardKernel_cauchyCurveKernel), dyadic averages and differences on `ℝⁿ`, and the method-of-rotations kernel.
  - Layer 10 has the [Piola identity](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FDeriv/Cofactor.html#TauCeti.sum_fderiv_fderivCofactorRow_eq_zero).
  - Layer 11 has von Neumann's inequality for polynomials, the Cayley contraction, and the density of polynomials in the disc algebra.
  - Layer 12 has the dyadic averaging operator `S_t` and the complex space [`W^{1,2}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Complex.html#TauCeti.ComplexW12).
- **Layers 2 and 7 are untouched.**

## The frontier

- **Von Neumann on the disc algebra.** Polynomials are now [dense](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.html#TauCeti.DiscAlgebra.denseRange_aeval_coord), so the extension by continuity remains. The bound for rational functions also needs the invertibility of `1 − A`.
- **Existence of dyadic systems.** The structure exists, but the Christ / Hytönen–Kairema construction on a doubling space does not. It blocks the Calderón–Zygmund decomposition of §1.4, and through it Layer 2.
- **John–Nirenberg on spaces of homogeneous type.** The [stopping-radius selection](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/JohnNirenberg/Doubling.html#TauCeti.exists_radius_setLAverage_gt_and_forall_le) has landed. The iteration that gives exponential decay, and `BMO_q`, remain.
- **The first theorems of `A_p`, then extrapolation.** Still missing are `[w]_{A_p} ≥ 1`, the nesting `A₁ ⊆ A_p ⊆ A_q`, duality, and reverse Hölder. Applying the Rubio de Francia iteration to `M` on `Lᵖ(w)` needs them.
- **The Kato operator.** Density of `C_c^∞` in `W^{1,2}`, the representation theorem giving `L = −div A∇`, and its off-diagonal estimates are all absent. They block §13.1, and so §13.4.
