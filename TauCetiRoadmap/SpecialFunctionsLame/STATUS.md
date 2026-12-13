<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLame","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"continuity and 2K-periodicity of the potential, the Hill normalization, the complex singular points, and the Weierstrass form (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"556a66ee9a55696259b34f242adb73ff460eee9929020f201411a28172733f38","roadmap":"SpecialFunctionsLame","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsLame

This file documents the status of the SpecialFunctionsLame roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has begun. Lamé's coefficient is defined with its symmetries, and Dassios's form of the equation is proved. Periodicity, the Hill normalization and the Weierstrass form are still open, and nothing from the eigenvalues onward (Layers 2–6) has started.

### Named results

- **Dassios's form of Lamé's equation** — if `E` is a `C²` solution of Dassios's equation (2.63) on `(−h₃, h₃)` with `0 < h₃ < h₂`, then `E(h₃ sn(z, k))` with `k = h₃/h₂` solves Lamé's equation with `h = B/h₂²` on `(−K, K)`. This is the bridge from ellipsoidal coordinates that Layer 6 will use ([`lame_dassios_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lame_dassios_form)).
- **The trigonometric form of Lamé's equation** — with `φ = π/2 − am(z, k)`, the Jacobi-form left side for `w(z) = W(φ)` equals the left side of DLMF 29.2.4. It is proved pointwise only, as an identity of expressions, with no solution-level corollary yet ([`lame_jacobi_form_eq_trigonometric_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lame_jacobi_form_eq_trigonometric_form)).

### Notable definitions and infrastructure

- **The Lamé potential** `Q(x) = −ν(ν + 1) k² sn²(x, k)` ([`lamePotential`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lamePotential)). This makes Lamé's equation a Hill equation `w″ + (h + Q)w = 0`, the shape in which the later layers will consume SpecialFunctionsMathieu. It is proved [even](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lamePotential_even) for every real `k` and [symmetric about `K`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lamePotential_legendreK_sub) for `k² < 1`. These are the two parities that Layer 2's four boundary problems rest on.
- **A pointwise second-order chain rule** ([`hasDerivAt_deriv_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Deriv/Second.html#TauCeti.hasDerivAt_deriv_comp)), the engine behind every change of variable in 1.2. The Jacobi-function side gained the derivative of `cn dn` in terms of `sn` and the bound `sn ∈ (−1, 1)` on `(−K, K)`.

### Roadmap coverage

Layer 1 is partial. In 1.1, the potential, its evenness and its symmetry about `K` are in place, as is the check that it vanishes at `k = 0`. The bundled `lamePotential_periodic` (continuity and `2K`-periodicity) is not, nor is the Hill normalization `lameHillPotential_spec`, nor the singular points in the complex plane. In 1.2, Dassios's form is done and the trigonometric form is done pointwise. The algebraic (Heun) form, which the roadmap consumes from SpecialFunctionsHeun, is not recorded here. 1.3, the Weierstrass form, is untouched. Layers 2 through 6 (the eigenvalues, Lamé functions, Lamé polynomials, Hermite's solution and the finite-gap property, ellipsoidal harmonics) are untouched.

## The frontier

- **Periodicity of the potential (1.1)** — continuity and `2K`-periodicity of `lamePotential ν k` for `0 < k < 1`, bundled with the parities already proved. Per the README, this follows from Tau Ceti's antiperiodicity of `sn`.
- **The Hill normalization (1.1)** — `lameHillPotential` with `Q̃(x) = (2K/π)² Q(2Kx/π)` continuous and `π`-periodic, and the equivalence of solutions with `λ = (2K/π)² h`. Every application of SpecialFunctionsMathieu in Layer 2 goes through this rescaling.
- **The Weierstrass form (1.3)** — the constants `e₁ > e₂ > e₃` and the translation `Λ(u) = w(2Ku + iK′)` with `B = (2K)²(ν(ν + 1)(1 + k²)/3 − h)`. This needs the relation between `sn` and `℘` from SpecialFunctionsJacobiElliptic 7.1, and also 2.1 and 3.4 there.
- **The four boundary problems (2.1)** — the eigenvalues `a^m_ν`, `b^m_ν` as roots of `w_I′(K)`, `w_II′(K)`, `w_I(K)`, `w_II(K)`. This needs the separated Sturm–Liouville problems of SpecialFunctionsMathieu 3.1 as well as the Hill normalization.
- **Singular points in the complex plane (1.1)** — regular singular points at `2pK + (2q + 1)iK′` with exponents `−ν` and `ν + 1`. This waits on the poles of the complex `sn` from SpecialFunctionsJacobiElliptic 2.3.
