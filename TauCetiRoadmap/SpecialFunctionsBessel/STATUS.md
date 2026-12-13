<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsBessel","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the span c₁J+c₂Y, the equation and holomorphy for K on the cut plane, 10.4/10.27.8–10.27.11 connections, rest of 10.6 and 10.29, and all of 1.6–1.7","state":"partial"},{"id":"Layer 2","remaining":"H_{1/2}, the n + 1/2 and 0F1 forms of 2.3, Frobenius expansions (2.1), limits at the origin (2.2), order-derivatives (2.4)","state":"partial"},{"id":"Layer 3","remaining":"relations 10.47.3-10.47.9 to J, Y, H, I, K, the spherical equations, the other five spherical functions, and all of 3.2","state":"partial"},{"id":"Layer 4","remaining":"the multiplication and addition theorems (4.2-4.3), Neumann series (4.4) and the minimal solution (4.5); 4.1 is done","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"886bd4764c3a17ea6e9fc92c78992af10a8f0ce07cea5301ad607e1805d6a0a6","roadmap":"SpecialFunctionsBessel","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SpecialFunctionsBessel

This file documents the status of the SpecialFunctionsBessel roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six standard solutions `J`, `Y`, `H⁽¹⁾`, `H⁽²⁾`, `I`, `K` are now defined on the cut plane. Bessel's equation, the Wronskians and a uniqueness theorem are proved, and the integer-order generating functions and Jacobi–Anger expansions (4.1) are complete. Layers 1–4 are still partial. Nothing has landed for the integral representations, the large-argument and large-order asymptotics, the Kelvin functions, the zeros or the integrals (Layers 5–11).

### Named results

- **Bessel's equation for `Y_ν`** — on the slit plane, at every complex order, `z² Y_ν″ + z Y_ν′ + (z² − ν²) Y_ν = 0`. The same holds for `J_ν` and both Hankel functions. ([`Complex.besselY_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY_ode))
- **The Wronskian of `J_ν` and `Y_ν`** — `J_ν Y′_ν − J′_ν Y_ν = 2/(πz)` on the slit plane for every order (DLMF 10.5.2). The other four Wronskians of 10.5 and the modified cross-product `I_ν K_{ν+1} + I_{ν+1} K_ν = 1/z` (10.28.2) are also proved. ([`Complex.besselJ_mul_deriv_besselY_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselJ_mul_deriv_besselY_sub))
- **Uniqueness for Bessel's equation** — on the slit plane, a solution is determined by its value and first derivative at one point. As a consequence, every nonzero zero of a nontrivial solution is simple. ([`Complex.eqOn_slitPlane_of_bessel_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Uniqueness.html#Complex.eqOn_slitPlane_of_bessel_ode))
- **The generating functions of `J_m` and `I_m`** — `∑_{m∈ℤ} tᵐ J_m(z) = e^{z(t − t⁻¹)/2}` and `∑_{m∈ℤ} tᵐ I_m(z) = e^{z(t + t⁻¹)/2}` for `t ≠ 0`. From these follow all of DLMF 10.12 and 10.35. ([`Complex.hasSum_besselJ_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselJ_generating), [`Complex.hasSum_besselI_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselI_generating))
- **The half-odd orders `±½`** — `J_{1/2}(z) = (2/(πz))^{1/2} sin z` off the negative real axis. The companion forms are proved for `J_{−1/2}`, `Y_{±1/2}` and `I_{±1/2}`, and `K_{1/2}(z) = (π/(2z))^{1/2} e^{−z}`. ([`Complex.besselJ_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HalfOrder.html#Complex.besselJ_one_half), [`Complex.besselK_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Basic.html#Complex.besselK_one_half))

### Notable definitions and infrastructure

- **The second solution `Y_ν`** — defined by the quotient 10.2.3 off the integers and by the order derivative 10.2.4 at integers. It is entire in the order and holomorphic on the slit plane. ([`Complex.besselY`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY))
- **The Hankel functions** `H⁽¹⁾_ν = J_ν + i Y_ν` and `H⁽²⁾_ν = J_ν − i Y_ν` — holomorphic on the slit plane and entire in the order, with the recurrences of 10.6.1. ([`Complex.hankelH1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Hankel.html#Complex.hankelH1))
- **`K_ν` on the cut plane** — defined by 10.27.4 and 10.27.5, even and entire in the order. The removable singularity at the integers comes from a lemma on `f(ν)/sin νπ` that is shared with `Y_ν`. ([`Complex.besselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Basic.html#Complex.besselK))

### Roadmap coverage

**Layer 1** is partial.
- Done: the equation for `J`, `Y` and `H`, uniqueness, slit-plane holomorphy of `Y` and `H`, entire dependence on the order for `Y`, `H`, `I` and `K`, the definition of `K_ν`, the Wronskians 10.5.1–10.5.5 and 10.28.1–10.28.2, the sum and difference relations 10.4.4, and 10.6.1 for `J`, `Y` and `H`.
- Open: the span (1.1), the modified equation and slit-plane holomorphy for `K_ν` (1.3), the other connection formulas 10.4 and 10.27.8–10.27.11 (1.4), the remainder of 10.6 and 10.29 (1.5), and all of 1.6 and 1.7.

**Layer 2** is partial. 2.3 has every half-order closed form except `H_{1/2}`, but the forms for `n + ½` and the `₀F₁` forms are missing, and 2.1, 2.2 and 2.4 have not started.

**Layer 3** is partial: only `𝗃_n` and `𝗒_n` and their order-zero values have landed.

**Layer 4** is partial: 4.1 is done, and 4.2–4.5 have not started.

**Layers 5–11** have not started.

## The frontier

- **The span and the remaining connection formulas**: uniqueness and the Wronskian `2/(πz)` are now in place, so the statement that every solution is `c₁ J_ν + c₂ Y_ν` should follow directly. After it come 10.4.6 (`H⁽¹⁾_{−ν} = e^{νπi} H⁽¹⁾_ν`) and the connection formula `K_ν(z) = ½πi e^{νπi/2} H⁽¹⁾_ν(iz)` (10.27.8).
- **The modified equation for `K_ν`**: 10.25.1 and holomorphy on the slit plane for the cut-plane `K_ν` remain open, as do the recurrences 10.29 for `I_ν` and `K_ν` beyond the real `k = 1` case.
- **Half-odd orders `n + ½` and the spherical functions**: `H_{1/2}` is no longer blocked now that the Hankel functions exist. The forms for `n + ½` (2.3) would give 10.47.3 (`𝗃_n = (π/(2z))^{1/2} J_{n+½}`) and the five spherical functions that are still missing.
- **Frobenius expansions at the origin (2.1)**: the logarithmic series for `Y_n` and `K_n` underlie the limits at the origin (2.2), the order derivatives (2.4) and the bounds that Gegenbauer's addition theorem needs.
- **Neumann's and Graf's addition theorems (4.2)**: with 4.1 complete, this is the next part of Layer 4. Graf's theorem also needs the rotation formulas of 1.6.
