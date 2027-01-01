<!--tauceti-status:v1 {"roadmap":"AsymptoticExpansions","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the order-symbol checks sin(πx + 1/x) = O(1/x) on ℤ, e^{ix} = O(1) and 2.1.9 of 1.2","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"inversion at jumps of 4.4a for locally piecewise C¹ functions","state":"partial"},{"id":"Layer 5","remaining":"Laplace's method on a contour 5.4, saddle points 5.5, the quadratic model of 5.7, and 5.8–5.9","state":"partial"},{"id":"Layer 6","remaining":"stationary phase at an endpoint 6.2, weighted integration by parts of 6.3, and stationary phase at a nondegenerate critical point 6.4–6.5","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"Laplace transforms with a small parameter 8.5","state":"partial"},{"id":"Layer 9","remaining":"the alpha = 1 fractional-integral identity 2.6.46","state":"partial"},{"id":"Layer 10","remaining":"actual solutions, Stokes multipliers and late coefficients at a rank-one irregular singularity (10.4)","state":"partial"},{"id":"Layer 11","remaining":"the differentiated Case I expansions of 11.4, if not already inside the Case I statements","state":"partial"},{"id":"Layer 12","remaining":"solutions when the characteristic roots have equal modulus (12.1) and the coincident-root case 12.2","state":"partial"},{"id":"Layer 13","remaining":"entire functions defined by power series 13.5 and the meromorphic case 13.6a","state":"partial"}],"readme_sha":"f0d344b761474ea96bc08e0df114b253d01c55053067f5e22a82c8acf78ec94e","roadmap":"AsymptoticExpansions","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: AsymptoticExpansions

This file documents the status of the AsymptoticExpansions roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has results, and Layers 2, 3 and 7 are complete. Layer 4 lacks only inversion at jumps, and Layer 8 lacks only Laplace transforms with a small parameter. The largest open areas are:

- the expansions in several variables (5.7–5.9, 6.4–6.5);
- contours, saddle points and stationary phase at an endpoint (5.4–5.5, 6.2);
- the rank-one irregular singularity (10.4).

### Named results

- **Laplace's method on the real line**: if `p(t) − p(a) ∼ ∑ p_s (t−a)^{s+μ}` with `p₀ > 0` and `q(t) ∼ ∑ q_s (t−a)^{s+λ−1}`, then `e^{x p(a)} ∫_a^∞ e^{−x p(t)} q(t) dt ∼ ∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}`, with the coefficients of DLMF 2.3.15 ([`Asymptotics.hasAsymptoticExpansion_laplace_method`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/RealLine.html#Asymptotics.hasAsymptoticExpansion_laplace_method)).
- **Watson's lemma in sectors and along rotated rays**: if `q(t) ∼ ∑ c_s t^{α_s−1}` at `0`, then `∫₀^∞ e^{−zt} q(t) dt ∼ ∑ Γ(α_s) c_s z^{−α_s}` in `|ph z| ≤ π/2 − δ` ([`Asymptotics.hasAsymptoticExpansion_laplace_sector`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Basic.html#Asymptotics.hasAsymptoticExpansion_laplace_sector)). The expansion also holds along every rotated ray, in logarithmic coordinates ([`TauCeti.hasAsymptoticExpansion_rayLaplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Ray.html#TauCeti.hasAsymptoticExpansion_rayLaplace)).
- **The convolution theorem for Laplace transforms**: if `f` and `g` have absolutely convergent transforms `F` and `G` at `s`, then `∫₀ᵗ f(u) g(t − u) du` has the transform `F(s) G(s)` ([`TauCeti.HasLaplace.posConvolution`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Convolution.html#TauCeti.HasLaplace.posConvolution)).
- **Bleistein's uniform expansion**: a Laplace integral whose minimum coalesces with the endpoint has an expansion with an explicit remainder that is uniform in the coalescence ([`TauCeti.norm_exp_smul_integral_bleistein_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/UniformBound.html#TauCeti.norm_exp_smul_integral_bleistein_sub_le)).
- **The Liouville–Green theorem**: on any open interval, `w″ = (f + g)w` has solutions `f^{−1/4} e^{±ξ}(1 + ε)` controlled at either end, with `|ε| ≤ exp(½V) − 1` ([`TauCeti.exists_liouvilleGreen_right`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Interval.html#TauCeti.exists_liouvilleGreen_right)).

### Notable definitions and infrastructure

- **The Volterra theorem** ([`TauCeti.existsUnique_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.existsUnique_volterra_solution)): it gives the unique `O(P)` solution of Olver's integral equation, with its bounds.
- **The critical-point coefficients** ([`TauCeti.criticalPointCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/CriticalPointCoeff.html#TauCeti.criticalPointCoeff)): these are Hörmander's operators `L_j` at a nondegenerate critical point. They serve both 5.9 (`ζ = −1`) and 6.4 (`ζ = i`).
- **The continued oscillatory tail transform** ([`TauCeti.mellinContOscTop`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/OscillatoryTail.html#TauCeti.mellinContOscTop)): it subtracts the terms `e^{iκt^p} b_k t^{−β_k}` and adds back their model integrals. This gives an entire continuation of the tail Mellin transform, and with it 8.3 is complete.

### Roadmap coverage

Layers 2, 3 and 7 are done. The others are partial:

- **Layer 1** lacks three order-symbol checks of 1.2: `sin(πx + x⁻¹) = O(x⁻¹)` on `ℤ`, `e^{ix} = O(1)`, and 2.1.9.
- **Layer 4** now has all of 4.4a except inversion at jumps. This includes the convolution theorem, the rule for integrals, and the derivative rule with jumps ([`TauCeti.hasLaplace_deriv_of_piecewise_primitive`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/JumpDerivative.html#TauCeti.hasLaplace_deriv_of_piecewise_primitive)).
- **Layer 5** has 5.1–5.3, 5.6 and the Gaussian integral of 5.7. It lacks 5.4, 5.5, the quadratic model of 5.7, 5.8 and 5.9.
- **Layer 6** has 6.1 and, toward 6.3–6.4, a bound for amplitudes that vanish at a nondegenerate critical point ([`ContDiff.exists_norm_integral_cexp_smul_le_of_iteratedFDeriv_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/StationaryPhase/VanishingAmplitude.html#ContDiff.exists_norm_integral_cexp_smul_le_of_iteratedFDeriv_eq_zero)). Weighted integration by parts in the roadmap's form, 6.2, 6.4 and 6.5 are not in the index.
- **Layer 8** lacks only 8.5, now that the oscillatory tails of 8.3 are in.
- **Layer 9** has fractional integrals only for `0 < α < 1`.
- **Layer 10** lacks 10.4. There, only formal solutions and a uniqueness theorem for sectorial solutions exist.
- **Layer 11** has 11.1–11.3 and Case I with error bounds. Whether these cover the differentiated expansions is unclear.
- **Layer 12** has solutions only when the characteristic roots differ in modulus.
- **Layer 13** lacks the entire-function example 13.5 and the meromorphic Darboux bound 13.6a.

## The frontier

- **Inversion at jumps (4.4a)**: the limit `(f(t+) + f(t−))/2` of the Bromwich integral for locally piecewise `C¹` functions remains. The two-sided inversion at a point of bounded variation that the roadmap routes it through is in the index ([`TauCeti.tendsto_truncated_laplaceInv_of_boundedVariationOn`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/BoundedVariation.html#TauCeti.tendsto_truncated_laplaceInv_of_boundedVariationOn)).
- **Stationary phase at a nondegenerate critical point (6.4–6.5)**: the remainder estimate with `criticalPointCoeff i`, the expansion and the parametric form remain. Hadamard division, division by the gradient and the vanishing-amplitude bound are now in place.
- **Laplace's method at an interior minimum (5.7–5.9)**: the quadratic model, the Morse lemma in integral form, the full expansion and the leading term under minimal regularity all remain. A rescaled-limit form exists ([`TauCeti.laplaceMethod_multivariate`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Multivariate.html#TauCeti.laplaceMethod_multivariate)), without the `(det H)^{−1/2}` leading term.
- **Stationary phase at an endpoint (6.2)**: the expansion 2.3.23 with the endpoint terms `P_s(b)` and its version for `b = ∞` remain. The prerequisites are proved.
- **Laplace transforms with a small parameter (8.5)**: the identity 2.5.43 and the expansion 2.5.44 remain. The continued transforms of 8.3 that they use, in the non-oscillatory case `κ = 0`, are in place.
