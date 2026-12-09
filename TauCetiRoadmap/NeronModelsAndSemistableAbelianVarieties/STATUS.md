<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"local existence by smoothening (1.7), abelian schemes as Néron models (1.8), spreading out for 1.9, the differential lattice (1.11)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything geometric: character lattices, the integral monodromy pairing, the component group as cokernel, Grothendieck's pairing","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the rest of 6.5 (abelian-scheme and 1.8 comparisons) and all of 6.0–6.4d, 6.6–6.14","state":"partial"}],"readme_sha":"670ed82dd8ed5b5a2230adeba873aebe697808352a7d0691f2b3a6158bfe1238","roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: NeronModelsAndSemistableAbelianVarieties

This file documents the status of the NeronModelsAndSemistableAbelianVarieties roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The formal theory of Layer 1 is done for an arbitrary morphism `j : η → S`: the mapping property, uniqueness, extension, the group law, weak models, smooth base change and gluing over a finite open cover. Néron models have not yet been shown to exist for abelian varieties, because local existence, abelian schemes as Néron models and spreading out are all still open. Beyond Layer 1 there are the lattice half of Layer 4 and the first good-reduction comparison of Layer 6. Layers 2, 3 and 5 have not begun.

### Named results

- **Uniqueness of marked Néron models**: two Néron models of the same generic object are related by exactly one isomorphism compatible with their markings ([`Neron.NeronModel.existsUnique_iso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso); Bosch–Lütkebohmert–Raynaud §1.2, Proposition 2(a)).
- **The group law on a Néron model**: a Néron model of a group object carries exactly one group structure for which the marking is a homomorphism, and that structure is commutative when the generic group is ([`Neron.NeronModel.existsUnique_grpObj_isMonHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/GroupLaw.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_grpObj_isMonHom)).
- **Existence of Néron models is local on the base**: given a finite open cover of `S` through each member of which `j` factors, a Néron model exists over `S` exactly when one exists over every member. Models over the pieces glue along their unique marking-compatible overlap isomorphisms ([`Neron.NeronModel.nonempty_iff_of_iSup_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.nonempty_iff_of_iSup_eq_top)).
- **Good reduction is smoothness of the projective Weierstrass model**: over a discrete valuation ring, an integral Weierstrass equation has good reduction exactly when the projective model of its integral model is smooth over `Spec R` ([`WeierstrassCurve.hasGoodReduction_iff_smooth_integralModel_projModelOver`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/GoodReduction.html#WeierstrassCurve.hasGoodReduction_iff_smooth_integralModel_projModelOver)).
- **Perfectness of the discriminant pairing**: for a nondegenerate integral pairing of reflexive `ℤ`-modules, the `ℚ/ℤ`-valued pairing between the two cokernels is perfect. This is the lattice half of Grothendieck's pairing in §4.6 ([`LatticePairing.bijective_discriminantPairing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LatticePairing/Discriminant.html#TauCeti.LatticePairing.bijective_discriminantPairing)).

### Notable definitions and infrastructure

- **Models for a class of test morphisms.** [`Neron.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.Model) is a marked smooth, separated, quasi-compact model whose mapping property is tested against a chosen class of morphisms. Néron models (smooth tests) and weak Néron models (étale tests) are both special cases, so results such as [unique extension of morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.Model.existsUnique_extend) are proved once and hold for both.
- **Moving models between bases.** A Néron model can be [base-changed along any smooth morphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/BaseChange.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange), which is more general than the étale case §1.10 asks for. It can also be [restricted to an open subscheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/BaseChange.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.restrict) and [glued from two covering opens](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.glue). These are the operations the Dedekind construction needs.
- **Inputs to smoothening.** The universal property of [affine dilatations](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Dilatation.html#TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff) is proved. So is the boundedness obstruction: [positive-rank split tori have no finite-type model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Boundedness.html#TauCeti.AlgebraicGeometry.Neron.isEmpty_model_splitTorus).

### Roadmap coverage

**Layer 1** is partial.

- Done: §§1.1–1.5 and §1.10, in full abstract generality.
- §1.6 has its definitions and the conversion from Néron models, but not the explicit elliptic blowup non-example.
- §1.9 has the gluing over finite open covers but not `SpreadAbelian` or the application to rings of integers.
- §1.9a has only flat base change of scheme-theoretic images.
- Open: §1.7 (smoothening and local existence), §1.8 (abelian schemes as Néron models) and §1.11 (the differential lattice).

**Layer 4** is partial, at the lattice level only. The discriminant pairing and its perfectness exist, but character lattices, the monodromy pairing and the component-group comparison do not.

**Layer 6** is partial. Of §6.5, only the equivalence between equation-level good reduction and smoothness of the projective model is proved.

**Layers 2, 3 and 5** are untouched.

## The frontier

- **Abelian schemes are Néron models (§1.8)**: this needs Weil's extension theorem over a Dedekind base, from AbelianSchemesAndArithmeticModuli A1.8. It would give the first concrete Néron models and the predicate `HasGoodModel`. It would also supply the abelian-scheme leg that §6.5 still lacks.
- **Spreading out (§1.9)**: what remains is to spread an abelian variety out to an abelian scheme over a dense open of `S`. Gluing, restriction and locality on the base are in place, so `DedekindExistence` will then reduce to §§1.7–1.8.
- **Local existence (§1.7)**: run smoothening over a complete discrete valuation ring, upgrade a group weak model to a full model, and descend from `R̂` to `R`. Dilatations and the boundedness lemmas are ready. Excellence (SchemeAndStackFoundations) and the abelian-variety carriers are prerequisites.
- **One marked-model API**: the general [`Neron.NeronModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel) and an earlier, narrower [`NeronModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NeronModel/Basic.html#TauCeti.AlgebraicGeometry.NeronModel) still coexist. Later layers should build on only one of them.
- **The identity component and component group (§§2.1–2.2)**: their abstract parts need only the special fibre of a marked model, so they could begin before existence is proved.
