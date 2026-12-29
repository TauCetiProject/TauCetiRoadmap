<!--tauceti-status:v1 {"roadmap":"HomogeneousBorelWeilBott","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.2–0.4, 0.6, 0.7, 0.9, 0.10; derived induction (§0.8) beyond the tensor identity; the copairing of §0.11 over a base","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"afac66ea3f640396667b4c547f5ba604e062bf2a5c50e32e23e657a8a295c09f","roadmap":"HomogeneousBorelWeilBott","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: HomogeneousBorelWeilBott

This file documents the status of the HomogeneousBorelWeilBott roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its start. Layer 0 has two of its eleven sections in place: direct images on a flat cover (§0.1) and base change for complexes of flat modules (§0.5). The rest of Layer 0 and every geometric layer, from `ℙ¹`-fibrations through Bott's theorem to small weights, have not begun.

### Named results

- **Cohomology and base change for flat complexes** — if a bounded-above complex of `R`-modules has flat terms and flat homology above degree `i`, its homology in degree `i` commutes with base change to every `R`-algebra ([`CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/FlatQuotient.html#CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE)). This is the first item of §0.5.
- **Base change for sheaf cohomology with flat higher cohomology** — for a quasi-coherent module, flat over `R`, on a quasi-compact `R`-scheme with affine diagonal, `H^i` commutes with base change when every `H^j` with `j > i` is flat ([`TauCeti.AlgebraicGeometry.bijective_cohomologyBaseChange_of_flat_cohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/BaseChange/FlatHigherCohomology.html#TauCeti.AlgebraicGeometry.bijective_cohomologyBaseChange_of_flat_cohomology)). This is the second item of §0.5, and §5.4 will use it to descend Bott's theorem to groups that are not split.
- **Vanishing of direct images on a flat cover** — a higher direct image along a quasi-compact quasi-separated morphism vanishes exactly when it vanishes after flat base change to a jointly surjective family ([`AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_iff_of_flat_of_jointlySurjective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/Fpqc.html#AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_iff_of_flat_of_jointlySurjective)). With its companions for finite local freeness and for [commutation with base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/BaseChange/Fpqc.html#AlgebraicGeometry.Scheme.Hom.higherDirectImageCommutesWithBaseChange_iff_of_flat_of_jointlySurjective), this covers §0.1, the descent step for `ℙ¹`-fibrations.

### Notable definitions and infrastructure

- **Flatness of the Čech complex** — when the stalks are flat over `R`, the ordered Čech complex of a finite cover with affine intersections consists of flat modules ([`TauCeti.AlgebraicGeometry.flat_orderedCechComplex_X_of_flat_stalk`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Cech/Flat.html#TauCeti.AlgebraicGeometry.flat_orderedCechComplex_X_of_flat_stalk)). This turns the algebraic statement of §0.5 into the geometric one.
- **The derived tensor identity for induction** — `Rⁿ ind(V) ⊗ X ≅ Rⁿ ind(X ⊗ V)` ([`BialgHom.rightDerivedInducedTensorLeftIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Induced/TensorIdentity/Derived.html#BialgHom.rightDerivedInducedTensorLeftIso)), one ingredient of §0.8.
- **Symmetric tensors versus symmetric powers** — for a free module of rank two, the map from symmetric tensors to the symmetric power is bijective exactly when the binomial coefficients are units ([`TensorPower.symmetricTensorsToSymmetricPower_bijective_iff_isUnit_choose`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorPower/Symmetric/Comparison.html#TensorPower.symmetricTensorsToSymmetricPower_bijective_iff_isUnit_choose)). This is the free case of the criterion in §0.11.

### Roadmap coverage

Layer 0 is partial. §§0.1 and 0.5 are done. §§0.8 and 0.11 have pieces: the derived tensor identity, and the binomial criterion for a free rank-two module. A search of the index found nothing for the remaining sections, so they are open: one nonzero row for schemes (§0.2), the pairings (§0.3), the diagonal of a relative curve (§0.4), linearized direct images (§0.6), quotients of torsors (§0.7), parabolic subgroups over `ℤ` (§0.9) and the steps of the ρ-shifted dot action (§0.10). Layers 1–7 are untouched. The index has no `ℙ¹`-fibrations with fiber degree, trace or `θ_L`, no direct images of associated modules, no flag bundles of a torsor and no form of Bott's theorem.

## The frontier

- **One nonzero row (§0.2).** The abstract comparison `rightDerivedCompObjIsoOfRightAcyclic` is already a supplier, so what remains is the shifted statement for `R^{n+a}(gp)_*` and its compatibility with base change.
- **`ℙ¹`-fibrations and fiber degree (§1.1).** Needs the definition, the fiber criterion and the direct images of `𝒪(d)`. §0.1 now supplies the descent step, and the projective-bundle formula is a supplier.
- **The binary copairing over a base (§0.11).** The free and field cases exist. What remains is the converse over every ring for `binaryFormDual`, the bundle version of `c_d`, and the factorial criterion.
- **Quotients of a torsor by a subgroup (§0.7).** Uniqueness, sections, local form and existence of `𝒫/H` as a scheme. The quotient-torsor results for `G` itself are suppliers.
- **The remaining item of §0.5.** The algebraic statement is proved for base change to `R`-algebras. The form with an arbitrary coefficient module `M` is not stated separately.
