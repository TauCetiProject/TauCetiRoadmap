<!--tauceti-status:v1 {"roadmap":"JackIntegralTransforms","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"function-level commutation/equivariance, Jack norm/evaluation/Pieri, nonsymmetric Jacks, pairing positivity and Jack orthogonality, kernel E_k, general-z transform","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"7d8b6e004cf6d89268bd57c11c8add2337e061e5281faf76f0fb6ceb8c4d5b2d","roadmap":"JackIntegralTransforms","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: JackIntegralTransforms

This file documents the status of the JackIntegralTransforms roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The polynomial half of §1.1 is done. The type-A Dunkl operators have cancellation, uniqueness, commutation and equivariance, and they now have the calculus p ↦ p(D) and the Dunkl pairing. The function-level operator has its regularity and product rule but not commutation. The Jack-specific identities, the nonsymmetric Jacks, the kernel and the general-z transform have not begun. Layer 2 is untouched.

### Named results

- **Commutation of the Dunkl operators**: on polynomials, DᵢDⱼ = DⱼDᵢ for every multiplicity k ([`commute_dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Basic.html#TauCeti.commute_dunkl)).
- **Polynomial cancellation and uniqueness**: the operators agree with the Dunkl expression computed with honest division. When the polynomials embed into a division ring, they are the only family that does ([`exists_unique_dunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Basic.html#TauCeti.exists_unique_dunkl)).
- **Equivariance of p ↦ p(D)**: renaming the variables intertwines p(D) with the operator of the renamed polynomial. So for symmetric p, p(D) commutes with permutations and preserves symmetric polynomials ([`rename_aevalDunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Basic.html#TauCeti.rename_aevalDunkl)).
- **Symmetry of the Dunkl pairing**: [p, q]_k = [q, p]_k for every multiplicity, with the Fischer pairing as the case k = 0 ([`dunklPairing_comm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Pairing.html#TauCeti.dunklPairing_comm)).
- **The product rule for an invariant factor**: Dᵢ(gf) = (∂ᵢg)f + gDᵢf when g is fixed by the transpositions through i. It holds for polynomials ([`dunkl_mul_of_rename_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Basic.html#TauCeti.dunkl_mul_of_rename_eq)) and for functions ([`dunklFun_mul_of_invariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun_mul_of_invariant)).

### Notable definitions and infrastructure

- **The polynomial calculus p ↦ p(D)** [`aevalDunkl`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Basic.html#TauCeti.aevalDunkl) is the algebra map sending Xᵢ to the [Dunkl operator](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Basic.html#TauCeti.dunkl). It is the operator side of §2.2's identity P_λ(D)Δ^(−μ) and of the transform rule p(−D)L_k f = L_k(pf).
- **The Dunkl pairing** [`dunklPairing`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Pairing.html#TauCeti.dunklPairing), [p, q]_k = (p(D)q)(0), is [characterized](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Dunkl/Pairing.html#TauCeti.eq_dunklPairing_iff) by normalization at 1 and by multiplication by Xⱼ being adjoint to Dⱼ. This is the form whose Jack orthogonality gives the Jack expansion of the Bessel kernel.
- **The type-A Dunkl operator on functions** [`dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun) uses the [extended divided difference](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.swapDividedDiff) across xᵢ = xⱼ. It takes Cᵐ⁺¹ to Cᵐ and preserves analyticity, so it is the carrier for E_k and for the transform.

### Roadmap coverage

**Layer 1 is partial.**

- **§1.1.** The polynomial part is complete. On functions there is regularity, linearity and the invariant-factor product rule, but no commutation or equivariance on smooth or holomorphic functions, and no Laurent or coordinate-power domains.
- **§1.1a.** The inputs it consumes are now in the tree. Jack polynomials appear through an [existence and uniqueness theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/JackLaplaceBeltrami/Eigenpolynomial.html#TauCeti.Jack.existsUnique_jack) for monic dominance-triangular eigenpolynomials of Stanley's Laplace–Beltrami operator. The tree also has Stanley's [hook products c_λ](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HookLength/Jack.html#YoungDiagram.jackLowerHookProduct) and c′_λ, and the [α-scalar product, positive definite for α > 0](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.posDef_toQuadraticMap_jackHallInner). Searches find no norm formula, principal evaluation, Pieri rule or monomial positivity.
- **§1.1b.** Nothing on nonsymmetric Jacks.
- **§1.2.** It has the pairing with symmetry and degree orthogonality. It lacks positivity, Jack orthogonality, E_k, the intertwining measure, J_k, L_k and the Jack Cauchy identity.
- **§1.2a.** Absent.

**Layer 2 is untouched.** There is no Kadell integral, inserted Laguerre integral, Macdonald Laplace identity, interlacing input, Dunkl L¹ inversion or type-A Post–Widder theorem. The only Post–Widder result is the one-variable identity the README names as a comparison.

## The frontier

- **Positivity and Jack orthogonality of the Dunkl pairing (§1.2):** the form, its symmetry and its adjointness are in place. Positive definiteness for k > 0 remains, and so does orthogonality of distinct Jack polynomials under its S_n-invariant part, which the Jack basis above now makes statable.
- **Jack norm, evaluation and one-box Pieri (§1.1a):** this is no longer blocked on the basis. What remains is ⟨P_λ,P_λ⟩_α = c′_λ/c_λ, the principal evaluation P_λ(1ⁿ), the coefficients ψ′ of e₁P_μ and monomial positivity.
- **Commutation and equivariance on functions (§1.1):** these must be carried from polynomials to `dunklFun` on invariant open sets and to holomorphic functions, then to the Laurent and positive-orthant power domains §2.2 uses.
- **The Dunkl kernel E_k (§1.2):** it is the entire joint eigenfunction, with uniqueness, symmetries and the positive intertwining measure. It needs the function-level commutation above.
- **The Jack-inserted Selberg integral (§2.1):** it needs §1.1a and the scalar Selberg integral for all k. The tree has Selberg's integral only at Dyson index 2 ([the unitary Jacobi case](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/JacobiUnitary/Kernel.html#TauCeti.Probability.integral_prod_one_sub_rpow_mul_one_add_rpow_mul_det_vandermonde_sq)), so that input is still missing.
