<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"growth bound, strong Lp type of the maximal function on X, dyadic cubes (§1.3), Calderón–Zygmund decomposition and singular integrals on X (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"sectorial operators and H∞ calculus (§11.1), McIntosh's theorem (§11.2), maximal accretive operators and square roots, disc-algebra form of von Neumann","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at both ends of the roadmap. Layer 1 has doubling measures and the weak type `(1, 1)` maximal theorem but nothing beyond them. Layer 11 has von Neumann's inequality but none of McIntosh's sectorial calculus. No other layer has begun: the Hardy space, `BMO` duality, weights, Carleson measures, `T(1)` and `T(b)`, compensated compactness and Kato's problem.

### Named results

- **Von Neumann's inequality.** For a contraction `V` on a complex inner product space and a polynomial `p`, `‖p(V)‖ ≤ sup_{|z| ≤ 1} |p(z)|`. It is proved through Egerváry's finite unitary dilation rather than by positivity. A [circle form](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/VonNeumann.html#ContinuousLinearMap.norm_aeval_le_of_forall_norm_eq_one) bounds `‖p(V)‖` by any bound for `|p|` on the unit circle. ([`ContinuousLinearMap.norm_aeval_le_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/VonNeumann.html#ContinuousLinearMap.norm_aeval_le_of_norm_le_one))
- **The weak type `(1, 1)` maximal inequality on spaces of homogeneous type.** `t μ({M_u f > t}) ≤ D² ∫ ‖f‖` for the uncentred maximal function of a measure with doubling constant `D`, on any pseudometric space. ([`TauCeti.mul_meas_lt_uncenteredMaximalFunction_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling.html#TauCeti.mul_meas_lt_uncenteredMaximalFunction_le))
- **Bounded and unbounded spaces.** On a space of homogeneous type, `μ(X) < ∞` exactly when `X` is bounded. Separately, such a space is [second countable](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Doubling.html#TauCeti.secondCountableTopology_of_isDoubling). ([`TauCeti.measure_univ_lt_top_iff_isBounded`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Doubling.html#TauCeti.measure_univ_lt_top_iff_isBounded))

### Notable definitions and infrastructure

- **Doubling measures.** This is the hypothesis behind all of Layers 1, 2, 5 and 6. Every doubling measure is [uniformly locally doubling](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Doubling.html#TauCeti.isUnifLocDoublingMeasure_of_isDoubling), so Mathlib's Lebesgue differentiation theorem applies on these spaces. ([`TauCeti.IsDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Doubling.html#TauCeti.IsDoubling))
- **Egerváry's dilation.** From a contraction and its two defect operators it builds a unitary on `H^{m+2}` whose first `m + 1` powers compress to those of the contraction. This turns any estimate for unitaries, via the spectrum on the circle, into one for contractions. ([`ContinuousLinearMap.egervaryDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/VonNeumann.html#ContinuousLinearMap.egervaryDilation))
- **Defect operators in C⋆-algebras.** Two results feed the dilation. `1 − a⋆a` is positive exactly when `a` is a contraction. Square roots respect intertwining, so `x√(1 − x⋆x) = √(1 − xx⋆)x`. ([`SemiconjBy.sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/SemiconjBy.html#SemiconjBy.sqrt))

### Roadmap coverage

**Layer 1 is partial.**

- **§1.1:** done apart from the quantitative growth bound `μ(B(x, R)) ≤ D(R/r)^{log₂ D} μ(B(x, r))` and the point count of metric doubling. The iterated bound `μ(B(x, 2ᵏr)) ≤ Dᵏ μ(B(x, r))` is in place.
- **§1.2:** only the weak type bound is in.
- **§1.3 (dyadic cubes):** not begun.
- **§1.4 (Calderón–Zygmund theory on `X`):** not begun.

**Layer 11 is partial.** The polynomial form of von Neumann's inequality is the only §11.3 item in place. Nothing from §11.1 or §11.2 is in the tree index: sectorial operators, the `H∞` calculus, McIntosh's theorem. Nor are maximal accretive operators or Kato's square-root bounds.

**Layers 2–10, 12 and 13 are untouched.** The Euclidean maximal function, `BMO(ℝⁿ)` and the standard-kernel class that the roadmap takes from PDE are present, but nothing specific to these layers is.

## The frontier

- **Strong type of the maximal function on `X`.** `‖Mf‖_p ≤ C(D, p)‖f‖_p` for `1 < p ≤ ∞` is still to prove. So are the comparison `M_c f ≤ Mf ≤ D² M_c f`, lower semicontinuity and `|f| ≤ Mf`. Everything needed is present: the weak type bound and Tau Ceti's [Marcinkiewicz engine](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Marcinkiewicz/InfiniteEndpoint.html#TauCeti.lintegral_rpow_le_of_mul_meas_lt_le_of_le_eLpNormEssSup). A measure-theoretic [Kolmogorov's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Integral.html#TauCeti.lintegral_rpow_le_mul_rpow_mul_measure_univ_rpow) also exists, but it has not yet been specialised to balls.
- **Growth and metric doubling.** The bound `D(R/r)^{log₂ D}` and the count of `r`-separated points in a ball remain. They come from the iterated doubling bound already proved.
- **Dyadic cubes on spaces of homogeneous type.** The Christ / Hytönen–Kairema system, with small boundaries, is absent. It blocks the Calderón–Zygmund decomposition of §1.4, and through it Layer 2.
- **Sectorial operators and the `H∞` calculus.** The Cauchy-integral calculus and the convergence lemma of §11.1 are absent, and so is McIntosh's theorem in §11.2. These block the maximal accretive case of §11.3 and all of Kato's problem.
- **Von Neumann's inequality on the disc algebra.** Only the polynomial form is proved. Tau Ceti has the [disc algebra](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.html#TauCeti.discAlgebra) as a Banach algebra. What remains is to approximate its elements by polynomials and pass to the limit. The result for rational functions of operators with nonpositive numerical range also remains.
