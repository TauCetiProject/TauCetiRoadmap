<!--tauceti-status:v1 {"roadmap":"HabiroRings","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 example deformations; existence of lifts, nilpotent rigidity, ordinary completion and its universal property, regular principal derived universality","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"b8f82811f34a173015da962f434e41079faf8b799acbc0c2df653e62f84129d5","roadmap":"HabiroRings","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: HabiroRings

This file documents the status of the HabiroRings roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 0 is in place: the definition of a marked étale deformation and its reduced-map calculus. No theorem of substance has landed yet. Neither the deformation-existence and completion results nor the relative Habiro ring and its number-field comparison have begun, as far as the supplied material shows.

### Notable definitions and infrastructure

- **Marked étale deformations.** [`TauCeti.EtaleDeformation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#TauCeti.EtaleDeformation) packages an étale B-algebra E with a specified equivalence E/IE ≃ D. Because the marking is data, the later statements can be phrased over a fixed D: non-unique existence of lifts, rigidity in the locally nilpotent case, and the canonical I-adic completion. It also comes with [étaleness of the marked fibre](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#TauCeti.EtaleDeformation.etale_fiber) and a way to [re-mark along an equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#TauCeti.EtaleDeformation.remark) of D.
- **The reduced map.** [`AlgEquiv.reduceMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#AlgEquiv.reduceMap) turns a B-algebra map between lifts into a map of reductions by base change and conjugation by the markings. It is proved to respect [identities](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#AlgEquiv.reduceMap_id) and [composition](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#AlgEquiv.reduceMap_comp). The map bijections of §0.3 and §0.5 will be stated in terms of this map.

### Roadmap coverage

Layer 0 is partial. Most of the §0.1 API is in place, but the unit, split and localization example deformations are not, and §§0.2–0.6 have not started: existence over an arbitrary ideal, locally nilpotent rigidity, ordinary completion, maps into complete targets, and derived universality in the regular principal case. Layers 1–7 are unassessed. No earlier report exists, and nothing in the supplied material records work on the category of pairs, Laurent and spherical completion, the prime-chain index, the finite relative stages, the relative ring theorems, the transported lines or the examples.

## The frontier

- **Example deformations (§0.1).** The unit, split (B×B, with the swap) and localization deformations, with their markings. These finish §0.1 and are the test cases the checks in §§0.1–0.3 rely on.
- **Existence of lifts (§0.2).** `EtaleDeformation.exists_lift` over an arbitrary ideal I: lift a square Jacobian presentation of D and invert the lifted determinant. This relies on Mathlib's existing standard-smooth presentation API.
- **Locally nilpotent rigidity (§0.3).** The bijection Hom_B(E,E′) ≃ Hom_{B/I}(D,D′) given by the reduced map. It is blocked on the imported étale-equivalence theorem `universalHomeomorphismEtaleEquivalence` from SchemeAndStackFoundations.
- **Canonical completion (§§0.4–0.5).** For finitely generated I, the I-adic completion of a lift together with its universal property for maps into complete separated targets.
- **Relative inputs (Layer 1).** The category of pairs (A, R) on which every later construction is functorial. Its state is not established here.
