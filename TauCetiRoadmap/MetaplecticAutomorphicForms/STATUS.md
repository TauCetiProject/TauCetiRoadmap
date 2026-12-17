<!--tauceti-status:v1 {"roadmap":"MetaplecticAutomorphicForms","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.18 over ℝ and ℂ (C∞ vectors are Schwartz functions); an explicit transitivity of Sp(W) on Lagrangians in 0.9a","state":"partial"},{"id":"Layer 1","remaining":"unitary Stone–von Neumann (1.2); oscillator normalizer (1.3); unitary normalization of the intertwiner cocycle in 1.4","state":"partial"},{"id":"Layer 2","remaining":"Hilbert-symbol identities (2.2); real index for general ψ with Fourier identity, and ℂ; Leray cocycle onward (2.4–2.8)","state":"partial"},{"id":"Layer 3","remaining":"mutual centralizers in 3.1 over a local field; 3.2 onward","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"eae39c195538ded7b350cf14a23467fb45c295d277083755ed81f18e668c2674","roadmap":"MetaplecticAutomorphicForms","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: MetaplecticAutomorphicForms

This file documents the status of the MetaplecticAutomorphicForms roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The smooth nonarchimedean theory is in place: smooth Stone–von Neumann holds, its smooth vectors are identified, and Weil's projective action of the symplectic group on the model exists. Two inputs to the metaplectic cover are also ready: the Weil index (nonarchimedean and real) and the Leray form. Several pieces have not begun: unitary Stone–von Neumann, the oscillator normalizer, the Hilbert-symbol identities, the Leray cocycle, the metaplectic cover itself, and Layers 4–8.

### Named results

- **Smooth Stone–von Neumann** — over a nonarchimedean local field with 2 invertible, and for a nontrivial locally constant character ψ with values in a field of characteristic zero, every irreducible smooth representation of the Heisenberg group with central character ψ is isomorphic to the compactly supported Schrödinger model. Its Heisenberg intertwiners are scalars ([`nonempty_equiv_schroedingerCompactlySupported`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Uniqueness/LocalField.html#LinearMap.BilinForm.Nondegenerate.nonempty_equiv_schroedingerCompactlySupported), [Schur's lemma](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Uniqueness/LocalField.html#LinearMap.BilinForm.Nondegenerate.heisenberg_exists_toLinearMap_eq_smul_id_of_isIrreducible)).
- **Weil's projective action** — in the same setting, the symplectic group acts on the smooth model projectively. Each intertwiner line is one-dimensional, and the factor set is unique up to a coboundary ([`exists_isProjectiveRep_isometryGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Uniqueness/Intertwiner.html#LinearMap.BilinForm.Nondegenerate.exists_isProjectiveRep_isometryGroup), [`finrank_intertwiningMap_isometryGroupToMulAut_eq_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Uniqueness/Intertwiner.html#LinearMap.BilinForm.Nondegenerate.finrank_intertwiningMap_isometryGroupToMulAut_eq_one)).
- **Smooth vectors are Schwartz–Bruhat functions** — over a nonarchimedean local field, an Lᵖ class has open stabilizer in the Heisenberg group exactly when it is locally constant with compact support ([`mem_smoothVectors_schroedingerLp_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Smooth/LocalField.html#LinearMap.BilinForm.Nondegenerate.mem_smoothVectors_schroedingerLp_iff)).
- **The Fourier transform of ψ∘Q** — over a nonarchimedean local field, tested against Schwartz–Bruhat functions, it is γ_ψ(Q)|det A|^{−1/2} ψ(−Q(A⁻¹y)). This characterizes the Weil index ([`integral_mul_fourierIntegral_eq_weilIndex_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex/Distribution.html#AddChar.integral_mul_fourierIntegral_eq_weilIndex_mul)). The index is also [multiplicative under orthogonal sums](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex/OrthogonalSum.html#AddChar.weilIndex_orthogonalSum).
- **The real Weil index by signature** — for the standard character on ℝ and a form of signature (p, q), γ(Q) = exp(πi(p − q)/4) ([`Real.weilIndex_eq_exp_sigPos_sub_sigNeg`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WeilIndex/Signature.html#Real.weilIndex_eq_exp_sigPos_sub_sigNeg)).

### Notable definitions and infrastructure

- [`HasCharacterReflexiveSubgroups`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CharacterAnnihilator.html#LinearMap.HasCharacterReflexiveSubgroups) asks a pairing for compact open subgroups that are each other's annihilators under ψ∘B, shrink to zero, and exhaust compact sets. Stone–von Neumann, the projective action and the smooth-vector theorem are all proved abstractly under this hypothesis, and [lattices with their duals](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/CharacterReflexive.html#Submodule.IsFullLattice.isCharacterReflexive) supply it over a local field.
- [`lerayForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.html#LinearMap.BilinForm.lerayForm) is the Leray quadratic form of an arbitrary Lagrangian triple. It is nondegenerate and isometry-invariant, and the Leray cocycle of 2.4 is built from its Weil index.
- [`weilIndex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex.html#AddChar.weilIndex) and [`Real.weilIndex`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WeilIndex/Real.html#Real.weilIndex) are two separate definitions, not yet unified. The real one fixes the character exp(2πit).

### Roadmap coverage

**Layer 0** is partial. Sections 0.1–0.17 are proved. So is 0.9a's [adapted symplectic basis](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Basis.html#LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J_inl_eq) with a [Lagrangian complement](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Complement.html#LinearMap.BilinForm.IsAlt.exists_lagrangianComplement), which the previous report wrongly gave as missing. No result is stated for transitivity of Sp(W) on Lagrangians. In 0.18 the nonarchimedean case is done and the archimedean case is not.

**Layer 1** is partial. Section 1.1 is proved, and so is the smooth part of 1.4. Sections 1.2 and 1.3 are not, nor is the unitary normalization in 1.4.

**Layer 2** is partial. Section 2.1 is done at nonarchimedean places. Over ℝ it covers only the standard character and has no Fourier identity, and ℂ is not covered. Section 2.2 lacks the Hilbert-symbol identities, 2.3 is done, and 2.4–2.8 are untouched.

**Layer 3** is partial: 3.1 lacks only the mutual-centralizer statement over a local field. **Layers 4–8** are untouched.

## The frontier

- **Unitary Stone–von Neumann (1.2)** — a strongly continuous L² model exists, and the Schwartz model now maps into it densely. What remains is the classification of irreducible unitary representations of the real Heisenberg group, and the Hilbert-multiplicity statement.
- **Oscillator normalizer (1.3) and unitary 1.4** — the smooth intertwiner lines and their factor set are in hand. What remains is the circle extension of Sp(W) in the strong operator topology, and norm-one cocycles for unitary intertwiners. This needs 1.2.
- **Weil index and Hilbert symbol (2.2)** — the identities for γ(a, η) and the diagonal formula. These need the Hilbert symbols of QuadraticFormInvariants §6C and, at ℝ, of GlobalQuadraticForms Layer 4. A uniform statement also needs the real index for a general character.
- **Leray cocycle (2.4)** — the Leray form and both Weil indices are ready. The cocycle identity for normalized intertwiners needs the unitary normalizer of 1.3.
- **Layer 0 remainders** — the archimedean 0.18 (C∞ vectors are Schwartz functions with their Fréchet topology), and an explicit transitivity of Sp(W) on Lagrangians.
