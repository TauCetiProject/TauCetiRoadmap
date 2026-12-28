<!--tauceti-status:v1 {"roadmap":"MatroidOptimization","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the equivalent local-axiom form of the rank characterization in 3.1","state":"partial"},{"id":"Layer 4","remaining":"the closure properties and examples of 4.1: complement, truncation, concave functions of cardinality, coverage, scaling","state":"partial"},{"id":"Layer 5","state":"done"}],"readme_sha":"67907205c4d5a1e1d1b81f9f523ee038cc4b1ff10a320f554060e785e6371f01","roadmap":"MatroidOptimization","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: MatroidOptimization

This file documents the status of the MatroidOptimization roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem of the roadmap is proved. Layers 1, 2 and 5 are done. Layers 3 and 4 are each missing only a small piece: the local form of the rank axioms in 3.1, and the examples and closure properties of 4.1.

### Named results

- **The greedy theorem and its converse** — in any matroid, a greedily built independent set weighs at least as much as every independent set of its size. Conversely, a subset-closed family on a finite type that contains ∅ is a matroid exactly when greedy maximal members are always optimal ([`TauCeti.exists_matroid_indep_iff_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.exists_matroid_indep_iff_greedy)).
- **Edmonds' matroid intersection theorem** — two matroids on one type, the first with finite ground set, have a common independent set `I` and a set `A` with `|I| = r₁(A) + r₂(Aᶜ)`. Together with weak duality, this gives the min–max formula ([`Matroid.exists_indep_encard_eq_eRk_add_eRk_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Intersection.html#Matroid.exists_indep_encard_eq_eRk_add_eRk_compl)). Rado's theorem on independent transversals is derived from it ([`Matroid.exists_injective_indep_range_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Rado.html#Matroid.exists_injective_indep_range_iff)).
- **Edmonds' packing theorem** — a matroid of finite rank has `k` disjoint bases exactly when `k(r(E) − r(T)) ≤ |E \ T|` for every `T`. It is derived from the matroid union theorem of Nash-Williams and Edmonds, as is the covering theorem ([`Matroid.exists_pairwise_disjoint_isBase_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Packing.html#Matroid.exists_pairwise_disjoint_isBase_iff)).
- **Lovász's theorem and Edmonds' minimization theorem** — a real set function is submodular exactly when its Lovász extension is convex. For submodular `f` with `f ∅ = 0`, the least value of `f` is the largest `∑ min(xᵢ, 0)` over the base polytope ([`TauCeti.isGreatest_image_sum_min_basePolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.isGreatest_image_sum_min_basePolytope)).
- **The Nemhauser–Wolsey–Fisher bound** — after `l` greedy steps on a monotone submodular function, the gap to any set of at most `k` elements shrinks by the factor `(1 − 1/k)^l`, which gives the `1 − 1/e` ratio ([`TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/SubmodularGreedy.html#TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy)).

### Notable definitions and infrastructure

- **The base polytope** ([`TauCeti.basePolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.basePolytope)) is convex and compact, and it is identified with the negative of the core of a cooperative game, so marginal vectors serve as its greedy points. Edmonds' greedy theorem on it and the closure of tight sets under union and intersection ([`TauCeti.IsSubmodular.isSublattice_setOf_sum_eq`](https://taucetiproject.org/docs/TauCeti/Order/Lattice/Submodular.html#TauCeti.IsSubmodular.isSublattice_setOf_sum_eq)) are the inputs to both duality theorems.
- **The Lovász extension** ([`TauCeti.lovaszExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/LovaszExtension.html#TauCeti.lovaszExtension)) is defined as a sum over the values of `w`, so equal coordinates need no choice of order. It connects matroids to submodular functions: the weight of a base of maximum weight is the extension of the rank function ([`Matroid.IsMaxWeightBase.finsum_eq_lovaszExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/LovaszExtension.html#Matroid.IsMaxWeightBase.finsum_eq_lovaszExtension)).
- **Whitney's characterization of rank functions** ([`TauCeti.exists_matroid_eRk_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/RankFunction.html#TauCeti.exists_matroid_eRk_eq_iff)) builds a matroid from any cardinality-bounded, monotone, submodular function on finite sets, with no finiteness of the type assumed.

### Roadmap coverage

Layers 1, 2 and 5 are done. Layer 3 is done except for one part of 3.1: Whitney's characterization is proved, but no documented declaration states its equivalent local form (`r ∅ = 0`, unit increments, and the two-element closure condition). The intersection theorem (3.2), the union theorem with the union matroid (3.3), packing and covering with bases (3.4) and Rado's theorem (3.5) are all proved. Packing and covering assume finite rank, which is weaker than the finite ground set the roadmap specifies. Layer 4 is done except for 4.1. The Lovász extension (4.2), the base polytope (4.3), Lovász's theorem (4.4), both minimization theorems with weak duality (4.5) and the optimal base weight (4.6) are proved. None of 4.1's closure properties or examples is found in the tree.

## The frontier

- **Closure properties and examples (4.1)** — still needed: submodularity of `S ↦ f Sᶜ` and of nonnegative multiples, truncation `min (f S) c` of a monotone submodular function, the discrete-concavity criterion for `S ↦ g |S|`, and monotone submodularity of coverage functions. These are elementary and use only `TauCeti.IsSubmodular`.
- **The local form of the rank axioms (3.1)** — the equivalence of Whitney's three conditions with `r ∅ = 0`, `r S ≤ r (insert e S) ≤ r S + 1` and the two-element closure condition. The route in 3.1 already proves the ingredients of the main characterization, so this is a short addition.
