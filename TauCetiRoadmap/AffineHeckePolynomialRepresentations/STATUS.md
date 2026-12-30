<!--tauceti-status:v1 {"roadmap":"AffineHeckePolynomialRepresentations","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"faithfulness over Q(v), the t=1 group-algebra comparison, and the §§1.1–1.2 GLₙ adapter, blocked on the SR.1.5 affine quotient","state":"partial"},{"id":"Layer 2","remaining":"Z(A_N) as symmetric Laurent polynomials acting by multiplication, and regular principal-series irreducibility via intertwiners","state":"partial"}],"readme_sha":"c1807e0485d4e727279af44f1c1ec372512edd9fc93cdb26f282d8e7fd7d99e1","roadmap":"AffineHeckePolynomialRepresentations","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: AffineHeckePolynomialRepresentations

This file documents the status of the AffineHeckePolynomialRepresentations roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The operator side of §1.3 is essentially complete. Demazure–Lusztig operators act on polynomials and on Laurent polynomials over any commutative ring and for any t, and they satisfy the quadratic, braid, cross and general Bernstein relations. They have also been packaged as representations of the finite type-A Hecke algebra. In Layer 2, the symmetric Laurent polynomials have been identified with `R[e_1, …, e_{N-1}, e_N^{±1}]`. Nothing that needs the affine algebra `A_N` has been started: the GLₙ adapter, faithfulness, the centre of `A_N` and the principal series.

### Named results

- **The Laurent representation of the type-A Hecke algebra.** The generator `T_i` acts on `R[X_1^{±1}, …, X_N^{±1}]` by `v⁻¹` times the Demazure–Lusztig operator with parameter `v²`, and on polynomials this restricts to the [polynomial representation](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Polynomial.html#TauCeti.TypeAHeckeAlgebra.polynomialRepresentation) ([`laurentRepresentation`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Polynomial.html#TauCeti.TypeAHeckeAlgebra.laurentRepresentation)).
- **The general Bernstein relation.** Moving multiplication by any Laurent polynomial `p` past `T` gives `T(p f) = (s p) T f - (t-1) X_j (∂p) f`, which covers every `X^λ` ([`demazureLusztig_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Laurent.html#TauCeti.LaurentRing.demazureLusztig_mul)).
- **The quadratic and braid relations on Laurent polynomials.** Each operator satisfies `T² = (t-1)T + t`, and adjacent operators satisfy the braid relation ([`demazureLusztig_sq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Laurent.html#TauCeti.LaurentRing.demazureLusztig_sq), [`adjDemazureLusztig_braid`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Laurent.html#TauCeti.LaurentRing.adjDemazureLusztig_braid)).
- **The cross relation.** `T_i X_i T_i = t X_{i+1}`, which fixes the roadmap's inverse-lattice convention ([`demazureLusztig_X_left_mul_demazureLusztig`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Laurent.html#TauCeti.LaurentRing.demazureLusztig_X_left_mul_demazureLusztig)).
- **Symmetric Laurent polynomials as a localization.** In `N = n + 1` variables, `R[e_1, …, e_n, e_N^{±1}]` is isomorphic to the symmetric Laurent polynomials ([`symmetricLaurentEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Laurent.html#TauCeti.symmetricLaurentEquiv)).

### Notable definitions and infrastructure

- **The integral Demazure–Lusztig operators.** On polynomials and on Laurent polynomials the operator is defined as `t f - (t X_i - X_j) ∂f`, using an exact divided difference ([polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Lusztig.html#TauCeti.demazureLusztig), [Laurent](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Laurent.html#TauCeti.LaurentRing.demazureLusztig)). No denominator is ever inverted in the coefficient ring, which is why every relation holds over every ring.
- **The symmetric Laurent subalgebra** ([`symmetricLaurentSubalgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Laurent.html#TauCeti.symmetricLaurentSubalgebra)). It is the [localization of the symmetric polynomials away from `e_N`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Laurent.html#TauCeti.isLocalization_symmetricLaurentSubalgebra). The Hecke action is linear over swap-invariant Laurent polynomials ([`laurentRepresentation_T_mul_of_rename_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Polynomial.html#TauCeti.TypeAHeckeAlgebra.laurentRepresentation_T_mul_of_rename_eq)). This is the target for the centre in §2.1.
- **Independence of permutations over the difference localization** ([`linearIndependent_renameEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/DifferenceLocalization.html#TauCeti.DifferenceLocalization.linearIndependent_renameEquiv)). This is the Dedekind-type input that the faithfulness argument in §1.3 needs.

### Roadmap coverage

**Layer 1 is partial.**
- §1.3: the integral operator, the Laurent extension, all the relations, the general Bernstein relation and the README's sample values are done. Two things remain. Faithfulness over the generic field is not stated. The `t = 1` check exists only generator by generator: each operator becomes the transposition ([`demazureLusztig_one_eq_rename`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Laurent.html#TauCeti.LaurentRing.demazureLusztig_one_eq_rename)). It is not yet a comparison with the group algebra of `ℤ^N ⋊ S_N`.
- §§1.1–1.2: the finite part of the normalization `T = vU` has been carried out against `TauCeti.TypeAHeckeAlgebra`. The affine part has not, because the index has no affine Hecke algebra in Bernstein form and no identification `W̃ ≃ ℤ^N ⋊ S_N`. The double affine Hecke algebra in the index is downstream.

**Layer 2 is partial.**
- §2.1: the localization identification with `K[e_1, …, e_{N-1}, e_N^{±1}]` is done. Still missing are the identification of `Z(A_N)` itself and the proof that it acts by multiplication.
- §2.2: untouched. The index has no Hecke-algebra principal series and no localized intertwiners `Φ_i`.

## The frontier

- **Faithfulness (§1.3).** The independence of permutations over the difference localization is in place. What remains is the triangular expansion of `X^λ T_w` in permutations, with nonzero leading coefficients over `ℚ(v)`. As a representation of `A_N`, this waits on the affine carrier.
- **The t = 1 comparison (§1.3).** At `t = 1` each generator already acts by swapping variables. What remains is to assemble this into the permutation-and-multiplication action of the group algebra of `ℤ^N ⋊ S_N`.
- **The GLₙ adapter and generator dictionary (§§1.1–1.2).** These are blocked on the SR.1.5 generic affine quotient, which is not a declaration in the library. Until it exists, the actions cannot be shown to factor through `A_N`.
- **The centre in the polynomial model (§2.1).** The target ring and its localization description are done. What remains is identifying `Z(A_N)` with it, which depends on §1.1 and the SR.1.5 centre, and showing that it acts by multiplication.
- **Regular principal series (§2.2).** The goal is irreducibility when every ratio `ξ_i/ξ_j` lies outside `{1, t, t⁻¹}`, proved through the intertwiners `Φ_i` in the localization at `Δ`. This depends on all of the above.
