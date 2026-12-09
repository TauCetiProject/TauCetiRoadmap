<!--tauceti-status:v1 {"roadmap":"AlgebraicModularFormsAndSerreWeightsPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 admissible indices and zero extension; §§1.1, 1.3–1.4 integral forms, expansions and q-expansion principle","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"formal Siegel series, determinant-p cosets (degree e(p+1)), U/Z/V/X₂ and the integral Q₂","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2f087df96a210c34af083f359e4b4528649bc45c869749166bb0c86f14a0c4e6","roadmap":"AlgebraicModularFormsAndSerreWeightsPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: AlgebraicModularFormsAndSerreWeightsPartII

This file documents the status of the AlgebraicModularFormsAndSerreWeightsPartII roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the purely algebraic part of the Fourier-index layer (§1.2) has begun: the normalized matrix action on binary quadratic forms and p-primitivity. Everything geometric has not started: integral Siegel forms, expansions, both Hasse invariants, Hecke and theta operators, and ordinary p-adic forms. The same goes for the formal coefficient operators and the binary-form neighbours.

### Named results

- **Discriminant invariance of the normalized action** ([`discrim_normalizedAction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NormalizedAction.html#TauCeti.BinaryQuadraticForm.discrim_normalizedAction)) — for every invertible M, the form M·Q = (det M)⁻¹ M Q Mᵗ has the same discriminant r²−4mn as Q.
- **Compatibility with the unimodular action** ([`normalizedAction_coe_specialLinearGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NormalizedAction.html#TauCeti.BinaryQuadraticForm.normalizedAction_coe_specialLinearGroup)) — on determinant-one matrices the normalized action is the existing Tau Ceti action of the inverse transpose, so earlier invariance results carry over.
- **Primitivity via reduction** ([`isPPrimitive_iff_map_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Content.html#TauCeti.BinaryQuadraticForm.isPPrimitive_iff_map_ne_zero)) — an integral form is p-primitive exactly when its reduction mod p is a nonzero form, and equivalently when p does not divide its content.

### Notable definitions and infrastructure

- **The normalized change of variables** ([`normalizedAction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NormalizedAction.html#TauCeti.BinaryQuadraticForm.normalizedAction)) is the action that Fourier coefficients of Siegel forms will be covariant for. Its composition law and identity law make it a genuine action, and its coefficient formulas reduce later neighbour and coset computations to evaluating Q on matrix rows.
- **Binary forms as quadratic maps** ([`toQuadraticMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/QuadraticMap.html#TauCeti.BinaryQuadraticForm.toQuadraticMap)) connects the coefficient-triple model to Mathlib's quadratic-map and polar-form API.
- **p-primitivity** ([`IsPPrimitive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Content.html#TauCeti.BinaryQuadraticForm.IsPPrimitive)) is the coefficientwise condition that the later discriminant and neighbour statements are phrased in.

### Roadmap coverage

Layer 1 is partial. In §1.2 the matrix action, the discriminant identity, the SL₂ comparison and the p-primitivity criteria are proved. The admissible index lattice, extension by zero and cone preservation for positive determinant are not. §1.1, §1.3 and §1.4 (integral form modules, component-wise expansions and the integral q-expansion principle) are untouched, because they wait on the integral Siegel compactification and automorphic bundles from supplier roadmaps. Layers 2–9 are untouched. Layers 2–4 and 7–9 need geometric inputs that the roadmap marks as supplier gaps: parahoric Siegel models, rank-one deformations, the BT₁ crystal and the genus-two Igusa tower. Layers 5–6 are formal, but their series rest on the expansions of §1.3.

## The frontier

- **Finish §1.2.** What remains is the admissible index set (semidefinite, with a tame denominator bound prime to p), extension of coefficient functions by zero at inadmissible indices, and the proof that positive-determinant matrices preserve the semidefinite cone while negative ones do not. Everything this needs is already in place.
- **Degree of the determinant-p double coset.** Suggested.lean states, on native carriers, that Γ̄ diag(p,1) Γ̄ has degree e(p+1), with e the tame intersection index. It can be attacked now, independent of the geometry, and feeds §5.2.
- **Formal Siegel series (§5.1).** The covariant formal coefficient modules on which U, Z, V, X₂ and Q₂ act depend on §1.2 and on the coefficient transports of §1.3. A formal-only version needs those transports pinned down first.
- **Integral forms and the q-expansion principle (§§1.1, 1.3–1.4).** These are blocked on the integral toroidal Siegel compactification and its automorphic coefficient sheaves (ShimuraCompactifications, AutomorphicBundles).
- **Hasse geometry (Layers 2–4).** Rank strata, simple Hasse zeros and the secondary Hasse invariant wait on the parahoric Siegel models and the BT₁ crystal inputs named in the roadmap's supplier contracts.
