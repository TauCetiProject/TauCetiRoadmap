<!--tauceti-status:v1 {"roadmap":"JackIntegralTransforms","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"p ↦ p(D) algebra map, function-level commutation/equivariance, Jack norm/Pieri, nonsymmetric Jacks, Dunkl kernel and pairing, general-z scalar transform","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"7d8b6e004cf6d89268bd57c11c8add2337e061e5281faf76f0fb6ceb8c4d5b2d","roadmap":"JackIntegralTransforms","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: JackIntegralTransforms

This file documents the status of the JackIntegralTransforms roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The type-A Dunkl operators exist in two forms. On polynomials they have cancellation, uniqueness, commutation and equivariance. On smooth and analytic functions they have regularity and the symmetric-factor product rule. The rest of Layer 1 has not started: the algebra map p ↦ p(D), commutation for the function-level operator, the Jack inputs, the Dunkl kernel and the general-z scalar transform. Layer 2 is untouched.

### Named results

- **Commutation of the Dunkl operators** — on polynomials, DᵢDⱼ = DⱼDᵢ for every multiplicity k ([`commute_dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.commute_dunkl)). The same holds for any family satisfying the Dunkl condition once the polynomials embed into a division ring ([`dunkl_commute`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.dunkl_commute)).
- **Permutation equivariance** — renaming the variables along a bijection carries the operator at i to the operator at the image of i ([`rename_dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.rename_dunkl)).
- **Polynomial cancellation and uniqueness** — wherever the variables have distinct images, the polynomial operator equals the Dunkl expression computed with honest division ([`algebraMap_dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.algebraMap_dunkl)). When the polynomials embed, exactly one family satisfies that condition ([`exists_unique_dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.exists_unique_dunkl)).
- **Regularity of the function-level operator** — on an open set preserved by the transpositions, it takes Cᵐ⁺¹ functions to Cᵐ functions ([`ContDiffOn.dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#ContDiffOn.dunklFun)) and preserves analyticity ([`AnalyticOnNhd.dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#AnalyticOnNhd.dunklFun)).
- **The product rule for an invariant factor** — if g is invariant near x under the transpositions through i, then Dᵢ(gf) = (∂ᵢg)f + gDᵢf ([`dunklFun_mul_of_invariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun_mul_of_invariant)).

### Notable definitions and infrastructure

- **The polynomial Dunkl operator** [`dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.dunkl), ∂ᵢ + k Σⱼ≠ᵢ Δᵢⱼ with polynomial divided differences, is a linear endomorphism of `MvPolynomial`. Its commuting family is what p ↦ p(D), the Dunkl pairing and the nonsymmetric Jack eigenproblem are built from.
- **The Dunkl condition** [`DunklCondition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl.html#TauCeti.DunklCondition) characterises the operators through their images in any division ring receiving the polynomials. It plays the role of the README's `PolyFrac`/`embed` carriers, using a general field rather than a named fraction field.
- **The type-A Dunkl operator on functions** [`dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun) uses the [extended divided difference](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.swapDividedDiff), which becomes ∂ᵢ − ∂ⱼ on the hyperplane xᵢ = xⱼ. This is the carrier the kernel E_k and the Laplace transform will act on.

### Roadmap coverage

Layer 1 is partial. In §1.1 the polynomial operators have cancellation, uniqueness, commutation and permutation equivariance. The function-level operator has smooth and analytic regularity, linearity and the symmetric-factor product rule. Several §1.1 targets have no match in the tree index: the Dunkl-specific algebra map p ↦ p(D) (the index has only a generic evaluation of commuting families, `MvPolynomial.aevalOfCommute`), commutation and equivariance for smooth or holomorphic functions, and the Laurent and coordinate-power domains. §1.1a (Jack norm, evaluation, Pieri), §1.1b (nonsymmetric Jacks), §1.2 (kernels, Dunkl pairing, Jack Cauchy identity) and §1.2a have not started. Searches for Jack polynomials and Dunkl kernels find nothing. Layer 2 is untouched. The index has no Kadell integral, no Jack-inserted Laguerre integral, no Macdonald Laplace identity, no interlacing inputs and no Dunkl L¹ inversion.

## The frontier

- **The algebra map p ↦ p(D)** — with polynomial commutation proved, the commuting family can now be evaluated at polynomials. The map and its symmetric-factor product rule remain.
- **Commutation and equivariance on functions** — carry the polynomial results over to the operator on smooth functions on invariant open sets and to holomorphic functions, then add the Laurent and positive-orthant coordinate-power domains needed by §2.2.
- **Jack norm, evaluation and one-box Pieri (§1.1a)** — this needs the monic Jack basis from MacdonaldPolynomials §3. The tree index has no Jack polynomials, so that input is still a blocker, and it blocks §1.1b and all of Layer 2 as well.
- **The Dunkl kernel E_k (§1.2)** — the entire joint eigenfunction with its uniqueness, symmetries and positive intertwining measure. It needs the commuting family on holomorphic functions.
- **The Jack-inserted Selberg integral (§2.1)** — Kadell's formula through the Okounkov–Olshanski and Dixon–Anderson interlacing recursion. It needs §1.1a and the scalar Selberg integral from SpecialFunctionsGamma §10. The tree index has neither.
