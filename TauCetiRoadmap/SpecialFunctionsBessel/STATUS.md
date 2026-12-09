<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsBessel","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Bessel's equation for Y and uniqueness (1.1), Hankel functions, K on the cut plane, Wronskians (1.4), recurrences for Y, H, I, K, and 1.6-1.7","state":"partial"},{"id":"Layer 2","remaining":"K_{1/2} and H_{1/2}, the n + 1/2 and 0F1 forms of 2.3, Frobenius expansions (2.1), limits at the origin (2.2), order-derivatives (2.4)","state":"partial"},{"id":"Layer 3","remaining":"relations 10.47.3-10.47.9 to J, Y, H, I, K, the spherical equations, the other five spherical functions, and all of 3.2","state":"partial"},{"id":"Layer 4","remaining":"10.12.4-10.12.6 and the I_n expansions 10.35, then the addition theorems, Neumann series and the minimal solution (4.2-4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"19ed023fce11058c41fe4f635899e47e3af5139ad53a4504c4f8409860fad8fb","roadmap":"SpecialFunctionsBessel","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: SpecialFunctionsBessel

This file documents the status of the SpecialFunctionsBessel roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are partly built. `J_ν` satisfies Bessel's equation and its derivative recurrences, `Y_ν` is defined and entire in the order, the integer-order generating function is proved, the orders `±½` have closed forms for `J`, `Y` and `I`, and the first two spherical functions are defined. Layers 1–4 are partial. Nothing has landed for the integral representations, the large-argument and large-order asymptotics, the Kelvin functions, the zeros or the integrals.

### Named results

- **Bessel's equation for `J_ν`**: on the slit plane, at every complex order, `z² J_ν″ + z J_ν′ + (z² − ν²) J_ν = 0` (DLMF 10.2.1). ([`Complex.besselJ_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Basic.html#Complex.besselJ_ode))
- **The generating function of `J_m`**: for every complex `z` and `t ≠ 0`, `∑_{m∈ℤ} tᵐ J_m(z) = e^{z(t − t⁻¹)/2}` with absolute convergence (DLMF 10.12.1). The Jacobi–Anger expansions in `sin θ` and `cos θ` follow from it. ([`Complex.hasSum_besselJ_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselJ_generating))
- **`Y_ν` is entire in the order**: for `z ≠ 0` the quotient defining `Y_ν` has removable singularities at the integers, and its values there are given by the derivative formula 10.2.4. ([`Complex.differentiable_besselY_left`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.differentiable_besselY_left))
- **The half-odd orders `±½`**: `J_{1/2}(z) = (2/(πz))^{1/2} sin z` off the negative real axis (DLMF 10.16.1). The analogous cosine form holds for `J_{−1/2}`, `Y_{±1/2}` reduce to `∓J_{∓1/2}`, and `I_{±1/2}` are given by `sinh` and `cosh` (10.39.1). ([`Complex.besselJ_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HalfOrder.html#Complex.besselJ_one_half))
- **`I_ν` as `J_ν` on the rotated argument**: `I_ν(z) = e^{−νπi/2} J_ν(iz)` whenever `iz` keeps principal phase (DLMF 10.27.6, with the lower-sign companion). ([`Complex.besselI_eq_exp_mul_besselJ_I_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/ComplexI.html#Complex.besselI_eq_exp_mul_besselJ_I_mul))

### Notable definitions and infrastructure

- **The second solution `Y_ν`**: defined by 10.2.3 off the integers and by the order-derivative 10.2.4 at integers, and holomorphic on the slit plane. The Hankel functions, the Wronskian and every connection formula will be built on it. ([`Complex.besselY`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY))
- **Joint analyticity of `₀F₁`** in its parameter and argument. This makes `J_ν` jointly analytic in `ν` and `z`, and it supplies the continuity-in-the-order argument that passes from non-integer to integer orders. ([`Complex.analyticAt_uncurry_regularizedHGFun_zero_singleton`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Basic.html#Complex.analyticAt_uncurry_regularizedHGFun_zero_singleton))
- **The spherical Bessel functions `𝗃_n` and `𝗒_n`**: these are defined, as the roadmap pins them, by regularized `₀F₁` series (DLMF 10.47.3–10.47.4), and they pass the checks `𝗃₀(z) = sin z / z` and `𝗒₀(z) = −cos z / z`. Layer 3 builds on them. ([`Complex.sphericalBesselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Spherical.html#Complex.sphericalBesselJ))

### Roadmap coverage

Layer 1 is partial. Bessel's equation for `J_ν` and the holomorphy of `Y_ν` are proved, but the equation for `Y_ν`, uniqueness and the span (1.1) are not. The Hankel functions and `K_ν` on the cut plane are undefined, and only the positive-axis `K_ν` has its equation and the recurrences 10.29.1–10.29.2. Of 1.5, only 10.6.1, 10.6.6 and 10.6.7 for `J_ν` and the `k = 1` case of 10.29.4 are in. 1.4, 1.6 and 1.7 are untouched. Layer 2 is partial. In 2.3, `J`, `Y` and `I` at `±½` are done, but `K_{1/2}`, `H_{1/2}`, the forms for `n + ½` and the `₀F₁` forms 10.16.9 and 10.39.9 are open, and 2.1, 2.2 and 2.4 are untouched. Layer 3 is partial: `𝗃_n` and `𝗒_n` are defined with their order-zero values, and nothing else in 3.1 or 3.2 has landed. Layer 4 is partial: 10.12.1–10.12.3 are proved, while 10.12.4–10.12.6, the `I_n` expansions of 10.35 and sections 4.2–4.5 remain. Layers 5–11 are untouched.

## The frontier

- **Bessel's equation for `Y_ν` and the Wronskian `2/(πz)`**: the non-integer case follows from 10.2.3 and the equation for `J_ν`, and the integer case follows by continuity in the order. Uniqueness and the span (1.1) need the ordinary-point theory of AsymptoticExpansions §10.3.
- **Hankel functions and `K_ν` on the cut plane**: `H⁽¹⁾_ν`, `H⁽²⁾_ν` and the pinned `K_ν` of 10.27.4–10.27.5 are not yet defined. They block `K_{1/2}` and `H_{1/2}` in 2.3 and five of the seven spherical functions.
- **Spherical functions as half-odd Bessel functions**: 10.47.3, which says `𝗃_n` is `(π/(2z))^{1/2} J_{n+½}`, and its `𝗒_n` analogue, then the spherical Bessel equation. They need the forms for `n + ½` (2.3), which in turn need the recurrences of 1.5.
- **Recurrences for `Y`, `H`, `I`, `K`**: 10.6.1, 10.6.6 and 10.6.7 are proved only for `J_ν`. Of 10.29, only the `k = 1` case for `I_ν` is in.
- **The rest of 4.1, then the addition theorems**: the `I_n` generating function and expansions (10.35) and 10.12.4–10.12.6 come first, followed by Neumann's and Graf's addition theorems (4.2).
