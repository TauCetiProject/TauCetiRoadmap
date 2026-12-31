<!--tauceti-status:v1 {"roadmap":"GlNLinkHomologyFunctoriality","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 torus = N and sphere = 0 for the gl(N) circle algebra; §0.3 foam disk categories and local relations (neck cutting, digons, delooping)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f72f9c338c905f9f194beade5e0fd82d100e0c895c94183dc51b41e9be304b18","roadmap":"GlNLinkHomologyFunctoriality","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: GlNLinkHomologyFunctoriality

This file documents the status of the GlNLinkHomologyFunctoriality roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only finished piece is the split specialization of §0.1, the first item of Layer 0. The rest of Layer 0, the closed-surface values and the foam disk categories with their local relations, is not established. Layers 1 to 9 have not begun: the tree index has no DG canopolis, no colored tangle complexes, no movie functor and no concordance invariants.

### Named results

- **The split specialization is split separable** — after `e_k ↦ e_k(r₁, …, r_N)` and inverting the Vandermonde determinant, the circle polynomial is `∏ᵢ (x − rᵢ)` with unit root differences, so the circle algebra splits into a product of copies of the base ring ([`isSplitSeparable_splitSpecialization`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/SplitSpecialization.html#TauCeti.CircleAlgebra.isSplitSeparable_splitSpecialization)).
- **The rank-two split specialization** — at the roots `(1, −1)` the circle polynomial `x² − e₁x + e₂` becomes `x² − 1` over `ℤ[1/2]`, the roadmap's own check for §0.1 ([`map_singleLabelPolynomial_splitSpecialization_one_neg_one`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/SplitSpecialization.html#TauCeti.CircleAlgebra.map_singleLabelPolynomial_splitSpecialization_one_neg_one)).
- **The Vandermonde unit criterion** — a Vandermonde determinant is a unit exactly when all differences of distinct nodes are units ([`isUnit_det_vandermonde_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Vandermonde.html#TauCeti.isUnit_det_vandermonde_iff)).

### Notable definitions and infrastructure

- **The split specialization** `sp_Σ : Λ_N → R[1/Δ]` ([`splitSpecialization`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/SplitSpecialization.html#TauCeti.CircleAlgebra.splitSpecialization)) is the coefficient system in which Layers 4 and 5 compute the scalars of the Reidemeister equivalences and movie maps. It is defined for any ordered tuple of roots over any commutative ring, which is more general than the roadmap's distinct integers.
- **The one-labelled circle algebra** that Foams supplies is already usable here. It has a power basis, a [perfect sphere pairing](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/Basic.html#TauCeti.CircleAlgebra.singleLabelSphereTrace_isPerfPair) over every commutative base ring and [neck cutting](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/DualBasis.html#TauCeti.CircleAlgebra.singleLabel_comul) in every positive rank, which are the inputs §0.2 needs.

### Roadmap coverage

Layer 0 is partial: §0.1 is done, while §0.2 and §0.3 are open. For §0.2, no gl(N) statement that the torus evaluates to `N` and the sphere to `0` was found. Only the generic Frobenius-algebra torus value exists. For §0.3, the index has no foam disk category, canopolis or planar insertion. Layers 1 through 9 are untouched: the DG canopolis, colored tangle complexes, Reidemeister normalization, simple resolutions, the movie functor, geometric functoriality in `ℝ³`, the rank-two comparison with Khovanov homology, the sweep-around move and the invariants `s_N` all have nothing in the index. Tau Ceti's general DG vocabulary (twisted objects, DG homotopy categories) is present, but it is a supplier for Layer 1 and none of Layer 1's own targets.

## The frontier

- **Closed surfaces at rank `N` (§0.2)** — the torus value `N` and the sphere value `0` for the one-labelled gl(N) circle algebra. The ingredients are in place: the perfect sphere pairing above and the general fact that the [torus evaluates to the rank](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Evaluation.html#TauCeti.SurfaceType.barNatanEval_orientable_one_one_eq_card) of a commutative Frobenius algebra with a finite basis.
- **Foam local relations (§0.3)** — neck cutting on tubes, sphere evaluations by complete homogeneous polynomials, dot migration, digon removal and delooping, as identities in the disk categories. Blocked on the Foams disk categories with planar insertion (Foams §§7.1–7.3), which the index does not contain.
- **The DG canopolis of complexes (Layer 1, §1.2)** — strict DG multifunctors for planar diagrams with the Koszul interchange law. Needs §0.3 and the totalized planar insertion of EquivariantGlNLinkHomology §1.5.
- **Colored tangle complexes and Reidemeister invariance (Layers 2–3)** — these are imported from EquivariantGlNLinkHomology, and none of their declarations appear in the index yet. Everything from Layer 4 onward waits on them.
