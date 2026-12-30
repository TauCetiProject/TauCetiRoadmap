<!--tauceti-status:v1 {"roadmap":"Resultants","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"minimal complexes and the homotopy-equivalence criterion (§0.5), contractions (§0.1), split Koszul resolution (§0.2), assembly (§0.3), explicit differential (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"pullback and direct-sum compatibility of K(s), annihilation of homology, the incidence scheme (§1.2), Koszul-regularity (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"f31683061d4237cb150f34be48622c325c64a00552b7b43f98bdfb0f16d23f4a","roadmap":"Resultants","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: Resultants

This file documents the status of the Resultants roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has been started. Layers 0 and 1 are partly in place. Most of that is Tau Ceti infrastructure the roadmap builds on. The one step written for it is graded extension of scalars in stages. Layers 2, 3 and 4 have not begun: the Čech model, Eagon–Northcott complexes and resultant divisors.

### Named results

- **Extension of scalars in stages, and recovery from the fibre**: extending graded scalars along `A → B → C` agrees naturally with extending along the composite ([`extendScalarsCompIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/ExtendScalars/Comp.html#TauCeti.GradedModuleCat.extendScalarsCompIso)). For an augmentation splitting `k → A`, the fibre of `A ⊗_k Q` is naturally `Q` ([`fiberExtendScalarsIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/ExtendScalars/Comp.html#TauCeti.GradedModuleCat.fiberExtendScalarsIso)). This is the second statement of §0.5.
- **Uniqueness of minimal graded projective resolutions**: two minimal graded projective resolutions with bounded-below terms are isomorphic ([`IsMinimal.isoOfMinimal`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/MinimalResolution.html#TauCeti.GradedProjectiveResolution.IsMinimal.isoOfMinimal)). This is the resolution case of §0.5's criterion for minimal complexes.
- **Koszul resolutions of sheaves from an affine cover**: if the Koszul complex of `φ : M → 𝒪_X` is exact on an affine cover and `M → 𝒪_X → N → 0` is exact there, then the complex resolves `N` ([`quasiIso_koszulComplex_augmentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/KoszulComplex/Basic.html#AlgebraicGeometry.Scheme.Modules.quasiIso_koszulComplex_augmentation)).
- **Acyclicity of the Koszul complex of a surjection**: the Koszul complex of a map of sheaves of modules `φ : M → R` is acyclic exactly when `φ` is an epimorphism ([`acyclic_koszulComplex_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Sheaf/KoszulComplex/Exact.html#SheafOfModules.acyclic_koszulComplex_iff)). This is the global form of the exactness statement in §1.1.

### Notable definitions and infrastructure

- **The Koszul complex of a cosection** on a scheme, `⋯ → ⋀²M → M → 𝒪_X` ([`koszulComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/KoszulComplex/Basic.html#AlgebraicGeometry.Scheme.Modules.koszulComplex)). On sections it agrees with the Koszul complex of the induced linear form. It is the object `K(σ)` that Layers 1 and 2 pull back and push forward.
- **Special contractions and the perturbation lemma** ([`SpecialContraction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Contraction/Basic.html#TauCeti.SpecialContraction), [`perturb`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Contraction/Perturbation.html#TauCeti.LinearSpecialContraction.perturb)). With the finite-sum form for strictly triangular perturbations, these are the tools §0.4 names for the explicit differential `Σ (−1)^ℓ π d_h (h d_h)^ℓ ι`.
- **Graded extension of scalars** ([`extendScalars`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/ExtendScalars/Basic.html#TauCeti.GradedModuleCat.extendScalars)), now with the identity and composition isomorphisms. §0.5 and §2.4 use it to read off the terms of a minimal complex from `F_i ⊗_A R`.

### Roadmap coverage

Layer 0 is partial. In §0.5 the stages-and-fibre statement is done. The homotopy-equivalence criterion is available only for minimal resolutions, through the lemma that an endomorphism congruent to the identity modulo `A_+` is an isomorphism. No general notion of a minimal complex has been found. Several §0 statements are not in the index: the contraction onto projective cohomology (§0.1), the Koszul resolution of a split quotient (§0.2), assembly from strands (§0.3) and the explicit differential (§0.4). The building blocks for each of them are in the index. Layer 1 is partial. The Koszul complex of a cosection exists, together with its sections and its exactness and resolution criteria. Not found in the index: its compatibility with pullback, the isomorphism `K(s + s') ≅ K(s) ⊗ K(s')`, the annihilation of homology by `s(ℰ)`, the incidence scheme (§1.2) and Koszul-regularity (§1.3). Layers 2, 3 and 4 are untouched. Searches for the Čech model, the Eagon–Northcott terms and complex, and the determinant of a generically exact complex found nothing.

## The frontier

- **Minimal complexes (§0.5)**: define minimality `d(F) ⊆ A_+F` for complexes of graded modules. Then prove that a homotopy equivalence of bounded-below minimal complexes is an isomorphism, that `F ⊗_A R` has zero differential, and that negative terms vanish. The key lemma, [`isIso_of_sub_id_mem_positive_smul_top`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/Reduction.html#TauCeti.GradedModuleCat.isIso_of_sub_id_mem_positive_smul_top), is already there.
- **The Koszul resolution of a split quotient (§0.2)**: show that `Sym M ⊗ ⋀^• N` resolves `Sym Q` for flat `N`, with exact strands. The free case should follow from [`exactAt_of_isWeaklyRegular`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/Regular.html#TauCeti.koszulComplex.exactAt_of_isWeaklyRegular) and the regularity of the variables.
- **Contractions onto projective cohomology (§0.1)**: [`exists_homotopyEquiv_d_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Split.html#HomologicalComplex.exists_homotopyEquiv_d_eq_zero) gives a homotopy equivalence to a complex with zero differential when the cycles and homology split. What remains is the special-contraction form over `R`, and the quasi-isomorphism from cohomology when only the cohomology is projective.
- **Finishing the Koszul complex of a cosection (§1.1)**: still needed are compatibility with pullback along maps of schemes, the direct-sum isomorphism and the annihilation of homology by `s(ℰ)`. After that comes the incidence scheme `Z = 𝕍(coker σ)` of §1.2.
- **Assembly and the explicit differential (§§0.3–0.4)**: these are the two routes to the minimal complex `F(σ, W)` of §2.4, and nothing in Layer 2 can be stated without one of them.
