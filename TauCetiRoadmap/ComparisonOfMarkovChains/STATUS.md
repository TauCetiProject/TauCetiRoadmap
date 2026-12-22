<!--tauceti-status:v1 {"roadmap":"ComparisonOfMarkovChains","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"paths, flows and edge loads; the comparison of Dirichlet forms by paths (1.2); the canonical-path bound (1.4)","state":"untouched"},{"id":"Layer 2","remaining":"comparison of walks on a finite group by words (2.1); random against lazy adjacent transpositions, γ_rt ≤ 4n² γ_adj (2.2)","state":"untouched"},{"id":"Layer 3","state":"done"}],"readme_sha":"24316be319bbefa331a71e377689fa5344e77d1708c27ec0cddd1a5a652644e3","roadmap":"ComparisonOfMarkovChains","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: ComparisonOfMarkovChains

This file documents the status of the ComparisonOfMarkovChains roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: both the eigenvalue-by-eigenvalue comparison (3.1) and the comparison of logarithmic Sobolev constants (3.2) are proved. Layers 1 and 2, the comparison of Dirichlet forms by paths and its application to walks on finite groups, have not begun. The tree index holds no paths, flows, edge loads or canonical-path bound.

### Named results

- **Comparison of eigenvalues one by one** — take two Markov kernels reversible for measures charging every state, with `E' ≤ a E`. Then their `k`-th largest eigenvalues compare as `1 − λ'_k ≤ max_x (π(x)/π'(x)) · a · (1 − λ_k)` for every `k` ([`one_sub_transitionEigenvalues_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.one_sub_transitionEigenvalues_le)). The docstring states it for finite measures, where the roadmap asks for probability laws.
- **Courant–Fischer for a reversible chain** — the `k`-th largest eigenvalue `λ_k` is characterised through the Dirichlet form. Every subspace of dimension `k + 1` contains a nonzero `f` with `(1 − λ_k)‖f‖²_π ≤ E(f)`, and the span of the top `k + 1` eigenfunctions attains this bound ([upper half](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.IsReversible.exists_ne_zero_mul_le_dirichletForm), [lower half](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.IsReversible.exists_submodule_forall_dirichletForm_le)).
- **Comparison of logarithmic Sobolev constants** — let `π` be stationary for `κ` and `E' ≤ a E`. Then the second log-Sobolev constant is at most `max_x (π(x)/π'(x)) · a` times the first ([`logSobolevConstant_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Comparison.html#ProbabilityTheory.Kernel.logSobolevConstant_le_of_dirichletForm_le)). It needs only absolute continuity of `π` with respect to `π'`, which is weaker than the roadmap's positivity of `π'`.
- **Comparison of entropies** — on a finite space, the entropy under one probability law is at most the largest point-mass ratio times the entropy under the other. This is the first step of 3.2 ([`entropy_le_iSup_measureReal_div_mul_entropy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Finite/Comparison.html#MeasureTheory.Measure.entropy_le_iSup_measureReal_div_mul_entropy)).

### Notable definitions and infrastructure

- **The eigenvalue list of a chain**, [`transitionEigenvalues`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Eigenvalues.html#ProbabilityTheory.Kernel.transitionEigenvalues), lists the real roots of the characteristic polynomial of the transition matrix in decreasing order. For a reversible chain with a positive law it has [one entry per state](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Eigenvalues.html#ProbabilityTheory.Kernel.IsReversible.length_transitionEigenvalues), because the transition matrix is conjugate to a Hermitian matrix. This makes "the `k`-th eigenvalue" meaningful without a spectral theorem for `P` itself.
- **Comparison of spectral gaps from Dirichlet forms**, [`spectralGap_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap_le_of_dirichletForm_le), is the step that 1.3 and 2.1 consume. Its hypothesis is absolute continuity of `π` with respect to `π'`. So once 1.2 exists, the gap consequences need no new spectral input.
- **Degenerate Dirichlet forms**: [`dirichletForms_eq_zero_of_neg`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.dirichletForms_eq_zero_of_neg) shows that a negative comparison constant forces both forms to vanish. The case `a < 0` in 1.2 needs exactly this.

### Roadmap coverage

Layer 3 is done. 3.1 is proved with finite measures charging every state in place of probability laws, and 3.2 is proved under absolute continuity in place of positivity of `π'`. Layers 1 and 2 are untouched. A search of the tree index finds none of the roadmap's targets for them: `IsChainPath`, `IsPathFlow`, `edgeLoad`, `dirichletForm_le_of_edgeLoad_le`, `inv_le_spectralGap_of_edgeLoad_le`, `spectralGap_randomWalk_le`, `adjacentTransposition` and `spectralGap_randomTransposition_le` are all absent, and no differently named result turns up in their place.

## The frontier

- **Comparison of Dirichlet forms by paths (1.1–1.2)** — define paths of a chain, flows and edge loads, counting each passage through an edge. Then prove `E'(f) ≤ B E(f)` by Cauchy–Schwarz along each path. Every remaining item of Layers 1 and 2 waits on this one.
- **Canonical paths (1.4)** — prove `γ ≥ 1/B` by applying 1.2 to the chain that redraws from `π`, whose Dirichlet form is `Var_π`. It needs only 1.2.
- **Comparison of walks on a group (2.1)** — route the edges of the walk of `μ'` along words in the support of `μ`, then compute the edge load from letter counts. 1.2 and the existing gap comparison then finish the argument, with uniform `π = π'`.
- **Random against adjacent transpositions (2.2)** — define the lazy adjacent-transposition measure. Then bound the congestion of the explicit words for `(a b)` by `4n²` to get `γ_rt ≤ 4n² γ_adj`. This waits on 2.1.
