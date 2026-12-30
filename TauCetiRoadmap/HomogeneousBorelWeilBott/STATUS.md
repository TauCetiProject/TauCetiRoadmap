<!--tauceti-status:v1 {"roadmap":"HomogeneousBorelWeilBott","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.7, 0.9; schemes form of §0.2; the pairing of §0.3; most of §§0.4, 0.6, 0.8, 0.10; §0.11 over a base","state":"partial"},{"id":"Layer 1","remaining":"§1.1 fiber criterion, degree arithmetic and direct images; §§1.2–1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"f320c8dee24fbafd56e45dbadc8c5ce3a987212be106d7836e6fc97c1d37a0e0","roadmap":"HomogeneousBorelWeilBott","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: HomogeneousBorelWeilBott

This file documents the status of the HomogeneousBorelWeilBott roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. Direct images on a flat cover (§0.1) and base change for flat complexes (§0.5) are done, and most other sections have first pieces. Layer 1 has its definitions, fibrations by projective lines and fiber degree, but none of its theorems. Nothing yet exists for associated modules, flag bundles of a torsor or any form of Bott's theorem.

### Named results

- **Cohomology and base change for flat complexes** — take a bounded-above complex of `R`-modules whose terms and homology are flat above degree `i`. Its homology in degree `i` commutes with base change to every `R`-algebra ([`CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/FlatQuotient.html#CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE)).
- **Base change for higher direct images with flat later direct images** — take `f` quasi-compact with affine diagonal and `M` quasi-coherent and flat over the base. Then the formation of `R^q f_*M` commutes with every base change once the later direct images are flat ([`HigherDirectImageCommutesWithBaseChange.of_flat_sections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/FlatHigherCohomology.html#AlgebraicGeometry.Scheme.Hom.HigherDirectImageCommutesWithBaseChange.of_flat_sections)).
- **Vanishing of direct images on a flat cover** — a higher direct image along a quasi-compact quasi-separated morphism vanishes exactly when it vanishes after flat base change to a jointly surjective family ([`isZero_higherDirectImage_iff_of_flat_of_jointlySurjective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/Fpqc.html#AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_iff_of_flat_of_jointlySurjective)). With its companions, it covers §0.1.
- **One nonzero row** — suppose `F` sends injectives to `G`-acyclic objects and `R^q F(A) = 0` for `q ≠ a`. Then `R^{n+a}(G ∘ F)(A) ≅ R^n G(R^a F(A))`, naturally in `A` ([`rightDerivedCompObjIsoOfOneRow`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Comp/OneRow.html#CategoryTheory.Functor.rightDerivedCompObjIsoOfOneRow)), and [the composite vanishes in degrees below `a`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Comp/Vanishing.html#CategoryTheory.Functor.isZero_rightDerived_comp_obj_of_lt). This is the abstract half of §0.2.
- **Equivariant descent along a torsor** — for a `G`-torsor `X → S` in a topology contained in the fpqc topology, pullback is an equivalence from quasi-coherent sheaves on `S` to `G`-linearized quasi-coherent sheaves on `X` ([`LinearizedQuasicoherentSheaf.isEquivalence_invariantPullback_of_isTorsor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization/Descent.html#TauCeti.SchemeAction.LinearizedQuasicoherentSheaf.isEquivalence_invariantPullback_of_isTorsor)). Versions for finite locally free and invertible sheaves exist too.

### Notable definitions and infrastructure

- **Fibrations by projective lines** — [`IsProjectiveLineFibration`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/Basic.html#TauCeti.AlgebraicGeometry.IsProjectiveLineFibration) asks for flat affine charts, on which the morphism becomes `ℙ¹_R`, that cover the base in the fpqc topology. [`HasFiberDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveLineFibration/Basic.html#TauCeti.AlgebraicGeometry.HasFiberDegree) asks for such charts on which the line bundle becomes `𝒪(d)`. Both are stable under base change, and the fibration is proper and smooth of relative dimension one.
- **The restriction sequence of a closed immersion** — `E ⊗ J → E → i_*i^*E` is exact, and short exact when multiplication by `J` is a monomorphism ([`shortExact_tensorKerSequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Tensor/Restriction.html#AlgebraicGeometry.Scheme.Hom.shortExact_tensorKerSequence)).
- **The transpose of a pairing on higher direct images** — a pairing `f^*E ⊗ A → L` gives `R^q f_*A → E^∨ ⊗ R^q f_*L` ([`higherDirectImageTranspose`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Transpose.html#AlgebraicGeometry.Scheme.Hom.higherDirectImageTranspose)).

### Roadmap coverage

Layer 0 is partial. §§0.1 and 0.5 are done.
- §0.2 has the abstract one-row isomorphism, not yet the form for schemes.
- §0.3 has the transpose and [multiplication by a section under a pairing](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Tensor/Sections.html#AlgebraicGeometry.Scheme.Modules.Hom.sectionMul).
- §0.4 has the restriction sequence and [the conormal map `s^*I → s^*Ω`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Relative/Conormal.html#AlgebraicGeometry.Scheme.Hom.conormalMap). The index has no proof that it is an isomorphism, no residue sequence and nothing on the diagonal.
- §0.6 has linearized modules and descent along a torsor.
- §0.8 has the derived tensor identity ([`BialgHom.rightDerivedInducedTensorLeftIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Induced/TensorIdentity/Derived.html#BialgHom.rightDerivedInducedTensorLeftIso)).
- §0.10 has the reflection formula ([`RootPairing.latticeDotAction_ofIdx_eq_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/DotAction/Lattice.html#RootPairing.latticeDotAction_ofIdx_eq_sub)). The index has no count of `ℓ(w)` by the negative `n_β`.
- §0.11 has the free and field cases of the copairing. It also has [the factorial criterion](https://taucetiproject.org/docs/TauCeti/Data/Nat/Choose/IsUnit.html#Nat.forall_isUnit_natCast_choose_iff_isUnit_factorial) for units, with a prime-characteristic form.

The index has nothing for §0.7 (quotients of torsors) or §0.9 (parabolic subgroups over `ℤ`). Layer 1 is partial: only the definitions and base-change part of §1.1 exist, and §§1.2–1.6 (trace, duality, `θ_L`, reflection) are absent. Layers 2–7 are untouched.

## The frontier

- **The rest of §1.1.** Still needed: the fiber criterion, additivity and duals of fiber degree, the degree `−2` of `ω`, and the direct images of a line bundle by degree, including `R^q p_*F = 0` for `q ≥ 2`. §0.1 provides the descent step.
- **One nonzero row for schemes (§0.2).** The abstract isomorphism is available. What remains is `R^{n+a}(gp)_*M ≅ R^n g_*(R^a p_*M)` and its compatibility with base change.
- **The pairing on direct images (§0.3).** Multiplication by a section and its pullback exist. What remains is the pairing itself and its compatibilities.
- **The connecting map of a section (§0.4).** The restriction sequence and connecting maps for cohomology over an open are in place. What remains is `s^*E → R¹f_*(E ⊗ J)`, its isomorphism criterion and its base change.
- **Linearized direct images (§0.6).** What remains is the linearization of `R^q p_*F` and the operations on linearized modules: pullbacks, tensor products and duals.
