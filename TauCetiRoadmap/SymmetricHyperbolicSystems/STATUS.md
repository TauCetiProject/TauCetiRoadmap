<!--tauceti-status:v1 {"roadmap":"SymmetricHyperbolicSystems","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"local energy inequality and vanishing theorem (2.2), L2 energy estimate, uniqueness and time reversal (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the C_r bound stated for C_b-infinity coefficients and smooth data, and the derivative-growth example for u_t - x u_x","state":"partial"},{"id":"Layer 6","remaining":"existence of a classical solution for A0 = 1 (6.2) and convergence of the scheme (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the general existence theorem 7.3","state":"partial"}],"readme_sha":"51bf88c786abda28745d9d0f03877bc6ea194fa3b2af4205154d7b0e3df14d9a","roadmap":"SymmetricHyperbolicSystems","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: SymmetricHyperbolicSystems

This file documents the status of the SymmetricHyperbolicSystems roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The setup layer, the grid toolkit, Friedrichs' scheme with its stability theorem and the higher-order discrete bounds are in place. The passage to the limit has begun: the compactness step of Layer 6 is proved. The energy method still lacks finite propagation speed, the `L²` estimate and uniqueness. No existence theorem has been proved yet, either for `A⁰ = 1` or in general.

### Named results

- **Compactness of Friedrichs' scheme** — take meshes `h_l ∈ (0, 1]` under the CFL condition, with data satisfying the uniform bounds of order `n + 3` uniformly in `l`. Along a subsequence, the space-time interpolants of the iterates then converge uniformly. This is the Arzelà–Ascoli step of §6.1 ([`exists_strictMono_tendstoUniformlyOn_friedrichsIter`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Compactness.html#TauCeti.SymmetricHyperbolic.LatticeGrid.exists_strictMono_tendstoUniformlyOn_friedrichsIter)).
- **Stability of Friedrichs' scheme** — under the CFL condition with symmetric, Lipschitz coefficients, the iterates satisfy `‖u^m‖_h ≤ e^{(nL/2 + M)mk}(‖u⁰‖_h + k Σ_{l<m} ‖g_l‖_h)` ([`gridNorm_friedrichsIter_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Energy.html#TauCeti.SymmetricHyperbolic.LatticeGrid.gridNorm_friedrichsIter_le)).
- **The uniform higher-order bound for Friedrichs' scheme** — if the coefficients' difference quotients up to order `r` are bounded, then `Σ_{|α| ≤ r} ‖D₊^α u^m‖_h ≤ e^{(nL/2 + C)T}(U + TG)` for `mk ≤ T`. Pointwise and time-difference bounds follow from it ([`higherGridNorm_friedrichsIter_le_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/UniformBounds.html#TauCeti.SymmetricHyperbolic.LatticeGrid.higherGridNorm_friedrichsIter_le_of_le)).
- **The integrated energy identity** — for a classical solution vanishing outside a fixed ball, `∫⟪A⁰u, u⟫(t) − ∫⟪A⁰u, u⟫(0) = ∫₀ᵗ∫(⟪Ku, u⟫ + 2⟪F, u⟫)` ([`integral_dotProduct_A0_sub_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Energy.html#TauCeti.SymmetricHyperbolic.LinearSystem.IsClassicalSolution.integral_dotProduct_A0_sub_eq)).
- **Normalization of the time coefficient** — `u` solves the system exactly when `(A⁰)^{1/2}u` solves the normalized system with `A⁰ = 1`. The normalized system has the same speeds, and its coefficients are `C_b^∞` when the original ones are ([`isClassicalSolution_normalize_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Normalize.html#TauCeti.SymmetricHyperbolic.LinearSystem.isClassicalSolution_normalize_iff)).

### Notable definitions and infrastructure

- **The space-time interpolant** ([`timeInterp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Lattice/Interpolation/Time.html#TauCeti.SymmetricHyperbolic.LatticeGrid.timeInterp)) interpolates linearly in time between the [multilinear interpolants](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Lattice/Interpolation/Basic.html#TauCeti.SymmetricHyperbolic.LatticeGrid.interp) of successive time levels. It is jointly continuous, bounded by the grid values, and Lipschitz in `(t, x)` with constants controlled by forward differences and time increments. It also vanishes outside a box. These properties turn discrete bounds into uniform convergence of continuous functions.
- **The discrete norm of order `r`** ([`higherGridNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Lattice/HigherNorm.html#TauCeti.SymmetricHyperbolic.LatticeGrid.higherGridNorm)) is `E_r(v) = Σ_{|α| ≤ r} ‖D₊^α v‖_h`. Supporting lemmas bound it uniformly in the mesh for restrictions of smooth compactly supported data and coefficients.
- **The cone weight** ([`coneWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/ConeWeight.html#TauCeti.SymmetricHyperbolic.coneWeight)) is the smooth weight of the local energy on a cone. Its flux term has the right sign for every speed, which is the pointwise half of finite propagation speed.

### Roadmap coverage

Layers 1, 3 and 4 are done. Layer 5 is partial. §5.1, the uniform bound of §5.2 with its pointwise and time-difference consequences, and the constant-coefficient check are proved. Two things are missing: a single statement for `C_b^∞` coefficients and smooth data, and the `∂ₜu − x∂ₓu` growth example, which is only defined. Layer 2 is partial. §2.1, the integrated identity, and the sharpness and speed-`0` checks are proved. The local energy inequality, the vanishing theorem, the `L²` estimate, uniqueness and time reversal are not. Layer 6 is partial. §6.1 compactness is proved. Existence (§6.2) and convergence of the scheme (§6.3) are not. Layer 7 is partial: §7.1 and §7.2 are done, and the existence theorem of §7.3 remains.

## The frontier

- **Existence for `A⁰ = 1` (§6.2)** — identify the compactness limit, then prove it is a classical solution. The steps are: spatial derivatives via Riemann sums of shifted quotients, the time equation by summing the scheme, and `C¹` regularity through an extension to `t < 0`. The compactness theorem is proved. Convergence of the difference-quotient interpolants `W_{h,i}`, which §6.2 uses, may need its own statement.
- **Finite propagation speed (§2.2)** — differentiate the weighted energy under the integral, insert the energy identity, integrate by parts and close with Grönwall. The weight and the sign of its flux term are proved.
- **The `L²` energy estimate and uniqueness (§2.3)** — the estimate is a Grönwall argument from the proved integrated identity. Uniqueness and backward uniqueness need §2.2 and time reversal.
- **Closing Layer 5** — state the bound `Σ_{|α| ≤ r} ‖D₊^α u^m‖_h ≤ C_r` for `C_b^∞` coefficients and smooth data, and prove the derivative growth for `∂ₜu − x∂ₓu`.
- **Convergence and the general Cauchy problem (§6.3, §7.3)** — convergence of the scheme needs §6.2 and uniqueness. General existence then follows by applying §6.2 to the normalized system, together with §2.2 and §2.3.
