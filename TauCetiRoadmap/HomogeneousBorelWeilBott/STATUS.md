<!--tauceti-status:v1 {"roadmap":"HomogeneousBorelWeilBott","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.2, 0.6, 0.7, 0.9; most of §§0.3, 0.4, 0.8 and 0.10; §0.11 over a base","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"f320c8dee24fbafd56e45dbadc8c5ce3a987212be106d7836e6fc97c1d37a0e0","roadmap":"HomogeneousBorelWeilBott","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: HomogeneousBorelWeilBott

This file documents the status of the HomogeneousBorelWeilBott roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is all in Layer 0. Direct images on a flat cover (§0.1) and base change for flat complexes (§0.5) are done, and §0.5 now also holds for higher direct images. Several other Layer 0 sections have first pieces. No geometric layer has begun: nothing exists yet for `ℙ¹`-fibrations, flag bundles of a torsor or any form of Bott's theorem.

### Named results

- **Cohomology and base change for flat complexes** — take a bounded-above complex of `R`-modules whose terms and homology are flat above degree `i`. Its homology in degree `i` then commutes with base change to every `R`-algebra ([`CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/FlatQuotient.html#CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE)). This is the first item of §0.5.
- **Base change for higher direct images with flat later direct images** — take `f` quasi-compact with affine diagonal and `M` quasi-coherent and flat over the base. The formation of `R^q f_*M` commutes with every base change once the later direct images are flat ([`HigherDirectImageCommutesWithBaseChange.of_flat_sections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/FlatHigherCohomology.html#AlgebraicGeometry.Scheme.Hom.HigherDirectImageCommutesWithBaseChange.of_flat_sections)). It is the relative form of [the statement for `H^i` over a ring](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/BaseChange/FlatHigherCohomology.html#TauCeti.AlgebraicGeometry.bijective_cohomologyBaseChange_of_flat_cohomology), the second item of §0.5, which §5.4 needs.
- **Vanishing of direct images on a flat cover** — a higher direct image along a quasi-compact quasi-separated morphism vanishes exactly when it vanishes after flat base change to a jointly surjective family ([`isZero_higherDirectImage_iff_of_flat_of_jointlySurjective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/Fpqc.html#AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_iff_of_flat_of_jointlySurjective)). With its companions for local freeness and base change, it covers §0.1.
- **The projection formula for a closed immersion** — for modules `M` on the base and `N` on the subscheme, `M ⊗ i_*N → i_*(i^*M ⊗ N)` is an isomorphism ([`isIso_tensorPushforwardHom_of_isClosedImmersion`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Tensor/Restriction.html#AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom_of_isClosedImmersion)).

### Notable definitions and infrastructure

- **The restriction sequence of a closed immersion** — `E ⊗ J → E → i_*i^*E` is exact. It is short exact when multiplication by the ideal `J` is a monomorphism ([`shortExact_tensorKerSequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Tensor/Restriction.html#AlgebraicGeometry.Scheme.Hom.shortExact_tensorKerSequence)).
- **The transpose of a pairing on higher direct images** — a pairing `f^*E ⊗ A → L` gives `R^q f_*A → E^∨ ⊗ R^q f_*L` ([`higherDirectImageTranspose`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Transpose.html#AlgebraicGeometry.Scheme.Hom.higherDirectImageTranspose)). This is the transpose that §0.3 asks for.
- **The derived tensor identity for induction** — `Rⁿ ind(V) ⊗ X ≅ Rⁿ ind(X ⊗ V)` ([`BialgHom.rightDerivedInducedTensorLeftIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Induced/TensorIdentity/Derived.html#BialgHom.rightDerivedInducedTensorLeftIso)), one ingredient of §0.8.

### Roadmap coverage

Layer 0 is partial. §§0.1 and 0.5 are done, and only the form of §0.5 with an arbitrary coefficient module `M` is not stated separately. Five sections have pieces:

- §0.3 has the transpose of a pairing.
- §0.4 has the restriction sequence of a closed immersion.
- §0.8 has the derived tensor identity.
- §0.10 has the reflection formula `s_β • λ = λ − n_β(λ)β` ([`RootPairing.latticeDotAction_ofIdx_eq_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/DotAction/Lattice.html#RootPairing.latticeDotAction_ofIdx_eq_sub)), plus the existence of a dot translate that is either dominant or on a wall. The search found no count of `ℓ(w)` by the negative `n_β`, and no bookkeeping for `Φ(s_α • λ)`.
- §0.11 has the binomial criterion for a free module of rank two.

A search of the index found nothing for §0.2 (one nonzero row), §0.6 (linearized direct images), §0.7 (quotients of torsors) or §0.9 (parabolic subgroups over `ℤ`). Layers 1–7 are untouched. The index has no `ℙ¹`-fibration, fiber degree, trace or `θ_L`. It also has no direct images of associated modules, no flag bundle of a torsor and no form of Bott's theorem.

## The frontier

- **The connecting map of a section (§0.4).** The sequence `0 → E ⊗ J → E → s_*s^*E → 0` is now available. What remains is the map `s^*E → R¹f_*(E ⊗ J)`, its isomorphism criterion when `f_*E = R¹f_*E = 0`, and its base change. The Cartier, residue-sequence and diagonal items of §0.4 are also open.
- **One nonzero row (§0.2).** The abstract comparison `rightDerivedCompObjIsoOfRightAcyclic` is a supplier, and its naturality in exact functors was just added. What remains is the shifted statement for `R^{n+a}(gp)_*` and its compatibility with base change.
- **The pairing on direct images (§0.3).** The transpose exists. What remains is the pairing `f_*M ⊗ R^q f_*N → R^q f_*K` itself, with its naturality, its base change and its compatibility with connecting maps.
- **`ℙ¹`-fibrations and fiber degree (§1.1).** This needs the definition, the fiber criterion and the direct images of a line bundle of given degree. §0.1 already provides the descent step.
- **The binary copairing over a base (§0.11).** The free and field cases exist. What remains is the converse for `binaryFormDual` over every ring, the bundle version of `c_d` and the factorial criterion.
