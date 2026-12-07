<!--tauceti-status:v1 {"roadmap":"AsymptoticExpansions","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the integration rules of 1.5 (DLMF 2.1.11–2.1.12 and termwise integration)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"general kernels 3.5 (DLMF 2.3.10–2.3.12)","state":"partial"},{"id":"Layer 4","remaining":"rotation of the path 4.3, inverse Laplace transforms 4.4 and Haar's method 4.5","state":"partial"},{"id":"Layer 5","remaining":"Laplace's method on the real line 5.2, the residue form 5.3, contours 5.4 and saddle points 5.5","state":"partial"},{"id":"Layer 6","remaining":"stationary phase at an endpoint 6.2, which needs Laplace's method 5.2","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"oscillatory tails of 8.3, Handelsman-Lew 8.4 and Laplace transforms with a small parameter 8.5","state":"partial"},{"id":"Layer 9","remaining":"the general Beta-type integral 9.1 and the alpha = 1 fractional-integral identity 2.6.46","state":"partial"},{"id":"Layer 10","remaining":"actual solutions, Stokes multipliers and late coefficients at a rank-one irregular singularity (10.4)","state":"partial"},{"id":"Layer 11","remaining":"the differentiated Case I expansions of 11.4, if not already inside the Case I statements","state":"partial"},{"id":"Layer 12","remaining":"solutions when the characteristic roots have equal modulus (12.1) and the coincident-root case 12.2","state":"partial"},{"id":"Layer 13","remaining":"the Euler-Maclaurin examples 2.10.3-2.10.6 and entire functions defined by power series 13.5","state":"partial"}],"readme_sha":"c81515f9055777eaa618c7bd9ce5871226fb86c58c7499514d09daab824b5051","roadmap":"AsymptoticExpansions","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: AsymptoticExpansions

This file documents the status of the AsymptoticExpansions roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer now has results. Transcendental equations (Layer 2) and coalescing critical points (Layer 7) are complete, and Layers 1, 9, 11 and 13 are mostly in place. The large gaps are the analytic core of Laplace's method, saddle points and stationary phase (5.2–5.5, 6.2), the complex Laplace transform beyond Watson's lemma (4.3–4.5), and the actual solutions at a rank-one irregular singularity (10.4).

### Named results

- **Watson's lemma in a sector** — if `q(t) − ∑_{s<N} c_s t^{α_s−1} = O(t^{Re α_N−1})` at `0+`, then `∫₀^∞ e^{−zt} q(t) dt ∼ ∑ Γ(α_s) c_s z^{−α_s}` as `z → ∞` in `|ph z| ≤ π/2 − δ`, for a general sequence of exponents ([`Asymptotics.hasAsymptoticExpansion_laplace_sector`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Basic.html#Asymptotics.hasAsymptoticExpansion_laplace_sector)). The real-line, logarithmic and Fourier variants are also proved.
- **Lagrange's reversion** — if `f(x) − x ∼ ∑ f_s x^{−s}`, then the root of `f(x) = y` satisfies `y − x(y) ∼ ∑ F_s y^{−s}`, with the coefficients of DLMF 2.2.8 ([`Asymptotics.hasAsymptoticExpansion_reversion`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LagrangeReversion.html#Asymptotics.hasAsymptoticExpansion_reversion)). A complex form needs no monotonicity.
- **The Liouville–Green theorem** — on any open interval, `w″ = (f + g)w` has solutions `f^{−1/4} e^{±ξ}(1 + ε)` controlled at either end, with `|ε| ≤ exp(½V) − 1` ([`TauCeti.exists_liouvilleGreen_right`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Interval.html#TauCeti.exists_liouvilleGreen_right)). The recessive solutions are unique, and dominant ones exist ([`TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Recessive.html#TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop)).
- **The Abel–Plana formula** — for `f` holomorphic on a vertical strip, real on the axis and `o(e^{2π|Im z|})`, `∑_{j=a}^n f(j)` equals `∫_a^n f` plus endpoint terms and two integrals against `(e^{2πy} − 1)⁻¹`, exactly and with the Bernoulli expansion of DLMF 2.10.2 ([`TauCeti.sum_Icc_eq_abelPlana`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Sum/AbelPlana/Basic.html#TauCeti.sum_Icc_eq_abelPlana)).
- **Bleistein's uniform expansion and the cubic normal form** — a Laplace integral whose minimum coalesces with the endpoint has an expansion with an explicit uniform remainder ([`TauCeti.norm_exp_smul_integral_bleistein_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/UniformBound.html#TauCeti.norm_exp_smul_integral_bleistein_sub_le)). Two coalescing saddle points reduce holomorphically to `w³/3 − ζ(α)w + η(α)` ([`TauCeti.exists_cubic_normal_form`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CubicNormalForm.html#TauCeti.exists_cubic_normal_form)).

### Notable definitions and infrastructure

- **Asymptotic power series with branched powers** ([`PowerSeries.formalCpow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ComplexPower.html#PowerSeries.formalCpow)) — expansions in a small variable are closed under products, reciprocals, composition, inversion, logarithms and complex powers, with the branch made explicit. Lagrange's reversion and the Laplace coefficients `b_s` ([`Asymptotics.laplaceCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Coefficients.html#Asymptotics.laplaceCoeff)) are built on it.
- **The Volterra theorem** ([`TauCeti.existsUnique_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.existsUnique_volterra_solution)) — the unique `O(P)` solution of Olver's integral equation, with its bounds. The Liouville–Green theory and Case I reduce to it, and so will the rank-one solutions.
- **Continued Mellin transforms** ([`TauCeti.mellinContAtZero`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Continued.html#TauCeti.mellinContAtZero)) — they continue `mellin f` past its strip through an expansion of `f`. The Stieltjes expansions and the regularization of `∫ f(t)h(xt) dt` in Layer 9 use them.

### Roadmap coverage

Layers 2 and 7 are done. The others are partial:

- Layer 1 has the API, Poincaré expansions and asymptotic power series, Ritt and Borel–Ritt, and most order-symbol checks. It lacks the integration rules of 1.5.
- Layer 3 lacks only general kernels (3.5). Layer 4 has 4.1–4.2, but not rotation of the path, inverse transforms or Haar's method.
- Layer 5 has only the coefficients 5.1. Layer 6 has only 6.1.
- Layer 8 lacks oscillatory tails, Handelsman–Lew (8.4) and small-parameter Laplace transforms (8.5).
- Layer 9 has the Stieltjes expansions and regularization. Fractional integrals are proved only for `0 < α < 1`, and the general Beta-type integral 9.1 is not established here.
- Layer 10 has everything except 10.4, where only formal solutions exist.
- Layer 11 has 11.1–11.3 and Case I with error bounds. The differentiated Case I expansions are not visible among the landed results.
- Layer 12 has dominant and recessive solutions when the characteristic roots differ in modulus.
- Layer 13 lacks the examples 2.10.3–2.10.6 and the entire-function example 13.5.

## The frontier

- **Laplace's method on the real line (5.2)** — the expansion `∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}` and 2.3.16. Its inputs are now in place: Watson's lemma, the coefficients `b_s` and inversion of asymptotic power series. Stationary phase (6.2), contours and saddle points (5.4–5.5) and the example 13.5 all wait on it.
- **Rank-one irregular singularity (10.4)** — actual solutions with the formal expansions, Stokes multipliers and late coefficients. The formal solutions and the Volterra theorem exist.
- **Rotation of the path and inverse Laplace transforms (4.3–4.4)** — the continuation in logarithmic coordinates, then Haar's method 4.5.
- **Difference equations (12.1–12.2)** — the equal-modulus case of 12.1 and the coincident-root expansions in `n^{−1/2}`.
- **Mellin methods (8.4–8.5, 9.3)** — Handelsman–Lew, Laplace transforms with a small parameter, and the `α = 1` fractional-integral identity 2.6.46.
