<!--tauceti-status:v1 {"roadmap":"GSp4NonregularModularityLifting","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 weight dictionary, §0.3 CG lifting datum, §0.4 strict Klingen level, neat q and covers X_Δ(Q); §0.5 x ≡ 1 mod p^N, planes, root lifting, primes","state":"partial"},{"id":"Layer 1","remaining":"§1.1 Hecke images on cuspidal sections, specialising the §1.2 selector to T_{p,1} and Q_{p,2}, §1.3 Katz modularity","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 on actual cuspidal modules (U_{x,2}, pr_Q∘i, trace, ideal m); §§6.2–6.4 level comparisons","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"1c5efbdac538ed90f642e6c28cec93add9090bfeaa0541a690c042adffd0a0de","roadmap":"GSp4NonregularModularityLifting","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: GSp4NonregularModularityLifting

This file documents the status of the GSp4NonregularModularityLifting roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1 and 6 have begun, and only with their group-theoretic and algebraic parts. These cover the ordinary-root condition, most local level groups with the diamond group Δ_Q, Taylor–Wiles root arithmetic, and abstract root selectors and Klingen block projectors. None of the Hecke modules these act on exist yet. The other layers have not begun, so none of the three end theorems has either.

### Named results

- **The Klingen Taylor–Wiles projector selects the labelled block** — on a module killed by a power of the coefficient ideal, the product over Q of the block projectors has image equal to the simultaneous generalised αβ-eigenspace of the normalised operators x·U_x ([`range_lsmul_taylorWilesProjector_klingen`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/Klingen/BlockProjection.html#TauCeti.range_lsmul_taylorWilesProjector_klingen)).
- **The diamond group of the Klingen cover** — for a finite family Q of primes, K₀(Q)/K₁(Q) is isomorphic to Δ_Q = ∏ (ℤ/x)ˣ ([`quotientKlingenLevelPlusPiEquivPiUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/DiamondGroup.html#TauCeti.GSp.klingenLevelPi.quotientKlingenLevelPlusPiEquivPiUnits)). For any subgroup D, the intermediate level has [quotient Δ_Q/D](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/DiamondGroup.html#TauCeti.GSp.klingenLevelPi.quotientKlingenDiamondLevelEquiv).
- **Existence of Klingen Taylor–Wiles labellings** — over a domain with ν ≠ 0, four roots can be labelled with αδ = βγ = ν and αβ ≠ γδ exactly when every root has a different partner with product ν ([`exists_isKlingenTaylorWilesRoots_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/Klingen/TaylorWilesRoots.html#TauCeti.exists_isKlingenTaylorWilesRoots_iff)). A labelling that fails can be repaired by [exchanging β and γ](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/Klingen/TaylorWilesRoots.html#TauCeti.IsSymplecticRootLabeling.isKlingenTaylorWilesRoots_or_comp_swap).
- **The selected image at finite level** — on a module killed by a power of I, the joint selector e(t, c)·e(u, d) has image equal to the intersection of the two generalised eigenspaces ([`range_lsmul_jointRootSelector`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower/RootSelector.html#Ideal.range_lsmul_jointRootSelector)).
- **The paramodular group meets the integral group in Klingen level** — if t generates the kernel of a map to a field, then K(t) ∩ GSp(l ⊕ l, R) = Π(f) ([`comap_paramodularLevel_eq_klingenLevel`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/ParamodularLevel.html#TauCeti.GSp.comap_paramodularLevel_eq_klingenLevel)).

### Notable definitions and infrastructure

- **Nondegenerate ordinary roots**: [`IsNondegenerateOrdinaryRoots`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.IsNondegenerateOrdinaryRoots) is the Calegari–Geraghty condition (α²−1)(β²−1)(α−β)(α²β²−1) ≠ 0. It completes §0.1.
- **Local level subgroups of GSp(l ⊕ l)**: the Klingen, paramodular, Iwahori and principal congruence levels supply the U₂, U₁, U₃ and H groups of §0.4. The Iwahori quotient is [identified with the torus](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Borel/IwahoriLevel.html#TauCeti.GSp.iwahoriLevel.quotientIwahoriLevelPlusEquivTorus). The [intermediate Klingen level](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/DiamondGroup.html#TauCeti.GSp.klingenDiamondLevel) K_D(Q) is the level of the patching cover X_Δ(Q), once that cover can be built.
- **The Klingen block polynomial**: [`klingenBlockPolynomial`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeOperator/KlingenLevel/GSp4.html#TauCeti.klingenBlockPolynomial) is R(Y) = (Y − αγ)(Y − βδ)(Y − γδ). It is the operator R_x of §6.1. The [local characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeOperator/KlingenLevel/GSp4.html#TauCeti.GSp.charpoly_smul_doubleCosetOperator_klingenLevel_heckeParameterCharacter) of the normalised Klingen operator on unramified principal series explains why R kills the other three blocks.

### Roadmap coverage

Layer 0 is partial. §0.1 is done. §0.4 has its local subgroups at U₁, U₂, U₃ and H primes and the group theory of Δ_Q. Searches found no strict Klingen level at P primes, no neat prime q and no covers X_Δ(Q). §0.5 has its root combinatorics but not the congruence x ≡ 1 mod p^N, the isotropic planes, root lifting or prime existence. Searches for the Ω(k, r) dictionary of §0.2 and the lifting datum of §0.3 found nothing.

Layer 1 is partial: the abstract content of §1.2 is in place, but the Hecke images of §1.1 and the Katz modularity of §1.3 are not.

Layer 6 is partial: the algebraic half of §6.1 is in place. Still missing from §6.1 are the actual U_{x,2} on cuspidal sections, the maps pr_Q∘i and trace, and the ideal m. §§6.2–6.4 are untouched.

Layers 2–5 and 7–11 are untouched. Searches for secondary Hasse sections, higher Hida modules and cuspidal Fourier doubling found nothing.

## The frontier

- **The nonregular Hecke images (§1.1)**: the anemic, full and p-enlarged images on cuspidal coherent sections at X₁(Q) and X₀(Q). With these, the §1.2 selector becomes e(T_{p,1}, α+β)·e(Q_{p,2}, αβ), and the §6.1 projector acts on actual modules. This waits on AutomorphicBundles and on the p-operators of AlgebraicModularFormsAndSerreWeightsPartII.
- **The rest of the tame levels (§0.4)**: the strict Klingen level at P primes and the choice of the neat prime q. The covers X_Δ(Q) need ShimuraCompactifications.
- **The rest of the Klingen Taylor–Wiles refinements (§0.5)**: attach the labelling to a prime x ≡ 1 mod p^N with its two isotropic planes, lift the roots to the Hecke factor, and import the existence of auxiliary primes. This depends on §0.3.
- **The CG lifting datum (§0.3)**: p ≥ 5, the weight a, and the odd absolutely irreducible r̄ with multiplier ε̄^(1−a), nondegenerate roots, an ordinary local basis and the image conditions. It needs ArithmeticGaloisRepresentations, GlobalGaloisDeformations and LocalGaloisDeformationRings.
- **The weight and Frobenius dictionary (§0.2)**: Ω(k, r) = ω(k+r, r), Pilloni's infinity parameter with its sign correction, and the dual-spin conversion from IntegralHeckeAndGaloisDeterminants.
