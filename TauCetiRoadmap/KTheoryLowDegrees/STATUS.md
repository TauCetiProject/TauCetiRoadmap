<!--tauceti-status:v1 {"roadmap":"KTheoryLowDegrees","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"naturality of the opposite-ring Milnor boundary comparison and the relative-triple comparison of §1.4","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"specialness of the exterior λ-structure on K₀ and the γ-filtration of K₀ with its additive-span description","state":"partial"},{"id":"Layer 4","remaining":"varying-rank and affine exact-sequence determinant, the rank–Picard quotient of K₀, Adams operations on K₀","state":"partial"},{"id":"Layer 5","remaining":"Steinitz decomposition and cancellation (§5.1), identification with det P, normalized norm and transfer formula (§5.5)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"classes of projective automorphisms (§7.2), K₀ action on K₁ and restriction of scalars (§7.3)","state":"partial"},{"id":"Layer 8","remaining":"opposite-ring and transpose compatibility of the Dieudonné determinant; the QR homotopy of §8.4","state":"partial"},{"id":"Layer 9","remaining":"opposite-ring comparisons of relative K₀ and its boundary (§9.2), localization boundary into supported K₀ (§9.3)","state":"partial"},{"id":"Layer 10","remaining":"Kubota homomorphism, reflected transpose and normalizer (§10.5), last interchange (§10.6), finite-rank defects (§10.7)","state":"partial"},{"id":"Layer 11","remaining":"explicit defects C_I ≅ μ_r(I), congruence-kernel computation, SL₂ finite generation and rank-two theory","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"only the quotient-root calculation for indexed Steinberg groups has landed; all K-space comparisons remain","state":"partial"},{"id":"Layer 14","state":"untouched"}],"readme_sha":"5a32ec5797f2c73154fe5299e170363ae720a76d9644b300b065d1b6ad01d36e","roadmap":"KTheoryLowDegrees","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: KTheoryLowDegrees

This file documents the status of the KTheoryLowDegrees roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 6 are complete. Two headline computations are proved: the nonzero circle class in SK₁, and the rank–Picard ring structure on K₀ of a Dedekind domain. In the Mennicke-symbol layer the universal symbols are finished and standard forms with their values are now in place. Their multiplicativity, Kubota's map and every S-integer theorem are still open. Layers 1, 3–5 and 7–11 are partial, Layer 13 has one preliminary calculation, and Layers 12 and 14 have not begun.

### Named results

- **The nonzero circle class**: over the coordinate ring of the real circle, the rotation matrix [[x, −y], [y, x]] has determinant one and gives [a nontrivial class in SK₁](https://taucetiproject.org/docs/TauCeti/Topology/Circle/RotationK1.html#TauCeti.CircleRing.specialAlgebraicK1_ne_bot).
- **The rank–Picard isomorphism**: for a Dedekind domain A, rank and Picard class identify projective K₀(A), as a ring, with the square-zero extension ℤ ⋉ Pic(A), naturally in A ([`rankPicRingEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/LocallyFree/RankPicard.html#TauCeti.FiniteProjectiveModules.rankPicRingEquiv)). For ℤ[√−5] it gives [K₀ ≅ ℤ ⋉ ℤ/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/WorkedExamples/SqrtNegFive/KZero.html#TauCeti.NumberField.SqrtNegFive.splitK0RingEquiv). The Picard coordinate is the transported Steinitz class. Its identification with the top exterior power det P is not established here.
- **Kervaire reciprocity**: [a Mennicke symbol satisfies [aq/d] = [dq/a]](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Reciprocity.html#Ideal.IsMennickeSymbol.reciprocity) when a ≡ d ≡ 1 mod q. Together with Lam's identity and the Mennicke–Newman lemma, this makes [the universal Mennicke group of a Dedekind domain commutative](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Dedekind.html#Ideal.MennickeGroup.commute).
- **Existence and independence of standard forms**: under a stable-range bound and relative column completion, [every matrix of GL_{n+1}(A, I) factors as L(a, y)·e_{n,0}(t)·R(b, p)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm.html#TauCeti.HasStableRangeLE.nonempty_standardForm) (BMS Lemma 8.9). For κ satisfying the oriented-relation and conjugation hypotheses, [the value κ(a)κ(b) does not depend on the factorization chosen](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm.html#Ideal.StandardForm.value_eq_value).
- **K₀ of a semilocal ring**: [rank is a ring isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Semilocal.html#TauCeti.FiniteProjectiveModules.rankRingEquiv) from K₀(R) onto the locally constant integer functions on Spec R.

### Notable definitions and infrastructure

- [The standard-form value function](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm.html#Ideal.standardFormValue) extends κ from the corners to GL_{n+1}(A, I), with normalization, corner restrictions and left/right covariance.
- [The exterior pre-λ structure on projective K₀](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Lambda.html#TauCeti.FiniteProjectiveModules.exteriorLambda) sends [P] to the classes of its exterior powers, compatibly with base change and the binomial rank formula. It is the K₀ input for the γ-filtration and Adams operations.
- [The congruence kernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Congruence/Kernel.html#TauCeti.SpecialLinearGroup.congruenceKernel) of SLₙ(A) is [trivial exactly when the congruence subgroup property holds](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Congruence/Kernel.html#TauCeti.SpecialLinearGroup.congruenceKernel_eq_bot_iff).

### Roadmap coverage

**Done:** Layers 2 and 6. Layer 6 includes [elementary generation over a Euclidean domain](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Elementary/EuclideanDomain.html#TauCeti.elementarySubgroup_eq_ker_det_of_euclideanDomain).

**Partial:**
- Layer 1 lacks naturality of the opposite-ring boundary comparison of §1.4.
- Layer 3 now has projective exterior powers and the exterior pre-λ structure on K₀. Specialness of that structure and the γ-filtration of K₀ are not found.
- Layer 4 has the compound identity, locally constant Picard exponents, and [the determinant of an extension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Determinant/ShortExact.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.exteriorPowerShortExactIso) for bundles of constant rank. It lacks the rank–Picard quotient of K₀ and Adams operations on K₀.
- Layer 5 lacks the Steinitz decomposition of §5.1 and the norm and transfer formula of §5.5.
- Layer 7 has only §7.1.
- Layer 8 lacks the opposite-ring compatibility of the Dieudonné determinant and the QR homotopy of §8.4.
- Layer 9 has relative K₁, [the relative K₀ boundary](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative.boundary) with its exactness, and the DVR order of vanishing. It lacks the opposite-ring comparisons of §9.2 and the localization boundary of §9.3.
- Layer 10 has §10.1, the first-row half of §10.2, the oriented relation, all of §10.4 and the abstract multiplier subgroups of §10.5.
- Layer 11 has the S-unit rank, the congruence kernel and Serre levels.
- Layer 13 has only the quotient-root calculation.

**Untouched:** Layers 12 and 14.

## The frontier

- **Multiplicativity of the standard-form value**: show that the value function is a homomorphism. This needs the reflected transpose and normalizer membership of §10.5 and the last interchange of §10.6, including the Dedekind rank-two case. After that comes the identification of the Mennicke group C_I with SLₙ(A, I)/Eₙ(A, I) in §10.7. The abstract [left multipliers](https://taucetiproject.org/docs/TauCeti/GroupTheory/LeftMultipliers.html#OneHom.leftMultipliers) are already available.
- **Kubota's homomorphism**: for a Mennicke symbol s over a Dedekind domain, prove that g ↦ s(row₁ g) is multiplicative on GL₂(A, I) (BMS Theorem 6.1). The first-row map and its fibres are in place.
- **Explicit Mennicke defects**: the isomorphism C_I ≅ μ_{r(I)} of §11.2 for totally imaginary fields. This waits on §10.7 and on prime-choice and power-residue inputs.
- **Steinitz decomposition and the rank–Picard quotient**: §5.1's decomposition and its comparison with det P, and §4.2's quotient of K₀ by F²_γ. The constant-rank exact-sequence determinant now supplies part of the input.
- **Localization boundary**: K₁(S⁻¹A) → K₀(A on S) of §9.3, which Layer 13 needs.
