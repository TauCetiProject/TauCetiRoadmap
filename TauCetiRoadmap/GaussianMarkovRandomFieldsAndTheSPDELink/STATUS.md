<!--tauceti-status:v1 {"roadmap":"GaussianMarkovRandomFieldsAndTheSPDELink","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"partial correlations (condCorr_gaussianLaw_coord, 1.3)","state":"partial"},{"id":"Layer 2","remaining":"2.2: gaussianLaw_markov_tfae and IsGMRFPrecision.isGlobalMarkovLaw_and_le","state":"partial"},{"id":"Layer 3","remaining":"conditioning on the future, zeros of the factor as conditional independences, bandwidth preservation","state":"partial"},{"id":"Layer 4","remaining":"4.2: the first-order random walk and rw1Precision_spectrum","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"whittleVariance, charFun_whittleMeasure (Whittle measure is Matern), scaling by tau, stationary solutions are Matern fields","state":"partial"},{"id":"Layer 7","remaining":"Neumann folded-Matern covariance (7.4) and lattice marginal variance (7.5)","state":"partial"}],"readme_sha":"a0e0f3ab076d2c86e58bd6e4b1a7ecb197ae9d5127ac626c50cfad7eac8ae14a","roadmap":"GaussianMarkovRandomFieldsAndTheSPDELink","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GaussianMarkovRandomFieldsAndTheSPDELink

This file documents the status of the GaussianMarkovRandomFieldsAndTheSPDELink roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for partial correlations, and the finite-element layer is done through convergence (7.1–7.3). Layers 2, 3, 4 and 6 are each partly built. The lattice autoregressions of Layer 5 have not begun.

### Named results

- **Zero precision entries are conditional independence** — for `x ~ N(μ, Q⁻¹)` with `Q` positive definite, `x_i` and `x_j` are conditionally independent given the other coordinates exactly when `Q_{ij} = 0`. This is Rue and Held's Theorem 2.2 ([`condIndepFun_iff_precision_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/Precision.html#TauCeti.Probability.condIndepFun_iff_precision_eq_zero)), and the conditional mean and variance of Theorem 2.3 come with it.
- **Conditioning in canonical form** — given the other block `y`, one block of `N_C(b, Q)` is again canonical, `N_C(b_ι − Q_{ιι'} y, Q_{ιι})` ([`condDistrib_gaussianCanonical`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/Canonical.html#TauCeti.Probability.condDistrib_gaussianCanonical)). Conditioning on a noisy observation `X + E = y` is its consequence: there the parameters become `(b + Ry, Q + R)` ([`condDistrib_add_gaussianCanonical`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/Observation.html#TauCeti.Probability.condDistrib_add_gaussianCanonical)).
- **Sampling through the Cholesky factor of the precision** — if `L` is the lower Cholesky factor of `Q` and `Z` is standard Gaussian, then `μ + L⁻ᵀ Z` has law `N(μ, Q⁻¹)`. This is Rue and Held's Algorithm 2.4 ([`add_inv_transpose_cholesky_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Cholesky.html#ProbabilityTheory.HasLaw.add_inv_transpose_cholesky_multivariateGaussian)).
- **Galerkin weights are Gaussian** — for isonormal white noise `W`, the weights `K⁻¹(W ψ_i)_i` have law `N(0, K⁻¹ M K⁻¹)`, which specialises to the least-squares and Galerkin precisions `Q_1` and `Q_2`. This is Lindgren, Rue and Lindström's Theorem 2 ([`hasLaw_galerkinWeights`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/FiniteElement.html#TauCeti.IsIsonormal.hasLaw_galerkinWeights)). The iterated equation then carries `Q_α` to `Q_{α+2}`.
- **Markov structure of the lumped finite-element approximation** — with a diagonal mass matrix, `Q_α` vanishes between vertices more than `α` apart in the graph ([`femPrecision_eq_zero_of_lt_edist`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/FiniteElementPrecision.html#TauCeti.femPrecision_eq_zero_of_lt_edist)). This is what makes the SPDE approximation a Gaussian Markov random field.

### Notable definitions and infrastructure

- The pairwise, local and global Markov properties of a finite law on a product ([`IsGlobalMarkovLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MarkovLaw.html#SimpleGraph.IsGlobalMarkovLaw)) are linked by the implications from global to local to pairwise. On finite state spaces they agree with the mass-function theory. They are the target of the Gaussian theorem in 2.2.
- The improper density [`improperDensity`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/Improper.html#TauCeti.improperDensity) of a semidefinite `Q` is normalized by the generalized determinant [`pseudoDet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PseudoDet.html#Matrix.pseudoDet). The density is invariant along the null space, and its full conditionals are Gaussian. This is the setting for intrinsic fields.
- The finite-element precisions [`femPrecision`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/FiniteElementPrecision.html#TauCeti.femPrecision), `Q_{α+2} = K C⁻¹ Q_α C⁻¹ K`, are positive definite. They carry all of Layer 7.

### Roadmap coverage

- **Layer 1** is done except partial correlations (1.3).
- **Layer 2** has 2.1 done. All of 2.2 remains: the Gaussian equivalence of the zero pattern of `Q` with the three Markov properties, and `IsGMRFPrecision`.
- **Layer 3** has only sampling. Conditioning on the future, zeros of the factor and bandwidth preservation remain.
- **Layer 4** has 4.1 done. The first-order random walk of 4.2 remains.
- **Layer 6** has the spectral equation's unique solution for `κ ≠ 0` and the nonstationary null solutions. Still missing are `whittleVariance`, the Matérn characteristic function of the Whittle measure, scaling by `τ`, and the identification of stationary solutions as Matérn fields.
- **Layer 7** has 7.1–7.3 done. The Neumann folded-Matérn covariance (7.4) and the lattice marginal variance (7.5) remain.
- **Layer 5** is untouched. No conditional or simultaneous autoregression appears in the tree index.

## The frontier

- **The Markov properties of a Gaussian law** (`gaussianLaw_markov_tfae`, then `IsGMRFPrecision`). The pairwise case follows directly from the zero-precision criterion. The global case needs the conditional precision off `S` to be block diagonal across the components of `G` minus `S`. Layer 2.1 then closes the cycle.
- **Partial correlations** (`condCorr_gaussianLaw_coord`). These follow from the conditional covariance of a `2 × 2` block, which the precision-residual machinery behind the conditional moments already provides.
- **Conditioning on the future and zeros of the Cholesky factor** (`condDistrib_cholesky_future`, `cholesky_eq_zero_iff_condIndepFun`). The zero-precision criterion is now in place. The separation and bandwidth corollaries also need MatrixFactorizationsAndSparseElimination 7.1–7.2.
- **The Whittle measure is Matérn** (`charFun_whittleMeasure`, with `whittleVariance`). This needs the Matérn spectral density and characteristic function of SecondOrderRandomFields 4.1. The tree has the [Matérn correlation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Matern.html#TauCeti.maternCorrelation) itself, but I found no characteristic-function identity for it. The stationary-solution theorem of 6.2 depends on this one.
- **The spectrum of the first-order random walk** (`rw1Precision_spectrum`). The [cosine eigenvectors of the path Laplacian](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathGraph/LapSpectrum.html#SimpleGraph.lapMatrix_pathGraph_mulVec_pathCosVec) are in the tree. What remains is the identification `DᵀD` = path Laplacian, the rank, and `|κDᵀD|* = κⁿ(n + 1)`.
