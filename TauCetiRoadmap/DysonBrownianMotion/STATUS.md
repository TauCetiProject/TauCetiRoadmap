<!--tauceti-status:v1 {"roadmap":"DysonBrownianMotion","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"matrix-noise integrand classes; brackets via StochasticCalculus' bracket rather than limits of discrete sums","state":"partial"},{"id":"Layer 1","remaining":"Brownian-driven existence and noncollision for n at least 2, closed-chamber entrance, invariant law of the Ornstein-Uhlenbeck process","state":"partial"},{"id":"Layer 2","remaining":"Dyson's theorem: the eigenvalue equation via a multidimensional Ito formula, and eigenvalue noncollision","state":"partial"},{"id":"Layer 3","remaining":"martingale estimate, tightness and convergence of the empirical measure process to the (now identified) Burgers flow","state":"partial"}],"readme_sha":"33f4a12e5fa6440e4d1ad6532475aef9304e2922b66ebdbb48a6e306a2d735d4","roadmap":"DysonBrownianMotion","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: DysonBrownianMotion

This file documents the status of the DysonBrownianMotion roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the three headline theorems is proved, and all four layers are partial. The limit object of the hydrodynamic limit is now complete: the Burgers flow exists, is unique, and equals `ν ⊞ SC_t` for compactly supported `ν`. But the Brownian-driven particle system still has no existence result beyond one particle. Dyson's theorem is not proved, and the empirical measures are not shown to converge.

### Named results

- **Identification of the limit with free convolution**: a Burgers flow of probability measures with compactly supported initial law `ν` is `t ↦ ν ⊞ SC_t` ([`IsBurgersFlow.eq_freeConv_semicircleReal`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/FreeConvolution.html#TauCeti.Probability.IsBurgersFlow.eq_freeConv_semicircleReal)).
- **Existence and uniqueness of the Burgers flow**: from every probability measure on `ℝ`, of any support, there is exactly one Burgers flow ([`existsUnique_isBurgersFlow`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/FreeConvolution.html#TauCeti.Probability.existsUnique_isBurgersFlow)).
- **Uniqueness in law for the Dyson system**: two solutions with the same parameter and start, each driven by an `n`-dimensional Brownian motion, have the same law as processes, even on different probability spaces ([`IsDysonSolution.identDistrib_of_isBrownianVector`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/UniqueLaw.html#TauCeti.Probability.IsDysonSolution.identDistrib_of_isBrownianVector)).
- **The bracket formula for matrix Brownian motion**: the cross-increment sums of `Re tr(XH)` and `Re tr(YH)` converge in probability to `(2/(βn)) Re tr(XY)(b − a)`, for `Y` [real symmetric](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/MatrixBrownian/Bracket.html#TauCeti.Probability.tendstoInMeasure_covariationSum_re_trace_mul_matrixBrownian_one) when `β = 1` and [Hermitian](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/MatrixBrownian/Bracket.html#TauCeti.Probability.tendstoInMeasure_covariationSum_re_trace_mul_matrixBrownian_of_ne_one) in the complex case.
- **Hadamard's second variation formula**: along a line `A + tB`, the second derivative of a simple ordered eigenvalue is the repulsion sum `2 ∑ₖ |(Uᴴ B u)ₖ|² / (λᵢ − λₖ)` ([`Matrix.hasDerivAt_deriv_eigenvalues₀`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SecondVariation.html#Matrix.hasDerivAt_deriv_eigenvalues₀)).

### Notable definitions and infrastructure

- **The Dyson solution map** ([`dysonSolutionMap`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Truncation.html#TauCeti.Probability.dysonSolutionMap)) is the limit of the globally Lipschitz [truncated trajectories](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Truncation.html#TauCeti.Probability.truncatedDysonPath). Every Dyson trajectory is its value, which gives uniqueness in law and adaptedness; existence reduces to noncollision.
- **The Burgers drift of the empirical transform**: on the resolvent transform of the empirical measure, the Dyson generator is `m ∂_z m` up to an error of at most `|2/β − 1| n⁻¹ |Im z|⁻³` ([bound](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/LinearStatistics.html#TauCeti.Probability.abs_dysonGenerator_resolventTransform_empiricalMeasureOfFintype_sub_le)).
- **Filtered vector Brownian motion with weighted covariation**: [pre-Brownian motion relative to a filtration](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/Filtered.html#TauCeti.Probability.IsFilteredPreBrownian) on an inner-product space. For an adapted continuous weight `H`, the [sums](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/WeightedQuadraticVariation/Covariation.html#TauCeti.Probability.IsFilteredPreBrownian.tendstoInMeasure_sum_mul_inner_sub_mul_inner_sub) `∑ H(tₘ) Δ⟨u,W⟩ Δ⟨v,W⟩` tend to `⟨u,v⟩ ∫ H`.

### Roadmap coverage

Solutions are pathwise, now shown to be adapted, and the brackets of Layers 0 and 2 are limits of discrete sums, not StochasticCalculus' bracket.

- **Layer 0** has the mutual and weighted brackets of linear functionals of vector Brownian motion in that discrete form. It lacks the matrix-noise integrand classes.
- **Layer 1**: §1.1 has pathwise uniqueness, stability, comparison, uniqueness in law, adaptedness and the truncation machinery. It has existence for at most one particle. It lacks Brownian-driven existence for `n ≥ 2`, noncollision and the closed-chamber entrance. §1.2 has the Brownian time change and infinitesimal invariance of the Gaussian beta law, but not its invariance for the process.
- **Layer 2**: §2.1 is complete, with increments, scaling, conjugation invariance and the bracket formula. §2.2 has both Hadamard variation formulas but neither the eigenvalue equation nor noncollision.
- **Layer 3**: the limit flow is done. §3.1 has the limit equation, existence and uniqueness of its solution, and the generator on linear statistics and resolvent transforms. §3.2 has the free-convolution identification of that flow and the time change. Missing are the martingale estimate, tightness and the convergence of `L_n`.

## The frontier

- **Noncollision and existence for `n ≥ 2`**: show, by the logarithmic-gap argument, that Brownian-driven truncated trajectories almost surely stay in some truncation region on each horizon. The tree has [Itô's formula](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Formula.html#TauCeti.Probability.IsItoIntegral.ito_formula) only for functions of a scalar Brownian motion. The multidimensional form this argument needs did not turn up in the tree index.
- **Dyson's theorem**: what remains is Itô's formula for the eigenvalues up to the first collision, and noncollision by comparison with Layer 1. The martingale parts can be identified with the [vector Lévy characterization](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/LevyCharacterization.html#MeasureTheory.StronglyAdapted.isFilteredPreBrownianVector_of_locally_martingale), which is in the tree. The multidimensional Itô formula is again the blocker.
- **Convergence of the empirical measure process**: the drift is computed and the limit is known, unique, and identified with `ν ⊞ SC_t`. What remains is the martingale term with its quadratic-variation estimate, tightness on `[0, T]`, and passage to the limit.
- **The invariant Gaussian beta law**: pass from infinitesimal invariance to stationarity of the Ornstein–Uhlenbeck process, controlling the boundary terms at the collision hyperplanes. The process must exist first.
- **The rest of Layer 0**: the matrix-noise integrand classes, and the brackets restated through StochasticCalculus' bracket.
