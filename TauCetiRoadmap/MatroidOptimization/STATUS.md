<!--tauceti-status:v1 {"roadmap":"MatroidOptimization","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Whitney's rank-function characterization, the intersection and union theorems, packing and covering with bases, Rado's theorem","state":"untouched"},{"id":"Layer 4","remaining":"submodular examples, the Lovász extension and base polytope, Lovász's theorem, the minimization theorems, optimal base weight as a Lovász extension","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"67907205c4d5a1e1d1b81f9f523ee038cc4b1ff10a320f554060e785e6371f01","roadmap":"MatroidOptimization","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MatroidOptimization

This file documents the status of the MatroidOptimization roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Bases of maximum weight, the greedy theorem with its converse, and the Nemhauser–Wolsey–Fisher bound for greedy submodular maximization are proved, so Layers 1, 2 and 5 are done. Nothing has landed for rank functions, matroid intersection and union (Layer 3) or for the Lovász extension and base polytope (Layer 4).

### Named results

- **The greedy theorem** — in any matroid, with weights in a linearly ordered commutative monoid and no finiteness assumed, a greedily built independent set weighs at least as much as every independent set of the same size; hence a greedily built base is a base of maximum weight ([`TauCeti.Greedy.finsum_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.Greedy.finsum_le), [`TauCeti.Greedy.isMaxWeightBase`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.Greedy.isMaxWeightBase)).
- **The converse of the greedy theorem (Rado–Edmonds)** — a family of subsets of a finite type that contains the empty set and is closed under subsets is a matroid's family of independent sets exactly when every greedily built maximal member is optimal, and {0, 1}-valued weights already suffice ([`TauCeti.exists_matroid_indep_iff_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.exists_matroid_indep_iff_greedy), [`TauCeti.exists_matroid_indep_iff_greedy_indicator`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.exists_matroid_indep_iff_greedy_indicator)).
- **The Nemhauser–Wolsey–Fisher bound** — after l greedy steps on a monotone submodular function, the gap to any set of at most k elements has shrunk by at least the factor (1 − 1/k)^l, which gives the 1 − 1/e approximation ratio when l = k ([`TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/SubmodularGreedy.html#TauCeti.IsSubmodular.sub_le_pow_mul_sub_of_greedy), [`TauCeti.IsSubmodular.one_sub_exp_neg_one_mul_le_of_greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/SubmodularGreedy.html#TauCeti.IsSubmodular.one_sub_exp_neg_one_mul_le_of_greedy)).
- **The optimality criteria for bases of maximum weight** — in a matroid of finite rank with cancellative weights, a base is optimal if and only if no single exchange improves it, if and only if at every threshold its heavy elements form a basis of the heavy elements, if and only if it dominates every base through a weight-nondecreasing bijection ([`Matroid.IsBase.isMaxWeightBase_iff_forall_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsBase.isMaxWeightBase_iff_forall_exchange), [`Matroid.IsBase.isMaxWeightBase_iff_forall_isBasis`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsBase.isMaxWeightBase_iff_forall_isBasis), [`Matroid.IsBase.isMaxWeightBase_iff_forall_exists_bijOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsBase.isMaxWeightBase_iff_forall_exists_bijOn)).
- **Brualdi's symmetric exchange** — for bases B, B′ and e ∈ B \ B′ there is f ∈ B′ \ B such that both swapped sets are bases, with no finiteness assumed ([`Matroid.IsBase.exists_symm_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/SymmExchange.html#Matroid.IsBase.exists_symm_exchange)).

### Notable definitions and infrastructure

- **Bases of maximum weight** ([`Matroid.IsMaxWeightBase`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsMaxWeightBase)) compare bases by the finite sum of weights; they exist on a finite ground set for any linearly ordered commutative monoid, with no compatibility between order and addition needed. The threshold description of an optimal base ([`Matroid.IsMaxWeightBase.isBasis_inter_preimage`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsMaxWeightBase.isBasis_inter_preimage)) is exactly what 4.6 will need to identify the optimal weight with a Lovász extension of the rank function.
- **Greedily built sets** ([`TauCeti.Greedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Greedy.html#TauCeti.Greedy)) are an inductive relation over an arbitrary predicate, not only matroid independence, which is what lets the converse quantify over families that are not yet known to be matroids.

### Roadmap coverage

Layers 1, 2 and 5 are done. Layer 1 has existence of optimal bases, symmetric exchange, all three criteria (each also implying optimality without cancellation), uniqueness under injective weights and the equal weight profiles of two optimal bases. Layer 2 has every statement of 2.1 and the converse of 2.2. Layer 5 has the marginal-value inequality of 5.1 and the bound of 5.2 in its power, exponential and 1 − 1/e forms. The weight of a set appears as a `finsum` inside these statements, not as a separately named function. Layers 3 and 4 are untouched.

## The frontier

- **The characterization of rank functions (3.1)** — Whitney's theorem that a bounded, monotone, submodular `Finset α → ℕ` is the rank function of a matroid. Layer 3 depends on no other layer, so this can start immediately.
- **The matroid intersection theorem (3.2)** — Edmonds' min–max formula with its weak duality, by induction on the common finite ground set via deletion and contraction of a common nonloop. The union theorem, packing and covering with bases, and Rado's theorem on independent transversals (3.3–3.5) all reduce to it.
- **The Lovász extension and the base polytope (4.2, 4.3)** — the definitions, the sorted form, and Edmonds' theorem that the extension is the greatest value of a linear function on the base polytope; preceded by the closure properties and examples of 4.1.
- **Lovász's theorem and minimization (4.4, 4.5)** — convexity of the extension characterizes submodularity, and the two minimization theorems; both need 4.2 and 4.3.
- **The weight of an optimal base as a Lovász extension (4.6)** — the Layer 1 input is already in place, so only the definition of 4.2 is missing.
