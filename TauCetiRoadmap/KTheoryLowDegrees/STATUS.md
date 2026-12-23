<!--tauceti-status:v1 {"roadmap":"KTheoryLowDegrees","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"naturality of the opposite-ring Milnor boundary comparison and the relative-triple comparison of §1.4","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"specialness of the exterior λ-structure on K₀ and the additive-span description of its γ-filtration (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"varying-rank exact-sequence determinant, the rank–Picard quotient of K₀ (§4.2), det(ψᵏx) = (det x)ᵏ for Adams operations","state":"partial"},{"id":"Layer 5","remaining":"Steinitz decomposition and its comparison with det P (§5.1), normalized norm and transfer formula (§5.5)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"classes of projective automorphisms (§7.2), K₀ action on K₁ and restriction of scalars (§7.3)","state":"partial"},{"id":"Layer 8","remaining":"opposite-ring and transpose compatibility of the Dieudonné determinant; the QR homotopy of §8.4","state":"partial"},{"id":"Layer 9","remaining":"opposite-ring comparisons of relative K₀ and its boundary (§9.2), localization boundary into supported K₀ (§9.3)","state":"partial"},{"id":"Layer 10","remaining":"last interchange (§10.6) to make the extended homomorphism unconditional, Kubota homomorphism (§10.2), finite-rank defects (§10.7)","state":"partial"},{"id":"Layer 11","remaining":"explicit defects C_I ≅ μ_r(I), congruence-kernel computation, SL₂ finite generation and rank-two theory","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"only the quotient-root calculation for indexed Steinberg groups has landed; all K-space comparisons remain","state":"partial"},{"id":"Layer 14","state":"untouched"}],"readme_sha":"5a32ec5797f2c73154fe5299e170363ae720a76d9644b300b065d1b6ad01d36e","roadmap":"KTheoryLowDegrees","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: KTheoryLowDegrees

This file documents the status of the KTheoryLowDegrees roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 6 are complete. The nonzero circle class in SK₁ and the rank–Picard ring structure on Dedekind K₀ are proved. In the Mennicke-symbol layer, standard forms are finished and the value function is now shown to be a homomorphism, conditional on the last interchange. Kubota's map and every S-integer theorem are still open. Layers 1, 3–5 and 7–11 are partial, Layer 13 has one preliminary calculation, and Layers 12 and 14 have not begun.

### Named results

- **The nonzero circle class**: over the coordinate ring of the real circle, the rotation matrix [[x, −y], [y, x]] has determinant one and gives [a nontrivial class in SK₁](https://taucetiproject.org/docs/TauCeti/Topology/Circle/RotationK1.html#TauCeti.CircleRing.specialAlgebraicK1_ne_bot).
- **The rank–Picard isomorphism**: for a Dedekind domain A, rank and Picard class identify projective K₀(A), as a ring, with the square-zero extension ℤ ⋉ Pic(A), naturally in A ([`rankPicRingEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/LocallyFree/RankPicard.html#TauCeti.FiniteProjectiveModules.rankPicRingEquiv)). The Picard coordinate is the transported Steinitz class, and nothing here identifies it with the top exterior power det P.
- **Kervaire reciprocity**: [a Mennicke symbol satisfies [aq/d] = [dq/a]](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Reciprocity.html#Ideal.IsMennickeSymbol.reciprocity) when a ≡ d ≡ 1 mod q. With Lam's identity and the Mennicke–Newman lemma it makes [the universal Mennicke group of a Dedekind domain commutative](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Dedekind.html#Ideal.MennickeGroup.commute).
- **The extended homomorphism (BMS Corollary 9.3)**: standard forms L(a, y)·e_{n,0}(t)·R(b, p) [exist under a stable-range bound](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm.html#TauCeti.HasStableRangeLE.nonempty_standardForm), and the value κ(a)κ(b) does not depend on the form chosen. That value is [a homomorphism on GL_{n+1}(A, I)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm/Normalizer.html#Ideal.standardFormValueHom) once conjugation by the signed cyclic permutation preserves every value. That hypothesis is not yet discharged.
- **Index ideal and relative norm**: for a finite injective map R → S of Dedekind domains of rank d, [the index ideal of ⋀ᵈ(J ↪ S) is the relative norm of J](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/IndexIdeal/RelNorm.html#Ideal.indexIdeal_exteriorPower_map_subtype_eq_relNorm).

### Notable definitions and infrastructure

- [The standard-form value function](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm.html#Ideal.standardFormValue) and [the reflected transpose](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ReflectedTranspose.html#Matrix.GeneralLinearGroup.reflectedTranspose). The reflected transpose swaps the two corner types and preserves the value stabilizer, the symmetry behind the normalizer argument of §10.5.
- [The exterior pre-λ structure on projective K₀](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Lambda.html#TauCeti.FiniteProjectiveModules.exteriorLambda) sends [P] to the classes of its exterior powers. Its γ-filtration has [F¹ equal to reduced K₀](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration.html#TauCeti.FiniteProjectiveModules.gammaFiltration_reducedK0_one) and gr⁰ ≅ H(R). It feeds the rank–Picard quotient and Adams operations.
- [The determinant of a short exact sequence of projectives](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ProjectiveShortExact.html#TauCeti.exteriorPower.shortExactEquivOfProjective), ⋀ⁿM ⊗ ⋀ʳP ≃ ⋀ⁿ⁺ʳN for constant ranks. It is natural and commutes with base change.

### Roadmap coverage

**Done:** Layers 2 and 6.

**Partial:**
- Layer 1 lacks naturality of the opposite-ring Milnor boundary comparison and the relative-triple comparison of §1.4.
- Layer 3 has projective exterior powers, the exterior pre-λ structure and the γ-filtration of K₀ with its first two steps identified. Specialness of that structure and the additive-span description of §3.4 were not found.
- Layer 4 has the compound identity, locally constant Picard exponents and the constant-rank exact-sequence determinant for modules and bundles. It lacks varying ranks, the rank–Picard quotient of §4.2 and det(ψᵏx) = (det x)ᵏ.
- Layer 5 has the rank–Picard isomorphism and, now, the index-ideal comparison of §5.4. It lacks the Steinitz decomposition of §5.1 and the transfer formula of §5.5.
- Layer 7 has only §7.1.
- Layer 8 lacks the opposite-ring compatibility of the Dieudonné determinant and the QR homotopy of §8.4.
- Layer 9 lacks the opposite-ring comparisons of §9.2 and the localization boundary of §9.3.
- Layer 10 has §§10.1, 10.3 and 10.4 and most of §10.5. It lacks the last interchange of §10.6, Kubota's homomorphism in §10.2 and the defects of §10.7.
- Layer 11 has the S-unit rank, the congruence kernel and Serre levels.
- Layer 13 has only the quotient-root calculation.

**Untouched:** Layers 12 and 14.

## The frontier

- **The last interchange**: prove that conjugation by the signed cyclic permutation matrix preserves the standard-form values (BMS §10). Dedekind rank two needs a separate Bézout–Lam argument. With it, [the extended homomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm/Normalizer.html#Ideal.standardFormValueHom) becomes unconditional.
- **Finite-rank defects**: identify C_I with SLₙ(A, I)/Eₙ(A, I) in §10.7; this waits on the last interchange.
- **Kubota's homomorphism**: for a Mennicke symbol s over a Dedekind domain, prove that g ↦ s(row₁ g) is multiplicative on GL₂(A, I) (BMS Theorem 6.1). The first-row map and its fibres are in place.
- **Normalized norm and transfer**: with §5.4 done, §5.5's formula (r, L) ↦ (dr, N(L)·sʳ) still needs §5.1's Steinitz decomposition and its comparison with det P.
- **The rank–Picard quotient**: the map (rank, det) on K₀ with kernel F²_γ (§4.2).
