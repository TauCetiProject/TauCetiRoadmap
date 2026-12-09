<!--tauceti-status:v1 {"roadmap":"DysonBrownianMotion","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"matrix-noise integrand classes; the mutual bracket via StochasticCalculus' bracket rather than limits of discrete sums","state":"partial"},{"id":"Layer 1","remaining":"noncollision and existence for n at least 2, closed-chamber entrance, uniqueness in law, invariant law of the Ornstein-Uhlenbeck process","state":"partial"},{"id":"Layer 2","remaining":"bracket formula for matrix Brownian motion; Dyson's theorem and eigenvalue noncollision","state":"partial"},{"id":"Layer 3","remaining":"convergence of the empirical measure process; identification of the limit with free convolution","state":"partial"}],"readme_sha":"44321941645a2e99d7961896f271bfce2d31413a679be283de67ba59a126bfd6","roadmap":"DysonBrownianMotion","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: DysonBrownianMotion

This file documents the status of the DysonBrownianMotion roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the three headline theorems is proved, and all four layers are partial. The particle system has no existence beyond one particle, Dyson's theorem is not proved, and the hydrodynamic limit has a unique limit flow but no convergence theorem.

### Named results

- **Uniqueness of Burgers flows** — a family of probability measures whose transforms solve the integrated Burgers equation is determined by its initial measure ([`IsBurgersFlow.eq`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Burgers.html#TauCeti.Probability.IsBurgersFlow.eq)). This fixes the limit object of the hydrodynamic limit.
- **Pathwise uniqueness and `ℓ²` contraction of the Dyson system** — two trajectories driven by the same path coincide if they start together ([`IsDysonPath.eq`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Basic.html#TauCeti.Probability.IsDysonPath.eq)), and their squared distance is nonincreasing ([`IsDysonPath.sum_sub_sq_le_of_le`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Basic.html#TauCeti.Probability.IsDysonPath.sum_sub_sq_le_of_le)), for every `n` and from coincident starts.
- **Infinitesimal invariance of the Hermite beta ensemble** — the Ornstein–Uhlenbeck Dyson generator integrates to zero against the Gaussian beta law, for `C²` test functions with compact support away from the collision hyperplanes ([`integral_dysonOUGenerator_hermiteBetaEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/GeneratorSymmetry.html#TauCeti.Probability.integral_dysonOUGenerator_hermiteBetaEnsemble)). The generator is also [symmetric](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/GeneratorSymmetry.html#TauCeti.Probability.integral_mul_dysonOUGenerator_hermiteBetaEnsemble_comm) for that law.
- **Hadamard's second variation formula** — the second derivative of a simple ordered eigenvalue along a Hermitian curve, which along a line `A + tB` is the repulsion sum `2 ∑ₖ |(Uᴴ B u)ₖ|² / (λᵢ − λₖ)` ([`Matrix.hasDerivAt_deriv_eigenvalues₀`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SecondVariation.html#Matrix.hasDerivAt_deriv_eigenvalues₀)). It is the second-order expansion behind the drift in Dyson's theorem.
- **The Brownian time change** — the forcing `t ↦ ∫₀^{e^t−1} (1 + r)^{−1/2} dB_r` of the exponential time change is again Brownian ([`isBrownianReal_ouTimeChangeForcing`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/OrnsteinUhlenbeck/Forcing.html#TauCeti.Probability.isBrownianReal_ouTimeChangeForcing)), as is the forcing of its logarithmic inverse. It is the probabilistic half of the reduction of the Ornstein–Uhlenbeck system to the Dyson system that §3.2 uses.

### Notable definitions and infrastructure

- **Truncated Dyson trajectories** ([`truncatedDysonPath`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Truncation.html#TauCeti.Probability.truncatedDysonPath)) solve the globally Lipschitz truncated system for any continuous forcing. They paste into a genuine solution once they avoid the chamber walls, and with adapted forcing they are [strongly adapted](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Adapted.html#TauCeti.Probability.stronglyAdapted_truncatedDysonPath) and progressively measurable. Existence therefore reduces to noncollision.
- **The Lyapunov function** `∑ xᵢ² − ∑_{i<j} log(xᵢ − xⱼ)` ([`dysonLyapunov`](https://taucetiproject.org/docs/TauCeti/Probability/DysonBrownianMotion/Lyapunov.html#TauCeti.Probability.dysonLyapunov)) has generator at most `n − 1 + 2/β` for `β ≥ 1`, and its sublevel sets lie in the truncation regions.
- **Covariance identities for the GOE and GUE directions** — sums over the coordinate directions `Eₚ` such as `∑ₚ tr(X Eₚ) tr(Y Eₚ) = n⁻¹ tr(XY)` in the Hermitian case ([`sum_trace_mul_gaussianEnsemble_single_mul_trace_mul_of_ne_one`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Covariance.html#TauCeti.Probability.sum_trace_mul_gaussianEnsemble_single_mul_trace_mul_of_ne_one)). They are the algebra behind the bracket formula.

### Roadmap coverage

Solutions are pathwise (`IsDysonSolution`, as in `Suggested.lean`), not StochasticCalculus' filtered strong solutions.

- **Layer 0** is partial. The mutual bracket of `⟨u,W⟩` and `⟨v,W⟩` holds as [convergence in probability of cross-increment sums](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/QuadraticVariation/Directional.html#TauCeti.Probability.IsPreBrownian.tendstoInMeasure_covariationSum_inner) to `⟨u,v⟩(b − a)`, but not through StochasticCalculus' bracket. The matrix-noise integrand classes are absent.
- **Layer 1** is partial. §1.1 has pathwise uniqueness, stability, comparison and the truncation machinery, but lacks existence for `n ≥ 2`, noncollision, the closed-chamber entrance and uniqueness in law. §1.2 has the Brownian time change and infinitesimal invariance, but no invariant law for the process.
- **Layer 2** is partial. §2.1 has matrix Brownian motion with its increment laws, scaling and conjugation invariance, but not the bracket formula. §2.2 has both of Hadamard's variation formulas but not the eigenvalue equation or noncollision.
- **Layer 3** is partial. §3.1 has the limit equation and its uniqueness but no convergence of empirical measures. §3.2 has the Pastur equation and the Brownian time change but not the identification with `ν ⊞ SC_t`.

## The frontier

- **Noncollision and existence for `n ≥ 2`** — show that Brownian-driven truncated trajectories almost surely stay in some truncation region on each horizon, by the logarithmic-gap argument. The Lyapunov bound, pasting and adaptedness are ready; the step needs Itô's formula from StochasticCalculus. The closed-chamber entrance comes after.
- **The invariant Gaussian beta law** — pass from infinitesimal invariance on test functions away from the collision hyperplanes to stationarity of the Ornstein–Uhlenbeck process, controlling the boundary terms. It needs the process to exist first.
- **The bracket formula and Dyson's theorem** — what remains is the bracket formula for matrix Brownian motion, Itô's formula for the eigenvalues up to the first collision, and Lévy's characterization, which are blocked on StochasticCalculus.
- **The rest of Layer 0** — the matrix-noise integrand classes, and the mutual bracket stated through StochasticCalculus' bracket rather than as a limit of discrete sums.
- **Convergence of the empirical measure process** — the `C_c²` evolution, the martingale estimate and tightness. The limit is already unique.
