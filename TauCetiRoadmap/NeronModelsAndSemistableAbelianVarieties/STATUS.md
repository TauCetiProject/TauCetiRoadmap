<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"local existence by smoothening (1.7), abelian schemes as Néron models (1.8), Dedekind gluing (1.9), the differential lattice (1.11)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything geometric: character lattices, the integral monodromy pairing, the component group as cokernel, Grothendieck's pairing","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4f4a83b7a561f893b604548c51675ff022632cc344867a947a70f374ea927d8f","roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: NeronModelsAndSemistableAbelianVarieties

This file documents the status of the NeronModelsAndSemistableAbelianVarieties roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The formal part of Layer 1 is done. It covers the mapping property, marked models, uniqueness, extension of morphisms, the group law, weak models and smooth base change, all for an arbitrary morphism `j : η → S`. Existence of Néron models for abelian varieties has not been proved, and the lattice-level part of Layer 4 is the only work beyond Layer 1. Layers 2, 3, 5 and 6 have not begun.

### Named results

- **Uniqueness of marked Néron models** — two Néron models of the same generic object are related by exactly one isomorphism compatible with their markings ([`Neron.NeronModel.existsUnique_iso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso); Bosch–Lütkebohmert–Raynaud §1.2, Proposition 2(a)).
- **The group law on a Néron model** — a Néron model of a group object carries exactly one group structure for which the marking is a homomorphism. The structure is commutative when the generic group is, and homomorphisms extend to homomorphisms of models ([`Neron.NeronModel.existsUnique_grpObj_isMonHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/GroupLaw.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_grpObj_isMonHom)).
- **Smooth base change of Néron models** — the mapping property, and with it the marked Néron model, survives base change along any smooth `S' → S`. This is more general than the étale case asked for in §1.10 ([`Neron.NeronModel.baseChange`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/BaseChange.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange)).
- **Split tori have no finite-type Néron model** — over the fraction field of a domain that is not a field, a positive-rank split torus admits no finite-type marked model. This is the failure of boundedness that limits existence to abelian varieties ([`Neron.isEmpty_model_splitTorus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Boundedness.html#TauCeti.AlgebraicGeometry.Neron.isEmpty_model_splitTorus)).
- **Perfectness of the discriminant pairing** — for a nondegenerate integral pairing of reflexive `ℤ`-modules, the `ℚ/ℤ`-valued pairing between the two cokernels is perfect. This is the lattice half of Grothendieck's pairing in §4.6 ([`LatticePairing.bijective_discriminantPairing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LatticePairing/Discriminant.html#TauCeti.LatticePairing.bijective_discriminantPairing)).

### Notable definitions and infrastructure

- **Models for a class of test morphisms.** [`Neron.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.Model) packages a marked smooth, separated, quasi-compact model whose mapping property is tested against a chosen class of test morphisms. Néron models (smooth tests) and weak Néron models (étale tests) are special cases of it, so extension, uniqueness and comparison lemmas are proved once and shared.
- **Locality on the base.** The [Néron mapping property is local on `S`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/OpenCover.html#TauCeti.AlgebraicGeometry.Neron.neronMappingProperty_iff_of_openCover) for an open cover. This is the step that will let local models glue over a Dedekind scheme in §1.9.
- **Blowups and dilatations.** The universal property of [affine dilatations](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Dilatation.html#TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff) is now available. So is a criterion showing that [the smooth locus of a blowup fails the mapping property](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/BlowupObstruction.html#AlgebraicGeometry.Scheme.IdealSheafData.not_neronMappingProperty_smoothLocus_blowup) when the centre is not effective Cartier, which is the mechanism behind the weak-model non-example of §1.6. These are the inputs to smoothening.

### Roadmap coverage

Layer 1 is partial. Sections 1.1–1.5 and 1.10 are done in the abstract generality the README specifies. Section 1.6 has its definitions and the conversion from Néron models, but the explicit elliptic blowup non-example is missing. Section 1.9a has only flat base change of scheme-theoretic images. Smoothening and local existence (1.7), abelian schemes as Néron models (1.8), Dedekind gluing (1.9) and the differential lattice (1.11) are open. Layer 4 is partial at the lattice level only. The adjoint's cokernel, the rank-one pairing and the discriminant pairing with its evaluation formula and perfectness exist, but nothing geometric does: no character lattices, monodromy pairing or component-group comparison. Layers 2, 3, 5 and 6 are untouched.

## The frontier

- **Local existence (§1.7)** — run the smoothening process over a complete discrete valuation ring, upgrade a group weak model to a full model, and descend from `R̂` to `R`. The dilatation and blowup results and the boundedness lemmas are in place. Excellence (SchemeAndStackFoundations) and the abelian-variety carriers are prerequisites.
- **Abelian schemes are Néron models (§1.8)** — this needs Weil's extension theorem over a Dedekind base from AbelianSchemesAndArithmeticModuli A1.8. It would give the first concrete Néron models and the predicate `HasGoodModel`.
- **Dedekind gluing (§1.9)** — spread an abelian variety out over a dense open and glue the local models. Locality of the mapping property and uniqueness are already in place, but spreading out the abelian scheme has not begun.
- **One marked-model API** — two marked Néron model structures now coexist, the general [`Neron.NeronModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel) and an earlier [`NeronModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NeronModel/Basic.html#TauCeti.AlgebraicGeometry.NeronModel) with only smooth tests. Later layers should build on one of them.
- **The identity component and component group (§§2.1–2.2)** — Layer 2 can start once a Néron model of an abelian variety exists. Its abstract parts need only the special fibre of a marked model, so they could begin earlier.
