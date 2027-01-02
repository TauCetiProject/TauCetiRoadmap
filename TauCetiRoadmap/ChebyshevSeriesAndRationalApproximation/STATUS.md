<!--tauceti-status:v1 {"roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"trigonometric polynomials as a Haar space of dimension 2n + 1 and unique best trigonometric and complex approximation","state":"untouched"},{"id":"Layer 3","remaining":"§3.2: convergence for Lipschitz f and uniqueness of the expansion","state":"partial"},{"id":"Layer 4","remaining":"minimal projections (§4.3), node lower bounds and Faber's theorem (§4.4)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Jackson's theorems with explicit constants, Favard's estimate and Bernstein's inverse theorem","state":"untouched"},{"id":"Layer 7","remaining":"§7.2: existence and uniqueness of best rational approximation and equioscillation with defect","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"241fb16a193effe83d7ecf65abf3752ac670a4ec5aaa045b6b23c2b8c7181722","roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: ChebyshevSeriesAndRationalApproximation

This file documents the status of the ChebyshevSeriesAndRationalApproximation roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are complete: Haar spaces (Layer 1, now including Haar's theorem), analytic functions on Bernstein ellipses (Layer 5) and the Padé table (Layer 8). Chebyshev series, the Chebyshev projection and best rational approximation are partial. Trigonometric and complex best approximation, the Jackson–Favard estimates, de Montessus de Ballore and Stieltjes series have not begun.

### Named results

- **Haar's theorem** — on a compact Hausdorff space, every continuous function has exactly one best uniform approximation from an N-dimensional subspace of C(K, ℝ) exactly when the subspace is a Haar space ([`forall_existsUnique_norm_sub_eq_infDist_iff_isHaarSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Uniqueness.html#TauCeti.forall_existsUnique_norm_sub_eq_infDist_iff_isHaarSpace)). It sits on top of the [alternation theorem in a Haar space](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.norm_sub_eq_infDist_iff_equioscillates).
- **Algebraic convergence of Chebyshev projections** — Trefethen's Theorem 7.2. If f^(ν) agrees almost everywhere with a function of bounded variation V, then the truncated series converges at the rate 2V/(πν(n − ν)^ν), and the interpolants at twice that rate ([`norm_sub_chebyshevProj_le_of_boundedVariation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series/BoundedVariation.html#TauCeti.norm_sub_chebyshevProj_le_of_boundedVariation), [`norm_sub_chebyshevInterp_le_of_boundedVariation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series/BoundedVariation.html#TauCeti.norm_sub_chebyshevInterp_le_of_boundedVariation)).
- **The Chebyshev projection is near-best** — its error is at most (4 + (4/π²) log(n + 1)) times the best uniform error Eₙ(f) ([`ContinuousOn.abs_sub_chebyshevProj_le_bestApproxError`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/NearBest.html#ContinuousOn.abs_sub_chebyshevProj_le_bestApproxError)). This combines the logarithmic bounds on the Lebesgue constant Λₙ with the factor 1 + Λₙ.
- **Analyticity and geometric approximation** — Trefethen's Theorems 8.2 and 8.3. f has geometrically convergent polynomial approximations on [−1, 1] exactly when it extends analytically to a neighbourhood of the interval ([`exists_geometric_polyApprox_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/GeometricApproximation.html#TauCeti.exists_geometric_polyApprox_iff)).
- **The square blocks of the Padé table** — equal entries of the Padé table fill square blocks ([`pade_eq_iff_mem_block`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Pade/Block.html#PowerSeries.pade_eq_iff_mem_block)).

### Notable definitions and infrastructure

- **Haar spaces** ([`IsHaarSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Basic.html#TauCeti.IsHaarSpace)) are defined by unique interpolation, with the zero-count and determinant characterizations. With Haar's theorem in place, Layer 2 reduces to showing that the trigonometric and complex polynomials are Haar spaces.
- **Chebyshev coefficients, projections and interpolants** ([`chebyshevCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series/Basic.html#TauCeti.chebyshevCoeff), [`chebyshevProj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series/Basic.html#TauCeti.chebyshevProj)) take vector values, and the rate theorems hold in any real normed space with the Radon–Nikodým property.
- **Pole-free rational functions of type (m, n)** ([`rationalSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Basic.html#TauCeti.rationalSet), [`IsRationalOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Basic.html#TauCeti.IsRationalOn)) are in the tree, although earlier reports listed them as missing. A [rational de la Vallée Poussin lower bound](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/ValleePoussin.html#TauCeti.le_infDist_rationalSet_of_alternating) that accounts for the defect is also there. Together they set up §7.2.

### Roadmap coverage

- **Done.** Layer 1: the characterizations, polynomial Haar spaces, Mairhuber–Curtis, alternation and Haar's theorem. Layer 5: ellipses, Bernstein's lemma, geometric convergence, Bernstein's converse and the characterization. Layer 8: the Padé table.
- **Layer 3 (partial).** §3.1, §3.3 and §3.4 are done, with convergence proved under absolutely summable coefficients. §3.2 is missing: neither the Lipschitz convergence theorem nor uniqueness of the expansion is in the tree.
- **Layer 4 (partial).** §4.1 and §4.2 are done. §4.3 (minimal projections) and §4.4 (node lower bounds, Faber's theorem) are missing.
- **Layer 7 (partial).** §7.1 is done: the defect and pole-free rational sets. §7.2 has only the lower bound. Existence, uniqueness and the defect form of equioscillation are missing.
- **Untouched.** Layers 2, 6, 9 and 10.

## The frontier

- **Lipschitz convergence and uniqueness (§3.2)**: the bounded-variation theorems give summable coefficients only when the derivative agrees almost everywhere with a function of bounded variation. A Lipschitz f needs its own summability argument. Uniqueness of a summable Chebyshev expansion is also still to be proved.
- **Best rational approximation (§7.2)**: pole-free sets, the defect and the lower bound are in place. Existence and uniqueness in `rationalSet`, and equioscillation at m + n + 2 − d points, remain.
- **Unique trigonometric and complex best approximation (Layer 2)**: Haar's theorem now supplies the uniqueness step. What remains is showing that the trigonometric polynomials of degree n form a Haar space of dimension 2n + 1, and the complex analogue on [−1, 1].
- **Minimal projections and Faber's theorem (§§4.3–4.4)**: Λₙ and its logarithmic bounds are in place. Still needed are the rotation-averaging bound ‖U‖ ≥ Λₙ/2, a lower bound for every node set, and Banach–Steinhaus.
- **Jackson and Favard with explicit constants (Layer 6)**: none of the roadmap's statements were found. A [Jackson theorem in modulus-of-continuity form](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Jackson.html#TauCeti.bestApproxError_le_modulusOfContinuity) is in the tree and may be a starting point.
