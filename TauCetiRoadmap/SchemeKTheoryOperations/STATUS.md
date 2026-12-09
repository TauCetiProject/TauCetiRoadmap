<!--tauceti-status:v1 {"roadmap":"SchemeKTheoryOperations","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"γ-filtration (6.2.4), representation rings and K₀ specialness (6.3), group hyperhomology, frame acyclicity and van der Kallen stability (6.7), all scheme operations","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"0f95aac391209454369d7c511c32ba7a90c0e100fe014598653a1dce501e95ad","roadmap":"SchemeKTheoryOperations","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SchemeKTheoryOperations

This file documents the status of the SchemeKTheoryOperations roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All evidence so far comes from Layer 6. The abstract λ-ring foundations are in place: §6.2.1 is done, special λ-rings and Adams operations (§6.2.2) are largely done, and the exterior operations on projective K₀ (§6.2.3) are mostly done. The input to van der Kallen's stability theorem (§6.7) has frames and Shapiro's lemma but no hyperhomology, acyclicity theorem or stability result. The supplied material says nothing about Layers 1–5 or Layer 7.

### Named results

- **Multiplicativity and composition of Adams operations** — in a special λ-ring each ψⁿ is a ring endomorphism ([adams_mul](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.IsSpecial.adams_mul)), and ψⁿψᵐ = ψⁿᵐ ([adams_adams](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.IsSpecial.adams_adams)).
- **The Frobenius congruence** — [natCast_dvd_adams_sub_pow](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Adams.html#TauCeti.PreLambdaStructure.natCast_dvd_adams_sub_pow): for a prime p, ψᵖx ≡ xᵖ modulo p, proved integrally with no factorial inverted.
- **The pointwise binomial rank formula** — [rankLambdaHom](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Lambda.html#TauCeti.FiniteProjectiveModules.rankLambdaHom): the rank from projective K₀ to locally constant integer functions on Spec R is a λ-morphism, so the rank of λⁿx at 𝔭 is (rank_𝔭 x choose n).
- **The graded pieces of the exterior-power extension filtration** — [exteriorPowerGradedEquiv](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExtensionFiltration.html#Function.Exact.exteriorPowerGradedEquiv): for 0 → M′ → M → M″ → 0 with M″ projective, grⁱ of Λⁱ⁺ʲM is canonically ΛⁱM′ ⊗ ΛʲM″, naturally in the sequence.
- **Shapiro's lemma for transitive permutation representations** — [ofMulActionTensorStabilizerIso](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Permutation.html#TauCeti.groupHomology.ofMulActionTensorStabilizerIso): Hₙ(G, k[X] ⊗ M) ≅ Hₙ(Stab x, M) for a transitive G-set X. This is the identification of the E¹ page in van der Kallen's hyperhomology argument.

### Notable definitions and infrastructure

- **Special λ-rings.** [IsSpecial](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.IsSpecial) refines [pre-λ structures](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Basic.html#TauCeti.PreLambdaStructure). It is stable under λ-subrings, quotients and products, and binomial ℤ is the only special structure on ℤ. The γ-filtration and the augmented theory of §6.2.4 need it.
- **The universal product and iteration polynomials.** [lambdaProductPoly](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/UniversalPolynomial.html#TauCeti.lambdaProductPoly) and [lambdaIterationPoly](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/UniversalPolynomial.html#TauCeti.lambdaIterationPoly) are integral polynomials, characterised by their values on elementary symmetric functions and proved unique. With them, specialness becomes a checkable identity rather than an axiom about formal roots.
- **The exterior pre-λ structure on projective K₀.** [exteriorLambda](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Lambda.html#TauCeti.FiniteProjectiveModules.exteriorLambda) is the unique pre-λ structure with λⁿ[P] = [ΛⁿP]. It is compatible with scalar extension and line bundles. This is the structure whose specialness §6.3.3 is to prove.

### Roadmap coverage

Layer 6 is partial. §6.2.1 is done. §6.2.2 has the universal polynomials, specialness with its transport, subring, quotient and product API, the Newton recurrence, and multiplicativity, composition and the Frobenius congruence for Adams operations. Commutation of ψⁿ with λ, inverse-limit structures and the general integral identity principle are not in evidence. §6.2.3 has the exterior structure, its uniqueness, scalar extension, line elements, vanishing above rank, the virtual-negative formula and the rank formula, plus the filtration's graded pieces and their naturality. Base change and the split comparison for the filtration, and affine sheafification, are not in evidence. For §6.7, unimodular frames, the [augmented frame complex](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/FrameComplex.html#TauCeti.frameComplex) with bottom-degree exactness, semilocal transitivity and the permutation-module Shapiro isomorphism are in place. §§6.1, 6.2.4–6.2.5, 6.3–6.6 and 6.8–6.12 show no evidence. Layers 1–5 and 7 are unassessed.

## The frontier

- **γ-filtration and rank augmentation (§6.2.4)**: γ-operations, the γ-filtration and gr⁰ ≅ H(A). Special λ-rings and the rank λ-morphism are now available. The rank section and gr¹ ≅ Pic(A) also need the rank and determinant of SchemeAndStackFoundations §5.7.
- **Specialness of projective K₀ (§6.3.3)**: the README proves it through integral representation identities and associated projectives. It therefore waits on the representation rings of §§6.3.1–6.3.2, none of which has landed.
- **The rest of §§6.2.2–6.2.3**: commutation of ψⁿ with λ, inverse-limit structures, the identity principle on formal line elements, and base change and the split comparison for the extension filtration. Each is a short extension of what exists.
- **Group hyperhomology (§6.7)**: the bicomplex definition of H_n(G; C) and its two spectral sequences. The Shapiro identification of E¹ is done. The bicomplex spectral sequences are a stated Tau Ceti supplier.
- **Frame acyclicity and van der Kallen stability (§6.7)**: exactness of the frame complexes up to degree n − 2 − s under SR_(s+2), then the stability ranges stated in `Suggested.lean`. Only bottom-degree exactness is proved so far. Acyclicity needs stable range and elementary row reduction from AlgebraicKTheory §4.1.
