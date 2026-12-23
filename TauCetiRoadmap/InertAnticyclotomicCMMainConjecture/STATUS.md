<!--tauceti-status:v1 {"roadmap":"InertAnticyclotomicCMMainConjecture","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1's action on points and Selmer groups; the §5.2 control isomorphism; §5.4 applied to Selmer duals with its χ-part equality; §§5.3 and 5.6","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"8033c2eac3f9ed0802ffd5b1e5c2a5bb71b4a9a14312353dbe23b88f4828b59d","roadmap":"InertAnticyclotomicCMMainConjecture","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: InertAnticyclotomicCMMainConjecture

This file documents the status of the InertAnticyclotomicCMMainConjecture roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5 is the only layer with any work, and only its algebraic parts. §5.5 is done. §5.4's integral decomposition is proved for abstract modules over the Iwasawa algebra. §5.1 is done for polynomials and group rings. Nothing yet acts on points or Selmer groups. Layers 0–4, which build the datum, the signed Selmer groups and Rubin's p-adic L-function and lead to the main conjecture, have not been started. Neither has Layer 6, the rank bounds.

### Named results

- **The signed product formula and zero-set law**: ω_n⁺ω_n⁻ = X^{pⁿ} − 1. A primitive p^k-th root of unity is a root of ω_n⁺ exactly when 1 ≤ k ≤ n and k is even, and a root of ω_n⁻ exactly when k ≤ n and k is zero or odd. So each signed element is killed by the characters of one conductor parity ([`Polynomial.signedControlPlus_mul_signedControlMinus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl/Basic.html#Polynomial.signedControlPlus_mul_signedControlMinus), [`Polynomial.isRoot_signedControlPlus_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl/Basic.html#Polynomial.isRoot_signedControlPlus_iff), [`TauCeti.Iwasawa.lift_levelCoordinate_signedControlPlus_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Signed.html#TauCeti.Iwasawa.lift_levelCoordinate_signedControlPlus_eq_zero_iff)).
- **The finite-level signed decomposition**: suppose a module over O⟦X⟧ is killed by γ^{pⁿ} − 1 and surjects onto P and N, with kernels killed by ω_n⁻ and ω_n⁺. Then its map to P/ω_n⁺P × N/ω_n⁻N has finite kernel and finite cokernel, and becomes an isomorphism once p is inverted ([`TauCeti.Iwasawa.finite_ker_prodQuotSMulTop_signedControl`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Decomposition.html#TauCeti.Iwasawa.finite_ker_prodQuotSMulTop_signedControl), [`TauCeti.Iwasawa.signedControlEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Decomposition.html#TauCeti.Iwasawa.signedControlEquiv)). This is §5.4 with the Selmer groups abstracted away.
- **The error ring**: Λ/(ω_n⁺, ω_n⁻) is finite and killed by p^{n−1}. It is zero exactly when n ≤ 1 or p is a unit ([`TauCeti.Iwasawa.pow_mem_span_signedControl`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Decomposition.html#TauCeti.Iwasawa.pow_mem_span_signedControl), [`TauCeti.Iwasawa.span_signedControl_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Decomposition.html#TauCeti.Iwasawa.span_signedControl_eq_top_iff)).
- **Specialisation is bounded by the order of vanishing**: take a characteristic-zero complete discrete valuation ring and an O⟦X⟧-module over it. The dimension of the module's specialisation at a finite character is at most the order of vanishing of its characteristic polynomial at ζ − 1 ([`TauCeti.Iwasawa.finrank_baseChange_le_rootMultiplicity_sub_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/CharacterPrime.html#TauCeti.Iwasawa.finrank_baseChange_le_rootMultiplicity_sub_one)). This rests on the local bound that base change to the residue field never increases length ([`IsLocalRing.length_baseChange_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Length.html#IsLocalRing.length_baseChange_le)).
- **ord_ρ = ord_{ρ⁻¹} over an unramified base**: when p is prime in O, the characteristic polynomial vanishes to the same order at a character and at its inverse ([`TauCeti.Iwasawa.rootMultiplicity_charPoly_inv_sub_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/CharacterPrime.html#TauCeti.Iwasawa.rootMultiplicity_charPoly_inv_sub_one)).

### Notable definitions and infrastructure

- **The signed control polynomials** ω_n⁺ = ∏_{k even} Φ_{p^k} and ω_n⁻ = (X − 1)∏_{k odd} Φ_{p^k} ([`Polynomial.signedControlPlus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl/Basic.html#Polynomial.signedControlPlus), [`Polynomial.signedControlMinus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl/Basic.html#Polynomial.signedControlMinus)). Their degrees sum to pⁿ. ω_n^±(1 + X) is distinguished at every ideal containing p. ω_n⁺ is reciprocal and ω_n⁻ anti-reciprocal, so the control ideals do not change, integrally, under γ ↦ γ⁻¹ ([`Polynomial.span_eval₂_signedControlPlus_inv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SignedControl/Reciprocal.html#Polynomial.span_eval₂_signedControlPlus_inv)). The duality step of §5.2 needs exactly this.
- **The prime of a character**: over an unramified complete base, Φ_{p^r}(1 + X) generates the kernel of evaluation at a primitive p^r-th root of unity ([`TauCeti.Iwasawa.ker_eq_span_cyclotomic_prime_pow_comp_X_add_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/CharacterPrime.html#TauCeti.Iwasawa.ker_eq_span_cyclotomic_prime_pow_comp_X_add_one)).

### Roadmap coverage

Layer 5 is partial:

- **§5.5** is done. The inverse symmetry is proved for Λ_O-modules with O unramified, not for a Λ_R-module whose characteristic generator comes from Λ_O.
- **§5.4** has its integral and rational algebraic content for abstract modules. It is not yet applied to Selmer duals, and the χ-part equality Sel_{−ε}^χ = Sel^χ is open.
- **§5.1** has the product formula, the zero-set law and the structure of the ideal (ω_n⁺, ω_n⁻). It lacks the action on A_n^s, F(Ψ_n) and Sel(K_n, W).
- **§5.2** has only the reciprocity of the control ideals.
- **§§5.3 and 5.6** are untouched.

A search of the index finds nothing for Layers 0, 1, 2, 3, 4 or 6. All six are untouched.

## The frontier

- **Finish §5.1**: prove that ω_n^s annihilates A_n^s, and that ω_n^{−s} carries F(Ψ_n) into A_n^s and Sel(K_n, W) into Sel_s(K_n, W). This is blocked on the Kummer images and Selmer conditions of Layer 1.
- **§5.4 on Selmer groups**: once the §5.1 inclusions exist, apply the abstract decomposition to X_n → X_{n,+}/ω_n⁺ ⊕ X_{n,−}/ω_n⁻. Then prove Sel_{−ε}(K_n, V_pE)^χ = Sel(K_n, V_pE)^χ for χ ∈ Ξ^ε.
- **Signed local control (§5.2)**: show that restriction L_n^s → L_∞^s[ω_n^s] is an isomorphism. The reciprocity and distinguishedness inputs are present. It still needs the Kummer images of §1.1 and the integral splitting of §3.3, which comes from AnticyclotomicLocalUnits.
- **The inert CM datum and signed Selmer groups (Layers 0–1)**: build the Gross-datum record, the tower and sign dictionaries and the R-extended signed unit modules. Then cut out the strict, signed, ordinary and relaxed Selmer groups. Everything outside §§5.1, 5.2, 5.4 and 5.5 waits on these. They rest on AnticyclotomicLocalUnits and NonordinaryCMSpecialValues.
- **Rubin's L-function, the main conjecture and the rank bounds (Layers 2–4, 6)**: these are still distant. They need the elliptic-unit classes from NonordinaryCMSpecialValues, Rubin's two-variable theorem from ModularIwasawaMainConjecturesPartII, and Poitou–Tate duality from SelmerIwasawaCohomology.
