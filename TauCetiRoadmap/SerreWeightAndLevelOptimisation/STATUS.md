<!--tauceti-status:v1 {"roadmap":"SerreWeightAndLevelOptimisation","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"integral degeneracy sequence (1.1), Hecke and Eisenstein application of the congruence module (1.3), Jacobian support and ArisesFrom bridge (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Jacobian map sigma and norm-map identity (2.5), q-new existence in Diamond's criterion (2.4); sections 2.1-2.3 and 2.6-2.13 untouched","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"N(E[l]) comparison for the reduced level (6.1), and sections 6.2-6.12 from the residual newform at M0 to the KW exports","state":"partial"}],"readme_sha":"c4e150e4ec47457d93343e1491920ffbbf4b53ba7cc1d61b1afe0b5835033ea3","roadmap":"SerreWeightAndLevelOptimisation","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: SerreWeightAndLevelOptimisation

This file documents the status of the SerreWeightAndLevelOptimisation roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers have started and none is finished. Layer 1 now has its lattice gluing quotient (§1.2), the abstract congruence module (§1.3) and the algebraic part of residual support and eigenvalue descent (§1.4), but nothing is yet tied to a Hecke algebra or a Jacobian. Layer 2 has the algebra of the degeneracy matrix and of Diamond's criterion but none of the geometry. Layer 6 has the reduced elliptic level M₀. Layers 3–5 have not begun.

### Named results

- **Eigenvalue descent from residual support**: let a commutative O-algebra A act on a finite torsion-free module over a DVR, where A need not be finite. Every residual character that kills the annihilator of the module lifts to a characteristic-zero character into a DVR dominating O in a finite extension, with a nonzero eigenvector and compatible reduction ([`AlgHom.exists_valuationSubring_lift_of_annihilator_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/EigenvalueLifting.html#AlgHom.exists_valuationSubring_lift_of_annihilator_le)). Its input is the occurrence criterion: a character has a nonzero joint eigenvector after base change exactly when it kills the annihilator ([`AlgHom.exists_ne_zero_forall_baseChange_eq_smul_iff_annihilator_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/JointEigenvector/BaseChange.html#AlgHom.exists_ne_zero_forall_baseChange_eq_smul_iff_annihilator_le)).
- **U_q on the two degeneracy maps**: for a prime q with qM ∣ N, U_q at level N sends δ(f, g) = V₁f + q^{k−1}V_q g to δ(T_q f + q^{k−1}g, −⟨q⟩f). It holds in any weight ([`HeckeRing.GL2.heckeTCuspNat_degeneracyPair`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Degeneracy.html#HeckeRing.GL2.heckeTCuspNat_degeneracyPair)).
- **Eigenvalues of ratio q**: a 2 × 2 matrix over a field with determinant qs has characteristic polynomial (X − a)(X − qa) exactly when its trace squared is (q + 1)²s and s is a square. ([`Matrix.exists_charpoly_eq_X_sub_C_mul_X_sub_C_mul_iff_fin_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/FinTwo.html#Matrix.exists_charpoly_eq_X_sub_C_mul_X_sub_C_mul_iff_fin_two)).
- **The reduced level loses exactly the level-lowering primes**: a prime divides M₀ exactly when it divides the conductor M and is not one of the primes q ∥ M with ℓ ∣ v_q(|Δ|) ([`Nat.prime_dvd_reducedEllipticLevel_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ReducedLevel.html#Nat.prime_dvd_reducedEllipticLevel_iff)).
- **The congruence module of a free module**: if M is free of rank r over A, then Ψ_φ(M) ≅ (O/η_φ)^r ([`AlgHom.congruenceModuleEquivOfBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Basic.html#AlgHom.congruenceModuleEquivOfBasis)).

### Notable definitions and infrastructure

- **The gluing quotient is torsion**: the quotient of a lattice by its saturated intersections with two subspaces is torsion exactly when the subspaces span. This holds for any localization at nonzerodivisors (§1.2, [`Submodule.isTorsion_quotient_comap_sup_comap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LocalizedModule/Submodule.html#Submodule.isTorsion_quotient_comap_sup_comap_iff)).
- **The degeneracy Hecke matrix**: U = [[t, c], [−e, 0]], through which U_q and the level-raising operator η = U_q² − s act on the plane of an eigenform. In weight two, Ribet's factorization of U² − 1 holds as a matrix identity ([`TauCeti.degeneracyHeckeMatrix`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Degeneracy.html#TauCeti.degeneracyHeckeMatrix)).
- **The congruence module and congruence ideal**: Ψ_φ(M) and η_φ for an augmentation φ : A → O, with the torsion criterion and invariance under localization. ([`AlgHom.congruenceModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Basic.html#AlgHom.congruenceModule)).

### Roadmap coverage

Layer 1 is partial:

- §1.2 is done: the rank-two index comparison R²/(R(1,0) + R(1,a)) ≅ R/(a) and the finite-torsion criterion.
- §1.1, the integral degeneracy sequence, is untouched.
- §1.3 has the abstract congruence-module API but neither the Hecke nor the Eisenstein application.
- §1.4 has occurrence, lifting and descent for abstract algebras. It still lacks the anemic-presentation and `ArisesFrom` formulation, Jacobian support J₀(N)[m] ≠ 0, and residual modularity from Jacobian eigenvectors.

Layer 2 is partial. §2.5 has the degeneracy relation, the matrix U and the weight-two factorization of η, but not the Jacobian map σ or the norm-map identity. §2.4 has the determinant and ratio-q algebra but not the existence of a q-new form. §§2.1–2.3 and 2.6–2.13 are untouched.

Layer 6 is partial: §6.1's definition and arithmetic are done, but the comparison of M₀ with N(E[ℓ]) is missing, and §§6.2–6.12 have not started.

Layers 3, 4 and 5 are untouched.

## The frontier

- **Jacobian support and residual modularity in §1.4**: show that an eigenform's residual maximal ideal m has J₀(N)(Q̄)[m] ≠ 0, then turn a Jacobian eigenvector into an `ArisesFrom` witness using the descent now in place. This needs the faithful Hecke image from ModularCurvesPartII §§13.3, 14.15 and the modularity predicates of AlgebraicModularFormsAndSerreWeights §7.5.
- **§2.5 on Jacobians**: construct the Hecke-equivariant σ : J₀(Nq) → J₀(N)² with σ∘δ = η, prove δ′δ = [[q + 1, T_q], [T_q, q + 1]] for the norm maps. This needs ModularCurvesPartII Layers 13–14.
- **The integral degeneracy sequence of §1.1, and with it Diamond's criterion**: §2.4 still needs a vanishing determinant turned into a congruent q-new eigenform. That requires compact Ihara from ModularCurvesPartII §15.7 and its parabolic Sym^{k−2} extension. It also opens Ribet lowering in §2.10.
- **The Eisenstein specialisation in §1.3**: identify Ψ and η with O/(ξ_φ) through the constant-term pairing. This needs IntegralIwasawaTheory §9.1.
- **The residual conductor comparison in §6.1**: at ℓ ≥ 5 with E[ℓ] irreducible, identify M₀'s prime-to-ℓ part with N(E[ℓ]). This waits on NeronModelsAndSemistableAbelianVarieties §5.3h.
