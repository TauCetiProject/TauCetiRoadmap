<!--tauceti-status:v1 {"roadmap":"KTheoryLowDegrees","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"naturality of the opposite-ring Milnor boundary comparison and the relative-triple comparison of §1.4","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"specialness of the exterior λ-structure on K₀ and the idempotent additive-span description of its γ-filtration (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"varying-rank exact-sequence determinant and det(ψᵏx) = (det x)ᵏ for Adams operations","state":"partial"},{"id":"Layer 5","remaining":"explicit S-integer specialization of the K₀ localization formula; the general Dedekind localization kernel is in place","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"invariant-filtration formula for automorphism classes (§7.2)","state":"partial"},{"id":"Layer 8","remaining":"opposite-ring and transpose compatibility of the Dieudonné determinant; the QR homotopy of §8.4","state":"partial"},{"id":"Layer 9","remaining":"opposite-ring comparisons of relative K₀ and its boundary (§9.2), localization boundary into supported K₀ (§9.3)","state":"partial"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","remaining":"C_I ≅ μ_{r(I)}, positive congruence subgroup property and kernel μ(F) in rank ≥ 3, rank-two CSP over number fields, §§11.5–11.6","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"only the quotient-root calculation for indexed Steinberg groups has landed; all K-space comparisons remain","state":"partial"},{"id":"Layer 14","state":"untouched"}],"readme_sha":"cac2a2d35b48c194c2fff601b5708b1f1312353fb2eb47b9572d5d38bba7dbbb","roadmap":"KTheoryLowDegrees","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: KTheoryLowDegrees

This file documents the status of the KTheoryLowDegrees roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-matrix, rank and Mennicke-symbol layers (2, 6 and 10) are complete. The arithmetic layer now has SK₁(O_{F,S}) = 0 and elementary generation in rank at least three, but not the exact defect orders or the positive congruence subgroup property. The curve and graded-determinant layers (12 and 14) have not begun.

### Named results

- **The Bass–Milnor–Serre theorem for S-integers** — for every set S of primes of a number field, [SK₁(O_{F,S}) is trivial](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/ElementaryGeneration.html#NumberField.specialAlgebraicK1_integer_eq_bot). So [determinant-one matrices of size n ≥ 3 are elementary](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/ElementaryGeneration.html#NumberField.elementarySubgroup_integer_eq_ker_det). When S ≠ ∅ or F has a real place, [relative SK₁ vanishes at every level](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/ElementaryGeneration.html#NumberField.subsingleton_specialIdealAlgebraicK1_integer).
- **The finite-rank defect is the universal Mennicke group** — over a Dedekind domain and for n ≥ 3, [C_I ≅ SLₙ(A, I)/Eₙ(A, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/RelativeK1/FiniteRank.html#TauCeti.unstableSpecialIdealAlgebraicK1.mennickeGroupEquiv), naturally in (A, I). Stabilization is an isomorphism onto stable relative SK₁.
- **Kubota's homomorphism (BMS Theorem 6.1)** — for a Mennicke symbol over a Dedekind domain, [[a, b], [c, d]] ↦ [b/a] is [a homomorphism on GL₂(A, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Kubota.html#Ideal.IsMennickeSymbol.kubotaGL). It extends compatibly to every rank, and this gives [C_I ≅ SK₁(A, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/RelativeK1/Equiv.html#TauCeti.specialIdealAlgebraicK1.mennickeGroupEquiv).
- **Failure of the congruence subgroup property for totally complex fields** — for n ≥ 2, [some finite-index subgroup of SLₙ(O_K) contains no principal congruence subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/CongruenceKernel.html#TauCeti.NumberField.exists_finiteIndex_forall_not_ker_map_le). The witness comes from the power residue symbol.
- **Steinitz's theorem and the rank–Picard isomorphism** — a projective of rank r + 1 over a Dedekind domain is [Rʳ plus its top exterior power](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Steinitz/Basic.html#Module.nonempty_linearEquiv_pi_prod_exteriorPower). Hence K₀(A) is [the ring ℤ ⋉ Pic(A)](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/LocallyFree/RankPicard.html#TauCeti.FiniteProjectiveModules.rankPicRingEquiv), on which restriction of scalars acts through the normalized Picard norm.

### Notable definitions and infrastructure

- [The power residue symbol as a Mennicke symbol](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PowerResidueSymbol/Mennicke.html#Ideal.isMennickeSymbol_powerResidueSymbol), at levels whose local-depth order is divisible by n. It is surjective onto the n-th roots of unity, and it is the candidate for the isomorphism C_I ≅ μ_{r(I)}.
- [The rank–determinant homomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/RankDeterminant.html#TauCeti.FiniteProjectiveModules.rankDet) K₀(R) → H(R) ⋉ Pic(R), for any commutative ring. It is surjective with kernel F²_γ, and det(ψᵏx) = (det x)ᵏ should be read off from it.
- [Serre's relative elementary subgroup](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/SerreSubgroup/Basic.html#Subgroup.exists_serreElementarySubgroup_le) in SL₂. Every finite-index subgroup contains it at some level, and [its defect is central](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/SerreSubgroup/Central.html#Ideal.commutator_top_ker_map_quotientMk_le_serreElementarySubgroup). This is the setting for rank-two congruence questions.

### Roadmap coverage

**Done:** Layers 2, 6 and 10. **Partial:**
- **Layer 11** has elementary generation, vanishing SK₁, trivial defects in the non-exceptional case, the exponent bound by |μ(F)|, the exceptional-case failure, and finite generation of SL₂(O_{F,S}) and its finite-index subgroups. It lacks C_I ≅ μ_{r(I)}, the positive congruence subgroup property and the kernel μ(F) of §11.3, rank-two CSP beyond [localizations of ℤ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/SerreSubgroup/CongruenceProperty.html#Subgroup.exists_ker_map_quotientMk_le_of_isLocalization_int), and §§11.5–11.6.
- **Layer 5** has everything except an explicit S-integer specialization. The tree has [the K₀ localization kernel for any localization of a Dedekind domain](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/LocallyFree/K0.html#TauCeti.FiniteProjectiveModules.ker_map_extendScalars_of_isLocalization), with surjectivity.
- **Layer 7** has §§7.1 and 7.3, including det(r·x) = (det x)^{rank r} and determinant of transfer equal to norm. Only split sequences are covered in §7.2; the invariant-filtration formula is missing.
- **Layer 4** lacks varying-rank exact-sequence determinants and det(ψᵏx) = (det x)ᵏ.
- **Layer 1** lacks naturality of the opposite-ring Milnor boundary comparison and §1.4's relative triples.
- **Layer 3** lacks specialness of the exterior λ-structure and §3.4's idempotent additive-span description.
- **Layer 8** lacks opposite-ring and transpose compatibility of the Dieudonné determinant, and the QR homotopy.
- **Layer 9** lacks §9.2's opposite-ring comparisons and §9.3's localization boundary.
- **Layer 13** has only the quotient-root calculation.

**Untouched:** Layers 12 and 14.

## The frontier

- **Explicit defects C_I ≅ μ_{r(I)} (§11.2)**: the power residue symbol is a Mennicke symbol, surjective, and C_I has exponent dividing |μ(F)|. What remains is universality and the kernel characterization, followed by the power-map transitions z ↦ z^{r(J)/r(I)}.
- **The congruence subgroup property in rank n ≥ 3 (§11.3)**: show that every finite-index subgroup of SLₙ(O_{F,S}) contains Eₙ(A, I) for some nonzero I. With relative elementary generation this gives the positive half, and [the congruence kernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Congruence/Kernel.html#TauCeti.SpecialLinearGroup.congruenceKernel) is already defined for the μ(F) computation.
- **Rank-two congruence over number fields (§§11.4–11.5)**: Serre levels, centrality and finite generation are in place, but CSP is proved only over localizations of ℤ. The general case needs the relative metaplectic classification.
- **Adams operations and determinant (§4.3)**: prove ψᵏx ≡ kx modulo F² on rank-zero classes and read off det(ψᵏx) = (det x)ᵏ through the rank–determinant map.
- **Invariant filtrations (§7.2)**: extend the split-sequence relation for automorphism classes to finite invariant filtrations with projective graded pieces.
