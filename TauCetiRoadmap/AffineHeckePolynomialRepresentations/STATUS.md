<!--tauceti-status:v1 {"roadmap":"AffineHeckePolynomialRepresentations","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Laurent extension, general Bernstein relation for X^λ, faithfulness, t=1 check; §§1.1–1.2 GLₙ adapter blocked on the SR.1.5 affine quotient","state":"partial"},{"id":"Layer 2","remaining":"centre as symmetric Laurent polynomials and regular principal-series irreducibility, both downstream of §1.1","state":"untouched"}],"readme_sha":"c1807e0485d4e727279af44f1c1ec372512edd9fc93cdb26f282d8e7fd7d99e1","roadmap":"AffineHeckePolynomialRepresentations","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: AffineHeckePolynomialRepresentations

This file documents the status of the AffineHeckePolynomialRepresentations roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite Demazure–Lusztig operators exist on ordinary polynomials over any commutative ring, for any t. They satisfy the quadratic, braid and cross relations, which covers the operator core of §1.3. The GLₙ adapter to the supplied affine algebra, the Laurent extension, faithfulness, the centre and the principal series have not been started.

### Named results

- **The quadratic Hecke relation for Demazure–Lusztig operators**: each operator satisfies `T² = (t-1)T + t`, with eigenvalues t and -1. This holds over every commutative ring and every t ([`demazureLusztig_sq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.demazureLusztig_sq)).
- **The braid relation**: adjacent operators satisfy `T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}`, and operators with `i + 1 < j` commute ([`adjDemazureLusztig_braid`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.adjDemazureLusztig_braid), [`adjDemazureLusztig_comm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.adjDemazureLusztig_comm)).
- **The cross relation**: `T_i X_i T_i = t X_{i+1}`, the polynomial form of the roadmap's Bernstein convention ([`demazureLusztig_X_left_mul_demazureLusztig`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.demazureLusztig_X_left_mul_demazureLusztig)).
- **The degree-one Bernstein relation**: `T(X_i f) = X_{i+1} T f - (t-1) X_{i+1} f` ([`demazureLusztig_X_left_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.demazureLusztig_X_left_mul)). The general relation for `X^λ` is not stated.

### Notable definitions and infrastructure

- **The integral Demazure–Lusztig operator** ([`demazureLusztig`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.demazureLusztig)) is defined as `t f - (t X_i - X_j) ∂f` through the existing polynomial divided difference ([`demazure`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Basic.html#TauCeti.demazure)). Because of this, "the quotient is a polynomial" holds by construction and no denominator is inverted. A comparison lemma ([`map_demazureLusztig`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.map_demazureLusztig)) recovers the README's quotient formula in any division ring where the two variables stay distinct.
- **The adjacent operators** `T_i` on `Fin n` variables ([`adjDemazureLusztig`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.adjDemazureLusztig)) are the generators any later map from the finite or affine Hecke algebra will send `T_i` to. The README's sample values (`T(1) = t`, `T(X_i) = X_{i+1}`, `T(X_{i+1}) = t X_i + (t-1) X_{i+1}`) are all proved.

### Roadmap coverage

Layer 1 is partial. In §1.3 the polynomial operator and its quadratic, braid, commutation and cross relations are done (TauCeti#59778). Still missing from §1.3 are the Laurent extension by localizing at `∏ X_j`, the general Bernstein relation for `X^λ`, faithfulness over the generic field, and the t = 1 comparison with the group algebra of `ℤ^N ⋊ S_N`. A search of the index found no Demazure–Lusztig declarations outside the polynomial module. §1.1 and §1.2 are untouched: the index holds no affine Hecke algebra in Bernstein form and no GLₙ identification `W̃ ≃ ℤ^N ⋊ S_N` to adapt. The README itself notes that the SR.1.5 affine quotient is not a declaration of the pinned library. Layer 2 is untouched. The index has symmetric Laurent polynomials only on the algebraic-group side, as Weyl-invariant functions on the torus of `GL_N`, not as the centre of a Hecke algebra. It has no principal-series module and no localized intertwiners `Φ_i`.

## The frontier

- **The Laurent extension (§1.3).** Localize the polynomial ring at `detX = ∏ X_j` and extend the operators. Then prove they agree with the integral Laurent formula and still satisfy the relations. This needs the fact that multiplication by a swap-fixed polynomial commutes with `T`, which is already proved ([`demazureLusztig_mul_of_rename_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.demazureLusztig_mul_of_rename_eq)).
- **The general Bernstein relation and the t = 1 check (§1.3).** Iterate the degree-one relation to `X^λ`, and show that at t = 1 the action is the permutation-and-multiplication action of `ℤ^N ⋊ S_N`.
- **The GLₙ adapter and generator dictionary (§§1.1–1.2).** These are blocked on the SR.1.5 generic affine quotient, which does not yet exist as a carrier. Until it does, the operators cannot be shown to factor through `A_N`, and faithfulness cannot be stated as a representation.
- **The centre in the polynomial model (§2.1).** Identify `Z(A_N)` with symmetric Laurent polynomials, and the localization with `K[e_1,…,e_{N-1}, e_N^{±1}]`. This depends on §1.1 and the SR.1.5 centre.
- **Regular principal series (§2.2).** Prove that principal series with all ratios `ξ_i/ξ_j` outside `{1, t, t⁻¹}` are irreducible, via the localized intertwiners. This depends on all of the above.
