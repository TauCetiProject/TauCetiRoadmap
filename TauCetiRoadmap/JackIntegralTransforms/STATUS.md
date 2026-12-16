<!--tauceti-status:v1 {"roadmap":"JackIntegralTransforms","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Dunkl commutation and equivariance, polynomial Dunkl algebra, Jack norm/Pieri, nonsymmetric Jacks, Dunkl kernel and pairing, general-z scalar transform","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"9f8756566c05ffe9576865427b7e36754d7e8c1358f54dc984a1e3fcf2e65c8a","roadmap":"JackIntegralTransforms","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: JackIntegralTransforms

This file documents the status of the JackIntegralTransforms roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the start of Layer 1 exists: the type-A Dunkl operator on smooth and analytic functions, with its divided differences extended across the reflecting hyperplanes. The polynomial Dunkl algebra, the Jack-polynomial inputs (norm, evaluation, Pieri, nonsymmetric Jacks), the Dunkl kernel and every integral identity of Layer 2 have not started.

### Named results

- **Regularity of the Dunkl operator** — on an open set preserved by the transpositions, the real Dunkl operator takes Cᵐ⁺¹ functions to Cᵐ functions ([`ContDiffOn.dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#ContDiffOn.dunklFun)), and it preserves analyticity ([`AnalyticOnNhd.dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#AnalyticOnNhd.dunklFun)).
- **The product rule for an invariant factor** — if g is invariant near x under the transpositions through i, then D_i(gf) = (∂_i g) f + g D_i f ([`dunklFun_mul_of_invariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun_mul_of_invariant)). This is the README's product rule for a symmetric factor.
- **Dunkl operators on invariant functions** — on a function that is locally invariant under every transposition through i, the Dunkl operator is the ordinary partial derivative ∂_i ([`dunklFun_of_invariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun_of_invariant)).

### Notable definitions and infrastructure

- **The type-A Dunkl operator** [`dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun) is D_i f = ∂_i f + k Σ_{j≠i} (f − s_ij f)/(x_i − x_j), defined for any multiplicity k. It is linear and reduces to ∂_i when k = 0. Every later kernel and transform statement is phrased in terms of this operator.
- **The extended divided difference** [`swapDividedDiff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.swapDividedDiff) becomes ∂_i − ∂_j on the hyperplane x_i = x_j. A [uniqueness lemma](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.swapDividedDiff_eq_of_eventuallyEq) identifies it with any continuous local factor of the reflection numerator. This is the README's "divided difference extends across x_i = x_j", and it is what makes the operator well defined on all of an invariant open set.

### Roadmap coverage

Layer 1 is partial. In §1.1 the function-level operator exists for smooth and analytic functions, together with its regularity, its linearity and the product rule for a symmetric factor. The tree index has nothing yet for commutation, equivariance, the polynomial operators with uniqueness and the algebra map p ↦ p(D), Laurent or coordinate-power domains, or the README's named carriers (`Poly`, `PolyFrac`, `DunklCondition`, `exists_unique_dunkl`). §1.1a (Jack norm, evaluation and one-box Pieri), §1.1b (nonsymmetric Jacks), §1.2 (Dunkl and Bessel kernels, the Dunkl pairing, the Jack Cauchy identity) and §1.2a (the general-z scalar transform) have not started. Layer 2 is untouched: the index has no Kadell integral, no Jack-inserted Laguerre integral, no Macdonald Laplace-transform identity, and none of the Okounkov–Olshanski or Dixon–Anderson interlacing inputs.

## The frontier

- **Commutation and equivariance of the Dunkl operators** — prove D_i D_j = D_j D_i and σ D_i σ⁻¹ = D_{σ(i)}, using the rank-two reflection identities, on invariant open sets and for polynomials. The divided-difference API that has landed is the natural base.
- **The polynomial Dunkl algebra** — restrict the operators to `MvPolynomial` with polynomial cancellation and uniqueness, then build the algebra map p ↦ p(D). This needs commutation first.
- **Jack norm, evaluation and one-box Pieri (§1.1a)** — these depend on the Jack basis that MacdonaldPolynomials §3 is meant to supply. The tree index has no Jack polynomials, so this input is still a blocker.
- **The Dunkl kernel E_k (§1.2)** — the entire joint eigenfunction, its uniqueness, symmetries and positive intertwining measure. It needs the commuting operator family on holomorphic functions.
- **The Jack-inserted Selberg integral (§2.1)** — Kadell's formula through the interlacing recursion. It needs §1.1a and the scalar Selberg integral from SpecialFunctionsGamma §10, which the tree index does not yet show.
