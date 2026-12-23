<!--tauceti-status:v1 {"roadmap":"MalliavinSteinAndFourthMoment","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"everything; blocked on the divergence, pseudo-inverse and integration-by-parts formula of WienerChaosAndMalliavinCalculus","state":"untouched"},{"id":"Layer 3","remaining":"Bouleau–Hirsch and densities on a chaos; needs the Malliavin chain rule","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Breuer–Major theorem, the quadratic total-variation rate of §6.2, and the Hermite-variation limit theorem","state":"partial"},{"id":"Layer 7","remaining":"§7.2: the bound on E|v − T_g(Z)| and the second-order Poincaré inequalities in total variation and W₁","state":"partial"}],"readme_sha":"4f18f8fd18162ed200f7f6b51a95c2192ce1b2f3fb0518353d3d577ac647fc8d","roadmap":"MalliavinSteinAndFourthMoment","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: MalliavinSteinAndFourthMoment

This file documents the status of the MalliavinSteinAndFourthMoment roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Stein bounds in total variation and Kolmogorov distance without density hypotheses, and the comparison of two Gaussian laws. Layer 7 has its covariance representation, and Layer 6 has its preliminaries. No Malliavin–Stein bound, fourth moment theorem or Breuer–Major theorem has landed. Layers 2–5 have not begun.

### Named results

- **Stein bounds without densities** — for any probability measure μ on ℝ and v > 0, the total variation distance to N(0, v) is at most twice the supremum of |∫ (v f′ − x f) dμ| over a class of C¹ functions, and the cdf error at each point is bounded the same way over a smaller class ([`tvDist_le_iSup_tvSteinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Classes.html#TauCeti.Probability.tvDist_le_iSup_tvSteinClass), [`abs_cdf_sub_le_iSup_kolSteinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Classes.html#TauCeti.Probability.abs_cdf_sub_le_iSup_kolSteinClass)).
- **Total variation between Gaussian laws** — with a common mean, the distance is at most 4|v₁ − v₂|/max(v₁, v₂) for all variances, including 0. The roadmap asks only for centred laws ([`tvDist_gaussianReal_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/TotalVariation.html#TauCeti.tvDist_gaussianReal_le)).
- **The Gaussian covariance representation** — for a standard Gaussian Z, a centred C¹ function g with polynomially growing gradient and a C¹ function φ with bounded derivative, E[g(Z) φ(g(Z))] = E[φ′(g(Z)) T_g(Z)] ([`ContDiff.integral_mul_comp_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Factor.html#ContDiff.integral_mul_comp_stdGaussian)).
- **Young's convolution inequality for sums** — on any countable additive commutative group, ‖f ⋆ g‖_q ≤ ‖f‖_p ‖g‖_r when 1 + 1/q ≤ 1/p + 1/r. Its case (4/3, 4/3; 2) on ℤ feeds §6.2 ([`tsum_norm_addConvolution_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/DiscreteConvolution/Young.html#DiscreteConvolution.tsum_norm_addConvolution_rpow_le)).
- **Positivity of fractional Gaussian noise** — for 0 ≤ H ≤ 1 the covariance ρ_H is positive semidefinite on ℤ. Its q-th powers are summable exactly when H < 1 − 1/(2q) or H = 1/2 ([`fgnCov_posSemidef`](https://taucetiproject.org/docs/TauCeti/Probability/BreuerMajor/FractionalGaussianNoise.html#TauCeti.fgnCov_posSemidef), [`summable_abs_fgnCov_pow_iff`](https://taucetiproject.org/docs/TauCeti/Probability/BreuerMajor/FractionalGaussianNoise.html#TauCeti.summable_abs_fgnCov_pow_iff)).

### Notable definitions and infrastructure

- **The Stein factor** — T_g(x) = ∫₀^∞ e⁻ᵗ E⟪∇g(x), ∇g(e⁻ᵗx + √(1 − e⁻²ᵗ) Y)⟫ dt is the finite-dimensional random variance. The second-order Poincaré inequalities will bound how far it is from v ([`gaussianSteinFactor`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Factor.html#TauCeti.Probability.gaussianSteinFactor)).
- **Bounds on Stein solutions** — for test functions with values in [0, 1], |f_h| ≤ √(π/2) and f_h is 2-Lipschitz, with sharper constants for half-lines. The Stein classes are built from these bounds ([`abs_steinSolution_le_of_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Bounds.html#TauCeti.Probability.abs_steinSolution_le_of_mem_Icc)).
- **Hermite coefficients and rank** — the rank is the least q ≥ 1 with a nonzero coefficient, and the roadmap's sanity checks for it are proved. The rank is the hypothesis of Breuer–Major ([`hermiteRank`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Hermite/Rank.html#TauCeti.hermiteRank)).

### Roadmap coverage

**Layer 1** is done. It covers the bounds on Stein solutions (§1.1), the C¹ classes with both distance bounds (§1.2) and the Gaussian comparison (§1.3).

**Layer 7** is partial. §7.1 is done: the Stein factor, its value on linear functions and the covariance representation. §7.2 has not begun: the tree has no second-order Poincaré inequality.

**Layer 6** is partial. Done are the Hermite rank, the four fractional-noise facts of §6.3 and Young's inequality for §6.2. Still missing are the Breuer–Major theorem, the quadratic total-variation rate and the Hermite-variation limit theorem.

**Layers 2–5** are untouched: the tree has none of their named targets. On the supplier side, the tree holds the isonormal process, the Wiener chaos with its expansion, and the Malliavin derivative on 𝔻¹,² with its closed graph. A search found no chain rule, divergence, Wiener-space Ornstein–Uhlenbeck semigroup, pseudo-inverse L⁻¹, multiple integrals or contractions.

## The frontier

- **Second-order Poincaré inequalities (§7.2)**: what remains is the bound E|v − T_g(Z)| ≤ (3/2)A and the total-variation and W₁ bounds. The README routes these through §2.2. However, the covariance representation applied to f in the Stein classes of §1.2, which are C¹ with bounded derivative, already gives E[v f′(g(Z)) − g(Z) f(g(Z))] = E[f′(g(Z))(v − T_g(Z))]. So this layer looks reachable without Layer 2. A finite-dimensional [Gaussian Poincaré inequality](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/Basic.html#TauCeti.Probability.poincareInequality_stdGaussian) is in the tree for the variance step.
- **Bouleau–Hirsch and densities on a chaos (Layer 3)**: the derivative and its closed graph exist. What is missing is the chain rule of WienerChaosAndMalliavinCalculus §4.3, and for §3.2 the chaos-by-chaos description of the derivative from its §4.4.
- **The Malliavin–Stein bounds (Layer 2)**: Layer 1 now supplies the whole Stein side. They are blocked on the divergence relation, the pseudo-inverse and the integration-by-parts formula of WienerChaosAndMalliavinCalculus §§5.1, 6.2 and 6.3.
- **The fourth moment theorem and Peccati–Tudor (Layers 4–5)**: these need Layer 2 together with multiple integrals, contractions and the product formula of WienerChaosAndMalliavinCalculus §§3.1 and 3.3.
- **Breuer–Major and the quadratic rate (Layer 6)**: the quadratic rate waits on §§2.2 and 4.2, and the limit theorems wait on the chaotic central limit theorem of §5.3.
