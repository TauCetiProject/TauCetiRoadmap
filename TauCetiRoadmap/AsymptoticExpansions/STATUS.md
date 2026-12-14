<!--tauceti-status:v1 {"roadmap":"AsymptoticExpansions","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the order-symbol checks of 1.2 and Borel–Ritt with coefficients in a complete normed space (1.6)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"rotation of the path 4.3, inverse Laplace transforms 4.4, Lerch uniqueness and convolution 4.4a, Haar's method 4.5","state":"partial"},{"id":"Layer 5","remaining":"Laplace's method on a contour 5.4, saddle points 5.5, and the several-variable sections 5.6–5.9","state":"partial"},{"id":"Layer 6","remaining":"stationary phase at an endpoint 6.2 and at a nondegenerate critical point in several variables 6.4–6.5","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"oscillatory tails of 8.3, Handelsman–Lew 8.4 and Laplace transforms with a small parameter 8.5","state":"partial"},{"id":"Layer 9","remaining":"the alpha = 1 fractional-integral identity 2.6.46","state":"partial"},{"id":"Layer 10","remaining":"actual solutions, Stokes multipliers and late coefficients at a rank-one irregular singularity (10.4)","state":"partial"},{"id":"Layer 11","remaining":"the differentiated Case I expansions of 11.4, if not already inside the Case I statements","state":"partial"},{"id":"Layer 12","remaining":"solutions when the characteristic roots have equal modulus (12.1) and the coincident-root case 12.2","state":"partial"},{"id":"Layer 13","remaining":"the Euler–Maclaurin examples 2.10.3–2.10.6 and entire functions defined by power series 13.5","state":"partial"}],"readme_sha":"d68e4df8fc93b418b23555b4f7c93f86c5b418531247f427a7eeaf236edcce7b","roadmap":"AsymptoticExpansions","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: AsymptoticExpansions

This file documents the status of the AsymptoticExpansions roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has results, and Layers 2, 3 and 7 are complete. Laplace's method on the real line is now proved with its coefficients. The large gaps are everything in several variables (5.6–5.9, 6.4–6.5); contours, saddle points and stationary phase at an endpoint (5.4–5.5, 6.2); the complex Laplace transform beyond Watson's lemma (4.3–4.5); and the actual solutions at a rank-one irregular singularity (10.4).

### Named results

- **Laplace's method on the real line** — if `p(t) − p(a) ∼ ∑ p_s (t−a)^{s+μ}` with `p₀ > 0` and `q(t) ∼ ∑ q_s (t−a)^{s+λ−1}`, then `e^{x p(a)} ∫_a^∞ e^{−x p(t)} q(t) dt ∼ ∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}`, with the coefficients `b_s` of DLMF 2.3.15 ([`Asymptotics.hasAsymptoticExpansion_laplace_method`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/RealLine.html#Asymptotics.hasAsymptoticExpansion_laplace_method)).
- **Watson's lemma, in sectors and for general kernels** — if `q(t) ∼ ∑ c_s t^{α_s−1}` at `0+`, then `∫₀^∞ e^{−zt} q(t) dt ∼ ∑ Γ(α_s) c_s z^{−α_s}` in `|ph z| ≤ π/2 − δ` ([`Asymptotics.hasAsymptoticExpansion_laplace_sector`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Basic.html#Asymptotics.hasAsymptoticExpansion_laplace_sector)). General kernels replace `Γ` by their Mellin transform ([`Asymptotics.hasAsymptoticExpansion_integral_kernel_mul_of_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Watson/Kernel.html#Asymptotics.hasAsymptoticExpansion_integral_kernel_mul_of_isBigO)).
- **Lagrange's reversion** — if `f(x) − x ∼ ∑ f_s x^{−s}`, then the root of `f(x) = y` satisfies `y − x(y) ∼ ∑ F_s y^{−s}`, with the coefficients of DLMF 2.2.8 ([`Asymptotics.hasAsymptoticExpansion_reversion`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LagrangeReversion.html#Asymptotics.hasAsymptoticExpansion_reversion)).
- **Bleistein's uniform expansion** — a Laplace integral whose minimum coalesces with the endpoint has an expansion with an explicit remainder, uniform in the coalescence parameter ([`TauCeti.norm_exp_smul_integral_bleistein_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/UniformBound.html#TauCeti.norm_exp_smul_integral_bleistein_sub_le)).
- **The Liouville–Green theorem** — on any open interval, `w″ = (f + g)w` has solutions `f^{−1/4} e^{±ξ}(1 + ε)` controlled at either end, with `|ε| ≤ exp(½V) − 1` ([`TauCeti.exists_liouvilleGreen_right`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Interval.html#TauCeti.exists_liouvilleGreen_right)).

### Notable definitions and infrastructure

- **Asymptotic power series with branched powers** ([`PowerSeries.formalCpow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ComplexPower.html#PowerSeries.formalCpow)): expansions in a small variable are closed under products, reciprocals, composition, inversion, logarithms and complex powers, and the branch is explicit. The Laplace coefficients ([`Asymptotics.laplaceCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Coefficients.html#Asymptotics.laplaceCoeff)) are built on them, and are also given as residues ([`Asymptotics.laplaceCoeff_eq_residue`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Residue.html#Asymptotics.laplaceCoeff_eq_residue)).
- **The Volterra theorem** ([`TauCeti.existsUnique_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.existsUnique_volterra_solution)): it gives the unique `O(P)` solution of Olver's integral equation, with its bounds. The Liouville–Green theory and Case I rest on it.
- **Continued Mellin transforms** ([`TauCeti.mellinContAtZero`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Continued.html#TauCeti.mellinContAtZero)): they continue `mellin f` past its strip by means of an expansion of `f`. Layer 9 uses them for the Stieltjes expansions and the regularization of `∫ f(t)h(xt) dt`.

### Roadmap coverage

Layers 2, 3 and 7 are done. The others are partial:

- Layer 1 has its integration rules (DLMF 2.1.11–2.1.12 and termwise integration). Two items are not found in the index: the order-symbol checks of 1.2, and the Borel–Ritt theorem with coefficients in a complete normed space, which the README now adds to 1.6.
- Layer 4 has 4.1–4.2 only.
- Layer 5 has 5.1–5.3.
- Layer 6 has only the Fourier analogue of Watson's lemma ([`Asymptotics.hasAsymptoticExpansion_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Fourier/Watson.html#Asymptotics.hasAsymptoticExpansion_fourier)).
- Layer 8 lacks oscillatory tails, Handelsman–Lew (8.4) and small-parameter Laplace transforms (8.5).
- Layer 9 has the Beta-type integral 9.1, which an earlier report wrongly listed as missing ([`Complex.integral_cpow_mul_add_cpow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Beta/Complex.html#Complex.integral_cpow_mul_add_cpow)). Fractional integrals are done only for `0 < α < 1`.
- Layer 10 lacks only 10.4, where only formal solutions exist.
- Layer 11 has 11.1–11.3 and Case I with error bounds. It is unclear whether the differentiated Case I expansions are inside those statements.
- Layer 12 has solutions only when the characteristic roots differ in modulus.
- Layer 13 lacks the examples 2.10.3–2.10.6 and the entire-function example 13.5.

## The frontier

- **Stationary phase at an endpoint (6.2)**: the expansion 2.3.23 with the endpoint terms `P_s(b)`, and its version for `b = ∞`, remain. Everything it needs (3.2, 5.1, 5.2, 6.1) is now in place.
- **Laplace's method on a contour and saddle points (5.4–5.5)**: what remains is the sector version in logarithmic coordinates, then the saddle-point expansion 2.4.15 with `b₀`, `b₂`. The example 13.5 waits on both.
- **Several variables (5.6–5.9, 6.4–6.5)**: the Hessian and signature vocabulary, Gaussian integrals, the Morse lemma in integral form, and then the interior-minimum and stationary-phase expansions all remain. Tau Ceti has a rescaled-limit form of multivariate Laplace's method ([`TauCeti.laplaceMethod_multivariate`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/LaplaceMethod/Multivariate.html#TauCeti.laplaceMethod_multivariate)), but not the `(det H)^{−1/2}` leading term in the roadmap's form.
- **Rank-one irregular singularity (10.4)**: the actual solutions, the Stokes multipliers and the late coefficients remain.
- **The complex Laplace transform (4.3–4.5, 4.4a)**: what remains is rotation of the path glued in logarithmic coordinates, inversion with its expansion, Lerch's uniqueness theorem and the convolution theorem, and then Haar's method.
