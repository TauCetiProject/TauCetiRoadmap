<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"second growth form, separated-point count, |f| ≤ Mf a.e., Kolmogorov, existence of dyadic systems, CZ decomposition and CZ operators on X","state":"partial"},{"id":"Layer 2","remaining":"(1,q)-atoms only; atomic norm and Banach space H¹_q, independence of q, singular integrals on H¹","state":"partial"},{"id":"Layer 3","remaining":"smooth maximal bounds and Poisson kernel done; the four H¹ characterizations, Whitney decomposition, Riesz characterization and §3.3 remain","state":"partial"},{"id":"Layer 4","remaining":"stopping-radius lemmas only; John–Nirenberg on X, BMO_q, H¹–BMO duality and the sharp maximal function on X remain","state":"partial"},{"id":"Layer 5","remaining":"A₁ ⊆ A_p done; [w] ≥ 1, A_p ⊆ A_q, duality, doubling, weak type, reverse Hölder, Muckenhoupt's theorem and A∞ remain","state":"partial"},{"id":"Layer 6","remaining":"Hölder half of Jones and abstract extrapolation done; converse factorization, extrapolation for A_p, weighted CZ bounds remain","state":"partial"},{"id":"Layer 7","remaining":"Carleson measures defined; tent bound, Carleson's embedding, Poisson test, §7.2 and tent spaces remain","state":"partial"},{"id":"Layer 8","remaining":"weak boundedness, standard kernels and Calderón wavelet done; T1 ∈ BMO, paraproducts and the T(1) theorem remain","state":"partial"},{"id":"Layer 9","remaining":"adapted differences D_k^b, accretive T(b), L² bound for the Cauchy integral, Calderón commutators and the rotation bound remain","state":"partial"},{"id":"Layer 10","remaining":"Piola identity and solenoidal integration by parts done; div–curl lemma, Jacobians in H¹ and Wente's inequality remain","state":"partial"},{"id":"Layer 11","remaining":"disc-algebra von Neumann, rational-function bound, sectorial calculus, McIntosh's theorem, maximal accretive operators and square roots","state":"partial"},{"id":"Layer 12","remaining":"S_t and complex W^{1,2} exist; C_c^∞ density, the operator L, off-diagonal estimates, reduction and principal part approximation remain","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4) remain","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but every layer now has first pieces. Layer 1 has its maximal theory but not dyadic systems or Calderón–Zygmund theory. Layer 13 has its John–Nirenberg lemma but not the operator it applies to. Layers 2 and 7 have only their basic objects, atoms and Carleson measures.

### Named results

- **The John–Nirenberg lemma for Carleson measures**: if every dyadic cube `Q` has disjoint subcubes leaving a fraction `η` uncovered, and the sawtooth over `Q` carries at most `C₁|Q|`, then the dyadic Carleson norm is at most `C₁/η` (§13.3). ([`MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth))
- **The maximal theorem on spaces of homogeneous type**: for a doubling measure with constant `D`, `‖M_u f‖_p ≤ D^{2/p} p/(p − 1) ‖f‖_p` for `1 < p < ∞`, with weak type `(1, 1)` constant `D²`. ([`TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling/Strong.html#TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling))
- **Von Neumann's inequality**: `‖p(V)‖ ≤ sup_{|z| ≤ 1} |p(z)|` for a contraction `V` on a complex Hilbert space and a polynomial `p`, proved through Egerváry's unitary dilation. ([`ContinuousLinearMap.norm_aeval_le_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/VonNeumann.html#ContinuousLinearMap.norm_aeval_le_of_norm_le_one))
- **Jones's factorization, the Hölder direction**: for `w₀, w₁ ∈ A₁` and `1 < p`, `w₀w₁^{1−p} ∈ A_p`, with `[w₀w₁^{1−p}]_{A_p} ≤ [w₀]_{A₁}[w₁]_{A₁}^{p−1}`. ([`MeasureTheory.Measure.muckenhouptApConst_mul_rpow_one_sub_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/Basic.html#MeasureTheory.Measure.muckenhouptApConst_mul_rpow_one_sub_le))

### Notable definitions and infrastructure

- **The Rubio de Francia iteration** `Rh = Σ_k (2C)^{−k} M^k h`. It dominates `h`, satisfies `M(Rh) ≤ 2C·Rh` and `‖Rh‖_p ≤ 2‖h‖_p`, and gives an [abstract extrapolation theorem](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/RubioDeFrancia.html#TauCeti.lintegral_rpow_mul_le_of_extrapolation_one) from `p₀ = 1`, for an operator assumed bounded on the dual weighted space. ([`TauCeti.rubioDeFrancia`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/Algorithm.html#TauCeti.rubioDeFrancia))
- **Dyadic systems on a metric measure space**, in the sense of Christ and Hytönen–Kairema. Their existence would carry §1.3–§1.4, Layer 2 and reverse Hölder. ([`TauCeti.DyadicSystem`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/Basic.html#TauCeti.DyadicSystem))
- **Standard kernels on pseudometric spaces**. They satisfy Hörmander's condition in both variables when balls grow at most like `rⁿ`, the input to §1.4 and §8.1. ([`TauCeti.IsStandardKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/StandardKernel.html#TauCeti.IsStandardKernel))

### Roadmap coverage

- **Layer 1 is partial.** Missing are the growth bound centred at `y ∈ B(x, R)`, the count of separated points, `|f| ≤ Mf` a.e., Kolmogorov's inequality, and the existence of dyadic systems. §1.4 has only the kernel class.
- **Layer 13 is partial.** §13.3 is done, and the stopping time of §13.2 and the cone covering of §13.4 exist in abstract form. §13.1 and the theorem remain.
- **Layers 2 to 12 are partial**, with first pieces only:
  - Layer 2 has the [`(1, q)`-atoms](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/HardySpace/Atom.html#TauCeti.IsHardyAtom), but no atomic norm.
  - Layer 3 has the [smooth maximal function](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Smooth.html#TauCeti.smoothMaximalFunction_le_lintegral_mul_maximalFunction) bounds and the Euclidean Poisson kernel.
  - Layer 4 has the ball BMO seminorm and two stopping-radius lemmas.
  - Layer 5 has `A_p`, `A₁` and `A₁ ⊆ A_p`.
  - Layer 6 has the Hölder half of Jones's factorization and abstract extrapolation.
  - Layer 7 has [Carleson measures](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Carleson/Basic.html#MeasureTheory.Measure.IsCarlesonMeasure) and the measure `dμ dt/t`.
  - Layer 8 has the weak boundedness property, standard kernels and the [Calderón wavelet](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/SchwartzSpace/RadialWavelet.html#TauCeti.calderonWavelet) for §8.2.
  - Layer 9 has the Cauchy kernel as a standard kernel, dyadic differences and the rotations kernel.
  - Layer 10 has the Piola identity and integration by parts against solenoidal fields.
  - Layer 11 has von Neumann for polynomials, the Cayley contraction, disc-algebra density and half-plane spectral bounds.
  - Layer 12 has `S_t` and the complex space `W^{1,2}`.

## The frontier

- **Von Neumann on the disc algebra, and rational functions.** Polynomials are dense, the Cayley transform is a contraction, and `z − A` is [invertible](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Coercive.html#ContinuousLinearMap.isUnit_smul_one_sub_of_re_inner_le) off the half-plane containing the numerical range. What remains is the extension by continuity and the bound `‖r(A)‖ ≤ sup_{Re z ≤ 0} |r(z)|`.
- **The first theorems of `A_p`.** Still missing are `[w]_{A_p} ≥ 1`, the nesting `A_p ⊆ A_q`, duality, doubling of `w dμ` and the weak type, then reverse Hölder and Muckenhoupt's theorem. Muckenhoupt's theorem would make the abstract extrapolation Rubio de Francia's theorem.
- **Existence of dyadic systems.** The Christ / Hytönen–Kairema construction is absent; it blocks the Calderón–Zygmund decomposition of §1.4, and with it §2.2, reverse Hölder and Layer 6's weighted bounds.
- **Tents and Carleson's embedding.** The Carleson norm is in place. Still to come are the tent bound `ν(T(O)) ≤ C‖ν‖_C|O|` and the embedding `∫|F| dν ≤ C‖ν‖_C ∫ NF`, which feed the paraproducts of §8.2 and the Carleson reduction of §12.3.
- **The Kato operator.** Density of `C_c^∞` in `W^{1,2}`, the representation `L = −div A∇` and its off-diagonal estimates are absent; they block §13.1 and §13.4.
