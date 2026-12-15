<!--tauceti-status:v1 {"roadmap":"AlgebraicModularFormsAndSerreWeightsPartII","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.1, 1.3–1.4: integral form modules, component-wise Fourier expansions and the integral q-expansion principle (§1.2 is done)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"formal Siegel series, determinant-p coset degree e(p+1), U/Z/V/X₂ and the integral Q₂","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2f087df96a210c34af083f359e4b4528649bc45c869749166bb0c86f14a0c4e6","roadmap":"AlgebraicModularFormsAndSerreWeightsPartII","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: AlgebraicModularFormsAndSerreWeightsPartII

This file documents the status of the AlgebraicModularFormsAndSerreWeightsPartII roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The purely algebraic Fourier-index section of Layer 1 (§1.2) is done. It covers the normalized matrix action on binary quadratic forms, p-primitivity, the admissible semidefinite index monoid with its tame denominator bound, extension of coefficients by zero, and the sign behaviour of the semidefinite cone. Nothing geometric has started: integral Siegel forms, expansions, both Hasse invariants, Hecke and theta operators, and ordinary p-adic forms are all untouched. So are the formal coefficient operators and the binary-form neighbours.

### Named results

- **Discriminant invariance of the normalized action** ([`discrim_normalizedAction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NormalizedAction.html#TauCeti.BinaryQuadraticForm.discrim_normalizedAction)): for every invertible M, the form M·Q = (det M)⁻¹ M Q Mᵗ has the same discriminant r²−4mn as Q.
- **Cone preservation, only for positive determinant** ([`posSemidef_normalizedAction_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/PosSemidef.html#TauCeti.BinaryQuadraticForm.posSemidef_normalizedAction_iff)): a positive-determinant change of variables preserves and reflects positive semidefiniteness. A negative-determinant one [swaps the positive and negative semidefinite cones](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/PosSemidef.html#TauCeti.BinaryQuadraticForm.posSemidef_normalizedAction_iff_of_det_neg).
- **Unimodular invariance of admissibility** ([`mem_fourierIndices_normalizedAction_mapGL_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/FourierIndex.html#TauCeti.SiegelModularForm.mem_fourierIndices_normalizedAction_mapGL_iff)): an integral determinant-one change of variables keeps an index admissible at the same denominator bound, in both directions.
- **Primitivity via reduction** ([`isPPrimitive_iff_map_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Content.html#TauCeti.BinaryQuadraticForm.isPPrimitive_iff_map_ne_zero)): an integral form is p-primitive exactly when its reduction mod p is nonzero, and equivalently when p does not divide its content.

### Notable definitions and infrastructure

- **Genus-two Fourier indices** ([`fourierIndices`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/FourierIndex.html#TauCeti.SiegelModularForm.fourierIndices)) are the additive submonoid of rational binary forms with nonnegative diagonal, nonpositive discriminant and denominators dividing a bound D. Every later expansion and coefficient operator is indexed by them. When D is prime to p, [all coefficients have denominator prime to p](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/FourierIndex.html#TauCeti.SiegelModularForm.coprime_den_of_mem_fourierIndices).
- **Extension of coefficients by zero** ([`extendFourierCoefficients`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/FourierIndex.html#TauCeti.SiegelModularForm.extendFourierCoefficients)) identifies coefficient functions on the indices with functions on all rational forms that vanish at inadmissible indices. A coefficient operator that moves an index outside the lattice therefore lands on zero rather than on something undefined.
- **The normalized change of variables** ([`normalizedAction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NormalizedAction.html#TauCeti.BinaryQuadraticForm.normalizedAction)) is the action that Fourier coefficients of Siegel forms are covariant for. On determinant-one matrices it agrees with the existing action of the inverse transpose.

### Roadmap coverage

Layer 1 is partial. §1.2 is complete; the index set takes the bound D as a parameter, and primality to p is a separate hypothesis. §1.1, §1.3 and §1.4 have not started. These are the integral form modules with arbitrary coefficients, component-wise expansions and the integral q-expansion principle, and they wait on the integral Siegel compactification and automorphic bundles from supplier roadmaps. Layers 2–9 are untouched. Layers 2–4 and 7–9 need geometric inputs that the roadmap marks as supplier gaps: parahoric Siegel models, rank-one deformations, the BT₁ crystal and the genus-two Igusa tower. Layers 5–6 are formal, but their series need the coefficient transports of §1.3. A search of the tree found no secondary Hasse invariant, theta operator, binary-form neighbour relation or determinant-p coset degree.

## The frontier

- **Degree of the determinant-p double coset.** Suggested.lean states, on native carriers, that Γ̄ diag(p,1) Γ̄ has degree e(p+1), with e the tame intersection index. It is still a `sorry` and nothing in the tree proves it. It needs no geometry, and it feeds §5.2.
- **Formal Siegel series (§5.1).** These are covariant formal coefficient modules on the new index monoid, on which U, Z, V, X₂ and Q₂ act. The indices and zero extension are now in place. A formal-only version still needs the coefficient and cusp transports of §1.3 pinned down.
- **Binary quadratic neighbours (Layer 6).** The oriented neighbours of a form under diag(p,1) and their reciprocity can build on the normalized action, the cone dichotomy and p-primitivity. The tame-level statement needs the marked local-branch correspondences that the roadmap has not yet fixed.
- **Integral forms and the q-expansion principle (§§1.1, 1.3–1.4).** These are blocked on the integral toroidal Siegel compactification and its automorphic coefficient sheaves (ShimuraCompactifications, AutomorphicBundles).
- **Hasse geometry (Layers 2–4).** Rank strata, simple Hasse zeros and the secondary Hasse invariant wait on the parahoric Siegel models and the BT₁ crystal inputs named in the roadmap's supplier contracts.
