<!--tauceti-status:v1 {"roadmap":"NormalAndPoissonApproximationForDependentSums","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the exchangeable-pair bound (2.1) and the size-bias bound (2.2) for the normal law in W₁","state":"untouched"},{"id":"Layer 3","remaining":"normal bounds for triangle (3.1) and isolated-vertex (3.2) counts of G(n, p), with the copied counts","state":"untouched"},{"id":"Layer 4","remaining":"the Arratia–Goldstein–Gordon bound with b₃ (4.1) and the size-bias and increasing-coupling Poisson bounds (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"Poisson bounds for triangles (5.1), isolated vertices (5.2) and head runs (5.3)","state":"untouched"}],"readme_sha":"807f7c43a94b7cb8c1cb3a9883dd52ec8d26cb0bf95f121f6d52f5dc72716bda","roadmap":"NormalAndPoissonApproximationForDependentSums","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: NormalAndPoissonApproximationForDependentSums

This file documents the status of the NormalAndPoissonApproximationForDependentSums roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: dependency graphs, the variable model, and the normal bound in `W₁` in terms of the largest neighbourhood. The coupling bounds for the normal law, the Poisson bounds beyond exact local independence, and every application to `G(n, p)` and head runs (Layers 2–5) have not begun.

### Named results

- **Normal approximation with a dependency graph.** For centred summands with finite fourth moments, a dependency graph with neighbourhoods of size at most `D`, and `Var(∑ Xᵢ) = s² > 0`, the normalised sum is within `D² s⁻³ ∑ E|Xᵢ|³ + 4 D^(3/2) (√π s²)⁻¹ (∑ E Xᵢ⁴)^(1/2)` of `N(0, 1)` in `W₁`. This is Ross's Theorem 3.5 with `4` in place of `√26` ([`wassersteinEDist_le_of_isDependencyGraph`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/DependencyGraph.html#TauCeti.Probability.wassersteinEDist_le_of_isDependencyGraph)).
- **The variable model.** Variables that are measurable functions of overlapping sets of independent inputs have as dependency graph the neighbourhoods given by overlap. This supplies dependency graphs for `m`-dependent sequences and for subgraph indicators ([`isDependencyGraph_of_measurable`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/DependencyGraph.html#TauCeti.Probability.isDependencyGraph_of_measurable)).
- **The variance term of the dependency-graph bound.** With `T = ∑ᵢ Xᵢ ∑_{j ∈ Nᵢ} Xⱼ`, `Var T ≤ 4 D³ ∑ E Xᵢ⁴`. This is the quadruple-counting step that turns the general dependency-neighbourhood bound into one in terms of `D` ([`IsDependencyGraph.variance_sum_mul_sum_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/DependencyGraph.html#TauCeti.Probability.IsDependencyGraph.variance_sum_mul_sum_le)).

### Notable definitions and infrastructure

- **Dependency graphs.** These are symmetric neighbourhoods containing their own index, such that subfamilies with no index of one in a neighbourhood of the other are independent. The definition is stronger than independence from the variables outside each neighbourhood, and the bound of 1.2 needs that strength ([`IsDependencyGraph`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/DependencyGraph.html#TauCeti.Probability.IsDependencyGraph)).
- **Variance of sums with few correlated pairs.** If `Y k` is uncorrelated with `Y l` outside a set `t k`, then `Var(∑ Y k) ≤ ∑ |t k| Var(Y k)`. This is a reusable counting bound of the kind the variance computations of Layer 3 will need ([`variance_sum_le_sum_card_mul_variance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Covariance/Sum.html#TauCeti.variance_sum_le_sum_card_mul_variance)).

### Roadmap coverage

- **Layer 1** is done: 1.1 (the definition and the variable model) and 1.2 (the bound in terms of `D`) are both in the tree.
- **Layers 2 to 5** are untouched. A search of the tree finds no normal bound for exchangeable pairs or size-bias couplings and no triangle or isolated-vertex counts for `G(n, p)`. It also finds no Arratia–Goldstein–Gordon bound with the term `b₃`, no Poisson bound for size-bias or increasing couplings, and no head-run count.

Several suppliers are already present. The Stein-class bound ([`wassersteinEDist_le_iSup_steinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Wasserstein.html#TauCeti.Probability.wassersteinEDist_le_iSup_steinClass)) is in the tree, and so is the local dependence theorem with exact independence ([`tvDist_le_of_dependencyNeighbourhoods`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.tvDist_le_of_dependencyNeighbourhoods)), along with `occurrences` and `intensity`.

## The frontier

- **Normal bounds from couplings (2.1, 2.2).** Both the exchangeable-pair bound and the size-bias bound remain. Neither depends on Layer 1: each needs only the Stein-class bound, which is in place, and Mathlib's conditional expectation.
- **Triangles in `G(n, p)`, normal side (3.1).** Layer 1 is in place for this. What remains is to realise triangle indicators in the variable model on the edge variables, with `D = 3n − 8`, and to compute the variance and moments. The roadmap asks for `triangleCount` to be copied from RandomGraphs, and no declaration of that name is in the tree.
- **Head runs (5.3).** This needs only the Poisson local dependence theorem, which is present, plus the variable-model argument of 1.1. What remains is the `headRunCount` definition and the bound on `b₁`.
- **Arratia–Goldstein–Gordon with `b₃` (4.1) and the coupling Poisson bounds (4.2).** These are not begun. Both rest on the Poisson Stein solution and its bounds from PoissonApproximation.
- **Isolated vertices and Poisson counts in `G(n, p)` (3.2, 5.1, 5.2).** These wait on 2.2 and 4.2 respectively, and on the copied `isolatedCount` and `triangleCount`.
