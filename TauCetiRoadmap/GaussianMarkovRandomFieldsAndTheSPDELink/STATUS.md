<!--tauceti-status:v1 {"roadmap":"GaussianMarkovRandomFieldsAndTheSPDELink","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2: rw1Difference, rw1Precision and rw1Precision_spectrum (rank n, cosine eigenvectors, pseudo-determinant κⁿ(n+1))","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"whittleVariance, charFun_whittleMeasure (Whittle measure is Matérn), scaling by τ, stationary solutions are Matérn fields","state":"partial"},{"id":"Layer 7","remaining":"Neumann folded-Matérn covariance (7.4) and lattice marginal variance (7.5)","state":"partial"}],"readme_sha":"a0e0f3ab076d2c86e58bd6e4b1a7ecb197ae9d5127ac626c50cfad7eac8ae14a","roadmap":"GaussianMarkovRandomFieldsAndTheSPDELink","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GaussianMarkovRandomFieldsAndTheSPDELink

This file documents the status of the GaussianMarkovRandomFieldsAndTheSPDELink roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite half of the roadmap is done through the Cholesky factor: Layers 1, 2 and 3 are complete. Improper fields, the Whittle layer and the finite-element layer are each partly built (the last through convergence, 7.1–7.3). The lattice autoregressions of Layer 5 have not begun.

### Named results

- **The Markov properties of a Gaussian law** — for positive definite `Q` and any graph, `Q_{ij} = 0` on every non-adjacent pair is equivalent to `N(μ, Q⁻¹)` being pairwise, local and global Markov. This is Rue and Held's Theorem 2.4 ([`gaussianLaw_markov_tfae`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/MarkovProperty.html#SimpleGraph.gaussianLaw_markov_tfae)). Its two-point case is Theorem 2.2, [zero precision entries are conditional independence](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/Precision.html#TauCeti.Probability.condIndepFun_iff_precision_eq_zero).
- **Zeros of the Cholesky factor are conditional independences** — for `i < j`, `L_{ji} = 0` exactly when `x_i` and `x_j` are conditionally independent given the other coordinates after `i`. This is Rue and Held's Theorem 2.8 ([`cholesky_eq_zero_iff_condIndepFun`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/FactorZeros.html#TauCeti.Probability.cholesky_eq_zero_iff_condIndepFun)). Separation forces such a zero, and the factor [keeps the bandwidth](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#TauCeti.cholesky_eq_zero_of_bandwidth) of `Q`.
- **Conditioning in canonical form** — given the other block `y`, one block of `N_C(b, Q)` is again canonical, `N_C(b_ι − Q_{ιι'} y, Q_{ιι})` ([`condDistrib_gaussianCanonical`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/Canonical.html#TauCeti.Probability.condDistrib_gaussianCanonical)). Conditioning on a noisy observation, with parameters `(b + Ry, Q + R)`, follows from it.
- **Galerkin weights are Gaussian** — for isonormal white noise, the finite-element weights have law `N(0, K⁻¹ M K⁻¹)`. This is Lindgren, Rue and Lindström's Theorem 2 ([`hasLaw_galerkinWeights`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/FiniteElement.html#TauCeti.IsIsonormal.hasLaw_galerkinWeights)). The iterated equation then carries `Q_α` to `Q_{α+2}`.
- **Markov structure of the lumped finite-element approximation** — with a diagonal mass matrix, `Q_α` vanishes between vertices more than `α` apart in the graph ([`femPrecision_eq_zero_of_lt_edist`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/FiniteElementPrecision.html#TauCeti.femPrecision_eq_zero_of_lt_edist)). This is what makes the SPDE approximation a Gaussian Markov random field.

### Notable definitions and infrastructure

- The [GMRF precision](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/MarkovProperty.html#SimpleGraph.IsGMRFPrecision) for a graph is positive definite and nonzero off the diagonal exactly on the graph's edges. Such a field is globally Markov for its graph, and that graph is the least one for which the field is pairwise Markov. Later layers can state their sparsity results in this language.
- The pairwise, local and global Markov properties of a finite law on a product ([`IsGlobalMarkovLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MarkovLaw.html#SimpleGraph.IsGlobalMarkovLaw)) agree with the mass-function theory on finite state spaces. For Gaussian laws they coincide.
- The improper density [`improperDensity`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/Improper.html#TauCeti.improperDensity) of a semidefinite `Q` is normalized by the generalized determinant [`pseudoDet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PseudoDet.html#Matrix.pseudoDet). It is invariant along the null space, and its full conditionals are Gaussian, which sets up the intrinsic fields.

### Roadmap coverage

- **Layers 1, 2 and 3** are done. That covers the canonical density and conditioning, conditional moments, zero precisions and partial correlations; the Gaussian Markov theorem and GMRF precisions; and sampling, conditioning on the future, factor zeros, separation and bandwidth.
- **Layer 4** has 4.1 done. The first-order random walk of 4.2 remains.
- **Layer 6** has the unique solution of the spectral equation for `κ ≠ 0` and the nonstationary null solutions. Still missing are `whittleVariance`, the Matérn characteristic function of the Whittle measure, scaling by `τ`, and the identification of stationary solutions as Matérn fields.
- **Layer 7** has 7.1–7.3 done. The Neumann folded-Matérn covariance (7.4) and the lattice marginal variance (7.5) remain.
- **Layer 5** is untouched. No conditional or simultaneous autoregression appears in the tree index.

## The frontier

- **The Whittle measure is Matérn** (`charFun_whittleMeasure`, with `whittleVariance`). The prerequisite from SecondOrderRandomFields 4.1 is now in the tree: [the characteristic function of the Matérn spectral measure is the Matérn correlation](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MaternSpectral.html#TauCeti.charFun_maternSpectralMeasure), in every dimension. What remains is to define `whittleVariance` and rescale the Whittle density, with `θ = 1/κ`, to `σ²` times the Matérn spectral density. The `τ` scaling and the stationary-solution theorem of 6.2 then follow.
- **The spectrum of the first-order random walk** (`rw1Precision_spectrum`). The [Laplacian spectrum of the path](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathGraph/LapSpectrum.html#SimpleGraph.lapSpectrum_pathGraph) and its cosine eigenvectors are in the tree. Still needed: `rw1Difference` and `rw1Precision`, the identity that `DᵀD` is the path Laplacian, the rank `n`, and `|κDᵀD|* = κⁿ(n + 1)`.
- **The Neumann covariance is a folded Matérn covariance** (`neumannCovariance_eq_folded`, 7.4). I found nothing for it in the tree index.
- **Marginal variance of the lattice approximation** (`tendsto_latticeMaternVariance`, 7.5). I also found nothing for it in the tree index.
- **Stationary conditional and simultaneous autoregressions** (`exists_car`, `exists_sar`, Layer 5). Nothing has started. The comparison of `ℤ` with `ℤ^d`, `d ≥ 2`, needs both existence theorems first.
