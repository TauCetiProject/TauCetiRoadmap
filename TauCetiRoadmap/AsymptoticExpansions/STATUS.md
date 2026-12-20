<!--tauceti-status:v1 {"roadmap":"AsymptoticExpansions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the order-symbol checks sin(πx + 1/x) = O(1/x) on ℤ, e^{ix} = O(1) and 2.1.9 of 1.2","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"rotation of the path 4.3, Lerch uniqueness, convolution and inversion at jumps 4.4a, Haar's method 4.5","state":"partial"},{"id":"Layer 5","remaining":"Laplace's method on a contour 5.4, saddle points 5.5, and the several-variable sections 5.6–5.9","state":"partial"},{"id":"Layer 6","remaining":"stationary phase at an endpoint 6.2 and at a nondegenerate critical point in several variables 6.4–6.5","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"oscillatory tails of 8.3 and Laplace transforms with a small parameter 8.5","state":"partial"},{"id":"Layer 9","remaining":"the alpha = 1 fractional-integral identity 2.6.46","state":"partial"},{"id":"Layer 10","remaining":"actual solutions, Stokes multipliers and late coefficients at a rank-one irregular singularity (10.4)","state":"partial"},{"id":"Layer 11","remaining":"the differentiated Case I expansions of 11.4, if not already inside the Case I statements","state":"partial"},{"id":"Layer 12","remaining":"solutions when the characteristic roots have equal modulus (12.1) and the coincident-root case 12.2","state":"partial"},{"id":"Layer 13","remaining":"the Euler–Maclaurin examples 2.10.3–2.10.6, entire functions defined by power series 13.5, and the meromorphic case 13.6a","state":"partial"}],"readme_sha":"f0d344b761474ea96bc08e0df114b253d01c55053067f5e22a82c8acf78ec94e","roadmap":"AsymptoticExpansions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AsymptoticExpansions

This file documents the status of the AsymptoticExpansions roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has results, and Layers 2, 3 and 7 are complete. Four areas are still open: everything in several variables (5.6–5.9, 6.4–6.5); contours, saddle points and stationary phase at an endpoint (5.4–5.5, 6.2); the rest of the complex Laplace transform (4.3, 4.4a, 4.5); and the actual solutions at a rank-one irregular singularity (10.4).

### Named results

- **Laplace's method on the real line** — if `p(t) − p(a) ∼ ∑ p_s (t−a)^{s+μ}` with `p₀ > 0` and `q(t) ∼ ∑ q_s (t−a)^{s+λ−1}`, then `e^{x p(a)} ∫_a^∞ e^{−x p(t)} q(t) dt ∼ ∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}`, with the coefficients `b_s` of DLMF 2.3.15 ([`Asymptotics.hasAsymptoticExpansion_laplace_method`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/RealLine.html#Asymptotics.hasAsymptoticExpansion_laplace_method)).
- **Watson's lemma, in sectors and for general kernels** — if `q(t) ∼ ∑ c_s t^{α_s−1}` at `0+`, then `∫₀^∞ e^{−zt} q(t) dt ∼ ∑ Γ(α_s) c_s z^{−α_s}` in `|ph z| ≤ π/2 − δ` ([`Asymptotics.hasAsymptoticExpansion_laplace_sector`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Basic.html#Asymptotics.hasAsymptoticExpansion_laplace_sector)). For general kernels, the Mellin transform of the kernel replaces `Γ` ([`Asymptotics.hasAsymptoticExpansion_integral_kernel_mul_of_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Kernel.html#Asymptotics.hasAsymptoticExpansion_integral_kernel_mul_of_isBigO)).
- **Inverse Laplace transforms of expansions** — if `Q(z) ∼ ∑ Γ(α_s) a_s z^{−α_s}` in a closed half-plane, and `Q′` has the differentiated expansion, then the Bromwich integral `q(t)` exists, does not depend on the line, and `q(t) ∼ ∑ a_s t^{α_s−1}` as `t → 0+`, DLMF 2.4.4–2.4.5 ([`Asymptotics.exists_inverseLaplace_hasExpansion`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Bromwich.html#Asymptotics.exists_inverseLaplace_hasExpansion)).
- **Bleistein's uniform expansion** — a Laplace integral whose minimum coalesces with the endpoint has an expansion with an explicit remainder, uniform in the coalescence ([`TauCeti.norm_exp_smul_integral_bleistein_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/UniformBound.html#TauCeti.norm_exp_smul_integral_bleistein_sub_le)).
- **The Liouville–Green theorem** — on any open interval, `w″ = (f + g)w` has solutions `f^{−1/4} e^{±ξ}(1 + ε)` controlled at either end, with `|ε| ≤ exp(½V) − 1` ([`TauCeti.exists_liouvilleGreen_right`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Interval.html#TauCeti.exists_liouvilleGreen_right)).

### Notable definitions and infrastructure

- **Asymptotic power series with branched powers** ([`PowerSeries.formalCpow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ComplexPower.html#PowerSeries.formalCpow)): expansions in a small variable are closed under products, reciprocals, composition, inversion, logarithms and complex powers, with an explicit branch. They power Lagrange's reversion ([`Asymptotics.hasAsymptoticExpansion_reversion`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LagrangeReversion.html#Asymptotics.hasAsymptoticExpansion_reversion)) and the coefficients of Laplace's method.
- **The Volterra theorem** ([`TauCeti.existsUnique_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.existsUnique_volterra_solution)): it gives the unique `O(P)` solution of Olver's integral equation, with its bounds. The Liouville–Green theory and Case I rest on it.
- **Continued Mellin transforms** ([`TauCeti.mellinContAtZero`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Continued.html#TauCeti.mellinContAtZero)): they continue `mellin f` past its strip by means of an expansion of `f`. They underlie the Stieltjes expansions and the Handelsman–Lew remainder estimate ([`TauCeti.isLittleO_add_sum_residue_of_eventuallyEq_mellinInv`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/HandelsmanLew.html#TauCeti.isLittleO_add_sum_residue_of_eventuallyEq_mellinInv)).

### Roadmap coverage

Layers 2, 3 and 7 are done. The others are partial:

- Layer 1 lacks only three order-symbol checks of 1.2, none of which is in the index: `sin(πx + x⁻¹) = O(x⁻¹)` on `ℤ`, `e^{ix} = O(1)`, and 2.1.9. Borel–Ritt with Banach-space coefficients (1.6) is done.
- Layer 4 has 4.1, 4.1a, 4.2 and 4.4. Rotation of the path (4.3), Lerch's theorem, convolution and inversion at jumps (4.4a), and Haar's method (4.5) are not in the index.
- Layer 5 has 5.1–5.3. Layer 6 has only the Fourier analogue of Watson's lemma.
- Layer 8 has 8.1–8.4, 8.6 and 8.7. It lacks the oscillatory tails of 8.3 and small-parameter Laplace transforms (8.5).
- Layer 9 has fractional integrals only for `0 < α < 1`. Layer 10 lacks only 10.4, where only formal solutions exist.
- Layer 11 has 11.1–11.3 and Case I with error bounds. It is unclear whether the differentiated Case I expansions are inside those statements.
- Layer 12 has solutions only when the characteristic roots differ in modulus.
- Layer 13 lacks the examples 2.10.3–2.10.6, the entire-function example 13.5 and the meromorphic Darboux bound 13.6a.

## The frontier

- **Stationary phase at an endpoint (6.2)**: the expansion 2.3.23 with the endpoint terms `P_s(b)`, and its version for `b = ∞`, remain. Its prerequisites (3.2, 5.1, 5.2, 6.1) are in place.
- **Haar's method and 4.4a**: with inversion now proved, Haar's method (4.5) has what it needs. 4.4a still needs Lerch's theorem, the convolution theorem for functions, and inversion at jumps. The Tau Ceti ingredients it names exist, such as inversion at a Dini point ([`TauCeti.tendsto_truncated_laplaceInv_of_dini`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Dini.html#TauCeti.tendsto_truncated_laplaceInv_of_dini)).
- **Laplace's method on a contour and saddle points (5.4–5.5)**: the sector version in logarithmic coordinates, the saddle-point expansion 2.4.15 and the rotation of the path (4.3) remain. The example 13.5 waits on 5.4 and 5.5.
- **Several variables (5.6–5.9, 6.4–6.5)**: everything from the Hessian vocabulary to the interior-minimum and stationary-phase expansions remains. A rescaled-limit form of multivariate Laplace's method exists ([`TauCeti.laplaceMethod_multivariate`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Multivariate.html#TauCeti.laplaceMethod_multivariate)), but it does not give the `(det H)^{−1/2}` leading term in the roadmap's form.
- **Rank-one irregular singularity (10.4)**: the actual solutions, the Stokes multipliers and the late coefficients remain.
