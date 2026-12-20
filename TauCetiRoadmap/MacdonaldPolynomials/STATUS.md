<!--tauceti-status:v1 {"roadmap":"MacdonaldPolynomials","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"degree preservation, dominance-triangular expansion and eigenvalues, ℤ[q,t] integrality, commutation, exists_unique_macdonald, stable P_λ","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"a12624891cef5b2e57f5abeadbe2c2b30cdd0af1078414b3c2fb31f173202480","roadmap":"MacdonaldPolynomials","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: MacdonaldPolynomials

This file documents the status of the MacdonaldPolynomials roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. Macdonald's finite difference operators exist, and so does the theorem that they preserve symmetric polynomials. This is the first half of §1.1. Their triangularity, their commutation and the Macdonald polynomials themselves are not yet established, and nothing in Layers 2 or 3 has begun.

### Named results

- **Macdonald's operators preserve symmetric polynomials.** For a symmetric polynomial `f`, the rational function `D_N^r f` is the image of a symmetric polynomial, so the apparent diagonal poles of the individual summands cancel in the sum ([`difference_preserves`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.difference_preserves)).
- **Vandermonde divisibility.** Any difference `x_i − x_j` of two distinct variables divides the Vandermonde product ([`X_sub_X_dvd_vandermonde`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Alternant.html#MvPolynomial.X_sub_X_dvd_vandermonde)). The pole cancellation runs through this alternant route, as the README asks, rather than evaluating summands on the diagonal.

### Notable definitions and infrastructure

- **The difference operator `D_N^r`.** It is defined as `t^{r(r−1)/2} Σ_{|I|=r} c_I(t) τ_I` with values in the fraction field, with the README's native names. Its boundary cases are proved: `D_N^0` is the inclusion, `D_N^r = 0` for `r > N`, and `D_N^N` is `t^{N(N−1)/2}` times the full shift ([`difference`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.difference)).
- **Shifts and cross-subset coefficients.** The `q`-shift `τ_I` ([`shift`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.shift)) is a ring map on polynomials, and permuting the variables carries the shift and the coefficient `∏_{i∈I, j∉I}(t x_i − x_j)/(x_i − x_j)` ([`coefficient`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.coefficient)) for `I` to those for `σ I`. This symmetry is what the preservation proof uses, and the triangularity argument will need it too.

### Roadmap coverage

Layer 1 is partial. Of §1.1, the operators and the preservation of symmetry are done. The tree index has no statement for preservation of degree, the dominance-triangular expansion on `m_λ` with diagonal `e_r(q^{λ_1}t^{N−1}, …, q^{λ_N})`, or integrality of the coefficients over ℤ[q,t]. Nothing from §1.2 is in the index either: no `difference_commutes`, no `exists_unique_macdonald`, no stable `P_λ`. Layer 2 (Cauchy kernel, `ω_{q,t}`, skew functions, Schur and Hall–Littlewood specializations) and Layer 3 (an independent Jack construction and the `q = e^{αh}, t = e^{h}` degeneration) are untouched. A search of the index for Jack, Sekiguchi, Hall–Littlewood and deformed Hall-form declarations found nothing. The stable symmetric-function ring these layers need is already in the tree, in the `Stable` modules alongside this work.

## The frontier

- **Triangularity of `D_N^r` on monomial symmetric functions.** What remains is to show that `D_N^r m_λ` is `m_λ` times the diagonal eigenvalue plus strictly dominance-lower terms, and that it preserves degree. The README routes this through the alternant formula and the Schur-to-monomial transition. Jacobi's bialternant formula is already in the tree, so the inputs exist.
- **Integrality over ℤ[q,t].** Every coefficient of `D_N^r m_λ` should lie in ℤ[q,t]. This is what lets pole cancellation, and later commutation, specialize to arbitrary `q,t` in any field.
- **Existence and uniqueness of finite Macdonald polynomials** (`exists_unique_macdonald`). For `ℓ(λ) ≤ N`, construct the unique monic, dominance-triangular joint eigenpolynomial. This needs the triangularity above and the generic distinctness of the eigenvalues.
- **Commutation of the `D_N^r`** (`difference_commutes`). Prove that the operators commute on symmetric polynomials, via the joint eigenbasis, then extend to every specialization by the integrality result.
- **The stable basis and the kernel identity.** Prove the self-adjointness identity (VI.3 (3.11)–(3.12)), then the stable, Hall-orthogonal `P_λ` in the stable ring. Every Layer 2 target, and the Layer 3 comparison, waits on this.
