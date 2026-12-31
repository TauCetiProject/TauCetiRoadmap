<!--tauceti-status:v1 {"roadmap":"HomogeneousBorelWeilBott","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.7, 0.9; schemes form of §0.2; pairing compatibilities in §0.3; most of §§0.4, 0.6, 0.8, 0.10; §0.11 over a base","state":"partial"},{"id":"Layer 1","remaining":"§1.1 direct images by degree, degree of ω, rank-two models; §§1.2–1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d3d15da8a95be47504d174d2e1d0b992d20840e9f4351bb0c7b9b9b1ff27e21e","roadmap":"HomogeneousBorelWeilBott","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: HomogeneousBorelWeilBott

This file documents the status of the HomogeneousBorelWeilBott roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. Direct images on a flat cover (§0.1) and base change for flat complexes (§0.5) are done, and most other sections have first pieces. Layer 1 has its definitions and the theory of fibre degree, but none of its direct-image results and nothing from §§1.2–1.6. Nothing yet exists for associated modules, flag bundles of a torsor or any form of Bott's theorem.

### Named results

- **Cohomology and base change for flat complexes** — take a bounded-above complex of `R`-modules whose terms and homology are flat above degree `i`. Its homology in degree `i` commutes with base change to every `R`-algebra ([`CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/FlatQuotient.html#CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE)). It also commutes with [tensoring with any module](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Tensor/FlatHomology.html#CochainComplex.isIso_homologyTensorToHomology_of_flat_homology_of_isStrictlyLE).
- **Base change for higher direct images with flat later direct images** — take `f` quasi-compact with affine diagonal and `M` quasi-coherent and flat over the base. The formation of `R^q f_*M` commutes with every base change once the later direct images are flat ([`HigherDirectImageCommutesWithBaseChange.of_flat_sections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/FlatHigherCohomology.html#AlgebraicGeometry.Scheme.Hom.HigherDirectImageCommutesWithBaseChange.of_flat_sections)).
- **The fibrewise criterion for fibre degree** — a line bundle on a fibration by projective lines has fibre degree `d` exactly when it has degree `d` on every fibre `ℙ¹_K` over a field ([`hasFiberDegree_iff_forall_eulerDegree_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/FiberDegree.html#TauCeti.AlgebraicGeometry.hasFiberDegree_iff_forall_eulerDegree_eq)). As a result, [one fpqc cover serves finitely many line bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/FiberDegree.html#TauCeti.AlgebraicGeometry.HasFiberDegree.exists_common_charts).
- **One nonzero row** — suppose `F` sends injectives to `G`-acyclic objects and `R^q F(A) = 0` for `q ≠ a`. Then `R^{n+a}(G ∘ F)(A) ≅ R^n G(R^a F(A))`, naturally in `A` ([`rightDerivedCompObjIsoOfOneRow`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Comp/OneRow.html#CategoryTheory.Functor.rightDerivedCompObjIsoOfOneRow)). This is the abstract half of §0.2.
- **Equivariant descent along a torsor** — for a `G`-torsor `X → S` in a topology contained in the fpqc topology, pullback is an equivalence from quasi-coherent sheaves on `S` to `G`-linearized quasi-coherent sheaves on `X` ([`LinearizedQuasicoherentSheaf.isEquivalence_invariantPullback_of_isTorsor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization/Descent.html#TauCeti.SchemeAction.LinearizedQuasicoherentSheaf.isEquivalence_invariantPullback_of_isTorsor)).

### Notable definitions and infrastructure

- **Fibrations by projective lines and fibre degree** — [`IsProjectiveLineFibration`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/Basic.html#TauCeti.AlgebraicGeometry.IsProjectiveLineFibration) and [`HasFiberDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/Basic.html#TauCeti.AlgebraicGeometry.HasFiberDegree) are defined through flat affine charts covering the base in the fpqc topology. Fibre degrees [add under tensor products](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/FiberDegree.html#TauCeti.AlgebraicGeometry.HasFiberDegree.tensorObj) and change sign under duals.
- **The pairing on direct images** — [`higherDirectImagePairing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Pairing/Basic.html#AlgebraicGeometry.Scheme.Hom.higherDirectImagePairing) turns `M ⊗ N → K` into `f_*M ⊗ R^q f_*N → R^q f_*K`. The duality of §1.3 is to be built from it and [its transpose](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Transpose.html#AlgebraicGeometry.Scheme.Hom.higherDirectImageTranspose).
- **Linearized modules as a symmetric monoidal, preadditive category** — [`LinearizedModules.symmetricCategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization/Monoidal.html#TauCeti.SchemeAction.LinearizedModules.symmetricCategory) gives tensor products of linearized sheaves.

### Roadmap coverage

Layer 0 is partial. §0.1 ([vanishing on a flat cover](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/Fpqc.html#AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_iff_of_flat_of_jointlySurjective) and its companions) and §0.5 are done. The other sections stand as follows:
- §0.2 has only the abstract one-row isomorphism.
- §0.3 has the pairing, its transpose and a base-change identity on sections. Its compatibilities with connecting maps and the projection formula are missing.
- §0.4 has the restriction sequence of a closed immersion and the [conormal isomorphism for a quasi-compact section](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Relative/Conormal.html#AlgebraicGeometry.Scheme.Hom.isIso_conormalMap_of_comp_eq_id). It has no residue sequence, nothing on the diagonal and no connecting map of a section.
- §0.6 has descent along a torsor, linearized differentials and tensor products. Duals, pullbacks along equivariant maps and direct images are missing.
- §0.8 has the derived tensor identity.
- §0.10 has the reflection formula.
- §0.11 has the free and field cases of the copairing and the factorial criterion.

The index has nothing for §0.7 or §0.9.

Layer 1 is partial. §1.1 has the definitions, base change, the fibrewise criterion, common charts, additivity, duals and uniqueness of fibre degree. It does not have the degree of `ω`, the direct images by degree, vanishing for `q ≥ 2` or the rank-two models. §§1.2–1.6 are absent. Layers 2–7 are untouched.

## The frontier

- **Direct images on a `ℙ¹`-fibration (§1.1).** What remains is `p_*L` and `R¹p_*L` by fibre degree with base change, `R^q p_*F = 0` for `q ≥ 2`, and `ω` of degree `−2`. The common charts and §0.1 give the descent step.
- **One nonzero row for schemes (§0.2).** What remains is `R^{n+a}(gp)_*M ≅ R^n g_*(R^a p_*M)` and its compatibility with base change.
- **Compatibilities of the pairing (§0.3).** The pairing exists. What remains is its agreement with multiplication of sections for `q = 0`, its naturality, and its compatibility with connecting maps and the projection formula. §1.3 needs these.
- **The rest of §0.4.** What remains is the residue sequence, the diagonal of a smooth relative curve, and the connecting map `s^*E → R¹f_*(E ⊗ J)` with its isomorphism criterion.
- **Linearized direct images (§0.6).** Tensor products are in place. What remains is duals, pullbacks along equivariant maps, and the linearization of `R^q p_*F`.
