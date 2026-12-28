<!--tauceti-status:v1 {"roadmap":"SymmetricHyperbolicSystems","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the L2 energy estimate, uniqueness and time reversal (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the C_r bound stated for C_b-infinity coefficients and smooth data, and the derivative-growth example for u_t - x u_x","state":"partial"},{"id":"Layer 6","remaining":"existence of a classical solution for A0 = 1 (6.2) and convergence of the scheme (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the general existence theorem 7.3","state":"partial"}],"readme_sha":"51bf88c786abda28745d9d0f03877bc6ea194fa3b2af4205154d7b0e3df14d9a","roadmap":"SymmetricHyperbolicSystems","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: SymmetricHyperbolicSystems

This file documents the status of the SymmetricHyperbolicSystems roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several layers are in place: the setup, the grid toolkit, Friedrichs' scheme with its stability theorem, most of the higher-order discrete bounds, and now finite propagation speed. The energy method still lacks the `L²` estimate, uniqueness and time reversal. The passage to the limit has reached compactness but not existence. No existence theorem has been proved yet, either for `A⁰ = 1` or in general.

### Named results

- **Finite propagation speed** — take a symmetric hyperbolic system with speed `c`, `C¹` coefficients `A⁰`, `Aʲ` and continuous `B`. A classical solution whose initial value vanishes on `B(x₀, R)` and whose source vanishes on the open cone `‖x − x₀‖ < R − ct` vanishes on that cone, with no assumption on the coefficients outside it ([`eq_zero_of_dist_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/FinitePropagation.html#TauCeti.SymmetricHyperbolic.LinearSystem.IsClassicalSolution.eq_zero_of_dist_lt)). There is also a domain-of-dependence form ([`eq_of_dist_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/FinitePropagation.html#TauCeti.SymmetricHyperbolic.LinearSystem.IsClassicalSolution.eq_of_dist_lt)).
- **Compactness of Friedrichs' scheme** — take meshes `h_l ∈ (0, 1]` under the CFL condition, with data satisfying the order-`n + 3` bounds uniformly in `l`. Along a subsequence, the space-time interpolants of the iterates then converge uniformly. This is the Arzelà–Ascoli step of §6.1 ([`exists_strictMono_tendstoUniformlyOn_friedrichsIter`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Compactness.html#TauCeti.SymmetricHyperbolic.LatticeGrid.exists_strictMono_tendstoUniformlyOn_friedrichsIter)).
- **Stability of Friedrichs' scheme** — under the CFL condition with symmetric, Lipschitz coefficients, `‖u^m‖_h ≤ e^{(nL/2 + M)mk}(‖u⁰‖_h + k Σ_{l<m} ‖g_l‖_h)` ([`gridNorm_friedrichsIter_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Energy.html#TauCeti.SymmetricHyperbolic.LatticeGrid.gridNorm_friedrichsIter_le)).
- **The uniform higher-order bound for Friedrichs' scheme** — bounded difference quotients of the coefficients up to order `r` give `Σ_{|α| ≤ r} ‖D₊^α u^m‖_h ≤ e^{(nL/2 + C)T}(U + TG)` for `mk ≤ T`, with pointwise and time-difference consequences ([`higherGridNorm_friedrichsIter_le_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/UniformBounds.html#TauCeti.SymmetricHyperbolic.LatticeGrid.higherGridNorm_friedrichsIter_le_of_le)).
- **Normalization of the time coefficient** — `u` solves the system exactly when `(A⁰)^{1/2}u` solves a normalized system with `A⁰ = 1`, the same speeds and, for `C_b^∞` data, `C_b^∞` coefficients ([`isClassicalSolution_normalize_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Normalize/Basic.html#TauCeti.SymmetricHyperbolic.LinearSystem.isClassicalSolution_normalize_iff)).

### Notable definitions and infrastructure

- **The weighted system** ([`weight`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Weighted.html#TauCeti.SymmetricHyperbolic.LinearSystem.weight)) multiplies every coefficient by a scalar weight `φ`. It yields a [weighted energy inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Weighted.html#TauCeti.SymmetricHyperbolic.LinearSystem.IsClassicalSolution.integral_weight_mul_dotProduct_A0_le) for any nonnegative `C¹` weight with fixed compact spatial support and nonpositive flux. Finite propagation speed is the case of the cone weight, and other localized estimates can use it too.
- **The space-time interpolant** ([`timeInterp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Lattice/Interpolation/Time.html#TauCeti.SymmetricHyperbolic.LatticeGrid.timeInterp)) is linear in time between the multilinear interpolants of successive time levels. It is jointly continuous, bounded and Lipschitz, and it vanishes outside a box. These properties turn discrete bounds into uniform convergence.
- **A one-sided Grönwall inequality with integrable forcing** ([`le_exp_mul_add_integral_of_hasDerivWithinAt_le_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Forcing.html#TauCeti.le_exp_mul_add_integral_of_hasDerivWithinAt_le_of_nonneg)) gives `f b ≤ e^{K(b−a)}(f a + ∫ δ)`, the shape of the roadmap's `L²` estimate.

### Roadmap coverage

Layers 1, 3 and 4 are done.

Layer 2 is partial:
- Done: §2.1, all of §2.2 (the local energy inequality, the vanishing theorem and its checks), and the integrated identity of §2.3.
- Missing: the `L²` energy estimate, uniqueness and time reversal.

Layer 5 is partial:
- Done: the uniform bound of §5.2 with its consequences.
- Missing: a single statement for `C_b^∞` coefficients and smooth data, and the growth example for `∂ₜu − x∂ₓu`. The system for that example is defined, but nothing is proved about it.

Layer 6 is partial:
- Done: §6.1 compactness.
- Missing: existence (§6.2) and convergence of the scheme (§6.3).

Layer 7 is partial:
- Done: §7.1 and §7.2.
- Missing: the existence theorem of §7.3.

## The frontier

- **Uniqueness (§2.3)** — the difference of two solutions vanishes on every cone by finite propagation speed, so what remains is to show that, when the `Aʲ` are bounded, every point of `[0, T] × ℝⁿ` lies in such a cone. Backward uniqueness also needs time reversal, which is not started.
- **The `L²` energy estimate (§2.3)** — apply the forced Grönwall inequality to the proved integrated identity, using `2⟪F, u⟫ ≤ ‖F‖² + ‖u‖²`.
- **Existence for `A⁰ = 1` (§6.2)** — the compactness limit still has to be identified as a classical solution. That means spatial derivatives via shifted difference quotients, the time equation by summing the scheme, and `C¹` regularity through an extension to `t < 0`.
- **Closing Layer 5** — state the `C_r` bound for `C_b^∞` coefficients and smooth data, and prove the derivative growth for `∂ₜu − x∂ₓu`.
- **Convergence and the general Cauchy problem (§6.3, §7.3)** — these need §6.2 and uniqueness. General existence then follows from the normalized system.
