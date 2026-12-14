<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smoothening and local existence (1.7), abelian schemes as Néron models (1.8), spreading out (1.9), good reduction of subvarieties (1.9a), 1.11","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the geometric side: normalisation sequence, characters as graph cycles, the integral monodromy pairing, the component group as its cokernel","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the converse direction of 6.5 (needs 1.8), and all of 6.0–6.4d and 6.6–6.14","state":"partial"}],"readme_sha":"c953a386cccfb48d3bdc9fe8c91e113c5a1216ab6b62799aa32c652cc92a3655","roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: NeronModelsAndSemistableAbelianVarieties

This file documents the status of the NeronModelsAndSemistableAbelianVarieties roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The formal theory of Layer 1 is done for an arbitrary morphism `j : η → S`. No abelian variety has a Néron model yet, because local existence, abelian schemes as Néron models and spreading out are all still open. Layers 4 and 6 are partial: Layer 4 has the lattice and graph side, and §6.5 has one direction of the elliptic good-reduction comparison. Layers 2, 3 and 5 have not begun.

### Named results

- **Uniqueness of marked Néron models**: two Néron models of the same generic object are related by exactly one isomorphism compatible with their markings ([`Neron.NeronModel.existsUnique_iso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso); Bosch–Lütkebohmert–Raynaud §1.2, Proposition 2(a)).
- **The group law on a Néron model**: a Néron model of a group object carries exactly one group structure making the marking a homomorphism. That structure is commutative when the generic group is ([`Neron.NeronModel.existsUnique_grpObj_isMonHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/GroupLaw.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_grpObj_isMonHom)).
- **Existence of Néron models is local on the base**: take a finite open cover of `S` such that `j` factors through each member. Then a Néron model exists over `S` exactly when one exists over every member ([`Neron.NeronModel.nonempty_iff_of_iSup_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.nonempty_iff_of_iSup_eq_top)).
- **Good reduction of an elliptic equation is good reduction of the curve**: over a discrete valuation ring, a Weierstrass equation with good reduction gives an elliptic curve that extends to an abelian scheme ([`WeierstrassCurve.hasGoodModel_toAbelianVariety`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/GoodReduction.html#WeierstrassCurve.hasGoodModel_toAbelianVariety)).
- **Flat closures of generic subschemes**: let the base be integral with valuation-ring stalks, for instance a Dedekind scheme. Every closed subscheme of the generic fibre then has exactly one flat extension with that generic fibre, namely its scheme-theoretic closure ([`Scheme.IdealSheafData.existsUnique_flat_comap_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/SchemeTheoreticImage/GenericFiber.html#AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_flat_comap_eq); BLR §2.5).

### Notable definitions and infrastructure

- **Models for a class of test morphisms.** [`Neron.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.Model) treats Néron models and weak Néron models as special cases of one structure. Its unique extension of morphisms is therefore proved once for both. Models can be [base-changed along smooth morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/BaseChange.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange) and [glued](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.glue).
- **Abelian schemes from elliptic curves.** The predicate [`AbelianVariety.HasGoodModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GoodReduction/AbelianVariety.html#TauCeti.AlgebraicGeometry.AbelianVariety.HasGoodModel) says that `A` extends to an abelian scheme over `Spec R`. [`WeierstrassCurve.toAbelianScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/AbelianScheme.html#WeierstrassCurve.toAbelianScheme) makes the projective model of an elliptic curve over any ring into an abelian scheme compatible with base change. These are the first concrete abelian schemes for §1.8 and §6.5.
- **The lattice side of the monodromy pairing.** [Weighted dual graphs](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/Weighted.html#TauCeti.WeightedGraph) carry a positive-definite Gram pairing on their integral cycle lattice. With finitely many edges it is [nondegenerate](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/Weighted.html#TauCeti.WeightedGraph.isNondegenerate_gram). The [discriminant pairing](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LatticePairing/Discriminant.html#TauCeti.LatticePairing.bijective_discriminantPairing) between the two cokernels is perfect. These pieces are the combinatorial halves of §§4.2–4.6.

### Roadmap coverage

**Layer 1** is partial.

- Done: §§1.1–1.5 and §1.10, in full generality.
- §1.6 is done except for the explicit elliptic blowup non-example.
- §1.8 has its predicate `HasGoodModel`, but not the theorem that abelian schemes are Néron models.
- §1.9 has gluing over finite open covers, but not spreading out or the application to rings of integers.
- §1.9a has the flat closure: existence, uniqueness and flat base change. Good reduction of subvarieties is not yet defined.
- Open: §1.7 (smoothening and local existence) and §1.11 (the differential lattice).

**Layer 4** is partial. Its geometry-free parts exist: cycle lattices, weighted graphs, Gram pairings and the discriminant pairing. The geometric statements do not: the normalisation sequence, characters as graph cycles, the monodromy pairing and the component group as its cokernel.

**Layer 6** is partial. In §6.5, equation-level good reduction is equivalent to smoothness of the projective model, and it implies good reduction as an abelian scheme. The converse is missing.

**Layers 2, 3 and 5** are untouched.

## The frontier

- **Abelian schemes are Néron models (§1.8)**: this needs Weil's extension theorem over a Dedekind base (AbelianSchemesAndArithmeticModuli A1.8). It would also unblock the converse direction of §6.5, which additionally uses §2.7.
- **Spreading out (§1.9)**: what remains is to spread an abelian variety out to an abelian scheme over a dense open of `S`. Gluing and locality are ready, so `DedekindExistence` would then reduce to §§1.7–1.8.
- **Local existence (§1.7)**: this needs smoothening over a complete discrete valuation ring, an upgrade from a group weak model to a full model, and descent from `R̂` to `R`. Excellence (SchemeAndStackFoundations) is a prerequisite.
- **Good reduction of subvarieties (§1.9a)**: the closure theory is done. What remains is the definition and its equivalent local forms.
- **The rest of §4.2**: Hecke families, adjoint functoriality and matchings are missing on the graph side. Identifying torus characters with graph cycles waits on §4.1 and §2.4.
