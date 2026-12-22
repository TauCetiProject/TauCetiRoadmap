<!--tauceti-status:v1 {"roadmap":"ModularRepresentationCertificates","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the relation-certificate adapter via slLift, exact word evaluation with generator equality, and the scalar lift of a projective pair","state":"untouched"},{"id":"Layer 2","remaining":"central coordinate compatibility (§2.3) and the transported invariant form under an invertible intertwiner","state":"partial"},{"id":"Layer 3","remaining":"diagonal translation witness, integer-lift and width reindexing, intertwiner transport in diagonal coordinates","state":"untouched"},{"id":"Layer 4","remaining":"translation-order semisimplicity and rational exponents, quotient-factorisation kernel containment, relative assembly","state":"untouched"}],"readme_sha":"7613e47ac84cf442a9ffe18630104975f01341bb2ce808a37568a9eb6dec701d","roadmap":"ModularRepresentationCertificates","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: ModularRepresentationCertificates

This file documents the status of the ModularRepresentationCertificates roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The generator-level transport tests of Layer 2 are in place: intertwiners and invariant forms for representations of `SL₂(ℤ)` can be checked on `S` and `T`. Layer 2 is still partial, because central coordinate compatibility has not landed. The relation-certificate adapter of Layer 1, the exponent bookkeeping of Layer 3 and the finite-image and kernel witnesses of Layer 4 have not begun.

### Named results

- **The intertwiner test on `S` and `T`**: a linear map intertwines two representations of `SL₂(ℤ)` exactly when it intertwines the actions of the two generators. This is §2.1 specialised to the modular group ([`Representation.isIntertwiningMap_iff_S_T`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Representation.html#Representation.isIntertwiningMap_iff_S_T)).
- **The invariant-form test on `S` and `T`**: a sesquilinear form is invariant under a representation of `SL₂(ℤ)` exactly when `ρ S` and `ρ T` preserve it. This is the generator-level input §2.2 asks for, with positivity left as a separate witness ([`Representation.isInvariantSesqForm_iff_S_T`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Representation.html#Representation.isInvariantSesqForm_iff_S_T)).
- **The subgroup test on `S` and `T`**: a homomorphism out of `SL₂(ℤ)` takes values in a subgroup exactly when it sends both generators there ([`MonoidHom.range_le_iff_S_T`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/ModularGroup.html#MonoidHom.range_le_iff_S_T)).

### Notable definitions and infrastructure

- **Generating-set tests for any group.** For an arbitrary group with a generating set, equivariance and invariance can be tested on the generators. The tests cover intertwiners ([`Representation.isIntertwiningMap_iff_of_closure_eq_top`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining.html#Representation.isIntertwiningMap_iff_of_closure_eq_top)), sesquilinear forms ([`Representation.isInvariantSesqForm_iff_of_closure_eq_top`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/InvariantForm/Hermitian.html#Representation.isInvariantSesqForm_iff_of_closure_eq_top)) and bilinear forms. The modular-group tests above are specialisations of these, as the README prescribes.
- **The native presentation of `SL₂(ℤ)`.** The roadmap's Layer 1 adapter is meant to consume [`TauCeti.ModularGroup.slLift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/SpecialLinearPresentation.html#TauCeti.ModularGroup.slLift), the universal property of `⟨s, r | s⁴, s² r⁻³⟩`, which is already in place.
- **Semisimplicity from finite order.** An endomorphism with `f ^ n = 1`, where `n` is invertible, is semisimple ([`Module.End.isSemisimple_of_pow_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/FiniteOrder.html#Module.End.isSemisimple_of_pow_eq_one)). This is the general ingredient §4.1 needs for a translation-order witness, though it has not yet been applied to `ρ(t)`.

### Roadmap coverage

Layer 2 is partial. For §2.1, generator-level intertwining holds both for any generating set and for `S, T`. For §2.2, generator-level form invariance is likewise in place. The tree index shows no transported-form statement for `Q' = (P⁻¹)* Q P⁻¹`. For §2.3, nothing realises the inclusion-matrix equations `AJ = J A_U`, `BJ = J B_U`, `A²J = (-1)^k J`. Layers 1, 3 and 4 are untouched. The index has no adapter from relation witnesses to a representation, no word evaluator, no scalar lift of a projective pair, no diagonal translation witness or exponent reindexing, and no quotient-factorisation or kernel-containment certificate.

## The frontier

- **Relation-certificate adapter (§1.1)**: package invertible `A, B` with `A⁴ = I` and `(AB)³ = A²` as a representation of `SL₂(ℤ)` sending `S ↦ A`, `T ↦ B`, by way of `slLift`. Recover `B` from `S⁻¹R`. Everything downstream is stated for such certified pairs.
- **Exact word evaluation and generator equality (§1.2)**: identify the evaluation of a word in `A^{±1}, B^{±1}` with `ρ` of the group word, and conclude that two certified representations are equal from equality on `A` and `B`.
- **Central coordinate compatibility (§2.3)**: the finite equations certifying that a subspace with a specified basis is stable and that `A²` acts on it by `(-1)^k`. The value-span identification it feeds belongs to VectorValuedModularFunctions §1.2.
- **Scalar lift of a projective pair (§1.3)**: from `A⁴ = aI`, `(AB)³ = bA²` and supplied `λ⁴a = 1`, `λμ³b = 1`, build the representation for `(λA, μB)` with central matrix `λ²A²`. Only §1.1 is needed, and this is elementary.
- **Translation-order and kernel witnesses (§§4.1–4.2)**: show that finite order of `B` gives semisimplicity and rational exponents, using the general finite-order result above. Show that a supplied representation of `SL₂(ℤ/Lℤ)` matching `A, B` gives `Γ(L) ≤ ker ρ`. This depends on §1.2.
