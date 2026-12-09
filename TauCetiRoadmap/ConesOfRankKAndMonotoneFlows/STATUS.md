<!--tauceti-status:v1 {"roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conic sets (1.1), solid and complemented sets (1.3), and the cones K ∪ −K and quadratic cones (1.4); rank (1.2) is done","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9b3112e8f4472b5c82dfa5159208729c996eddda646605b27121e635438de008","roadmap":"ConesOfRankKAndMonotoneFlows","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ConesOfRankKAndMonotoneFlows

This file documents the status of the ConesOfRankKAndMonotoneFlows roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just started. Of Layer 1's linear geometry, the rank of a set (section 1.2) is done. Conic sets, solid and complemented sets, and the two families of example cones have not landed. Neither have the dynamical layers: monotone semiflows, the order structure of limit sets, vector fields, and the Poincaré–Bendixson theorem for cones of rank 2.

### Named results

- **Attainment of finite rank** — if a set containing the origin has finite rank k, it contains a linear subspace of dimension exactly k. This is what lets later layers pick a k-dimensional subspace inside a cone of rank k ([`exists_finrank_eq_of_subspaceRank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.exists_finrank_eq_of_subspaceRank_eq)).
- **The top-rank criterion** — in finite dimension, a set containing the origin has rank equal to the dimension of the space if and only if it is the whole space ([`subspaceRank_eq_finrank_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank_eq_finrank_iff)).
- **Rank under preimages** — if a linear map is surjective and a set contains the origin, the rank of the set's preimage is the set's rank plus the dimension of the kernel ([`lift_subspaceRank_preimage_of_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.lift_subspaceRank_preimage_of_surjective)). Together with invariance under injective maps ([`lift_subspaceRank_image_of_injective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.lift_subspaceRank_image_of_injective)), this governs how rank behaves under quotient maps of the kind Layer 1.3 will use.
- **Additivity on products** — the rank of a product of two sets that contain the origin is the sum of their ranks ([`subspaceRank_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank_prod)).

### Notable definitions and infrastructure

- **The rank of a set** — [`subspaceRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank) is the supremum, as a cardinal, of the dimensions of the submodules contained in a set. It is defined for any set in a module over a division ring, not only for cones, and it is the invariant that makes "cone of rank k" a statement. Its basic interface follows the roadmap: monotonicity, bounds, the value on a submodule, and vanishing when the origin is missing.

### Roadmap coverage

Layer 1 is partial. Section 1.2, on rank, is done, with one difference: the criterion that rank zero means lying in `{0}` is stated for sets invariant under all scalars in a torsion-free module over a domain ([`subspaceRank_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/SubspaceRank.html#TauCeti.subspaceRank_eq_zero_iff)), not for conic symmetric sets. Nothing from section 1.1 (the predicate for conic sets), 1.3 (solid and complemented sets, and the quotient projection) or 1.4 (the cones `K ∪ −K` and the quadratic cones) has landed. Layers 2 through 5 are untouched.

## The frontier

- **Conic sets (1.1)** — define the predicate for sets invariant under positive scalars and prove its characterization against Mathlib's `MulAction.IsInvariantBlock`, its closure properties, and that a nonempty closed conic set contains the origin. This is the main prerequisite for the rest of Layer 1. It would also let the rank-zero criterion be restated in the roadmap's conic, symmetric form.
- **Solid and complemented sets (1.3)** — define k-solidity and complementedness of rank k and prove the bounds they put on rank, the characterization by a continuous linear surjection, and the lower norm bound for the quotient projection on a closed conic set. This needs 1.1, and its rank bounds can now draw on the 1.2 results that landed.
- **The example cones (1.4)** — prove that `K ∪ −K` has rank 1 for a closed salient convex cone `K`, and that the quadratic cone `{Q ≤ 0}` has rank k. The rank computations can use the image, preimage and attainment results already in place.
- **Monotone semiflows (Layer 2)** — define strongly monotone semiflows and prove the local lemmas. These use of the ambient space only its structure as a topological additive group, so they do not wait on Layer 1. They do depend on the PoincareBendixson roadmap's theory of limit sets, whose current state is not established here.
