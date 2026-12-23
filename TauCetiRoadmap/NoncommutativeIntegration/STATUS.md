<!--tauceti-status:v1 {"roadmap":"NoncommutativeIntegration","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"singular numbers and the measure topology on τ-measurable operators; only scalar rearrangements and matrix singular-value tools exist","state":"untouched"},{"id":"Layer 2","remaining":"surjectivity in Calderón's duality, reiteration, lower = upper for reflexive endpoints, the §2.7 strip Poisson formula, and all noncommutative statements","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the reduction theorem (§§5.1–5.4), the 1\u003cp≤2 Ball–Carlen–Lieb even for matrices, and Clarkson and uniform convexity for Lp(M)","state":"partial"},{"id":"Layer 6","remaining":"row and column spaces of Lp(M) with their duals, and p=1 Khintchine beyond matrices; the matrix case is done","state":"partial"},{"id":"Layer 7","remaining":"martingales, Hardy spaces, Burkholder–Gundy, and the hard halves of Khintchine for 1\u003cp\u003c∞; only easy matrix halves exist","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"926de1e510232a98467f4b8f4a979358cc85571d1ffde9d25a45b2b0462ec3c4","roadmap":"NoncommutativeIntegration","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: NoncommutativeIntegration

This file documents the status of the NoncommutativeIntegration roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matrix p = 1 noncommutative Khintchine inequality is proved. Matrix Ball–Carlen–Lieb has been reduced to its 1 < p ≤ 2 half, which is still open. Layers 2, 5, 6 and 7 are partial, but only through scalar, Banach-space or matrix results. The library still has no τ-measurable operators, noncommutative Lp spaces or Haagerup spaces, so Layers 1, 3, 4 and 8 are untouched.

### Named results

- **The p = 1 noncommutative Khintchine inequality for matrices** — for any finite family of square complex matrices, E‖∑ε_k a_k‖₁ lies between (√3)⁻¹ times the row/column sum norm and that norm itself, uniformly in the size and the number of terms ([`matrix_khintchine_one`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Khintchine/Matrix.html#TauCeti.matrix_khintchine_one)).
- **Duality of the Ball–Carlen–Lieb inequalities for matrices** — the p − 1 convexity inequality at exponent p holds for all matrices exactly when the reversed q − 1 inequality holds at the conjugate exponent q. This is how §5.5 obtains the high form from the low one ([`forall_matrixLpGauge_twoUniformlyConvex_sub_one_iff_forall_twoUniformlySmooth_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/TwoUniform.html#TauCeti.forall_matrixLpGauge_twoUniformlyConvex_sub_one_iff_forall_twoUniformlySmooth_sub_one)).
- **Clarkson's inequality for Schatten classes** — for matrices and 2 ≤ p, ‖x+y‖ₚᵖ + ‖x−y‖ₚᵖ ≤ 2^(p−1)(‖x‖ₚᵖ + ‖y‖ₚᵖ), with reversed companions for p ≤ 2 ([`matrixLpGauge_add_rpow_add_matrixLpGauge_sub_rpow_le_two_rpow_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Clarkson.html#TauCeti.matrixLpGauge_add_rpow_add_matrixLpGauge_sub_rpow_le_two_rpow_mul)).
- **Kahane's inequality** — in any real normed space, all moments of a finite Rademacher sum are comparable, with explicit constants depending only on the exponents ([`rademacherMoment_le_kahaneConst_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/RademacherSum/Kahane.html#TauCeti.rademacherMoment_le_kahaneConst_mul)).
- **The K-functional of (L¹, L∞)** — K(t, f) = ∫₀ᵗ f*, which is the scalar model of the Fack–Kosaki formula and identifies the real interpolation spaces of the couple with the Lorentz classes ([`ofReal_kFunctional_l1Linfty`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/L1Linfty.html#TauCeti.CompatibleCouple.ofReal_kFunctional_l1Linfty)).

### Notable definitions and infrastructure

- **The Schatten gauge and its trace duality.** The [`matrixLpGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Schatten.html#TauCeti.matrixLpGauge) of `Suggested.lean` now has Hölder's inequality for conjugate exponents, and ‖x‖_q is [attained as a trace pairing](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Holder.html#TauCeti.isGreatest_re_trace_mul_matrixLpGauge). Both rest on [von Neumann's trace inequality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/KyFan.html#LinearMap.re_trace_comp_le_sum_singularValues_mul_singularValues) for singular values. Together they turn statements about Schatten norms into statements about their duals.
- **Calderón's upper method** ([`UpperComplexMethodSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Upper/Basic.html#TauCeti.CompatibleCouple.UpperComplexMethodSpace)). It has exact operator interpolation and the inclusion of the lower method. For regular couples, the dual couple's upper space injects contractively into the dual of [X₀, X₁]_θ.
- **Two-uniform convexity and smoothness** ([`IsTwoUniformlyConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Uniform/TwoUniform.html#TauCeti.IsTwoUniformlyConvex)). This is the abstract shape of Ball–Carlen–Lieb. It comes with quadratic moduli, passage to `UniformConvexSpace` and the duality between the two notions.

### Roadmap coverage

**Layer 2** is partial. Compatible and regular couples are done, along with the real method, the Lions–Peetre mean method and the identification of (L¹, L∞) with the Lorentz classes. So are the lower complex method with [L^(p₀), L^(p₁)]_θ = Lᵖ, Calderón's bilinear interpolation, the upper method and a harmonic-majorant bound. Still missing are:
- surjectivity in Calderón's duality;
- reiteration;
- the coincidence of the lower and upper methods for reflexive endpoints;
- the strip Poisson kernel and boundary estimates of the new §2.7;
- every noncommutative statement.

**Layer 5** is partial within §5.5 only. It has matrix Clarkson, McCarthy's trace inequalities, the two-uniform framework and the matrix Ball–Carlen–Lieb duality. The reduction theorem and Ball–Carlen–Lieb itself are absent. **Layer 6** is partial: Kahane and matrix p = 1 Khintchine are done, but row and column spaces of Lp(M) are not. **Layer 7** is partial within §7.5 only: it has the easy halves of matrix Khintchine and abstract type and cotype. **Layers 1, 3, 4 and 8** are untouched. Layer 1 has only scalar rearrangements and matrix singular-value tools.

## The frontier

- **Matrix Ball–Carlen–Lieb, low form.** The remaining task is to prove `matrix_ball_carlen_lieb_low` for 1 < p ≤ 2. The high form then follows from the duality now in place. The README's route goes through the second pseudo-derivative of t ↦ tr|x+ty|ᵖ and the Hermitian dilation.
- **The remaining halves of matrix Khintchine.** These are the lower constant A_p for 1 < p < 2 and the upper constant B_p for p > 2. The README routes them through §7.5.
- **Calderón's duality theorem.** The injection of [X₀*, X₁*]^θ into ([X₀, X₁]_θ)* must be shown to be surjective and isometric. Reiteration comes after it.
- **The strip Poisson formula (§2.7).** The kernel `stripPoissonKernel`, its masses and the logarithmic and Lᵠ boundary estimates are stated in `Suggested.lean` but not proved. A circle-average majorant bound exists to build on.
- **Generalized singular numbers (§1.1).** These need VonNeumannAlgebras V10.TracialLp and V10.Affiliation, which this source does not contain. They block Layer 1 and, through noncommutative Lp, everything in Layers 3–8 beyond matrices.
