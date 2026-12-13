<!--tauceti-status:v1 {"roadmap":"InertAnticyclotomicCMMainConjecture","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 in Λ_R with its action on signed points and Selmer groups; §5.5's ord_ρ identification; §§5.2–5.4 and 5.6","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"c04354a00df48d184f10c028691dbbc19875b149c6fb139aa9fe34e10c121eba","roadmap":"InertAnticyclotomicCMMainConjecture","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: InertAnticyclotomicCMMainConjecture

This file documents the status of the InertAnticyclotomicCMMainConjecture roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 5 has been started, and only in its two purely algebraic sections. The signed control polynomials of §5.1 and the specialisation-length inequality of §5.5 are partly done. Layers 0–4, which build the datum, the signed Selmer groups and Rubin's p-adic L-function and lead to the main conjecture, are untouched, and so is Layer 6, the rank bounds.

### Named results

- **The signed product formula**: ω_n⁺ω_n⁻ = X^{pⁿ} − 1, so the two signed control polynomials divide the cyclotomic factors of X^{pⁿ} − 1 between them ([`Polynomial.signedControlPlus_mul_signedControlMinus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl.html#Polynomial.signedControlPlus_mul_signedControlMinus)).
- **The zero-set law for the signed control polynomials**: a primitive p^k-th root of unity is a root of ω_n⁺ exactly when k is even with 1 ≤ k ≤ n, which is odd conductor exponent. It is a root of ω_n⁻ exactly when k ≤ n is zero or odd, which is even conductor exponent ([`Polynomial.isRoot_signedControlPlus_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl.html#Polynomial.isRoot_signedControlPlus_iff), [`Polynomial.isRoot_signedControlMinus_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl.html#Polynomial.isRoot_signedControlMinus_iff)).
- **The character criterion in the finite group ring**: a character of ℤ/pⁿ of exact order p^r kills the plus control element of O[ℤ/pⁿ] exactly when its conductor exponent is odd, and the minus one exactly when it is even ([`TauCeti.Iwasawa.lift_levelCoordinate_signedControlPlus_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Signed.html#TauCeti.Iwasawa.lift_levelCoordinate_signedControlPlus_eq_zero_iff), [`TauCeti.Iwasawa.lift_levelCoordinate_signedControlMinus_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Signed.html#TauCeti.Iwasawa.lift_levelCoordinate_signedControlMinus_eq_zero_iff)).
- **Specialisation is shorter than length**: for a local homomorphism from a local ring to a field, the base change of a module has dimension at most the module's length ([`IsLocalRing.length_baseChange_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Length.html#IsLocalRing.length_baseChange_le)).
- **The characteristic-divisor bound on specialisations**: at a height-one prime of a noetherian ring, the dimension of the specialisation is bounded by the prime's coefficient in the characteristic divisor ([`TauCeti.Iwasawa.finrank_baseChange_le_charDivisor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Divisor.html#TauCeti.Iwasawa.finrank_baseChange_le_charDivisor)).

### Notable definitions and infrastructure

- **The signed control polynomials** ω_n⁺ = ∏_{k even} Φ_{p^k} and ω_n⁻ = (X − 1)∏_{k odd} Φ_{p^k} ([`Polynomial.signedControlPlus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl.html#Polynomial.signedControlPlus), [`Polynomial.signedControlMinus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl.html#Polynomial.signedControlMinus)). They come with degrees summing to pⁿ, divisibility chains in n, compatibility with change of coefficients, and coprimality when p is invertible or over a ℚ-algebra. The fact that ω_n^±(1 + X) is distinguished at every ideal containing p is what the Weierstrass-quotient route of §5.4 needs.
- **Character evaluation of the level coordinate**: a character, extended linearly to O[ℤ/pⁿ], sends the level coordinate of f to f(χ(1) − 1) ([`TauCeti.Iwasawa.lift_levelCoordinate_coe`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LevelCoordinate.html#TauCeti.Iwasawa.lift_levelCoordinate_coe)). This is the bridge from polynomial zero sets to statements about characters.

### Roadmap coverage

Layer 5 is partial.
- §5.1 has its product formula and zero-set law for polynomials and in the finite group rings. Missing are the elements in Λ_R and the statements that they annihilate the signed point modules and carry ordinary into signed Selmer groups, which need Layer 1.
- §5.5 has the bound of dimension by length and by the characteristic-divisor coefficient. Missing are the identification of that coefficient with ord_ρ of a generator, and the equality ord_ρ = ord_{ρ⁻¹} for generators coming from Λ_O.
- §§5.2, 5.3, 5.4 and 5.6 are untouched.

Layers 0, 1, 2, 3, 4 and 6 are untouched.

## The frontier

- **Finish §5.5**: identify the characteristic-divisor coefficient at P_ρ with the order of vanishing at ρ(γ) − 1, and prove ord_ρ = ord_{ρ⁻¹} when the generator comes from Λ_O. The first part is blocked on the PadicMeasuresIwasawaAlgebras supplier gap `character-prime-multiplicity`.
- **The inert CM datum and dictionaries (Layer 0)**: the Gross-datum record, the identification of global and local towers, the conductor and sign dictionary, and the R-extended signed unit modules. These are prerequisites for everything outside §§5.1 and 5.5 and rest on AnticyclotomicLocalUnits and NonordinaryCMSpecialValues.
- **Signed Kummer images and the four Selmer groups (Layer 1)**: transport the signed formal-point conditions to the global tower. This is what lets ω_n^± act on signed points and Selmer groups in §5.1, and it unblocks §5.2.
- **Rubin's integral p-adic L-function (Layer 2)**: the primitive elliptic-unit class ξ at trivial auxiliary character, and L_p as its coordinate in the ε-signed line. This needs Layers 0–1 and the elliptic-unit classes from NonordinaryCMSpecialValues.
- **The main conjecture (Layers 3–4)**: still distant. It needs the global elliptic-unit module, Rubin's two-variable theorem from ModularIwasawaMainConjecturesPartII and Poitou–Tate duality from SelmerIwasawaCohomology.
