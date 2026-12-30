<!--tauceti-status:v1 {"roadmap":"LaplacianSpectraAndSpanningTrees","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","remaining":"μ of disjoint unions and K_{1,3} (11.2), weakNodalDomainCount with + c (11.1), minor models, minor monotonicity and linear forests (11.3)","state":"partial"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"f9cd97734b784eda7b3f287e88739058fe6e5c480afc9a42de0a0274fedb6001","roadmap":"LaplacianSpectraAndSpanningTrees","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: LaplacianSpectraAndSpanningTrees

This file documents the status of the LaplacianSpectraAndSpanningTrees roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Ten of the twelve layers are done. That covers everything from the incidence calculus and the matrix-tree theorems through the critical group, Fiedler's bounds, the largest eigenvalue and threshold graphs. Layer 11 has generalized Laplacians, the nodal domain theorems and the Colin de Verdière invariant, but no minors. Equilateral metric graphs (Layer 12) have not begun.

### Named results

- **Kirchhoff's matrix-tree theorem and the rooted-forest theorem** — the principal minor of the weighted Laplacian off a root set `R` is the total weight of the spanning forests rooted at `R`, so with unit weights and one root it counts spanning trees ([`det_submatrix_lapMatrix_eq_numSpanningTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/MatrixTree.html#SimpleGraph.det_submatrix_lapMatrix_eq_numSpanningTrees)).
- **Kirchhoff's resistance formula** — the effective resistance between `a` and `z` is the weight of the two-tree forests separating them divided by the weight of the spanning trees ([`effResistance_eq_sum_rootedForests_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/SpanningTree.html#TauCeti.ElectricalNetwork.effResistance_eq_sum_rootedForests_div)).
- **The critical group as a discriminant group** — for connected `G`, `K(G) ≅ C*/C ≅ F*/F` for the cut lattice `C` and the flow lattice `F`, and the group has order the number of spanning trees ([`nonempty_criticalGroup_addEquiv_dual`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/EdgeLattice.html#SimpleGraph.nonempty_criticalGroup_addEquiv_dual), [`natCard_criticalGroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/CriticalGroup.html#SimpleGraph.natCard_criticalGroup)).
- **Fiedler's lower bound** — the algebraic connectivity is at least `2κ'(1 - cos(π/n))`, with equality for the path. The proof rests on the discrete Wirtinger inequality ([`two_mul_edgeConnectivity_mul_le_algebraicConnectivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Fiedler/LowerBound.html#SimpleGraph.two_mul_edgeConnectivity_mul_le_algebraicConnectivity)).
- **The Graham–Pollak determinant** — the distance matrix of a tree on `n` vertices has determinant `(-1)^{n-1}(n - 1)2^{n-2}` ([`IsTree.det_distMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistMatrix.html#SimpleGraph.IsTree.det_distMatrix)).

### Notable definitions and infrastructure

- **The oriented incidence matrix and its lattices.** It satisfies `BBᵀ = L` and is totally unimodular, and its cut space is the orthogonal complement of the cycle space. Its integral cut and flow lattices are mutual orthogonal complements and primitive. That is what makes the critical group a discriminant group ([`flowLattice`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/EdgeLattice.html#SimpleGraph.flowLattice)).
- **Generalized Laplacians.** These are symmetric matrices that are negative on edges and zero off them, a class closed under diagonal shifts and positive scaling. It carries the Duval–Reiner form identity behind the Davies–Gladwell–Leydold–Stadler [nodal domain theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/NodalDomain.html#SimpleGraph.IsGeneralizedLaplacian.strongNodalDomainCount_le) ([`IsGeneralizedLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Generalized.html#SimpleGraph.IsGeneralizedLaplacian)).
- **The Colin de Verdière invariant.** `μ(G)` is the largest corank of a generalized Laplacian with one simple negative eigenvalue that satisfies the strong Arnold hypothesis. It is isomorphism-invariant and bounded by `n - 1` ([`colinDeVerdiere`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/ColinDeVerdiere.html#SimpleGraph.colinDeVerdiere)).

### Roadmap coverage

Layers 1 to 10 are done. Three of them closed most recently.

- **Layer 4** gained the lattice descriptions (4.2).
- **Layer 6** gained Fiedler's lower bound (6.2).
- **Layer 9** gained the [comparison `ν₁ ≤ q₁`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/Comparison.html#SimpleGraph.largestLapEigenvalue_le_signlessLapEigenvalues), with equality exactly for bipartite connected graphs. It also gained the [equality cases](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/LargestEigenvalue.html#SimpleGraph.largestLapEigenvalue_eq_iff) for `Δ + 1`, the Anderson–Morley bound and `2Δ`.

Layer 11 is partial:

- **11.1** has generalized Laplacians, the strong nodal domain theorem for them, and a weak nodal domain theorem counted over maximal sign-consistent connected sets. The roadmap's `weakNodalDomainCount`, with its `+ c` bound for disconnected graphs, is not in the tree index.
- **11.2** has the definitions and `μ` for complete and edgeless graphs. It lacks disjoint unions, components and `μ(K_{1,3}) = 2`.
- **11.3** has nothing on minors. The tree index has single-edge contraction but no minor models.

Layer 12 is untouched.

## The frontier

- **Disjoint unions and components for `μ` (11.2).** The target is `μ(G + H) = max(μ(G), μ(H))` when either part has an edge, through the component formula, and then `μ(K_{1,3}) = 2`. The block-diagonal structure of generalized Laplacians over components is in place.
- **The weak nodal bound in the roadmap's form (11.1).** The target is `weakNodalDomainCount` with the bound `#{λ < θ} + c` for generalized Laplacians on possibly disconnected graphs. Whether the existing weak theorem already covers this is unclear from its summary.
- **Minor models (11.3).** The targets are `MinorModel` and `IsMinor`, transitivity, the equivalence with deletion and contraction steps, and the `K₃` and `K_{1,3}` minor facts. Edge contraction already exists to build on.
- **Minor monotonicity and linear forests (11.3).** These are `μ` monotone under minors, then `μ(G) ≤ 1` exactly for disjoint unions of paths. Both wait on the minor models and on 11.2. The perturbation argument through the strong Arnold hypothesis is the hard step.
- **Equilateral metric graphs (Layer 12).** Nothing has been started. The first step is the standard eigenspaces of an oriented graph with edge lengths, and Weyl's law comes last.
