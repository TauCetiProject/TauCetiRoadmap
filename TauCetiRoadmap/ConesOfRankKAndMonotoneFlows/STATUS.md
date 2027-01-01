<!--tauceti-status:v1 {"roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rank n − 1 complementedness of conic symmetric sets, infinite-dimensional monotonicity in the rank, and the 1.1 lemmas on the relation and ordered sets","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.3: Feng–Wang–Wu's Lemma 4.2 and the trichotomy of Theorem B","state":"partial"},{"id":"Layer 4","remaining":"4.1 and 4.2, and the topological and rank-one forms of 4.3","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9b3112e8f4472b5c82dfa5159208729c996eddda646605b27121e635438de008","roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ConesOfRankKAndMonotoneFlows

This file documents the status of the ConesOfRankKAndMonotoneFlows roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, on monotone semiflows, is done. Layer 1 is done apart from a few statements in 1.1 and 1.3. Layer 3 has Feng–Wang–Wu's Theorem A but not the trichotomy. Layer 4 has only the reduction of ordered invariant sets of fields to dimension `k`. The Poincaré–Bendixson theorem for cones of rank 2 (Layer 5) has not begun.

### Named results

- **Feng–Wang–Wu's Theorem A** — under a strongly monotone semiflow, if `x` is pseudo-ordered and the semiflow extends to a flow on its ω-limit set, then the closure of every orbit inside that ω-limit set is ordered. ([`sub_mem_of_mem_closure_orbit`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone/OrbitClosure.html#Flow.IsStronglyMonotoneWrt.sub_mem_of_mem_closure_orbit)).
- **Feng–Wang–Wu's Theorem D** — under a strongly monotone semiflow, a point that is not pseudo-ordered has an unordered ω-limit set, for any set `C` and with no precompactness assumption ([`sub_notMem_of_not_isPseudoOrdered`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone/Basic.html#Flow.IsStronglyMonotoneWrt.sub_notMem_of_not_isPseudoOrdered)).
- **Sánchez's dichotomy for periodic orbits** — a periodic orbit of a strongly monotone semiflow is either strongly ordered or unordered. It rests on Feng–Wang–Wu's [Proposition 3.1](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone/OrbitClosure.html#Flow.IsStronglyMonotoneWrt.sub_mem_of_mem_closure_orbit_of_mem_nonwanderingSet), which says that a non-wandering point related to a different later point of its orbit has an ordered orbit closure ([`pairwise_sub_mem_interior_or_pairwise_sub_notMem_of_apply_eq_self`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Monotone/OrbitClosure.html#Flow.IsStronglyMonotoneWrt.pairwise_sub_mem_interior_or_pairwise_sub_notMem_of_apply_eq_self)).
- **Quadratic cones have rank k** — if a real quadratic form is negative definite on a `k`-dimensional subspace and positive definite on a complement, then `{Q ≤ 0}` has rank `k`, is `k`-solid and is complemented of rank `k`. The companion cone `{0 ≤ Q}` gets the complementary statements ([`subspaceRank_eq_and_isSolidOfRank_and_isComplementedOfRank_setOf_nonpos`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/QuadraticForm/Cone.html#QuadraticForm.subspaceRank_eq_and_isSolidOfRank_and_isComplementedOfRank_setOf_nonpos)).
- **Reduction of ordered invariant sets to dimension k** — take a continuous linear map whose kernel meets a closed cone only at the origin. It embeds an ordered invariant set of the flow of a Lipschitz field, and carries that flow to the flow of a globally Lipschitz field on the target. This is the field form of Hirsch–Smith's Theorem 3.17 ([`exists_lipschitzWith_flowOfLipschitz_eq_of_isConic`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/ConicReduction.html#ContinuousLinearMap.exists_lipschitzWith_flowOfLipschitz_eq_of_isConic)).

### Notable definitions and infrastructure

- **Conic sets** — [`IsConic`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Conic.html#TauCeti.IsConic) is invariance under positive scalars, placed with the general theory of modules. It is tied to Mathlib's invariance under all scalars by [`isInvariantBlock_iff_isConic`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Conic.html#TauCeti.isInvariantBlock_iff_isConic), and with it a "cone of rank `k`" can now be stated directly.
- **Solid and complemented sets** — [`IsSolidOfRank`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.IsSolidOfRank) and [`IsComplementedOfRank`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/SolidComplemented.html#TauCeti.IsComplementedOfRank) bound the [rank](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank) of a set from below and above. They are the hypotheses of the rank-2 Poincaré–Bendixson theorem.
- **The non-wandering set** — [`nonwanderingSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Nonwandering.html#Flow.nonwanderingSet) is closed, invariant and contains every ω-limit point. It carries Proposition 3.1 to limit sets.

### Roadmap coverage

Layer 2 is done, including the check that a flow preserving the order of `K` is monotone for `K ∪ −K`. Layer 1 is done except for three items, none of which the index holds:
- complementedness of rank `n − 1` for conic symmetric sets other than the whole space;
- monotonicity of complementedness in the rank in infinite dimension;
- the lemmas of 1.1 on the relation `u ∼ v` and on ordered sets.

The norm bound for the quotient projection appears in the index only as its consequence, a [Lipschitz left inverse](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/ConicProjection.html#ContinuousLinearMap.exists_lipschitzOnWith_leftInvOn_of_isConic) on ordered sets. Both example families of 1.4 are complete. Layer 3 is done through 3.2, and the Lemma 4.2 and Theorem B of 3.3 are missing. Layer 4 is partial: 4.3 has its form for fields, while 4.1, 4.2 and the topological and rank-one forms of 4.3 are absent. Layer 5 is untouched.

## The frontier

- **The trichotomy (3.3)** — prove Feng–Wang–Wu's Lemma 4.2 on compact invariant subsets of `ω(x)`, then Theorem B: for a pseudo-ordered point with precompact orbit, `ω(x)` is ordered, or consists of equilibria, or contains a proper closed ordered invariant set attracting the other orbits. Theorem A, which it builds on, is done.
- **Strongly monotone vector fields (4.1)** — define `IsStronglyMonotoneOn` and build the strongly monotone semiflow on an orbit closure. This needs PoincareBendixson's reduction of a confined solution to a globally Lipschitz field, and whether that is available is not established here.
- **Criteria for strong monotonicity (4.2)** — R. A. Smith's quadratic-form criterion for `{Q ≤ 0}`. The quadratic cones it needs are now in place.
- **The rest of 4.3** — the topological form, which gives a homeomorphism of a compact ordered invariant set onto a subset of a `k`-dimensional space, and the rank-one corollary that such a set contains no periodic orbit. The latter uses PoincareBendixson's Jordan-curve result.
- **The rest of Layer 1** — complementedness of rank `n − 1` for conic symmetric sets containing `0`, and monotonicity of complementedness in the rank beyond finite dimension.
