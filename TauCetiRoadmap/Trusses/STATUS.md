<!--tauceti-status:v1 {"roadmap":"Trusses","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"sing/reg counts, 1-truss maps and duality (§1.1); bordisms, singular determination, TBord and the augmented simplex equivalences (§1.2); LBord C (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"54bc997621845ba200395d6167417e78f43da36bdfce3433287de6cdb5af2cae","roadmap":"Trusses","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: Trusses

This file documents the status of the Trusses roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline theorem of the roadmap, the classification of 1-trusses, is proved, and it is the only part so far. Layer 1 is partial: the classification part of §1.1 is in, but 1-truss maps, duality, bordisms and labelled bordisms are not. Layers 2 and 3 have not begun.

### Named results

- **Classification of 1-trusses**: every finite nonempty 1-truss `T` is isomorphic to the coordinate 1-truss `𝕋(#T, dim (end₋ T))` through its frame positions ([`OneTruss.isoCoord`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.isoCoord)), and this is the only such isomorphism ([`OneTruss.uniqueIsoCoord`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.uniqueIsoCoord)).
- **Rigidity of the coordinate models**: two nonempty coordinate 1-trusses are isomorphic only when they are equal ([`OneTruss.nonempty_iso_coord_coord_iff`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.nonempty_iso_coord_coord_iff)). Equivalently, `T ≅ 𝕋(n, d)` exactly when `n = #T` and `d = dim (end₋ T)` ([`OneTruss.nonempty_iso_coord_iff`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.nonempty_iso_coord_iff)).
- **Alternation of dimensions**: along the frame order, the dimension of an element is that of the frame-minimum plus its frame position, mod 2 ([`OneTruss.val_dim_eq_add_framePos_mod_two`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.val_dim_eq_add_framePos_mod_two)).

### Notable definitions and infrastructure

- **1-trusses**: the face order is the carrier's `PartialOrder`, and the frame order is a bundled second linear order, exposed through the type synonym `OneTruss.Frame` ([`OneTruss`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss)). The face order is recovered from the frame order and the dimension ([`OneTruss.le_iff_covBy`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.le_iff_covBy)). Conversely, any linear order with an alternating dimension map is a 1-truss ([`OneTruss.ofAlternating`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.ofAlternating)), and the two constructions are inverse.
- **Isomorphisms of 1-trusses**: maps preserving the face order, the frame order and the dimension, i.e. the README's balanced isomorphisms. They come with the groupoid laws, and they are unique when they exist ([`OneTruss.Iso`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.Iso)). Together with the classification, this is how the README reads an arbitrary 1-truss, such as a fibre of a bundle, as an object of the skeletal category `TBord`.
- **The coordinate model** `𝕋(n, d)` on `Fin n`, with its face order computed in coordinates ([`OneTruss.coord`](https://taucetiproject.org/docs/TauCeti/Order/Truss/OneTruss.html#TauCeti.OneTruss.coord)).

### Roadmap coverage

Layer 1 is partial. In §1.1, the classification, alternation of dimensions, and recovery of the face order are done. Still missing from §1.1: the statements about `sing T` and `reg T` (antichains, chains, and the count `#sing − #reg`), singular, regular and balanced 1-truss maps, and the duality `T†`. A search of the tree finds nothing for bordisms (§1.2), the category `TBord` and its equivalences with the augmented simplex category, or labelled bordisms and `LBord C` (§1.3). Layer 2 (bundles, `n`-trusses, the zigzag comparison) and Layer 3 (coarsenings and strict normal forms) are untouched.

## The frontier

- **Rest of §1.1**: define `sing`/`reg` and prove the antichain/chain and counting statements. Then define 1-truss maps and their singular, regular and balanced variants, prove that injective regular (singular) maps between open (closed) 1-trusses are balanced, and construct the duality `T†`. All of these are order theory on top of what has landed.
- **Bordisms and singular determination (§1.2)**: define `IsBordism` and prove that a bordism is determined by its singular map, and that every endpoint-respecting monotone map of points occurs. This is the next headline theorem, and it rests on the classification just proved.
- **The category `TBord` and the augmented simplex category**: show that relational composition of bordisms is a bordism, and build the equivalences of open 1-trusses with `AugmentedSimplexCategory` and of closed ones with its opposite. This needs singular determination.
- **Labelled bordisms (§1.3)**: the collage, independence of the composite label, and `LBord C`. Every part of Layers 2 and 3 goes through this category.
- **Bundles over finite posets (§2.1)**: classification and totalization, once `TBord` exists. The one-stage strict normal form of §3.1 is built on this.
