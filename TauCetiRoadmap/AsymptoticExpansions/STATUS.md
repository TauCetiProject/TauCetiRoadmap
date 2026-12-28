<!--tauceti-status:v1 {"roadmap":"AsymptoticExpansions","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the order-symbol checks sin(πx + 1/x) = O(1/x) on ℤ, e^{ix} = O(1) and 2.1.9 of 1.2","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the convolution theorem, the rule for integrals, derivatives with jumps and inversion at jumps of 4.4a","state":"partial"},{"id":"Layer 5","remaining":"Laplace's method on a contour 5.4, saddle points 5.5, the quadratic model of 5.7, and 5.8–5.9","state":"partial"},{"id":"Layer 6","remaining":"stationary phase at an endpoint 6.2 and at a nondegenerate critical point in several variables 6.4–6.5","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"oscillatory tails of 8.3 and Laplace transforms with a small parameter 8.5","state":"partial"},{"id":"Layer 9","remaining":"the alpha = 1 fractional-integral identity 2.6.46","state":"partial"},{"id":"Layer 10","remaining":"actual solutions, Stokes multipliers and late coefficients at a rank-one irregular singularity (10.4)","state":"partial"},{"id":"Layer 11","remaining":"the differentiated Case I expansions of 11.4, if not already inside the Case I statements","state":"partial"},{"id":"Layer 12","remaining":"solutions when the characteristic roots have equal modulus (12.1) and the coincident-root case 12.2","state":"partial"},{"id":"Layer 13","remaining":"entire functions defined by power series 13.5 and the meromorphic case 13.6a","state":"partial"}],"readme_sha":"f0d344b761474ea96bc08e0df114b253d01c55053067f5e22a82c8acf78ec94e","roadmap":"AsymptoticExpansions","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: AsymptoticExpansions

This file documents the status of the AsymptoticExpansions roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has results; Layers 2, 3 and 7 are complete. Layer 4 lacks only part of 4.4a, and Layer 13 lacks only 13.5 and 13.6a. The largest open areas are the expansions in several variables (5.7–5.9, 6.4–6.5), contours, saddle points and stationary phase at an endpoint (5.4–5.5, 6.2), and the rank-one irregular singularity (10.4).

### Named results

- **Laplace's method on the real line**: if `p(t) − p(a) ∼ ∑ p_s (t−a)^{s+μ}` with `p₀ > 0` and `q(t) ∼ ∑ q_s (t−a)^{s+λ−1}`, then `e^{x p(a)} ∫_a^∞ e^{−x p(t)} q(t) dt ∼ ∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}`, with the coefficients of DLMF 2.3.15 ([`Asymptotics.hasAsymptoticExpansion_laplace_method`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/RealLine.html#Asymptotics.hasAsymptoticExpansion_laplace_method)).
- **Watson's lemma in sectors and along rotated rays**: if `q(t) ∼ ∑ c_s t^{α_s−1}` at `0`, then `∫₀^∞ e^{−zt} q(t) dt ∼ ∑ Γ(α_s) c_s z^{−α_s}` in `|ph z| ≤ π/2 − δ` ([`Asymptotics.hasAsymptoticExpansion_laplace_sector`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Basic.html#Asymptotics.hasAsymptoticExpansion_laplace_sector)). It also holds along every rotated ray, in logarithmic coordinates ([`TauCeti.hasAsymptoticExpansion_rayLaplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Ray.html#TauCeti.hasAsymptoticExpansion_rayLaplace)).
- **Haar's method**: if two transforms differ by a function integrable on the line `Re z = c`, their Bromwich inverses differ by `o(e^{ct})`, and by `o(t^{−m} e^{ct})` when `m` derivatives of the difference are integrable, DLMF 2.4.8–2.4.9 ([`Filter.Eventually.isLittleO_inverseLaplace_sub_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Haar.html#Filter.Eventually.isLittleO_inverseLaplace_sub_exp)).
- **Bleistein's uniform expansion**: a Laplace integral whose minimum coalesces with the endpoint has an expansion with an explicit remainder that is uniform in the coalescence ([`TauCeti.norm_exp_smul_integral_bleistein_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/UniformBound.html#TauCeti.norm_exp_smul_integral_bleistein_sub_le)).
- **The Liouville–Green theorem**: on any open interval, `w″ = (f + g)w` has solutions `f^{−1/4} e^{±ξ}(1 + ε)` controlled at either end, with `|ε| ≤ exp(½V) − 1` ([`TauCeti.exists_liouvilleGreen_right`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Interval.html#TauCeti.exists_liouvilleGreen_right)).

### Notable definitions and infrastructure

- **Asymptotic power series with branched powers** ([`PowerSeries.formalCpow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ComplexPower.html#PowerSeries.formalCpow)): expansions in a small variable are closed under products, reciprocals, composition, inversion, logarithms and complex powers, with an explicit branch. Lagrange's reversion and Laplace's coefficients rest on them.
- **The Volterra theorem** ([`TauCeti.existsUnique_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.existsUnique_volterra_solution)): it gives the unique `O(P)` solution of Olver's integral equation, with its bounds. The Liouville–Green theory and Case I rest on it.
- **The critical-point coefficients** ([`TauCeti.criticalPointCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/CriticalPointCoeff.html#TauCeti.criticalPointCoeff)): these are Hörmander's operators `L_j` at a nondegenerate critical point, built from the Hessian matrix ([`TauCeti.hessianMatrix_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Morse/HessianMatrix.html#TauCeti.hessianMatrix_spec)). They serve both 5.9 (`ζ = −1`) and 6.4 (`ζ = i`).

### Roadmap coverage

Layers 2, 3 and 7 are done. The others are partial:

- Layer 1 lacks three order-symbol checks of 1.2, none in the index: `sin(πx + x⁻¹) = O(x⁻¹)` on `ℤ`, `e^{ix} = O(1)`, and 2.1.9.
- Layer 4 has 4.1–4.5, including Lerch's uniqueness theorem ([`TauCeti.ae_eq_of_integral_exp_mul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Uniqueness.html#TauCeti.ae_eq_of_integral_exp_mul_eq)). The index has no convolution theorem for functions, no rule for integrals, no derivative rule with jumps and no inversion at jumps, which are all part of 4.4a.
- Layer 5 has 5.1–5.3 and 5.6, and from 5.7 the Gaussian integral with a complex linear term ([`Matrix.PosDef.integral_cexp_neg_half_quadratic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuadraticForm.html#Matrix.PosDef.integral_cexp_neg_half_quadratic)). It lacks 5.4, 5.5, the quadratic model of 5.7, 5.8 and 5.9.
- Layer 6 has only the Fourier analogue of Watson's lemma.
- Layer 8 lacks the oscillatory tails of 8.3 and small-parameter Laplace transforms (8.5).
- Layer 9 has fractional integrals only for `0 < α < 1`.
- Layer 10 lacks only 10.4, where only formal solutions exist.
- Layer 11 has 11.1–11.3 and Case I with error bounds. Whether they cover the differentiated expansions is unclear.
- Layer 12 has solutions only when the characteristic roots differ in modulus.
- Layer 13 now has all of 13.3, including the Glaisher–Kinkelin evaluation `log A = 1/12 − ζ′(−1)` ([`TauCeti.log_glaisherConstant_eq_sub_deriv_riemannZeta_neg_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/GlaisherConstant.html#TauCeti.log_glaisherConstant_eq_sub_deriv_riemannZeta_neg_one)). It lacks the entire-function example 13.5 and the meromorphic Darboux bound 13.6a.

## The frontier

- **Laplace's method at an interior minimum (5.7–5.9)**: the quadratic model for Schwartz amplitudes, the Morse lemma in integral form, the full expansion and the leading term under minimal regularity all remain. The Hessian vocabulary, coefficients and Gaussian integral are in place. A rescaled-limit form exists ([`TauCeti.laplaceMethod_multivariate`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Multivariate.html#TauCeti.laplaceMethod_multivariate)), without the roadmap's `(det H)^{−1/2}` leading term.
- **Stationary phase at an endpoint (6.2)**: the expansion 2.3.23 with the endpoint terms `P_s(b)` and its version for `b = ∞` remain; the prerequisites are proved.
- **Laplace's method on a contour and saddle points (5.4–5.5)**: the sector expansion 2.4.13 and the saddle-point expansion 2.4.15 remain. Rotation of the path (4.3) is now proved; 13.5 waits on these.
- **The rest of 4.4a**: the convolution theorem, the rule for integrals, the derivative rule with jumps and inversion at jumps remain. The roadmap routes them through Mathlib's convolution lemmas and Dini-point inversion ([`TauCeti.tendsto_truncated_laplaceInv_of_dini`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Dini.html#TauCeti.tendsto_truncated_laplaceInv_of_dini)).
- **Stationary phase in several variables (6.4–6.5)**: the expansion at a nondegenerate critical point and its parametric form remain.
