<!--tauceti-status:v1 {"roadmap":"UnicoherentSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the class UnicoherentSpace, its IsConnected form, homeomorphism invariance, and the disjoint-closed-sets criterion","state":"untouched"},{"id":"Layer 1","remaining":"the cocycle criterion, simply connected and convex spaces, the circle non-example, Eilenberg's criterion","state":"untouched"},{"id":"Layer 2","remaining":"§§2.2–2.6: connected frontiers, the two-sides lemma, the converse of the frontier theorem, complements of open sets","state":"partial"},{"id":"Layer 3","remaining":"the Phragmén–Brouwer property and its converse, separation by a component, Stone's open-set definition","state":"untouched"},{"id":"Layer 4","remaining":"UnicoherentSpace.of_isClosedMap for closed monotone images","state":"untouched"},{"id":"Layer 5","remaining":"the cocycle theorem, continuous logarithms, products, retracts, spheres and unions","state":"untouched"}],"readme_sha":"66514fe66084ccfbd8b629a1aebd70ef89696f09e8486ad2fd831f5132768dc6","roadmap":"UnicoherentSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: UnicoherentSpaces

This file documents the status of the UnicoherentSpaces roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the groundwork has landed. These are the two lemmas of §2.1 on complements of components, which do not use unicoherence. The predicate `UnicoherentSpace` has not been defined, so Layers 0, 1, 3, 4 and 5, and the rest of Layer 2, have not begun.

### Named results

- **The complement of a complementary component** — in a preconnected space, if `s` is preconnected, then removing any one component of `sᶜ` from the space leaves a preconnected set. This is the first statement of Kuratowski §46, III, Theorem 5 ([`IsPreconnected.compl_connectedComponentIn_compl`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.compl_connectedComponentIn_compl)). A version inside an ambient preconnected set is [`IsPreconnected.sdiff_connectedComponentIn_sdiff`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.sdiff_connectedComponentIn_sdiff).
- **Adding a separated piece of the complement** — if `c` is preconnected in a preconnected space and `cᶜ = a ∪ b`, where neither piece meets the closure of the other, then `c ∪ b` is preconnected ([`IsPreconnected.union_of_compl_eq_union`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.union_of_compl_eq_union)).

### Notable definitions and infrastructure

- **A separation criterion for preconnectedness** — a set containing a preconnected subset `k` is preconnected as long as it never splits into two nonempty separated pieces with `k` in one of them ([`IsPreconnected.of_forall_not_separated`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Clopen.html#IsPreconnected.of_forall_not_separated)). This is how the §2.1 lemmas are proved, and it is likely to be useful again for the frontier arguments of Layers 2 and 3.

### Roadmap coverage

Layer 2 is partial. §2.1 is done, both statements and their relative versions. The frontier inclusion and nonempty-frontier facts there are not targets. §§2.2–2.6, which are the connected-frontier theorems, the two-sides lemma and its converse, have not begun, because they need the predicate. I searched the tree index for `UnicoherentSpace`, the targets of §0.2–§0.4, the criteria of Layer 1, the Phragmén–Brouwer and separation statements of Layer 3, `UnicoherentSpace.of_isClosedMap`, and the cocycle, gluing and logarithm theorems of Layer 5. Nothing came up, so Layers 0, 1, 3, 4 and 5 are untouched.

## The frontier

- **The class `UnicoherentSpace` (§0.1–§0.4)** — the definition, its form with `IsConnected`, invariance under homeomorphisms, and `UnicoherentSpace.of_forall_not_disjoint`. Every later criterion is proved through the last of these. Nothing blocks it.
- **Connected frontiers (§2.2–§2.3)** — `IsPreconnected.frontier_of_compl` and `IsPreconnected.frontier_connectedComponentIn_compl`. With §2.1 in place, these need only the class.
- **The non-example of the circle (§1.4)** — showing that `Circle` is not unicoherent, which checks that the predicate is not vacuous. It needs only §0.1 and `Circle.exp`.
- **The cocycle criterion and simply connected spaces (§1.1–§1.3)** — the `ZMod 2` criterion, then the lifting argument through a double cover, which gives unicoherence of simply connected, locally path-connected spaces and of convex sets.
- **The two-sides lemma (§2.4)** — `exists_isClosed_sides`. It needs no unicoherence and only the nonempty-frontier fact of §2.1, so it could be done in parallel with the class. It opens the way to the converse in §2.5 and to the Phragmén–Brouwer property in Layer 3.
