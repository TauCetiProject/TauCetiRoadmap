<!--tauceti-status:v1 {"roadmap":"SerreWeightAndLevelOptimisation","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"integral degeneracy sequence (1.1), Hecke and Eisenstein application of the congruence module (1.3), Jacobian support and ArisesFrom bridge (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Jacobian map sigma and norm-map identity (2.5), q-new existence in Diamond's criterion (2.4); sections 2.1-2.2 and 2.6-2.13 untouched","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the trace step of 4.6 beyond its Eisenstein input; sections 4.1-4.2, 4.4-4.5 and 4.7-4.8 untouched","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"N(E[l]) comparison for the reduced level (6.1), and sections 6.2-6.12 from the residual newform at M0 to the KW exports","state":"partial"}],"readme_sha":"c4e150e4ec47457d93343e1491920ffbbf4b53ba7cc1d61b1afe0b5835033ea3","roadmap":"SerreWeightAndLevelOptimisation","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: SerreWeightAndLevelOptimisation

This file documents the status of the SerreWeightAndLevelOptimisation roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of six layers have started; none is finished. Layer 1 has its abstract level-changing algebra. Layer 2 has the degeneracy-matrix algebra and the complex-conjugation auxiliary prime, but none of the Jacobian geometry. Layer 4 has Ribet's first character normalization. Layer 6 has the reduced elliptic level M₀. Layers 3 and 5 have not begun.

### Named results

- **Ribet's first character normalization** — for odd ℓ, a newform of level Nℓ^r with ℓ ∤ N has a twist by a character of ℓ-power order with level dividing Nℓ^{2r} and nebentypus factoring through modulus Nℓ and the same residual eigenvalues ([`HeckeRing.GL2.Newform.exists_pow_eq_one_and_factorsThrough_primitiveTwist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/ResidualTwist.html#HeckeRing.GL2.Newform.exists_pow_eq_one_and_factorsThrough_primitiveTwist)).
- **Infinitely many complex-conjugation primes** — a representation ρ with open kernel has infinitely many primes r ∤ Nℓ whose Frobenius matches a complex conjugation under both ρ and the mod-ℓ cyclotomic character. These primes satisfy r ≡ −1 mod ℓ, and when ρ is odd of rank two its Frobenius there has trace 0 and determinant −1 ([`TauCeti.ContinuousRep.infinite_setOf_isComplexConjugationPrime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/ComplexConjugationPrime.html#TauCeti.ContinuousRep.infinite_setOf_isComplexConjugationPrime)).
- **Eigenvalue descent from residual support** — over a DVR O, every residual character of an O-algebra acting on a finite torsion-free module that kills the annihilator lifts to characteristic zero with a nonzero eigenvector and compatible reduction ([`AlgHom.exists_valuationSubring_lift_of_annihilator_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/EigenvalueLifting.html#AlgHom.exists_valuationSubring_lift_of_annihilator_le)).
- **U_q on the two degeneracy maps** — for qM ∣ N, U_q at level N sends V₁f + q^{k−1}V_q g to the same expression in T_q f + q^{k−1}g and −⟨q⟩f, in every weight ([`HeckeRing.GL2.heckeTCuspNat_degeneracyPair`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Degeneracy.html#HeckeRing.GL2.heckeTCuspNat_degeneracyPair)).
- **The Eisenstein form congruent to 1 with small Fricke image** — when −2k/B_k has positive p-adic valuation, E_k − p^k·V_p E_k is congruent to 1 mod p, and every coefficient of its normalized Fricke image has valuation at least 1 + k/2 ([`TauCeti.ModularForm.exists_qExpansion_normalizedFrickeOperator_E_sub_norm_coeff_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/FrickeCongruence.html#TauCeti.ModularForm.exists_qExpansion_normalizedFrickeOperator_E_sub_norm_coeff_le)).

### Notable definitions and infrastructure

- **The congruence module and congruence ideal** — Ψ_φ(M) and η_φ for an augmentation φ : A → O, with Ψ_φ(M) ≅ (O/η_φ)^r for M free of rank r and invariance under localization. ([`AlgHom.congruenceModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Basic.html#AlgHom.congruenceModule)).
- **The degeneracy Hecke matrix** — U = [[t, c], [−e, 0]]. U_q and the level-raising operator η = U_q² − s act on the plane of an eigenform through U, and in weight two Ribet's factorization of U² − 1 holds as a matrix identity ([`TauCeti.degeneracyHeckeMatrix`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Degeneracy.html#TauCeti.degeneracyHeckeMatrix)).
- **The reduced elliptic level M₀** — the conductor divided by the primes q ∥ M with ℓ ∣ v_q(Δ). ([`Nat.reducedEllipticLevel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ReducedLevel.html#Nat.reducedEllipticLevel)).

### Roadmap coverage

- **Layer 1 is partial.** §1.2 is done. §1.3 has the abstract congruence module but neither its Hecke nor its Eisenstein application. §1.4 has occurrence, lifting and descent for abstract algebras, but no Jacobian support and no `ArisesFrom` bridge. §1.1, the integral degeneracy sequence, is untouched.
- **Layer 2 is partial.** §2.3 is done. §2.5 has the degeneracy relation and the matrix factorization but not the Jacobian map σ or the norm-map identity. §2.4 has the determinant and ratio-q algebra but not the existence of a q-new form. §§2.1–2.2 and 2.6–2.13 are untouched.
- **Layer 4 is partial.** §4.3 is done for newforms. §4.6 has only its Eisenstein input. §§4.1–4.2, 4.4–4.5 and 4.7–4.8 are untouched.
- **Layer 6 is partial.** §6.1's definition and arithmetic are done, but the comparison of M₀ with N(E[ℓ]) is missing. §§6.2–6.12 have not started.
- **Layers 3 and 5 are untouched.** Serre's and Edixhoven's weights exist as supplied definitions, but no Layer 3 theorem has landed.

## The frontier

- **The trace step of §4.6** — build the partial Atkin–Lehner operator W at Γ₁(N) ∩ Γ₀(ℓ), and prove the trace formula Tr(F) = F + ε(ℓ)^{-1}ℓ^{1−w/2}F|W|U_ℓ. Then show that Tr(f·g^i) is a level-N form congruent to f for large i. It needs §4.5's depth reduction, which has not begun.
- **Jacobian support and residual modularity in §1.4** — show J₀(N)(Q̄)[m] ≠ 0 for an eigenform's residual maximal ideal, then turn a Jacobian eigenvector into an `ArisesFrom` witness using the descent already proved. This needs the faithful Hecke image from ModularCurvesPartII §§13.3, 14.15.
- **§2.5 on Jacobians, and Diamond's criterion** — construct σ : J₀(Nq) → J₀(N)² with σ∘δ = η and the norm-map identity. Then turn a vanishing determinant into a congruent q-new eigenform. This needs ModularCurvesPartII Layers 13–15, including compact Ihara.
- **Ribet lowering at an unramified prime (§2.10)** — the auxiliary prime is in place; the character-group sequences, monodromy comparison and Mazur's principle of §§2.6–2.9 are not.
- **The residual conductor comparison in §6.1** — at ℓ ≥ 5 with E[ℓ] irreducible, identify the prime-to-ℓ part of M₀ with N(E[ℓ]). This waits on NeronModelsAndSemistableAbelianVarieties §5.3h.
