<!--tauceti-status:v1 {"roadmap":"SerreWeightAndLevelOptimisation","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"integral degeneracy sequence (1.1), Hecke and Eisenstein application of the congruence module (1.3), Deligne-Serre descent and Jacobian support (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"N(E[l]) comparison for the reduced level (6.1), and sections 6.2-6.12 from the residual newform at M0 to the KW exports","state":"partial"}],"readme_sha":"ae69144883ac7b776e5fd8508990735b6611ab2747a974b7e430ea565f826f21","roadmap":"SerreWeightAndLevelOptimisation","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SerreWeightAndLevelOptimisation

This file documents the status of the SerreWeightAndLevelOptimisation roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at the two ends of the build. Layer 1 has the abstract congruence-module theory and the residual-support criterion, and Layer 6 has the reduced elliptic level M₀ of §6.1. Neither layer is finished. None of the geometric lowering, weight optimisation, coefficient-prime or dyadic work in Layers 2–5 has begun.

### Named results

- **The reduced level loses exactly the level-lowering primes** — a prime divides M₀ exactly when it divides the conductor M and is not one of the primes q ∥ M with ℓ ∣ v_q(|Δ|); higher conductor exponents are kept, and q = ℓ may be removed or kept ([`Nat.prime_dvd_reducedEllipticLevel_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ReducedLevel.html#Nat.prime_dvd_reducedEllipticLevel_iff)).
- **The reduced level from a minimal model** — for an elliptic curve over ℚ, M₀ is computed from the discriminant of any globally minimal integral equation, which makes it an invariant of the curve; the roadmap's test curve 141a1 gives M₀ = 141 at ℓ = 3 and M₀ = 47 at ℓ = 7 ([`WeierstrassCurve.IsGlobalMinimal.reducedLevel_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ReducedLevel.html#WeierstrassCurve.IsGlobalMinimal.reducedLevel_eq)).
- **The congruence module of a free module** — if M is free of rank r over A, then Ψ_φ(M) ≅ (O/η_φ)^r, which gives Ψ_φ(A) ≅ O/η_φ as the case r = 1 ([`AlgHom.congruenceModuleEquivOfBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Basic.html#AlgHom.congruenceModuleEquivOfBasis)).
- **Localization invariance of the congruence module** — localizing at denominators that the augmentation sends to units preserves both Ψ_φ and η_φ, provided ker φ is finitely generated ([`AlgHom.congruenceModuleLocalizationEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Localization.html#AlgHom.congruenceModuleLocalizationEquiv)).
- **Occurrence of characters** — a character φ : A → k of a module-finite O-algebra has a nonzero joint eigenvector in k ⊗ L exactly when φ kills the annihilator of L. This is the algebraic half of the residual-support test of §1.4 ([`AlgHom.exists_ne_zero_forall_baseChange_eq_smul_iff_annihilator_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/JointEigenvector/BaseChange.html#AlgHom.exists_ne_zero_forall_baseChange_eq_smul_iff_annihilator_le)).

### Notable definitions and infrastructure

- **The congruence module and congruence ideal** — Ψ_φ(M) = coker(M[ker φ] → (M/(ker φ)M)_tf) and η_φ = φ(Ann ker φ) for an augmentation φ : A → O. It is functorial and is torsion exactly when the defining map becomes surjective after inverting O's nonzerodivisors. §1.3's Hecke application will specialise it ([`AlgHom.congruenceModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Basic.html#AlgHom.congruenceModule), [`AlgHom.congruenceIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Basic.html#AlgHom.congruenceIdeal)).
- **The arithmetic reduced level** — M₀ is defined from integers alone and depends only on the valuations of Δ at the primes q ∥ M. The finite set of removed primes, which later trace congruences need, is available on its own ([`Nat.reducedEllipticLevel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ReducedLevel.html#Nat.reducedEllipticLevel), [`Nat.levelLoweringPrimes`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ReducedLevel.html#Nat.levelLoweringPrimes)).
- **The rank-two lattice index** — the quotient of R² by the lines through (1, 0) and (1, a) is R/(a). This is the computation behind §1.2's gluing-quotient checks ([`TauCeti.quotientSpanSupSpanProdEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Quotient/RankTwoIndex.html#TauCeti.quotientSpanSupSpanProdEquiv)).

### Roadmap coverage

Layer 1 is partial. The integral degeneracy sequence of §1.1 is untouched. §1.2 has the lattice-index comparison and a torsion criterion for quotients by a sum of submodules, stated through localization. §1.3 has the abstract congruence-module API, including its nodal-algebra check, but not the Hecke or Eisenstein application. §1.4 has the occurrence criterion but not Deligne–Serre eigenvalue descent or Jacobian support. Layer 6 is partial: §6.1's definition and arithmetic are done for both the integer and the elliptic-curve versions, but the identification of M₀'s prime-to-ℓ part with N(E[ℓ]) is missing, and §§6.2–6.12 have not started. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **Finishing §1.2's finite-torsion statement** — the spanning criterion still has to be specialised to O a DVR and H finite free with complementary localizations, and the unit, uniformiser and a = 0 examples checked.
- **The Eisenstein specialisation in §1.3** — the supplied Eisenstein module has to be specialised at an arithmetic weight, and Ψ and η identified with O/(ξ_φ) through the constant-term pairing. This needs IntegralIwasawaTheory §9.1 and ordinary control.
- **Eigenvalue descent in §1.4** — the occurrence criterion has to be turned into an integral characteristic-zero eigenform and an `ArisesFrom` witness. This needs Deligne–Serre lifting from AlgebraicModularFormsAndSerreWeights R15.5.
- **The residual conductor comparison in §6.1** — at ℓ ≥ 5 with E[ℓ] irreducible, identify M₀'s prime-to-ℓ part with N(E[ℓ]). This waits on NeronModelsAndSemistableAbelianVarieties §5.3h.
- **The integral degeneracy sequence of §1.1** — this opens Layer 2's lowering arguments, including Ribet lowering in §2.10 and through it the weight-two newform at M₀ in §6.2. It needs the compact Ihara input from ModularCurvesPartII §15.7 and its parabolic Sym^{k−2} extension.
