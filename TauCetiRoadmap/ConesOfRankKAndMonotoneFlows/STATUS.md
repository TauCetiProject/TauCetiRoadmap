<!--tauceti-status:v1 {"roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conic sets (1.1), the example cones (1.4), and the conic parts of 1.3: projection norm bound and rank n − 1 complementedness","state":"partial"},{"id":"Layer 2","remaining":"pseudo-ordered points and Feng–Wang–Wu's Theorem D (2.2); 2.1 is done","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9b3112e8f4472b5c82dfa5159208729c996eddda646605b27121e635438de008","roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: ConesOfRankKAndMonotoneFlows

This file documents the status of the ConesOfRankKAndMonotoneFlows roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The rank of a set (section 1.2) and the local theory of monotone and strongly monotone semiflows (section 2.1) are done. Solid and complemented sets (1.3) are mostly done; what remains is held up by the missing predicate for conic sets (1.1). The example cones (1.4), pseudo-ordered orbits (2.2), the order structure of limit sets, vector fields and the Poincaré–Bendixson theorem for cones of rank 2 have not begun.

### Named results

- **Feng–Wang–Wu's Lemma 4.1** — under a strongly monotone semiflow, two disjoint compact sets whose points are pairwise related have open neighbourhoods whose points stay related after any fixed positive time ([`exists_isOpen_forall_sub_mem`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt.exists_isOpen_forall_sub_mem)). Its pointwise form, their Remark 3.2, is also in place.
- **Invariant ordered sets are strongly ordered** — if a strongly monotone flow maps a set of pairwise related points onto a superset of itself at some positive time, any two distinct points of it differ by an interior point of `C` ([`pairwise_sub_mem_interior`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt.pairwise_sub_mem_interior)).
- **Duality between solidity and complementedness** — in dimension n with k ≤ n, the complementary cone `closure Cᶜ` is (n − k)-solid exactly when `closure (interior C)` is complemented of rank k ([`isSolidOfRank_closure_compl_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.isSolidOfRank_closure_compl_iff)).
- **Complementedness by a map** — a set is complemented of rank k exactly when some continuous linear surjection onto a k-dimensional Hausdorff space vanishes on it only at the origin. This is the form later layers use to project ordered sets down to dimension k ([`isComplementedOfRank_iff_exists_continuousLinearMap`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.isComplementedOfRank_iff_exists_continuousLinearMap)).
- **Attainment of finite rank** — a set containing the origin of finite rank k contains a subspace of dimension exactly k ([`exists_finrank_eq_of_subspaceRank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.exists_finrank_eq_of_subspaceRank_eq)).

### Notable definitions and infrastructure

- **Strongly monotone semiflows** — [`IsStronglyMonotoneWrt`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone.html#Flow.IsStronglyMonotoneWrt) asks that distinct related points be carried, after any positive time, to points whose difference lies in the interior of `C`. It is stated for any set `C`, seen through a continuous map into an additive group.
- **Solid and complemented sets** — [`IsSolidOfRank`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.IsSolidOfRank) and [`IsComplementedOfRank`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.IsComplementedOfRank) put lower and upper bounds on the rank of a set. They are the hypotheses under which the Poincaré–Bendixson theorem for cones of rank 2 will be stated.
- **The rank of a set** — [`subspaceRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank), the supremum of the dimensions of the subspaces a set contains.

### Roadmap coverage

Layer 1 is partial. Section 1.2 is done. Its rank-zero criterion is stated for sets invariant under all scalars rather than for conic symmetric sets. Section 1.3 is done except for four items. Monotonicity of complementedness in the rank is proved only in finite dimension. The rank of the complementary cone is computed, but it cannot yet be called a cone of rank n − k without a conicity predicate. The norm bound for the quotient projection on a closed conic set is missing, and so is complementedness of rank n − 1 for every conic symmetric set. Section 1.1 (the predicate for conic sets) and section 1.4 (`K ∪ −K` and the quadratic cones) have not landed: the tree has no `IsConic` and no rank computation for either example. Layer 2 is partial: section 2.1 is done, and section 2.2 (pseudo-ordered points, Theorem D) has not begun. Layers 3, 4 and 5 are untouched.

## The frontier

- **Conic sets (1.1)** — define the predicate for sets invariant under positive scalars, relate it to `MulAction.IsInvariantBlock`, and prove its closure, topology and set-operation lemmas, including that a nonempty closed conic set contains the origin. This unblocks the rest of 1.3 and all of 1.4.
- **Pseudo-ordered orbits (2.2)** — define pseudo-ordered points, prove that they form an open set, and prove Feng–Wang–Wu's Theorem D: a strongly monotone semiflow has unordered ω-limit sets at points that are not pseudo-ordered. The neighbourhood lemmas it needs are now in place; it also relies on the PoincareBendixson roadmap's limit sets, whose state is not established here.
- **The rest of 1.3** — the lower norm bound `m ‖v‖ ≤ ‖Θ v‖` for the quotient projection on a closed conic set, complementedness of rank n − 1 for conic symmetric sets other than the whole space, and monotonicity in the rank in infinite dimension. The first two need 1.1.
- **The example cones (1.4)** — show that `K ∪ −K` has rank 1 for a closed salient convex cone, and that the quadratic cone `{Q ≤ 0}` has rank k and is k-solid and complemented of rank k.
