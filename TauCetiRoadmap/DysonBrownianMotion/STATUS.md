<!--tauceti-status:v1 {"roadmap":"DysonBrownianMotion","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"matrix-noise integrand classes; the mutual bracket via StochasticCalculus' bracket rather than limits of discrete sums","state":"partial"},{"id":"Layer 1","remaining":"Brownian-driven existence and noncollision for n at least 2, closed-chamber entrance, uniqueness in law, invariant law of the Ornstein-Uhlenbeck process","state":"partial"},{"id":"Layer 2","remaining":"Dyson's theorem: the eigenvalue equation via Ito's formula and Levy's characterization, and eigenvalue noncollision","state":"partial"},{"id":"Layer 3","remaining":"martingale estimate, tightness and convergence of the empirical measure process; identification of the limit with free convolution","state":"partial"}],"readme_sha":"33f4a12e5fa6440e4d1ad6532475aef9304e2922b66ebdbb48a6e306a2d735d4","roadmap":"DysonBrownianMotion","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: DysonBrownianMotion

This file documents the status of the DysonBrownianMotion roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the three headline theorems is proved, and all four layers are partial. Matrix Brownian motion has its full §2.1 API. But the Brownian-driven particle system has no existence result beyond one particle, Dyson's theorem is not proved, and the hydrodynamic limit has a unique limit flow but no convergence theorem.

### Named results

- **The bracket formula for matrix Brownian motion**: the cross-increment sums of `Re tr(XH)` and `Re tr(YH)` converge in probability to `(2/(βn)) Re tr(XY)(b − a)`, for `Y` [real symmetric](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/MatrixBrownian/Bracket.html#TauCeti.Probability.tendstoInMeasure_covariationSum_re_trace_mul_matrixBrownian_one) when `β = 1` and [Hermitian](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/MatrixBrownian/Bracket.html#TauCeti.Probability.tendstoInMeasure_covariationSum_re_trace_mul_matrixBrownian_of_ne_one) in the complex case.
- **Uniqueness of Burgers flows**: a family of probability measures whose transforms solve the integrated Burgers equation is determined by its initial measure ([`IsBurgersFlow.eq`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Burgers.html#TauCeti.Probability.IsBurgersFlow.eq)).
- **Pathwise uniqueness of the Dyson system**: two trajectories driven by the same path coincide if they start together ([`IsDysonPath.eq`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Basic.html#TauCeti.Probability.IsDysonPath.eq)), for every `n` and from coincident starts.
- **Infinitesimal invariance of the Hermite beta ensemble**: the Ornstein–Uhlenbeck Dyson generator integrates to zero against the Gaussian beta law, for `C²` test functions with compact support away from the collision hyperplanes ([`integral_dysonOUGenerator_hermiteBetaEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/GeneratorSymmetry.html#TauCeti.Probability.integral_dysonOUGenerator_hermiteBetaEnsemble)).
- **Hadamard's second variation formula**: along a line `A + tB`, the second derivative of a simple ordered eigenvalue is the repulsion sum `2 ∑ₖ |(Uᴴ B u)ₖ|² / (λᵢ − λₖ)` ([`Matrix.hasDerivAt_deriv_eigenvalues₀`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SecondVariation.html#Matrix.hasDerivAt_deriv_eigenvalues₀)).

### Notable definitions and infrastructure

- **Truncated Dyson trajectories** ([`truncatedDysonPath`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Truncation.html#TauCeti.Probability.truncatedDysonPath)) solve the globally Lipschitz truncated system for any continuous forcing. Once they avoid the chamber walls they paste into a genuine solution, so existence reduces to noncollision.
- **The Burgers drift of the empirical transform**: on the resolvent transform of the empirical measure, the Dyson generator is the Burgers drift `m ∂_z m` up to an error of at most `|2/β − 1| n⁻¹ |Im z|⁻³` ([bound](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/LinearStatistics.html#TauCeti.Probability.abs_dysonGenerator_resolventTransform_empiricalMeasureOfFintype_sub_le)). It is the drift half of the §3.1 evolution equation.
- **Covariance sums over the GOE and GUE coordinate directions**: entry covariances, trace covariances, and the [drift sum](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Covariance.html#TauCeti.Probability.sum_norm_star_dotProduct_mulVec_gaussianEnsemble_one_single_sq) and [bracket sum](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Covariance.html#TauCeti.Probability.sum_re_star_dotProduct_mulVec_gaussianEnsemble_one_single_mul_re) of the quadratic forms `u* E v`. They carry the bracket formula and the algebra of the eigenvalue Itô computation.

### Roadmap coverage

Solutions are pathwise, not StochasticCalculus' filtered strong solutions, and the brackets of Layers 0 and 2 are limits of discrete cross-increment sums.

- **Layer 0** has the mutual bracket of linear functionals of vector Brownian motion in that discrete form. It lacks the matrix-noise integrand classes.
- **Layer 1**: §1.1 has pathwise uniqueness, stability, comparison and the truncation machinery. It has existence for at most one particle and, for two particles, only the explicit zero-noise trajectory. It lacks Brownian-driven existence for `n ≥ 2`, noncollision, the closed-chamber entrance and uniqueness in law. §1.2 has the Brownian time change and infinitesimal invariance, but not the invariant law of the process.
- **Layer 2**: §2.1 has matrix Brownian motion with increment laws, scaling, conjugation invariance and the bracket formula. §2.2 has both of Hadamard's variation formulas but neither the eigenvalue equation nor noncollision.
- **Layer 3**: §3.1 has the limit equation, its uniqueness and the generator on linear statistics and on the resolvent transform. It lacks the martingale estimate, tightness and convergence. §3.2 has the Pastur equation and the time change, but not the identification with `ν ⊞ SC_t`. No free additive convolution turned up in the tree index.

## The frontier

- **Noncollision and existence for `n ≥ 2`**: show, by the logarithmic-gap argument, that Brownian-driven truncated trajectories almost surely stay in some truncation region on each horizon. The tree now has [Itô's formula](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Formula.html#TauCeti.Probability.IsItoIntegral.ito_formula) for `C²` functions of a scalar Brownian motion. The multidimensional form this argument needs did not turn up in the tree index.
- **Dyson's theorem**: the bracket formula, both variation formulas and the covariance sums are in place. What remains is Itô's formula for the eigenvalues up to the first collision, identifying the martingale parts by Lévy's characterization, and noncollision by comparison with Layer 1. The first two need the multidimensional Itô formula and Lévy's characterization from StochasticCalculus.
- **Convergence of the empirical measure process**: the drift is computed; what remains is the martingale term with its quadratic-variation estimate, tightness on `[0, T]`, and passage to the limit Burgers flow, already known to be unique.
- **The invariant Gaussian beta law**: pass from infinitesimal invariance to stationarity of the Ornstein–Uhlenbeck process, controlling the boundary terms at the collision hyperplanes. The process must exist first.
- **The rest of Layer 0**: the matrix-noise integrand classes, and the brackets restated through StochasticCalculus' bracket.
