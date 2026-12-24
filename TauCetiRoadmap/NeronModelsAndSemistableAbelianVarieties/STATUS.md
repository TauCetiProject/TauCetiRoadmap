<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"local existence (1.7), abelian schemes as Néron models (1.8), spreading out (1.9), 1.9a's completion/hypersurface/base-independence clauses, 1.11","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Hecke families and matchings (4.2), and the geometric side: normalisation sequence, characters as graph cycles, the monodromy pairing and 4.3–4.15","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the converse direction of 6.5 (needs 1.8), and all of 6.0–6.4d and 6.6–6.15","state":"partial"}],"readme_sha":"e26d7437b637ee38388b58e75f6846a2b1f60cfef6bae1adc3a474c125450fe3","roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: NeronModelsAndSemistableAbelianVarieties

This file documents the status of the NeronModelsAndSemistableAbelianVarieties roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's formal theory is done for an arbitrary morphism `j : η → S`, and so is the closure and good-reduction theory of subschemes in §1.9a. No abelian variety has a Néron model yet: local existence, §1.8 and spreading out are open. Layers 4 and 6 are partial, with Layer 4's lattice algebra now functorial. Layers 2, 3 and 5 have not begun.

### Named results

- **Uniqueness of marked Néron models**: two Néron models of one generic object are related by exactly one marking-compatible isomorphism ([`Neron.NeronModel.existsUnique_iso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso); Bosch–Lütkebohmert–Raynaud §1.2, Proposition 2(a)).
- **The group law on a Néron model**: a Néron model of a group object has exactly one group structure making the marking a homomorphism. That structure is commutative when the generic group is ([`Neron.NeronModel.existsUnique_grpObj_isMonHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/GroupLaw.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_grpObj_isMonHom)).
- **Existence of Néron models is local on the base**: take a finite open cover of `S` such that `j` factors through each member. A Néron model exists over `S` exactly when one exists over every member ([`Neron.NeronModel.nonempty_iff_of_iSup_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.nonempty_iff_of_iSup_eq_top)).
- **Good reduction of an elliptic equation is good reduction of the curve**: over a discrete valuation ring, a Weierstrass equation with good reduction gives an elliptic curve that extends to an abelian scheme ([`WeierstrassCurve.hasGoodModel_toAbelianVariety`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/GoodReduction.html#WeierstrassCurve.hasGoodModel_toAbelianVariety)).
- **Good reduction of a subvariety is smoothness of its special fibre**: take an integral base whose stalks are valuation rings, such as a Dedekind scheme. A closed subscheme of the generic fibre has good reduction at `s` exactly when the special fibre of its closure is smooth over the residue field at `s` ([`Scheme.IdealSheafData.hasGoodReductionAt_iff_smooth_fiberToSpecResidueField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GoodReduction/Subscheme.html#AlgebraicGeometry.Scheme.IdealSheafData.hasGoodReductionAt_iff_smooth_fiberToSpecResidueField)).

### Notable definitions and infrastructure

- **Models for a class of test morphisms.** [`Neron.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.Model) treats Néron and weak Néron models as one structure. Models can be [base-changed along smooth morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/BaseChange.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange) and [glued](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.glue).
- **Flat closures of generic subschemes.** Over an integral base with valuation-ring stalks, every closed subscheme of the generic fibre has [exactly one flat extension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/SchemeTheoreticImage/GenericFiber.html#AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_flat_comap_eq), its scheme-theoretic closure. The predicate [`HasGoodReductionAt`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GoodReduction/Subscheme.html#AlgebraicGeometry.Scheme.IdealSheafData.HasGoodReductionAt) tests this closure for smoothness, over any scheme on the base.
- **The lattice side of the monodromy pairing.** [Weighted dual graphs](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/Weighted.html#TauCeti.WeightedGraph) carry a positive-definite Gram pairing on their integral cycle lattice, and the [discriminant pairing](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LatticePairing/Discriminant.html#TauCeti.LatticePairing.bijective_discriminantPairing) between the two cokernels of a nondegenerate pairing is perfect. An adjoint pair of lattice maps now [induces a map of cokernels](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LatticePairing/Basic.html#TauCeti.LatticePairing.componentGroupMap) that respects the discriminant pairings. Component-group actions can thus come from an operator and its adjoint.

### Roadmap coverage

**Layer 1** is partial.

- Done: §§1.1–1.5 and §1.10, in full generality.
- §1.6 is done except for the explicit elliptic blowup non-example.
- §1.8 has its predicate `HasGoodModel`, but not the theorem that abelian schemes are Néron models.
- §1.9 has gluing over finite open covers, but not spreading out.
- §1.9a has the closure and good reduction with its local forms, but not the completed-local-ring form, the hypersurface statement and independence of `S`.
- Open: §1.7 (smoothening and local existence) and §1.11 (the differential lattice).

**Layer 4** is partial. It has cycle lattices, weighted graphs, Gram pairings, the discriminant pairing and the adjoint functoriality of §4.2, the last for general lattice pairings. Hecke families, matchings and every geometric statement from §4.1 onward are missing.

**Layer 6** is partial. Its only result is one direction of §6.5.

**Layers 2, 3 and 5** are untouched. For Layer 5, the tree already has [Néron–Ogg–Shafarevich for Weierstrass equations](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateModule/GoodReduction.html#WeierstrassCurve.hasGoodReduction_iff_forall_mem_inertiaSubgroup_tateModuleGaloisRepresentation_eq_one), but §5.1 asks for abelian varieties with `HasGoodModel`.

## The frontier

- **Abelian schemes are Néron models (§1.8)**: this needs Weil's extension theorem over a Dedekind base (AbelianSchemesAndArithmeticModuli A1.8). It also unblocks the converse of §6.5 (with §2.7) and §1.9a's base-independence clause.
- **Spreading out (§1.9)**: an abelian variety still has to be spread out to an abelian scheme over a dense open of `S`. Gluing is ready, so once spreading out is done, `DedekindExistence` reduces to §§1.7–1.8.
- **Hecke families and matchings (§4.2)**: commuting edge and vertex operators on a weighted graph, with their exceptional sets, and matchings between such families. The adjunction identity they need is in place.
- **The rest of §1.9a**: good reduction over the completed local ring, which needs descent of smoothness along the completion, and the fact that a hypersurface with good reduction closes up to a smooth proper relative divisor of relative dimension `dim A − 1`.
- **Local existence (§1.7)**: this needs smoothening over a complete discrete valuation ring, an upgrade from a group weak model to a full model, and descent from `R̂` to `R`. Excellence (SchemeAndStackFoundations) is a prerequisite.
