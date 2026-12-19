<!--tauceti-status:v1 {"roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Mairhuber–Curtis (§1.3) and Haar's theorem (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Lipschitz convergence and uniqueness (§3.2), the error expansions of §3.3, bounded-variation rates (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"projection and interpolant bounds of §5.2 (Theorem 8.2), Bernstein's converse (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"pole-free rational sets (§7.1) and existence, uniqueness and defect equioscillation (§7.2)","state":"partial"},{"id":"Layer 8","remaining":"order-of-contact characterization (§8.3), Baker existence criterion (§8.4), square blocks (§8.5)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"241fb16a193effe83d7ecf65abf3752ac670a4ec5aaa045b6b23c2b8c7181722","roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ChebyshevSeriesAndRationalApproximation

This file documents the status of the ChebyshevSeriesAndRationalApproximation roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The Haar-space theory of Layer 1 is done up to alternation, and Mairhuber–Curtis and Haar's theorem remain. Chebyshev series (Layer 3), Bernstein ellipses (Layer 5), the defect (Layer 7) and the Padé table (Layer 8) have their foundations and first theorems. Trigonometric and complex approximation, the Chebyshev projection and Faber's theorem, the Jackson–Favard estimates, de Montessus de Ballore and Stieltjes series have not begun.

### Named results

- **The alternation theorem in a Haar space** — if V is a Haar space of dimension n + 1 on [a, b], then v ∈ V is a best uniform approximation of f exactly when f − v equioscillates between n + 2 extreme points. The polynomial alternation theorem is an instance ([`norm_sub_eq_infDist_iff_equioscillates`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.norm_sub_eq_infDist_iff_equioscillates)).
- **The zero-count characterization of Haar spaces** — a subspace of C(K, ℝ) of dimension at least N is a Haar space of dimension N exactly when no nonzero element vanishes at N distinct points ([`isHaarSpace_iff_forall_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Basic.html#TauCeti.isHaarSpace_iff_forall_eq_zero)).
- **Bernstein's lemma** — a complex polynomial of degree at most d that is bounded by M on [−1, 1] is bounded by ρ^d M on the Bernstein ellipse E_ρ, for ρ ≥ 1 ([`norm_eval_le_of_mem_bernsteinEllipse`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/BernsteinEllipse.html#TauCeti.norm_eval_le_of_mem_bernsteinEllipse)).
- **Chebyshev coefficients of analytic functions** — Trefethen's Theorem 8.1: the Chebyshev coefficients of a function analytic on a Bernstein ellipse decay geometrically. It is proved by reading them as Laurent coefficients on the unit circle ([`norm_chebyshevCoeff_le_of_differentiableOn_bernsteinEllipse`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/ChebyshevCoeff.html#TauCeti.norm_chebyshevCoeff_le_of_differentiableOn_bernsteinEllipse)).
- **The Padé approximant in lowest terms** — the reduced approximant r_mn = p̂/q̂ has q̂(0) ≠ 0 and type (m, n), and every Padé pair is (c p̂, c q̂) with deg c at most the defect ([`pade_lowest_terms`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/LowestTerms.html#PowerSeries.pade_lowest_terms)).

### Notable definitions and infrastructure

- **Haar spaces** ([`IsHaarSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Basic.html#TauCeti.IsHaarSpace)) are defined by unique interpolation, with [equioscillation](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.Equioscillates) beside them. Haar's theorem and rational equioscillation (Layer 7) are stated in these terms.
- **Chebyshev coefficients, projections and interpolants** ([`chebyshevCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series.html#TauCeti.chebyshevCoeff), [`chebyshevProj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series.html#TauCeti.chebyshevProj), [`chebyshevInterp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ExtremaInterpolation.html#TauCeti.chebyshevInterp)) take vector values, and the coefficients have a weighted form against Mathlib's Chebyshev measure. [Aliasing](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ExtremaInterpolation.html#TauCeti.eval_T_node_eq_eval_T_chebyshevAlias_node) is proved. The rates of Layers 3–5 are built on them.
- **Padé pairs and the Padé approximant** ([`IsPadePair`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Basic.html#PowerSeries.IsPadePair), [`pade`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Basic.html#PowerSeries.pade)) are defined over any field. The Baker approximant and the Hankel matrix are defined alongside them, and so is the [defect](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/Defect.html#RatFunc.rationalDefect) of a rational function, which measures the degeneracies in the table.

### Roadmap coverage

- **Layer 1 (partial).** §§1.1, 1.2 and 1.4 are done, including existence and uniqueness of best approximation from a Haar space on an interval. §1.3 (Mairhuber–Curtis) and §1.5 (Haar's theorem) are untouched.
- **Layer 3 (partial).** §3.1 is done, and so is the aliasing half of §3.3. §3.2 (Lipschitz convergence and uniqueness), the error expansions of §3.3 and §3.4 (bounded variation) are missing.
- **Layer 5 (partial).** §5.1 is done and so is the coefficient bound of §5.2. The projection and interpolant bounds of §5.2 and all of §5.3 (Bernstein's converse) are missing.
- **Layer 7 (partial).** Only the defect of §7.1 exists. Pole-free rational sets and §7.2 are missing.
- **Layer 8 (partial).** §§8.1 and 8.2 are done, along with the rational-function case of §8.5. §8.3, the Baker existence criterion of §8.4 and the square blocks of §8.5 are missing; only the fact that a Baker approximant equals the Padé approximant is proved.
- **Untouched.** Layers 2, 4, 6, 9 and 10.

## The frontier

- **Convergence and error expansions (§§3.2–3.3)** — Lipschitz convergence, uniqueness of the expansion, and the expansions of f − f_n and f − p_n. The [Hilbert basis of Chebyshev polynomials](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/HilbertBasis.html#TauCeti.chebyshevTHilbertBasis) that the README calls for is in the tree. These results gate §3.4, the projection bounds of §5.2 and Layer 4.
- **Bernstein's converse (§5.3)** — geometric polynomial approximation implies analytic extension to E_ρ. Its route needs only Bernstein's lemma, so it is reachable now. The characterization also needs the Theorem 8.2 bounds of §5.2.
- **The rest of the Padé table (§§8.3–8.5)** — the order-of-contact characterization, the criterion for when the Baker approximant exists, and the square blocks. Their inputs, lowest terms and the defect, are in place. Layers 9 and 10 wait on §8.4.
- **Best rational approximation (Layer 7)** — pole-free rational sets on [a, b], existence and uniqueness, and equioscillation at m + n + 2 − d points. Equioscillation and the defect already exist.
- **Haar's theorem and Mairhuber–Curtis (§§1.3, 1.5)** — the last of Layer 1. Haar's theorem also unlocks Layer 2.
