<!--tauceti-status:v1 {"roadmap":"SobolevPolynomialApproximation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the README's worked example of F(x) = 2x + 1 on intervals is not visible among documented declarations","state":"done"},{"id":"Layer 3","remaining":"the README's hand computation of Q⁰, Q¹, Q² on (−1, 1) is not visible among documented declarations","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the README's u = x² example on (0, 1) is not visible among documented declarations","state":"done"}],"readme_sha":"d72260f616026286b49b73b704bbe0c05f9acf03025254a1fff5ae67070eb9f3","roadmap":"SobolevPolynomialApproximation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SobolevPolynomialApproximation

This file documents the status of the SobolevPolynomialApproximation roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers now have their numbered milestones. That includes the three summits, Bramble–Hilbert, `W^{k,p} ⊆ C⁰` and Deny–Lions, together with the explicit-kernel representation formula, the functional forms of Bramble–Hilbert, Ciarlet's affine bounds and continuity up to the boundary. The only visible gaps are some of the hand-computed worked examples the README lists.

### Named results

- **The Bramble–Hilbert lemma** — on a bounded domain star-shaped with respect to a ball, for `u ∈ W^{m+1,p}`, `j ≤ m` and `1 ≤ p ≤ ∞`, the order-`j` seminorm of `u − Q^m u` is at most an explicit multiple of `(diam Ω)^{m+1−j} |u|_{m+1,p}`. The constant depends only on the dimension, `m` and the chunkiness. It is worked out on a simplex and on a cube ([`seminorm_sub_averagedTaylorPolynomialL_ballBump_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Wkp.seminorm_sub_averagedTaylorPolynomialL_ballBump_le), [simplex](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Examples.BrambleHilbert.seminorm_sub_averagedTaylorPolynomialL_cellOpen_le)).
- **Bramble–Hilbert for functionals** — a bounded linear map, a bounded bilinear map, or any norm-bounded function that ignores polynomials of degree `≤ m` is controlled by the top seminorm. These are Bramble–Hilbert's Theorem 2 and Ciarlet's Theorem 4.1.3 ([`le_opNorm_mul_seminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Wkp.le_opNorm_mul_seminorm), [`le_opNorm₂_mul_seminorm_mul_seminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Wkp.le_opNorm₂_mul_seminorm_mul_seminorm)).
- **The Sobolev representation formula** — `u − Q^m u` is the integral of `D^{m+1} u` against an explicit kernel that is supported on segments and bounded by a multiple of `‖x − z‖^{−n}`. It holds almost everywhere for every Sobolev class (Brenner–Scott, Proposition 4.2.8; [`value_sub_averagedTaylorPolynomialLp_ae_eq_setIntegral_representationKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Representation.html#TauCeti.Wkp.value_sub_averagedTaylorPolynomialLp_ae_eq_setIntegral_representationKernel)).
- **The embedding into continuous functions, with point evaluation** — above the critical exponent, Sobolev functions have continuous representatives with an explicit diameter-weighted bound (Brenner–Scott, Lemma 4.3.4). Evaluation at a point is a bounded linear functional, uniformly in the point, and on star-shaped domains the representative extends to the closure ([`exists_continuous_representative`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/ContinuousRepresentative/StarConvex.html#TauCeti.Wkp.exists_continuous_representative), [`evalL`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/ContinuousRepresentative/Evaluation.html#TauCeti.Wkp.evalL)).
- **The Deny–Lions lemma** — on a bounded connected Lipschitz domain, the norm modulo polynomials of degree `≤ m` is bounded by the top seminorm, with a non-explicit constant. It holds for every `1 ≤ p ≤ ∞`, which is more than the roadmap asks ([`exists_norm_le_quotientSeminorm_of_isLipschitzDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Wkp/DenyLions.html#TauCeti.Wkp.exists_norm_le_quotientSeminorm_of_isLipschitzDomain)).

### Notable definitions and infrastructure

- **The averaged Taylor polynomial**, first on `L¹` ([`averagedTaylorPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/PolynomialApproximation/AveragedTaylor.html#TauCeti.averagedTaylorPolynomial)) and then as a projection on Sobolev classes ([`Wkp.averagedTaylorPolynomialL`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/AveragedTaylor.html#TauCeti.Wkp.averagedTaylorPolynomialL)). Its derivative identity reduces every higher-order estimate to the order-zero case.
- **The quotient by polynomials** ([`polynomialClasses`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Polynomial.html#TauCeti.Wkp.polynomialClasses), [`quotientSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Polynomial.html#TauCeti.Wkp.quotientSeminorm)), where Bramble–Hilbert and Deny–Lions are stated. On a connected domain, the [kernel of the top seminorm](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Polynomial.html#TauCeti.Wkp.seminorm_top_eq_zero_iff) is exactly the polynomials.
- **Change of variables with geometric control**: composition in every order, including `p = ∞` ([`compL`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/ChangeOfVariables.html#TauCeti.Wkp.compL)), affine scaling of all seminorms, and Ciarlet's bound of `‖B‖` by diameter over inradius ([`opNorm_le_diam_div_of_mapsTo_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BallBound.html#ContinuousLinearMap.opNorm_le_diam_div_of_mapsTo_ball)). Together with Bramble–Hilbert on a simplex, this is what finite-element error estimates consume.

### Roadmap coverage

All five layers are done in their numbered sections:

- **Layer 1:** §1.1–§1.8.
- **Layer 2:** §2.1–§2.3, now including Ciarlet's two operator-norm bounds and the determinant as a volume ratio.
- **Layer 3:** §3.1–§3.5, with the representation formula as an explicit-kernel identity.
- **Layer 4:** §4.1–§4.4, plus the simplex and cube examples.
- **Layer 5:** §5.1–§5.3.

The worked examples that the README asks for in Layers 2, 3 and 5 do not appear among the documented declarations. They are scaling under `F(x) = 2x + 1`, `Q⁰, Q¹, Q²` on `(−1, 1)`, and `u = x²` on `(0, 1)` with its boundary values. They may exist as undocumented checks.

## The frontier

- **Worked examples for Layers 2, 3 and 5.** A search of the index found none of the README's hand computations: affine scaling on intervals, averaged Taylor polynomials of `1, x, x²` on `(−1, 1)`, and point evaluation and boundary values of `x²` on `(0, 1)`. Every theorem they would instantiate is in place.
- **The `p = ∞` reach of point evaluation and boundary continuity.** The README restricts §5.3 to `p < ∞`. The landed statements' summaries give the condition as `n < k p`, or `p = 1` and `n ≤ k`, so it is unclear from here whether `p = ∞` is included.
- **A finite-element interpolation consumer.** The README names this as the natural downstream roadmap. No roadmap on the main branch consumes this one yet. Its inputs are now all here: Bramble–Hilbert on a simplex, affine scaling with Ciarlet's bounds, and bounded point evaluation.
