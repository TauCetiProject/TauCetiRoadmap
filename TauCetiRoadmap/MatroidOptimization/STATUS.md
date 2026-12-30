<!--tauceti-status:v1 {"roadmap":"MatroidOptimization","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the worked example: the non-matroid family on {p, q, r, s} and its suboptimal greedy maximal member","state":"done"},{"id":"Layer 3","remaining":"the worked example: the graphic matroid of the complete graph on four vertices","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the worked example: greedy sequences and the bound for the three-set coverage function","state":"done"}],"readme_sha":"67907205c4d5a1e1d1b81f9f523ee038cc4b1ff10a320f554060e785e6371f01","roadmap":"MatroidOptimization","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: MatroidOptimization

This file documents the status of the MatroidOptimization roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem and every numbered milestone of the five layers is proved. Layer 3's local rank axioms and Layer 4's closure properties, the last two gaps, are now closed. What remains is three of the README's worked examples, for Layers 2, 3 and 5.

### Named results

- **The greedy theorem and its converse** — in any matroid, a greedily built independent set weighs at least as much as every independent set of its size. Conversely, a subset-closed family on a finite type that contains ∅ is a matroid exactly when greedy maximal members are always optimal ([`TauCeti.exists_matroid_indep_iff_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.exists_matroid_indep_iff_greedy)).
- **Edmonds' matroid intersection theorem** — two matroids on one type, the first with finite ground set, have a common independent set `I` and a set `A` with `|I| = r₁(A) + r₂(Aᶜ)`. With weak duality, this is the min–max formula ([`Matroid.exists_indep_encard_eq_eRk_add_eRk_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Intersection.html#Matroid.exists_indep_encard_eq_eRk_add_eRk_compl)). Rado's theorem on independent transversals is derived from it.
- **Edmonds' packing theorem** — a matroid of finite rank has `k` disjoint bases exactly when `k(r(E) − r(T)) ≤ |E \ T|` for every `T`. It is derived, like the covering theorem, from the matroid union theorem of Nash-Williams and Edmonds ([`Matroid.exists_pairwise_disjoint_isBase_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Packing.html#Matroid.exists_pairwise_disjoint_isBase_iff)).
- **Lovász's theorem and Edmonds' minimization theorem** — a real set function is submodular exactly when its Lovász extension is convex. For submodular `f` with `f ∅ = 0`, the least value of `f` is the largest `∑ min(xᵢ, 0)` over the base polytope ([`TauCeti.isGreatest_image_sum_min_basePolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.isGreatest_image_sum_min_basePolytope)).
- **The Nemhauser–Wolsey–Fisher bound** — after `l` greedy steps on a monotone submodular function, the gap to any set of at most `k` elements shrinks by the factor `(1 − 1/k)^l`. This gives the `1 − 1/e` ratio ([`TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/SubmodularGreedy.html#TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy)).

### Notable definitions and infrastructure

- **The base polytope** ([`TauCeti.basePolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.basePolytope)) is convex and compact, and it is identified with the negative of the core of a cooperative game, so marginal vectors serve as its greedy points. Together with the closure of tight sets under union and intersection, this drives both duality theorems.
- **The Lovász extension** ([`TauCeti.lovaszExtension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/LovaszExtension.html#TauCeti.lovaszExtension)) is defined as a sum over the values of `w`, so equal coordinates need no choice of order. It joins the two halves of the roadmap: the weight of an optimal base is the extension of the rank function. For cut functions it is the capacity-weighted total variation of `w` ([`TauCeti.lovaszExtension_pairCutCapacity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/CutLovaszExtension.html#TauCeti.lovaszExtension_pairCutCapacity)).
- **Whitney's characterization of rank functions** ([`TauCeti.exists_matroid_eRk_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/RankFunction.html#TauCeti.exists_matroid_eRk_eq_iff)) builds a matroid from any cardinality-bounded, monotone, submodular function on finite sets, without assuming the type is finite. Its equivalent local form, with `r ∅ = 0`, unit increments and the two-element closure condition, is [`TauCeti.rank_axioms_iff_local`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/RankFunction.html#TauCeti.rank_axioms_iff_local).

### Roadmap coverage

All five layers have every numbered section proved.

- **Layers 1 and 2:** done.
- **Layer 3:** done. That covers 3.1 with its local axioms, together with intersection, union, packing and covering, and Rado's theorem. Packing, covering and the union matroid assume finite rank, which is weaker than the finite ground set the roadmap specifies.
- **Layer 4:** done. That covers 4.1's complement, scaling, truncation, the cardinality criterion and coverage, through to the optimal-base weight of 4.6.
- **Layer 5:** done.

The README also gives one worked example per layer, which illustrates the layer rather than adding a milestone. Those for Layers 1 and 4 are formalized ([`TauCeti.Examples.FiveBases.matroid`](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/Matroid/FiveBases.html#TauCeti.Examples.FiveBases.matroid) and the path cut function in `TauCeti.Examples.PathCut`). No formalization of the examples for Layers 2, 3 or 5 was found in the tree.

## The frontier

- **The non-matroid family of Layer 2** — the family on `{p, q, r, s}` with members `∅`, the singletons, `{p, s}` and `{q, r}`, together with a greedily built maximal member of weight `1 < 2`. It is a short computation against the greedy converse.
- **The coverage example of Layer 5** — the coverage function of three sets from 4.1, with all admissible greedy sequences and the bound for `k = 1, 2, 3`. Weighted coverage and its monotone submodularity ([`TauCeti.isSubmodular_weightedCoverage`](https://taucetiproject.org/docs/TauCeti/Order/Lattice/Submodular.html#TauCeti.isSubmodular_weightedCoverage)) are already in place.
- **The complete graph on four vertices (Layer 3)** — its graphic matroid given by sixteen bases, its rank function checked against 3.1, two disjoint bases, a cover by two independent sets, and an intersection with a second matroid. The tree has an example module named `CompleteGraph`, but it holds only a partition of four points.
