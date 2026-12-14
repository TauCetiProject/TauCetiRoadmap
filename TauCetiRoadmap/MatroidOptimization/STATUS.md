<!--tauceti-status:v1 {"roadmap":"MatroidOptimization","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"packing and covering with bases (3.4), Rado's theorem (3.5), the local-axiom form of 3.1","state":"partial"},{"id":"Layer 4","remaining":"closure properties and examples (4.1), the minimization theorems (4.5), optimal base weight as a Lovász extension (4.6)","state":"partial"},{"id":"Layer 5","state":"done"}],"readme_sha":"67907205c4d5a1e1d1b81f9f523ee038cc4b1ff10a320f554060e785e6371f01","roadmap":"MatroidOptimization","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MatroidOptimization

This file documents the status of the MatroidOptimization roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 5 are done: bases of maximum weight, the greedy theorem with its converse, and the Nemhauser–Wolsey–Fisher bound. Layers 3 and 4 are now well under way. Whitney's characterization of rank functions, the intersection theorem, the union theorem, the Lovász extension, the base polytope and Lovász's theorem are proved. Packing and covering with bases, Rado's theorem, the closure properties of 4.1, the minimization theorems and the optimal base weight as a Lovász extension are still open.

### Named results

- **The greedy theorem and its converse** — in any matroid, a greedily built independent set weighs at least as much as every independent set of its size. Conversely, a subset-closed family on a finite type that contains ∅ is a matroid exactly when greedy maximal members are always optimal ([`TauCeti.Greedy.finsum_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.Greedy.finsum_le), [`TauCeti.exists_matroid_indep_iff_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.exists_matroid_indep_iff_greedy)).
- **Edmonds' matroid intersection theorem** — for two matroids on one type, the first with finite ground set, some common independent set `I` and some set `A` satisfy `|I| = r₁(A) + r₂(Aᶜ)`, and weak duality makes this a min–max formula ([`Matroid.exists_indep_encard_eq_eRk_add_eRk_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Intersection.html#Matroid.exists_indep_encard_eq_eRk_add_eRk_compl)).
- **The matroid union theorem of Nash-Williams and Edmonds** — for finitely many matroids, a largest union of independent subsets of a finite `X` has `min_T (|X \ T| + ∑ rᵢ(T))` elements ([`Matroid.exists_iUnion_indep_encard_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Union.html#Matroid.exists_iUnion_indep_encard_eq)). Such unions are the independent sets of a matroid when every matroid has finite rank ([`Matroid.exists_matroid_indep_iff_iUnion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Union.html#Matroid.exists_matroid_indep_iff_iUnion)).
- **Lovász's theorem** — a real set function on a finite type is submodular if and only if its Lovász extension is convex, with no normalization assumed ([`TauCeti.convexOn_lovaszExtension_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.convexOn_lovaszExtension_iff)).
- **The Nemhauser–Wolsey–Fisher bound** — after `l` greedy steps on a monotone submodular function, the gap to any set of at most `k` elements has shrunk by the factor `(1 − 1/k)^l`, giving the `1 − 1/e` ratio ([`TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/SubmodularGreedy.html#TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy)).

### Notable definitions and infrastructure

- **The base polytope** ([`TauCeti.basePolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.basePolytope)) is defined for every set function. It is convex and compact, and it is identified with the negative of the core of the game `−f`, so marginal vectors serve as its greedy points. By Edmonds' greedy theorem ([`TauCeti.isGreatest_image_basePolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.isGreatest_image_basePolytope)), linear functions on it are maximized at the Lovász extension. This is the input both minimization theorems need.
- **The Lovász extension** ([`TauCeti.lovaszExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/LovaszExtension.html#TauCeti.lovaszExtension)) is a sum over the values of `w`, so equal coordinates need no choice of order. Its sorted form, evaluated along any nonincreasing listing, connects it both to marginal vectors and to the threshold criterion for optimal bases.
- **Bases of maximum weight** ([`Matroid.IsMaxWeightBase`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsMaxWeightBase)) come with three optimality criteria. The threshold criterion ([`Matroid.IsMaxWeightBase.isBasis_inter_preimage`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsMaxWeightBase.isBasis_inter_preimage)) is exactly what 4.6 needs.

### Roadmap coverage

Layers 1, 2 and 5 are done, as in the previous report. Layer 3 is partial. Whitney's characterization of rank functions ([`TauCeti.exists_matroid_eRk_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/RankFunction.html#TauCeti.exists_matroid_eRk_eq_iff)) is in the tree, although no earlier report recorded it. The intersection theorem (3.2) and the union theorem with the union matroid (3.3) are proved. No documented declaration states 3.1's equivalent local form. Packing and covering with bases (3.4) and Rado's theorem (3.5) are not found. Layer 4 is partial. The Lovász extension (4.2), the base polytope with Edmonds' theorem (4.3) and Lovász's theorem (4.4) are done. The closure properties and examples of 4.1, the minimization theorems of 4.5 and the optimal base weight of 4.6 are not found.

## The frontier

- **The weight of an optimal base as a Lovász extension (4.6)** — both inputs are now present: the threshold criterion of 1.3 and the definition of 4.2. What remains is the counting argument that identifies the number of elements of each weight with a difference of ranks.
- **Packing and covering with bases (3.4)** — apply the union theorem to the constant family indexed by `Fin k` with `X = M.E`. The union theorem is in place, so this is a direct corollary.
- **Rado's theorem on independent transversals (3.5)** — apply the intersection theorem on `ι × α`, using a comap of `M` and a partition-type matroid. The intersection theorem is in place.
- **The minimization theorems (4.5)** — the least value of `f` is the least value of its extension on the unit cube, and Edmonds' formula expresses it as the largest `∑ min(xᵢ, 0)` over the base polytope. Compactness and nonemptiness of the polytope are already proved.
- **Closure properties and examples (4.1)** — complement, truncation of a monotone submodular function, concave functions of cardinality, coverage functions and nonnegative scaling. None of these is found in the tree.
