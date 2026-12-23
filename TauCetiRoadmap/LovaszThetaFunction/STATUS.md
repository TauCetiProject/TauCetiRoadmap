<!--tauceti-status:v1 {"roadmap":"LovaszThetaFunction","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the vertex-transitive equality ϑ(G) ϑ(Ḡ) = n (4.2) and the ratio bound ϑ(G)(d − λₙ) ≤ n(−λₙ) for regular graphs (4.3)","state":"partial"},{"id":"Layer 5","remaining":"define the Shannon capacity and prove its limit (5.1), Lovász's bound α ≤ Θ ≤ ϑ (5.2) and Θ(C₅) = √5 (5.3)","state":"untouched"}],"readme_sha":"4231c6e43249d3ebcd44511431a25266a61350d7f69aca1b46aa2f041c0caa43","roadmap":"LovaszThetaFunction","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: LovaszThetaFunction

This file documents the status of the LovaszThetaFunction roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done: `ϑ` has its three equal forms, the sandwich theorem and the complement inequality hold, and `ϑ` is multiplicative under the strong product. Layer 4 has the odd-cycle formula but not the vertex-transitive equality or the ratio bound, and the Shannon capacity (Layer 5) has not begun.

### Named results

- **The three forms of the Lovász theta function** — on a nonempty vertex set, `ϑ(G)` is the least handle cost of an orthonormal representation of `G` and the least largest eigenvalue of a symmetric matrix equal to `1` at non-adjacent pairs, and both minima are attained ([`isLeast_orthonormalRepresentation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/ThreeForms.html#SimpleGraph.isLeast_orthonormalRepresentation), [`isLeast_eigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/ThreeForms.html#SimpleGraph.isLeast_eigenvalue)).
- **The sandwich theorem** — `α(G) ≤ ϑ(G)`, and `ϑ(G) ≤ k` whenever the vertices are covered by `k` cliques ([`indepNum_le_lovaszTheta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Sandwich.html#SimpleGraph.indepNum_le_lovaszTheta), [`lovaszTheta_le_of_colorable_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Sandwich.html#SimpleGraph.lovaszTheta_le_of_colorable_compl)).
- **Lovász's multiplicativity** — `ϑ(G ⊠ H) = ϑ(G) ϑ(H)` for the strong product, and hence `ϑ(G^⊠k) = ϑ(G)^k` for every `k` ([`lovaszTheta_strongProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/StrongProduct.html#SimpleGraph.lovaszTheta_strongProd), [`lovaszTheta_strongPow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/StrongProduct.html#SimpleGraph.lovaszTheta_strongPow)).
- **The theta function of odd cycles** — for odd `n ≥ 3`, `ϑ(Cₙ) = n cos(π/n)/(1 + cos(π/n))`, so in particular `ϑ(C₅) = √5` ([`lovaszTheta_cycleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/CycleGraph.html#SimpleGraph.lovaszTheta_cycleGraph), [`lovaszTheta_cycleGraph_five`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/CycleGraph.html#SimpleGraph.lovaszTheta_cycleGraph_five)).
- **The complement inequality** — every graph on `n` vertices has `n ≤ ϑ(G) ϑ(Ḡ)`; this is one half of the vertex-transitive equality ([`card_le_lovaszTheta_mul_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Sandwich.html#SimpleGraph.card_le_lovaszTheta_mul_compl)).

### Notable definitions and infrastructure

- **The theta function** ([`lovaszTheta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Basic.html#SimpleGraph.lovaszTheta)) is defined in the semidefinite form and comes with [attainment](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Basic.html#SimpleGraph.isGreatest_lovaszTheta), bounds, antitonicity and isomorphism invariance. Every later layer is stated about it.
- **Strong products and powers** ([`strongProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.strongProd), [`strongPow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.strongPow)) come with splitting isomorphisms and [supermultiplicativity of the independence number](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.indepNum_mul_le_indepNum_strongPow_add) along strong powers. This is the input Fekete's lemma needs for the Shannon capacity.
- **Attained witnesses for the dual forms** ([`exists_orthonormalRepresentation_lovaszTheta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/ThreeForms.html#SimpleGraph.exists_orthonormalRepresentation_lovaszTheta)) give an orthonormal representation whose handle achieves exactly `ϑ(G)`. The tensor-product arguments for the complement inequality and for multiplicativity both start from this witness.

### Roadmap coverage

Layer 1 is done: 1.1 to 1.3 are proved, and the pentagon value `ϑ(C₅) = √5` is established. Layers 2 and 3 are done: they cover the sandwich theorem (2.1), the complement inequality (2.2), the strong product (3.1) and multiplicativity (3.2). Layer 4 is partial. 4.1 is done, but the vertex-transitive equality `ϑ(G) ϑ(Ḡ) = n` (4.2) and the ratio bound `ϑ(G)(d − λₙ) ≤ n(−λₙ)` for regular graphs (4.3) have not been found in the tree. Layer 5 is untouched: no Shannon capacity is defined.

## The frontier

- **The Shannon capacity as a limit (5.1)** — define `Θ` as the supremum over `k ≥ 1` of `α(G^⊠k)^(1/k)` and prove convergence by Fekete's lemma. The supermultiplicativity it needs is already proved.
- **Lovász's bound (5.2)** — `α(G) ≤ Θ(G) ≤ ϑ(G)`. Once 5.1 is defined, this follows directly from the sandwich theorem and `ϑ(G^⊠k) = ϑ(G)^k`, which are both proved.
- **The capacity of the pentagon (5.3)** — `Θ(C₅) = √5`. The value `ϑ(C₅) = √5` is proved. What remains is the independent set `{(i, 2i mod 5)}` of size five in `C₅ ⊠ C₅`, and then 5.1 and 5.2.
- **The ratio bound for `ϑ` (4.3)** — bound `ϑ` through the admissible matrix `A = J + xB` of 1.3, with `B` the adjacency matrix. Its SpectralGraphBounds inputs are in the tree: [`smallestEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.smallestEigenvalue) and the [lower Rayleigh bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.le_dotProduct_mulVec_adjMatrix). The upper bound of 1.3 is proved as well.
- **Vertex-transitive graphs (4.2)** — the `≥` half is the complement inequality. The `≤` half needs a maximizer averaged over the automorphism group and its row-sum argument. Tau Ceti now has a [`IsVertexTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Transitive.html#SimpleGraph.IsVertexTransitive) predicate, which could replace the README's hand-written hypothesis.
