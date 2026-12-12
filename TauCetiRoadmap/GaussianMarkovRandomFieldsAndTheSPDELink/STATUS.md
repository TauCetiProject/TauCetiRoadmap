<!--tauceti-status:v1 {"roadmap":"GaussianMarkovRandomFieldsAndTheSPDELink","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditioning on noisy observations; conditional moments, zero precision iff conditional independence, partial correlations (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"conditioning on the future, zeros of the factor as conditional independences, bandwidth preservation","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Gaussian law of Galerkin weights and the iterated equation; Neumann folded-Matern covariance (7.4); lattice marginal variance (7.5)","state":"partial"}],"readme_sha":"a0e0f3ab076d2c86e58bd6e4b1a7ecb197ae9d5127ac626c50cfad7eac8ae14a","roadmap":"GaussianMarkovRandomFieldsAndTheSPDELink","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: GaussianMarkovRandomFieldsAndTheSPDELink

This file documents the status of the GaussianMarkovRandomFieldsAndTheSPDELink roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Some of each end of the build has landed, and no layer is complete. Layer 1 has the canonical parametrization and block conditioning in canonical form. Layer 3 has sampling through the Cholesky factor. Layer 7 has the finite-element precisions, their sparsity and the convergence of Galerkin covariances. Nothing has landed for the Markov properties, improper fields, lattice autoregressions or Whittle's equation.

### Named results

- **Conditioning in canonical form**: if `x ~ N_C(b, Q)` on `ι ⊕ ι'`, then given the `ι'`-block `y`, the `ι`-block has law `N_C(b_ι − Q_{ιι'} y, Q_{ιι})`. This is Rue and Held's Theorem 2.5 ([`condDistrib_gaussianCanonical`](https://taucetiproject.org/docs/TauCeti/Probability/GaussianMarkov/Canonical.html#TauCeti.Probability.condDistrib_gaussianCanonical)).
- **The conditional covariance at an inverse precision**: the Schur complement of the covariance `Q⁻¹` along a block is the inverse of the complementary block of `Q`. This is the identity that lets conditioning be read off the precision ([`gaussianCondCov_inv`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/Precision.html#Matrix.gaussianCondCov_inv)).
- **Sampling through the Cholesky factor of the precision**: if `Z` is standard Gaussian and `L` is the lower Cholesky factor of `Q`, then `μ + L⁻ᵀ Z` has law `N(μ, Q⁻¹)`. This is Rue and Held's Algorithm 2.4 ([`add_inv_transpose_cholesky_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Cholesky.html#ProbabilityTheory.HasLaw.add_inv_transpose_cholesky_multivariateGaussian)).
- **Markov structure of the lumped finite-element approximation**: with a diagonal mass matrix and a stiffness matrix that vanishes off the edges of a graph, `Q_α` vanishes between vertices at graph distance greater than `α` ([`femPrecision_eq_zero_of_lt_edist`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/FiniteElementPrecision.html#TauCeti.femPrecision_eq_zero_of_lt_edist)).
- **Convergence of Galerkin covariances**: take a bounded `J : V → H` and subspaces `U n` that approximate every vector. Then `(J P_n J†)^α` converges weakly to `(J J†)^α` ([`tendsto_inner_galerkinCovariance`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Covariance.html#TauCeti.tendsto_inner_galerkinCovariance)) and also strongly. This is an abstract adaptation of Lindgren, Rue and Lindström's Theorem 3.

### Notable definitions and infrastructure

- [`gaussianLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Coordinate.html#TauCeti.Probability.gaussianLaw) is Mathlib's multivariate Gaussian read on `ι → ℝ`. It comes with its density, coordinate means and covariances, and block conditioning. It is the bridge to the coordinate-indexed Markov statements of Layer 2.
- [`femPrecision`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/FiniteElementPrecision.html#TauCeti.femPrecision) is the recursion `Q_0 = C`, `Q_1 = K`, `Q_{α+2} = K C⁻¹ Q_α C⁻¹ K`. Its [positive definiteness](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/FiniteElementPrecision.html#TauCeti.femPrecision_posDef) for `K = κ²C + G` makes the Gaussian laws of 7.1 well posed.
- New block-inverse and Schur-complement identities for matrices, such as [`inv_fromBlocks₂₂_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement.html#Matrix.inv_fromBlocks₂₂_eq). These convert covariance-side conditioning into precision-side formulas.

### Roadmap coverage

**Partial:**

- **Layer 1:** 1.1 and the block-conditioning bullet of 1.2 are done. Not yet landed:
  - conditioning on noisy observations;
  - all of 1.3, which covers conditional moments, the zero-precision criterion for conditional independence, and partial correlations.
- **Layer 3:** only the sampling bullet of 3.1 is done. Not yet landed:
  - conditioning on the future;
  - zeros of the factor;
  - bandwidth preservation.
- **Layer 7:**
  - Done: the precisions, their positive definiteness, the lumped Markov structure (7.2) and convergence (7.3).
  - Not yet landed: the Gaussian law of the Galerkin weights and the iterated equation (7.1), the folded-Matérn Neumann covariance (7.4), and the lattice marginal variance (7.5).

**Untouched:** Layers 2, 4, 5 and 6. Nothing for them appears in the evidence.

## The frontier

- **Zero precision entries are conditional independence** (`condIndepFun_iff_precision_eq_zero`): block conditioning in canonical form is now available. What remains is the `2 × 2` Gaussian independence criterion and the passage to `CondIndepFun`. This result unlocks Layer 2.2 and the zeros of the Cholesky factor in 3.2.
- **Conditioning on noisy observations** (`condDistrib_add_gaussianCanonical`): this needs the joint precision of `(X, X + E)` followed by the block-conditioning theorem that has already landed.
- **Galerkin weights are Gaussian and the iterated equation** (`hasLaw_galerkinWeights`, `hasLaw_femPrecision_add_two`): these complete 7.1 on top of `femPrecision`. The weights result needs the isonormal process of WienerChaosAndMalliavinCalculus. The iterated equation is an affine image of a Gaussian law.
- **Conditioning on the future and zeros of the Cholesky factor** (`condDistrib_cholesky_future`, `cholesky_eq_zero_iff_condIndepFun`): the sampling result gives the starting representation `x − μ = L⁻ᵀ z`. The zeros result also needs the zero-precision criterion above, and the separation and bandwidth corollaries need MatrixFactorizationsAndSparseElimination 7.1–7.2.
- **The Markov properties of laws on a product** (Layer 2.1): the three definitions and the implications from global to local to pairwise have not begun. They are independent of the Gaussian work.
