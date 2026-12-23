<!--tauceti-status:v1 {"roadmap":"ReductiveGroupsPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RG2.0","remaining":"analytic group structure, tangent comparison and Haar Jacobian for smooth-group-analytic-charts; the equal-characteristic chart target","state":"partial"},{"id":"Layer RG2.0a","remaining":"integral Weil restriction (integralPointsEquiv), descent of reductivity, character lattices of restricted tori, dimension comparison","state":"partial"},{"id":"Layer RG2.1","remaining":"ker ν = T (N/T ≃ W), N-action on valuations and apartment, torus valuation map, Steinberg over Ĕ, valued root datum existence, affine Weyl group, π₁, Kottwitz","state":"partial"},{"id":"Layer RG2.2","remaining":"PGL₂ inversion non-example, Ihara's amalgam theorem; the building and its axioms, metric and fixed point theorem","state":"partial"},{"id":"Layer RG2.3","remaining":"identity component of a model, extension principle, Néron models of tori, parahoric group schemes, Moy–Prasad, Lang for non-commutative groups","state":"partial"},{"id":"Layer RG2.4","state":"untouched"},{"id":"Layer RG2.5","remaining":"dual Galois action and its finiteness, AbsoluteRootData, the dual group over ℤ and the L-group","state":"partial"}],"readme_sha":"547e1d9ef823bef7191fc30ee24072f9f16a9f684bd1ebdf2dda6056ba62c555","roadmap":"ReductiveGroupsPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ReductiveGroupsPartII

This file documents the status of the ReductiveGroupsPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Topologies on rational points (RG2.0) are done apart from the analytic charts, and the Bruhat–Tits tree of `SL₂` is complete. Weil restriction, valued root data, integral models and the dual side are partial. No general building exists yet, and the decompositions (RG2.4) have not begun.

### Named results

- **The Bruhat–Tits tree of `SL₂`** — over a discrete valuation ring, the homothety classes of full lattices in a plane form a [tree](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/Tree.html#TauCeti.LatticeClass.graph_isTree). When the residue field has `q` elements, the tree is [`(q + 1)`-regular](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/Degree.html#TauCeti.LatticeClass.natCard_neighborSet).
- **The special linear group acts without inversion, with the types as orbits** — in any dimension, determinant-one automorphisms [never move a lattice class to an adjacent one](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/VertexType.html#TauCeti.LatticeClass.not_adj_smul_of_det_eq_one). Two classes lie in one orbit [exactly when they have the same type](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/VertexType.html#TauCeti.LatticeClass.exists_det_eq_one_smul_eq_iff).
- **Smooth morphisms are open on local points** — over a nonarchimedean local field, a smooth morphism of schemes is open on points ([`isOpenMap_map_of_smooth_of_isNonarchimedeanLocalField`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/LocalField.html#TauCeti.SchemePointTopology.isOpenMap_map_of_smooth_of_isNonarchimedeanLocalField)).
- **Alcoves are the maximal facets** — for a discrete valuation of a root datum with finitely many roots, the walls of the apartment are locally finite. The alcoves are exactly the maximal facets ([`isAlcove_iff_isMax`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/Facet.html#TauCeti.BruhatTits.Facet.isAlcove_iff_isMax)).
- **Edixhoven's tame fixed-point theorem** — when a finite group of invertible order acts on a smooth affine group scheme, its fixed points form a smooth group scheme ([`smooth_fixedPoints`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/FixedPoints/Smooth.html#TauCeti.FiniteTypeCommHopfAlgCat.smooth_fixedPoints)).

### Notable definitions and infrastructure

- **The Weyl homomorphism of a root datum** — [`weylGroupHom`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/RootDatum/WeylGroup.html#TauCeti.BruhatTits.RootDatum.weylGroupHom) `ν : N → W(Φ)` records how `N` permutes the root subgroups. It is [surjective](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/RootDatum/WeylGroup.html#TauCeti.BruhatTits.RootDatum.weylGroupHom_surjective), kills `T` and sends `M_a` to `s_a`.
- **The apartment and its affine roots** — the [apartment](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/Apartment.html#TauCeti.BruhatTits.Apartment) of a valuation is an affine space under the coroot space. Its [affine roots](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/AffineRoot.html#TauCeti.BruhatTits.AffineRoot) come with walls, filtration subgroups and wall reflections.
- **Smooth integral models** — a [smooth model](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/IntegralModel/Basic.html#TauCeti.IntegralModel.SmoothModel) is a smooth Hopf `O`-algebra with an identified generic fibre. Over a local field its integral points form a compact open subgroup. Reductive models give [hyperspecial subgroups](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/IntegralModel/Reductive.html#TauCeti.IntegralModel.IsHyperspecialSubgroup).

### Roadmap coverage

**RG2.0 is partial.** Everything except the two analytic-chart targets is done. Projective space now also has a reorganised theory of [homogeneous coordinates](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/Projective/Space.html#TauCeti.SchemePointTopology.projPoint) on its points.

**RG2.0a is partial.** The [Weil restriction functor](https://taucetiproject.org/docs/TauCeti/RingTheory/WeilRestriction/Functor.html#TauCeti.Algebra.WeilRestriction.functor), smoothness, towers, Edixhoven and the Deligne torus are done. Integral Weil restriction, descent of reductivity, character lattices of restricted tori and the dimension comparison remain.

**RG2.1 is partial.** Root data in a group, valuations, discreteness, the apartment, affine roots and the chamber structure are in place, as are the `SL₂` example and the Weyl homomorphism. Still missing are the kernel statement giving `N/T ≃ W(Φ)`, the `N`-action, the general torus valuation map, Steinberg's theorem, existence of the valued root datum, the apartment's affine Weyl group, `π₁` and the Kottwitz map.

**RG2.2 is partial.** The `SL₂` tree is done. The `PGL₂` inversion non-example, Ihara's amalgam theorem and the general building (axioms, metric, fixed-point theorem) are not.

**RG2.3 is partial.** Smooth and reductive models, hyperspecial subgroups and schematic closure are done. The identity component of a model is not, nor is anything from the extension principle on, including Néron models of tori. Lang's theorem is in the tree only [for commutative group schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.html#TauCeti.GroupScheme.surjective_langMap), not for the smooth connected groups the README asks for.

**RG2.4 is untouched.**

**RG2.5 is partial.** Only `Aut(Ψ) ≅ Aut(Ψ^∨)` is done ([`autFlip`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Flip.html#RootPairing.Equiv.autFlip)).

## The frontier

- **`N/T ≃ W(Φ)` for a root datum in a group** — the Weyl homomorphism is surjective and [kills `T`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/RootDatum/WeylGroup.html#TauCeti.BruhatTits.RootDatum.subgroupOf_le_ker_weylGroupHom). What remains is to show that its kernel is exactly `T`.
- **The `N`-action on the apartment** — this needs three things: the action of `N` on valuations, the general torus valuation map `Z(K) → V` (only `SL₂` has one) and the action on the apartment, whose linear part is `ν`. The affine Weyl group of the apartment is not defined. The [affine Weyl group of a root pairing](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Basic.html#RootPairing.affineWeylGroup) may serve.
- **Ihara's theorem for `SL₂`** — `SL₂(K)` is the amalgam of the stabilisers of two adjacent vertices over the Iwahori subgroup. Edge transitivity and the amalgam are open; the README first needs *building-cocompact-action*.
- **Identity component and extension principle** — `SmoothModel.identityComponent` comes first, then the extension principle and the big-cell criteria. For the split torus, the nearest open check is that `(Oˣ)ⁿ` is the unique hyperspecial subgroup.
- **Analytic charts on `G(E)`** — [analytic charts on smooth curves](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/Chart.html#TauCeti.SchemePointTopology.exists_openPartialHomeomorph_isAnalyticFamilyAt) exist. Three things do not: the dimension-`d` analytic group structure, the tangent comparison and the `|det|` Haar Jacobian. The positive-characteristic version waits on MassFormula Layer 2.
