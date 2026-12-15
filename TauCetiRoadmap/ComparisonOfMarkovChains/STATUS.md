<!--tauceti-status:v1 {"roadmap":"ComparisonOfMarkovChains","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"paths, flows and edge loads; the comparison of Dirichlet forms by paths; the canonical-path bound","state":"unassessed"},{"id":"Layer 2","remaining":"comparison of walks on a finite group by words; random against adjacent transpositions","state":"unassessed"},{"id":"Layer 3","remaining":"3.1: transitionEigenvalues and the eigenvalue-by-eigenvalue comparison one_sub_transitionEigenvalues_le","state":"partial"}],"readme_sha":"4949d0bc705538f0d099be6df813374463f0ad29c81de294af7c147a56eed7d8","roadmap":"ComparisonOfMarkovChains","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ComparisonOfMarkovChains

This file documents the status of the ComparisonOfMarkovChains roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The comparison of logarithmic Sobolev constants (3.2) is proved, which gives half of Layer 3. These reports have not established anything about the path comparison of Layer 1, the comparison of walks on groups in Layer 2, or the eigenvalue-by-eigenvalue comparison of 3.1.

### Named results

- **Comparison of logarithmic Sobolev constants** — let `π` be stationary for `κ`, let `π` be absolutely continuous with respect to `π'`, and suppose `E' ≤ a E`. Then the log-Sobolev constant of the second chain is at most `max_x (π(x)/π'(x)) · a` times that of the first: [`logSobolevConstant_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Comparison.html#ProbabilityTheory.Kernel.logSobolevConstant_le_of_dirichletForm_le). The roadmap asks for `π'` to be positive everywhere, and absolute continuity is a weaker hypothesis.
- **Comparison of entropies** — on a finite space, under absolute continuity, the entropy under one probability measure is at most the largest point-mass ratio times the entropy under the other. This is the first step of 3.2 (Aldous–Fill, Lemma 8.38): [`entropy_le_iSup_measureReal_div_mul_entropy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Finite/Comparison.html#MeasureTheory.Measure.entropy_le_iSup_measureReal_div_mul_entropy).
- **The variational formula for entropy** — for every constant `u > 0`, `Ent_μ(g) ≤ ∫ (g (log g − log u) − (g − u)) dμ`, with equality at the mean. This is the tangent-line bound behind the entropy comparison: [`entropy_le_integral_mul_log_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Duality.html#MeasureTheory.Measure.entropy_le_integral_mul_log_sub).

### Notable definitions and infrastructure

- **Comparison of spectral gaps from Dirichlet forms**, [`spectralGap_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap_le_of_dirichletForm_le), is already in the library, and its hypothesis is that `π` is absolutely continuous with respect to `π'`. The roadmap takes this result from MarkovChainMixing 2.4, and 1.3, 2.1 and 3.1 all rely on it. That leaves the comparison of Dirichlet forms by paths as the main missing ingredient for Layers 1 and 2.
- **Degenerate Dirichlet forms**: a negative comparison constant forces both forms to vanish ([`dirichletForms_eq_zero_of_neg`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.dirichletForms_eq_zero_of_neg)). The roadmap's case splits at `a < 0`, in 1.2, 3.1 and 3.2, need exactly this.

### Roadmap coverage

Layer 3 is partial. 3.2 is done, with a weaker hypothesis than the roadmap's positivity of `π'`. 3.1 is not established: these reports record neither `transitionEigenvalues` nor `one_sub_transitionEigenvalues_le`. Layers 1 and 2 are unassessed. No report so far records paths, flows, edge loads, the comparison of Dirichlet forms, the canonical-path bound, the comparison of walks on groups or the adjacent-transposition bound. This snapshot cannot rule out that some of that material exists in the library without being recorded here.

## The frontier

- **Comparison of Dirichlet forms by paths (1.1–1.2)** — define `IsChainPath`, `IsPathFlow` and `edgeLoad`, then prove `dirichletForm_le_of_edgeLoad_le` by Cauchy–Schwarz along each path. This is the gateway result for all of Layers 1 and 2.
- **Canonical paths (1.4)** — `inv_le_spectralGap_of_edgeLoad_le`, which follows from 1.2 applied to the chain that redraws from `π`, whose Dirichlet form is `Var_π`.
- **Comparison of walks on a group (2.1) and adjacent against random transpositions (2.2)** — words in the generators route the edges, and then 1.2 and the existing gap comparison finish the argument. 2.2 needs the explicit word for `(a b)` and the bound `B ≤ 4n²`. Both wait on 1.2.
- **Eigenvalues one by one (3.1)** — define `transitionEigenvalues` as the sorted real roots of the characteristic polynomial, then prove `1 − λ'_k ≤ max_x (π(x)/π'(x)) · a · (1 − λ_k)` through Tau Ceti's Courant–Fischer formula. This is independent of Layers 1 and 2.
