<!--tauceti-status:v1 {"roadmap":"KTheoryLowDegrees","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"naturality of the opposite-ring Milnor boundary comparison and the relative-triple comparison of §1.4","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"specialness of the exterior λ-structure on K₀ and the additive-span description of its γ-filtration (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"varying-rank exact-sequence determinant and det(ψᵏx) = (det x)ᵏ for Adams operations","state":"partial"},{"id":"Layer 5","remaining":"the K₀ localization formula of §5.3 and its S-integer case; class-group localization is in place","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"invariant-filtration formula for automorphism classes (§7.2) and det(x)^{rank P} for the K₀ action (§7.3)","state":"partial"},{"id":"Layer 8","remaining":"opposite-ring and transpose compatibility of the Dieudonné determinant; the QR homotopy of §8.4","state":"partial"},{"id":"Layer 9","remaining":"opposite-ring comparisons of relative K₀ and its boundary (§9.2), localization boundary into supported K₀ (§9.3)","state":"partial"},{"id":"Layer 10","remaining":"compatible extensions κₙ in all ranks over Dedekind domains and the finite-rank defects Dₙ ≅ C_I of §10.7","state":"partial"},{"id":"Layer 11","remaining":"explicit defects C_I ≅ μ_r(I), congruence-kernel computation, SL₂ finite generation and rank-two theory","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"only the quotient-root calculation for indexed Steinberg groups has landed; all K-space comparisons remain","state":"partial"},{"id":"Layer 14","state":"untouched"}],"readme_sha":"f9f4afca766f8d99e8b0b2f99a02206955d2e83b308302c1550ba63e3024ff84","roadmap":"KTheoryLowDegrees","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: KTheoryLowDegrees

This file documents the status of the KTheoryLowDegrees roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 6 are complete, and the Dedekind layer now lacks only the K₀ form of localization. The Mennicke-symbol layer has Kubota's homomorphism, the extension theorem (packaged in rank three) and generation of relative SK₁ by symbols. The finite-rank defects, the explicit arithmetic defects, Adams operations on the determinant, curve K₀ and graded determinants are still open. Layers 12 and 14 have not begun.

### Named results

- **Kubota's homomorphism (BMS Theorem 6.1)** — for a Mennicke symbol over a Dedekind domain, [[a, b], [c, d]] ↦ [b/a] is [a homomorphism on GL₂(A, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Kubota.html#Ideal.IsMennickeSymbol.kubotaGL). Its image is the same at every level, so [a nontrivial symbol has a noncongruence kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/Kubota.html#Ideal.IsMennickeSymbol.eq_one_of_ker_map_le_map_ker_kubotaSL).
- **The extension theorem (BMS §§9–10)** — under stable range at most n and relative transitivity in rank n, [the standard-form value is multiplicative on GL_{n+2}(A, I)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm/LastInterchange.html#TauCeti.HasStableRangeLE.standardFormValue_mul). Over Dedekind domains this gives [Kubota's homomorphism on GL₃(A, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/RankThree.html#Ideal.IsMennickeSymbol.kubotaGLFinThree).
- **Steinitz's theorem and cancellation** — a projective of rank r + 1 over a Dedekind domain is [Rʳ plus its top exterior power](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Steinitz/Basic.html#Module.nonempty_linearEquiv_pi_prod_exteriorPower). Hence [rank and determinant classify](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Steinitz/Determinant.html#Module.nonempty_linearEquiv_iff_finrank_eq_and_mk_projectiveDeterminant_eq) finite projectives, and cancellation holds.
- **The rank–Picard isomorphism and the transfer formula** — Dedekind K₀(A) is the ring [ℤ ⋉ Pic(A)](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/LocallyFree/RankPicard.html#TauCeti.FiniteProjectiveModules.rankPicRingEquiv). In these coordinates restriction along a finite projective extension of rank d is [(n, L) ↦ (dn, N(L)·sⁿ)](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/LocallyFree/Transfer.html#TauCeti.FiniteProjectiveModules.rankPicRingEquiv_finiteProjectiveModulesK0Restrict), where N is the normalized Picard norm and s = det S.
- **The nonzero circle class** — over the coordinate ring of the real circle, the rotation matrix [[x, −y], [y, x]] gives [a nontrivial class in SK₁](https://taucetiproject.org/docs/TauCeti/Topology/Circle/RotationK1.html#TauCeti.CircleRing.specialAlgebraicK1_ne_bot).

### Notable definitions and infrastructure

- [The rank–determinant homomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/RankDeterminant.html#TauCeti.FiniteProjectiveModules.rankDet) K₀(R) → H(R) ⋉ Pic(R), for any commutative ring. It is a surjective natural ring map with kernel F²_γ, so [K₀(R)/F² ≅ H(R) ⋉ Pic(R)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/RankDeterminant.html#TauCeti.FiniteProjectiveModules.quotientGammaFiltrationTwoEquiv). This is where det(ψᵏx) = (det x)ᵏ should be read off.
- [The standard-form value function](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/StandardForm.html#Ideal.standardFormValue). It turns a rank-two invariant into a homomorphism one rank up, and it is the tool for iterating to higher ranks.
- [The first-row symbol into relative SK₁](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/RelativeK1.html#TauCeti.specialIdealAlgebraicK1.mennickeSymbol). It is a Mennicke symbol, and over a Dedekind domain [it reaches all of SK₁(A, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/MennickeSymbol/RelativeK1.html#TauCeti.specialIdealAlgebraicK1.mennickeSymbol_surjective_of_dimensionLEOne). That gives the surjection from C_I that §10.7 must upgrade to an isomorphism.

### Roadmap coverage

**Done:** Layers 2 and 6. **Partial:**
- **Layer 5** has §§5.1, 5.2, 5.4 and 5.5. For §5.3 it has [class-group localization](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/Localization.html#ClassGroup.ker_extendedHom_of_isLocalization) and the ℤ[√−5] computation, but no K₀ localization formula.
- **Layer 10** has §§10.1–10.6, now including §10.2's generation of relative SK₁ by symbols. The extension is packaged only in rank three, and §10.7 is missing.
- **Layer 4** has §4.2 and the constant-rank exact-sequence determinant. It lacks varying ranks and det(ψᵏx) = (det x)ᵏ.
- **Layer 7** has §7.1 and the §7.3 action and transfer formulas. It lacks §7.2's invariant-filtration formula and det(x)^{rank P} for the action.
- **Layer 1** lacks naturality of the opposite-ring Milnor boundary comparison and §1.4's relative triples.
- **Layer 3** lacks specialness and §3.4's additive-span description.
- **Layer 8** lacks opposite-ring compatibility of the Dieudonné determinant and the QR homotopy.
- **Layer 9** lacks §9.2's opposite-ring comparisons and §9.3's localization boundary.
- **Layer 11** has the S-unit rank, the congruence kernel and Serre levels, but no explicit defect.
- **Layer 13** has only the quotient-root calculation.

**Untouched:** Layers 12 and 14.

## The frontier

- **Finite-rank defects (§10.7)**: SK₁(A, I) is now generated by symbols, and the universal Mennicke group maps onto it in stable range at most two. What remains is to define Dₙ = SLₙ(A, I)/Eₙ(A, I), identify it with C_I through the first-row symbol, and prove stabilization.
- **Extension in every rank**: iterate the extension to compatible κₙ for all n ≥ 3 over Dedekind domains. The general last-interchange step applies once relative transitivity is supplied.
- **Adams operations and determinant (§4.3)**: with the rank–determinant quotient in place, prove ψᵏx ≡ kx modulo F² on rank-zero classes and read off det(ψᵏx) = (det x)ᵏ.
- **Localization for Dedekind K₀ (§5.3)**: transport the class-group localization kernel and surjectivity to K₀, and specialize to S-integers. This is the last open part of Layer 5.
- **Determinant of the K₀ action (§7.3)**: for commutative B, show that det transforms by det(x)^{rank P}, and finish §7.2's filtration formula.
