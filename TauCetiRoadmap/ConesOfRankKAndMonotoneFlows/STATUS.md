<!--tauceti-status:v1 {"roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conic sets (1.1), the example cones (1.4), and the conic parts of 1.3: projection norm bound and rank n − 1 complementedness","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"non-wandering points and periodic orbits (3.1) are the next step; they need only 2.1","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9b3112e8f4472b5c82dfa5159208729c996eddda646605b27121e635438de008","roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: ConesOfRankKAndMonotoneFlows

This file documents the status of the ConesOfRankKAndMonotoneFlows roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, on monotone semiflows, is done, and its last item is Feng–Wang–Wu's Theorem D on unordered limit sets. Layer 1 is partial: the rank of a set is done and solid and complemented sets mostly are, but the predicate for conic sets and the example cones have not landed. The order structure of limit sets, vector fields and the Poincaré–Bendixson theorem for cones of rank 2 have not begun.

### Named results

- **Feng–Wang–Wu's Theorem D** — under a strongly monotone semiflow, a point that is not pseudo-ordered has an unordered ω-limit set. It holds for any set `C`, with no precompactness assumption ([`sub_notMem_of_not_isPseudoOrdered`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt.sub_notMem_of_not_isPseudoOrdered)).
- **Feng–Wang–Wu's Lemma 4.1** — under a strongly monotone semiflow, two disjoint compact sets whose points are pairwise related have open neighbourhoods whose points stay related after any fixed positive time ([`exists_isOpen_forall_sub_mem`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt.exists_isOpen_forall_sub_mem)).
- **Openness of pseudo-ordered points** — under strong monotonicity, the points whose orbit contains two distinct related points form an open set ([`isOpen_setOf_isPseudoOrdered`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt.isOpen_setOf_isPseudoOrdered)).
- **Duality between solidity and complementedness** — in dimension n with k ≤ n, the complementary cone `closure Cᶜ` is (n − k)-solid exactly when `closure (interior C)` is complemented of rank k ([`isSolidOfRank_closure_compl_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.isSolidOfRank_closure_compl_iff)).
- **Complementedness by a map** — a set is complemented of rank k exactly when some continuous linear surjection onto a k-dimensional Hausdorff space vanishes on it only at the origin. This is the form later layers use to project ordered sets down to dimension k ([`isComplementedOfRank_iff_exists_continuousLinearMap`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.isComplementedOfRank_iff_exists_continuousLinearMap)).

### Notable definitions and infrastructure

- **Strongly monotone semiflows** — [`IsStronglyMonotoneWrt`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt) asks that distinct related points be carried, after any positive time, to points whose difference lies in the interior of `C`. It is stated for any set `C`, seen through a continuous map into an additive group.
- **Pseudo-ordered points** — [`IsPseudoOrdered`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsPseudoOrdered) separates orbits that contain two distinct related points from unordered ones. This is the dichotomy the trichotomy of Layer 3 starts from.
- **Solid and complemented sets** — [`IsSolidOfRank`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.IsSolidOfRank) and [`IsComplementedOfRank`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.IsComplementedOfRank) put lower and upper bounds on the rank of a set, measured by [`subspaceRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank). They are the hypotheses under which the Poincaré–Bendixson theorem for cones of rank 2 will be stated.

### Roadmap coverage

Layer 2 is done: every item of 2.1 and 2.2 is proved. The worked checks of 2.2, the linear flow on ℝ³ and the classical cone `K ∪ −K`, are not formalised. Layer 1 is partial. Section 1.2 is done, although its rank-zero criterion assumes invariance under all scalars rather than conicity and symmetry. Section 1.3 is done except for four items:
- monotonicity of complementedness in the rank, which is proved only in finite dimension;
- naming the complementary cone a cone of rank n − k;
- the norm bound for the quotient projection on a closed conic set;
- complementedness of rank n − 1 for conic symmetric sets.

Sections 1.1 (conic sets) and 1.4 (the example cones) have not landed: the tree has no `IsConic` and no rank computation for `K ∪ −K` or the quadratic cones. Layers 3, 4 and 5 are untouched.

## The frontier

- **Non-wandering points and periodic orbits (3.1)** — prove Feng–Wang–Wu's Proposition 3.1, that a non-wandering point related to a distinct later point of its orbit has an ordered orbit closure, and Sánchez's dichotomy that a periodic orbit is strongly ordered or unordered. It needs only 2.1, which is done.
- **Conic sets (1.1)** — define the predicate for sets invariant under positive scalars, relate it to `MulAction.IsInvariantBlock`, and prove its closure, topology and set-operation lemmas, including that a nonempty closed conic set contains the origin. This unblocks the rest of 1.3 and all of 1.4.
- **The rest of 1.3** — the lower norm bound `m ‖v‖ ≤ ‖Θ v‖` for the quotient projection on a closed conic set, complementedness of rank n − 1 for conic symmetric sets other than the whole space, and monotonicity in the rank in infinite dimension. The first two need 1.1.
- **The example cones (1.4)** — show that `K ∪ −K` has rank 1 for a closed salient convex cone, and that the quadratic cone `{Q ≤ 0}` has rank k, is k-solid and is complemented of rank k.
- **Orbit closures and the trichotomy (3.2–3.3)** — these work with the flow that extends the semiflow to an ω-limit set, which the PoincareBendixson roadmap supplies. Whether that is available is not established here.
