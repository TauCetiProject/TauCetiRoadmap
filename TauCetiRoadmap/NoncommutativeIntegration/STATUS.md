<!--tauceti-status:v1 {"roadmap":"NoncommutativeIntegration","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"singular numbers and the measure topology on τ-measurable operators; only scalar rearrangements, Lorentz classes and matrix singular-value formulas exist","state":"untouched"},{"id":"Layer 2","remaining":"surjectivity in Calderón's duality, reiteration, lower = upper for reflexive endpoints, and all noncommutative duality and interpolation (§§2.1, 2.5, 2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the reduction theorem (§§5.1–5.4), Ball–Carlen–Lieb even for matrices, and Clarkson and uniform convexity for Lp(M)","state":"partial"},{"id":"Layer 6","remaining":"row and column spaces of Lp(M) with their duals, and p=1 Khintchine beyond matrices; the matrix case is done","state":"partial"},{"id":"Layer 7","remaining":"martingales, Hardy spaces, Burkholder–Gundy, and the hard halves of Khintchine for 1\u003cp\u003c∞; only easy matrix halves exist","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6a5cf12c302d870979c06d868e947192035df24fc7fe070d09aa1d687941ffd7","roadmap":"NoncommutativeIntegration","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: NoncommutativeIntegration

This file documents the status of the NoncommutativeIntegration roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matrix version of the p = 1 noncommutative Khintchine inequality is proved. The Banach-space interpolation machinery now has Calderón's upper method and regular couples. Layers 2, 5, 6 and 7 are partial, but only through scalar, Banach-space or matrix results. There are still no τ-measurable operators, noncommutative Lp spaces or Haagerup spaces, so Layers 1, 3, 4 and 8 are untouched.

### Named results

- **The p = 1 noncommutative Khintchine inequality for matrices.** For any finite family of square complex matrices, (√3)⁻¹ times the row/column sum norm is at most E‖∑ε_k a_k‖₁, which is at most the row/column sum norm, uniformly in the size and the number of terms ([`matrix_khintchine_one`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Khintchine/Matrix.html#TauCeti.matrix_khintchine_one)).
- **The fourth-moment estimate for Rademacher sums.** For self-adjoint x_k in a C⋆-algebra, ‖E(∑ε_k x_k)⁴‖ ≤ 3‖∑x_k²‖². Together with the orthogonality of Rademacher coefficients, it yields a dual factorization with constant √3 in any C⋆-algebra ([`norm_card_inv_smul_sum_sum_units_smul_mul_self_mul_mul_self_le`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/RademacherSum.html#TauCeti.norm_card_inv_smul_sum_sum_units_smul_mul_self_mul_mul_self_le)).
- **Clarkson's inequality for Schatten classes.** For matrices and 2 ≤ p, ‖x+y‖ₚᵖ + ‖x−y‖ₚᵖ ≤ 2^(p−1)(‖x‖ₚᵖ + ‖y‖ₚᵖ), together with its reversed companions for p ≤ 2 ([`matrixLpGauge_add_rpow_add_matrixLpGauge_sub_rpow_le_two_rpow_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Clarkson.html#TauCeti.matrixLpGauge_add_rpow_add_matrixLpGauge_sub_rpow_le_two_rpow_mul)).
- **Kahane's inequality.** In any real normed space, all moments of a finite Rademacher sum are comparable, with explicit constants depending only on the exponents ([`rademacherMoment_le_kahaneConst_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/RademacherSum/Kahane.html#TauCeti.rademacherMoment_le_kahaneConst_mul)).
- **The K-functional of (L¹, L∞).** K(t, f) = ∫₀ᵗ f*, the scalar model of the Fack–Kosaki formula. From it, the real interpolation spaces of (L¹, L∞) are identified with the Lorentz classes ([`ofReal_kFunctional_l1Linfty`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/L1Linfty.html#TauCeti.CompatibleCouple.ofReal_kFunctional_l1Linfty)).

### Notable definitions and infrastructure

- **The matrix gauges of `Suggested.lean`.** The library now defines the Schatten gauge ([`matrixLpGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Schatten.html#TauCeti.matrixLpGauge)), the random-sum gauge ([`randomSumGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Khintchine/Matrix/Gauge.html#TauCeti.randomSumGauge)) and the row/column sum gauge ([`rowColumnSumGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Khintchine/Matrix/Gauge.html#TauCeti.rowColumnSumGauge)). The remaining matrix Khintchine and Ball–Carlen–Lieb targets are stated against these definitions.
- **Calderón's upper method** ([`UpperComplexMethodSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Upper/Basic.html#TauCeti.CompatibleCouple.UpperComplexMethodSpace)). It comes with exact operator interpolation, the contractive inclusion of the lower method, and a contractive injection of the dual couple's upper space into the dual of [X₀, X₁]_θ.
- **Two-uniform convexity and smoothness** ([`IsTwoUniformlyConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Uniform/TwoUniform.html#TauCeti.IsTwoUniformlyConvex)). This is the abstract form of Ball–Carlen–Lieb, with quadratic moduli, passage to `UniformConvexSpace` and duality between the two notions.

### Roadmap coverage

**Layer 2** is partial. The following are done:
- compatible couples, regular couples and regularization;
- the real method, with (L¹, L∞)_(θ,q) identified with the Lorentz classes;
- the lower complex method, with symmetry, density of the intersection and [L^(p₀), L^(p₁)]_θ = Lᵖ;
- the upper method, and one inclusion of the finite ℓ^q sequence identity.

Still missing are surjectivity in Calderón's duality, reiteration, the coincidence of the lower and upper methods for reflexive endpoints, and every noncommutative statement of §§2.1, 2.5 and 2.6.

**Layer 6** is partial. Kahane's inequality and the matrix p = 1 Khintchine inequality are done, but the completed row and column spaces of Lp(M) and Khintchine for a general von Neumann algebra are not.

**Layer 5** is partial only within §5.5: there are matrix Clarkson inequalities, McCarthy's trace inequalities and the modulus and two-uniform framework. The reduction theorem and Ball–Carlen–Lieb, even for matrices, are untouched.

**Layer 7** is partial only within §7.5: the easy halves of matrix Khintchine for 1 ≤ p ≤ 2 and for p ≥ 2 are proved, alongside the abstract type and cotype definitions. Martingales, Hardy spaces and Burkholder–Gundy are untouched.

**Layers 1, 3, 4 and 8** are untouched.

## The frontier

- **Matrix Ball–Carlen–Lieb.** The target is to prove `matrix_ball_carlen_lieb_low` and to deduce the high form by the two-uniform duality already in place. The Hermitian dilation [[0, x], [x*, 0]] needed for the non-self-adjoint reduction is available.
- **The remaining halves of matrix Khintchine.** These are the lower constant A_p for 1 < p < 2 and the upper constant B_p for p > 2. The README routes them through §7.5, after the martingale machinery.
- **Calderón's duality theorem.** The map from [X₀*, X₁*]^θ into ([X₀, X₁]_θ)* must be shown to be surjective and isometric. Reiteration follows from it.
- **Generalized singular numbers (§1.1).** These need VonNeumannAlgebras V10.TracialLp and V10.Affiliation, which this source does not contain. They block all of Layer 1 and the noncommutative half of Layer 2.
- **Layers 3–8 beyond matrices.** All of them wait on noncommutative Lp, and Haagerup spaces additionally need the continuous core of VonNeumannAlgebras Layer 11.
