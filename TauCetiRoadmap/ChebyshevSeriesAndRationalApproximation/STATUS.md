<!--tauceti-status:v1 {"roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Haar's theorem (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Lipschitz convergence via coefficient summability and uniqueness (§3.2), bounded-variation rates (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"near-best projection (§4.2), minimal projections (§4.3), node lower bounds and Faber's theorem (§4.4)","state":"partial"},{"id":"Layer 5","remaining":"the characterization exists_geometric_polyApprox_iff (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"pole-free rational sets (§7.1) and existence, uniqueness and defect equioscillation (§7.2)","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"241fb16a193effe83d7ecf65abf3752ac670a4ec5aaa045b6b23c2b8c7181722","roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ChebyshevSeriesAndRationalApproximation

This file documents the status of the ChebyshevSeriesAndRationalApproximation roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Padé table (Layer 8) is complete. Haar spaces lack only Haar's theorem, and Bernstein ellipses lack only the closing characterization. Chebyshev series, the Lebesgue constant of the Chebyshev projection and best rational approximation are partial. Trigonometric and complex best approximation, the Jackson–Favard estimates, de Montessus de Ballore and Stieltjes series have not begun.

### Named results

- **The alternation theorem in a Haar space**: if V is a Haar space of dimension n + 1 on [a, b], then v ∈ V is a best uniform approximation of f exactly when f − v equioscillates between n + 2 extreme points ([`norm_sub_eq_infDist_iff_equioscillates`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.norm_sub_eq_infDist_iff_equioscillates)).
- **The Mairhuber–Curtis theorem**: a subset of ℝᵈ, d ≥ 2, with an interior point carries no Haar space of dimension N ≥ 2, so Haar spaces live on one-dimensional sets ([`not_isHaarSpace_of_interior_nonempty`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/MairhuberCurtis.html#TauCeti.not_isHaarSpace_of_interior_nonempty)).
- **Logarithmic bounds for the Lebesgue constant**: the Chebyshev projection is bounded by its Lebesgue constant Λ_n, and (4/π²) log(n + 1) ≤ Λ_n ≤ (4/π²) log(n + 1) + 3 ([`four_div_pi_sq_mul_log_le_chebyshevProjLebesgue`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/LebesgueConstant.html#TauCeti.four_div_pi_sq_mul_log_le_chebyshevProjLebesgue), [`chebyshevProjLebesgue_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/LebesgueConstant.html#TauCeti.chebyshevProjLebesgue_le)).
- **Geometric convergence of Chebyshev projections**: this is Trefethen's Theorem 8.2. For a function analytic on a Bernstein ellipse, the truncated Chebyshev series and the Chebyshev interpolants converge geometrically on [−1, 1] ([`norm_sub_chebyshevProj_le_of_differentiableOn_bernsteinEllipse`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/Chebyshev/Projection.html#TauCeti.norm_sub_chebyshevProj_le_of_differentiableOn_bernsteinEllipse)).
- **The square blocks of the Padé table**: equal entries of the Padé table fill square blocks, as in Trefethen's Theorem 27.2 and Baker and Graves-Morris's Theorem 1.4.3 ([`pade_eq_iff_mem_block`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Block.html#PowerSeries.pade_eq_iff_mem_block)).

### Notable definitions and infrastructure

- **Haar spaces** ([`IsHaarSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Basic.html#TauCeti.IsHaarSpace)) are defined by unique interpolation and come with the zero-count and determinant characterizations. Haar's theorem, Layer 2 and rational equioscillation are to be stated in these terms.
- **Chebyshev coefficients, projections and interpolants** ([`chebyshevCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series/Basic.html#TauCeti.chebyshevCoeff), [`chebyshevProj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series/Basic.html#TauCeti.chebyshevProj), [`chebyshevInterp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ExtremaInterpolation.html#TauCeti.chebyshevInterp)) take vector values. The [Dirichlet kernel](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/DirichletKernel.html#TauCeti.dirichletKernel) writes the projection as an integral, and that integral form is what the minimal-projection and Faber arguments of Layer 4 start from.
- **Padé pairs, the Padé approximant and the Baker approximant** ([`IsPadePair`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Basic.html#PowerSeries.IsPadePair), [`pade`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Basic.html#PowerSeries.pade)) are defined over any field, together with the Hankel determinant. The [Hankel criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Baker.html#PowerSeries.exists_isBakerPade_of_det_ne_zero) for when the Baker approximant exists is the entry point for Layers 9 and 10.

### Roadmap coverage

- **Done.** Layer 8: lowest terms, the order-of-contact characterization, the Baker criterion and square blocks.
- **Layer 1 (partial).** §§1.1–1.4 are done, including Mairhuber–Curtis. §1.5 (Haar's theorem) is missing.
- **Layer 3 (partial).** §3.1 is done. Convergence and the error expansions of §3.3 are proved for functions whose Chebyshev coefficients are absolutely summable. The Lipschitz case of §3.2 (that Lipschitz f has summable coefficients), uniqueness of the expansion and §3.4 (bounded variation) are missing.
- **Layer 4 (partial).** §4.1 is done. §4.2 (near-best), §4.3 (minimal projections) and §4.4 (node lower bounds, Faber) are missing.
- **Layer 5 (partial).** §§5.1–5.2 and Bernstein's converse are done. Only the characterization `exists_geometric_polyApprox_iff` of §5.3 is missing.
- **Layer 7 (partial).** Only the defect exists. Pole-free rational sets and §7.2 are missing.
- **Untouched.** Layers 2, 6, 9 and 10.

## The frontier

- **Near-best approximation (§4.2)**: prove |f − f_n| ≤ (4 + (4/π²) log(n + 1)) E_n(f). The projection bound by Λ_n and the local `bestApproxError` are both in the tree, so this needs only the 1 + Λ_n argument.
- **Lipschitz convergence, uniqueness and bounded variation (§§3.2, 3.4)**: the convergence theorem already holds for summable coefficients. What remains is the coefficient decay that gives summability for Lipschitz f and the ν-fold bounds of §3.4, plus uniqueness of the expansion.
- **Minimal projections and Faber's theorem (§§4.3–4.4)**: Λ_n and its logarithmic lower bound are in place. These still need the rotation-averaging argument and a lower bound for every node set, followed by Banach–Steinhaus.
- **Haar's theorem (§1.5) and Layer 2**: the last result of Layer 1. Haar's theorem also gives unique best trigonometric approximation on the circle.
- **The rational side (Layers 7, 9, 10)**: pole-free rational sets with existence, uniqueness and defect equioscillation remain. De Montessus de Ballore and Stieltjes series can now draw on the completed Baker criterion of Layer 8.
