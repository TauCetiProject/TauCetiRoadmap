<!--tauceti-status:v1 {"roadmap":"NoncommutativeIntegration","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"singular numbers and the measure topology on τ-measurable operators; only scalar rearrangements and matrix singular-value tools exist","state":"untouched"},{"id":"Layer 2","remaining":"surjectivity in Calderón's duality, reiteration, lower = upper for a reflexive endpoint, and all noncommutative statements (§§2.1, 2.5, 2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the reduction theorem (§§5.1–5.4), matrix Ball–Carlen–Lieb for self-adjoint 1\u003cp≤2, and Clarkson and uniform convexity for Lp(M)","state":"partial"},{"id":"Layer 6","remaining":"row and column spaces of Lp(M) with their duals, and p=1 Khintchine beyond matrices; the matrix case is done","state":"partial"},{"id":"Layer 7","remaining":"martingales, Hardy spaces, Burkholder–Gundy, and the hard halves of Khintchine for 1\u003cp\u003c∞; only easy matrix halves exist","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"926de1e510232a98467f4b8f4a979358cc85571d1ffde9d25a45b2b0462ec3c4","roadmap":"NoncommutativeIntegration","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: NoncommutativeIntegration

This file documents the status of the NoncommutativeIntegration roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matrix p = 1 noncommutative Khintchine inequality and the whole strip Poisson section (§2.7) are proved. Matrix Ball–Carlen–Lieb has been reduced to its 1 < p ≤ 2 form for self-adjoint matrices, which is still open. Layers 2, 5, 6 and 7 are partial, but only through scalar, Banach-space or matrix results. The library has no τ-measurable operators, noncommutative Lp spaces or Haagerup spaces, so Layers 1, 3, 4 and 8 are untouched.

### Named results

- **The p = 1 noncommutative Khintchine inequality for matrices** — for any finite family of square complex matrices, E‖∑ε_k a_k‖₁ lies between (√3)⁻¹ times the row/column sum norm and that norm itself, uniformly in the size and the number of terms ([`matrix_khintchine_one`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Khintchine/Matrix.html#TauCeti.matrix_khintchine_one)).
- **Kahane's inequality** — in any real normed space, all moments of a finite Rademacher sum are comparable, with explicit constants depending only on the exponents ([`rademacherMoment_le_kahaneConst_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/RademacherSum/Kahane.html#TauCeti.rademacherMoment_le_kahaneConst_mul)).
- **The Poisson representation on the strip** — a bounded Banach-valued function, holomorphic on 0 < Re z < 1 and continuous up to the edges, is the sum of its boundary integrals against the strip Poisson densities P(u, ·) and P(1 − u, ·) ([`eq_stripPoisson_integrals`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/PoissonKernel/Representation.html#TauCeti.Complex.HadamardThreeLines.eq_stripPoisson_integrals)).
- **The logarithmic boundary estimate for the complex method** — log ‖f(θ)‖_[E₀,E₁]_θ is bounded by the integrals of the regularized log boundary norms against the strip's harmonic measure, and the [boundary Lᵖ bound](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/SemicontinuousMajorant.html#TauCeti.CompatibleCouple.ComplexMethodSpace.norm_le_stripPoisson_lp) follows from it ([`norm_le_exp_stripPoisson`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/SemicontinuousMajorant.html#TauCeti.CompatibleCouple.ComplexMethodSpace.norm_le_exp_stripPoisson)).
- **Duality of the Ball–Carlen–Lieb inequalities for matrices** — the p − 1 convexity inequality at exponent p holds for all matrices exactly when the reversed q − 1 inequality holds at the conjugate exponent, so the high form follows from the low one ([`forall_matrixLpGauge_twoUniformlyConvex_sub_one_iff_forall_twoUniformlySmooth_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/TwoUniform.html#TauCeti.forall_matrixLpGauge_twoUniformlyConvex_sub_one_iff_forall_twoUniformlySmooth_sub_one)).

### Notable definitions and infrastructure

- **The Schatten gauge with trace duality and the Hermitian dilation.** The [`matrixLpGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Schatten.html#TauCeti.matrixLpGauge) has Hölder's inequality and [trace duality](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/Holder.html#TauCeti.isGreatest_re_trace_mul_matrixLpGauge), both resting on von Neumann's trace inequality. It also has the gauge of the dilation [[0, A*], [A, 0]], which [reduces two-uniform convexity to self-adjoint matrices](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Matrix/TwoUniform.html#TauCeti.forall_matrixLpGauge_twoUniformlyConvex_of_forall_isSelfAdjoint). This is the 2×2 step of Ricard–Xu's route.
- **Calderón's upper method** ([`UpperComplexMethodSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Upper/Basic.html#TauCeti.CompatibleCouple.UpperComplexMethodSpace)). It has exact operator interpolation and the inclusion of the lower method. For regular couples, the dual couple's upper space injects contractively into the dual of [X₀, X₁]_θ.
- **The strip Poisson kernel** ([`stripPoissonKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/PoissonKernel/Basic.html#TauCeti.Complex.HadamardThreeLines.stripPoissonKernel)). It has positivity, masses 1 − u and u, and membership in every Lʳ. Through it, circle averages at the centre of the disc become boundary integrals on the strip.

### Roadmap coverage

**Layer 2** is partial. Done so far:
- compatible and regular couples;
- the real method, the Lions–Peetre mean method and the identification of (L¹, L∞) with the Lorentz classes;
- the lower complex method with [L^(p₀), L^(p₁)]_θ = Lᵖ, and Calderón's bilinear interpolation;
- the upper method;
- all of §2.7.

Still missing are surjectivity in Calderón's duality, reiteration, the coincidence of the lower and upper methods for a reflexive endpoint, and every noncommutative statement (§§2.1, 2.5, 2.6).

**Layer 5** is partial within §5.5 only. Matrix Clarkson, McCarthy's trace inequalities, the two-uniform framework, the Ball–Carlen–Lieb duality and the self-adjoint reduction are done. The reduction theorem and Ball–Carlen–Lieb itself are absent.

**Layer 6** is partial: Kahane and matrix p = 1 Khintchine are done, but row and column spaces of Lp(M) are not.

**Layer 7** is partial within §7.5 only, with the easy halves of matrix Khintchine and abstract type and cotype.

**Layers 1, 3, 4 and 8** are untouched. A search of the tree finds no singular numbers or measure topology for τ-measurable operators.

## The frontier

- **Matrix Ball–Carlen–Lieb, low form.** It now suffices to prove ‖u‖ₚ² + (p − 1)‖v‖ₚ² ≤ (‖u+v‖ₚ² + ‖u−v‖ₚ²)/2 for self-adjoint u, v and 1 < p ≤ 2. Both `matrix_ball_carlen_lieb_low` and `matrix_ball_carlen_lieb_high` then follow. The README's remaining tool is the second pseudo-derivative bound for t ↦ tr|x+ty|ᵖ.
- **Calderón's duality theorem.** The injection of [X₀*, X₁*]^θ into ([X₀, X₁]_θ)* must be shown to be surjective and isometric. Reiteration and the reflexive coincidence of the two methods come after it.
- **The remaining halves of matrix Khintchine.** These are the lower constant A_p for 1 < p < 2 and the upper constant B_p for p > 2. The README routes them through §7.5.
- **Generalized singular numbers (§1.1).** These need VonNeumannAlgebras V10.TracialLp and V10.Affiliation, which this source does not contain. They block Layer 1 and, through noncommutative Lp, everything in Layers 3–8 beyond matrices.
