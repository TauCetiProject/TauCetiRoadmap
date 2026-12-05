<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsBessel","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Bessel's equation for Y and uniqueness (1.1), Hankel functions, K on the cut plane, Wronskians (1.4), recurrences for Y, H, I, K, and 1.6-1.7","state":"partial"},{"id":"Layer 2","remaining":"Frobenius expansions (2.1), limits at the origin (2.2), the other half-odd orders (2.3) and the order-derivatives (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"10.12.4-10.12.6 and the I_n expansions 10.35, then the addition theorems, Neumann series and the minimal solution (4.2-4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"fd1559d5feb5c7e5d6f81244d4b9e8fa45e6ff31754c51c45a02ce825b3fee6b","roadmap":"SpecialFunctionsBessel","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsBessel

This file documents the status of the SpecialFunctionsBessel roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun at the foundations and in the series over the order. `J_ν` satisfies Bessel's equation and its derivative recurrences. `Y_ν` is defined and shown entire in the order. The integer-order generating function and the Jacobi–Anger expansions are proved. Layers 1, 2 and 4 are partial, and nothing has landed yet for the spherical functions, the integral representations, the large-argument and large-order asymptotics, the Kelvin functions, the zeros or the integrals.

### Named results

- **Bessel's equation for `J_ν`**: on the slit plane, at every complex order, `z² J_ν″ + z J_ν′ + (z² − ν²) J_ν = 0` (DLMF 10.2.1). ([`Complex.besselJ_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Basic.html#Complex.besselJ_ode))
- **The generating function of `J_m`**: for every complex `z` and `t ≠ 0`, `∑_{m∈ℤ} tᵐ J_m(z) = e^{z(t − t⁻¹)/2}`, with absolute convergence (DLMF 10.12.1); the Jacobi–Anger expansions in `sin θ` and `cos θ` follow from it. ([`Complex.hasSum_besselJ_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselJ_generating))
- **`Y_ν` is entire in the order**: for `z ≠ 0` the quotient defining `Y_ν` has removable singularities at the integers, and its values there are the derivative formula 10.2.4. ([`Complex.differentiable_besselY_left`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.differentiable_besselY_left))
- **The iterated derivatives of `J_ν`**: `J_ν⁽ᵏ⁾(z) = 2⁻ᵏ ∑ₙ (−1)ⁿ (k choose n) J_{ν−k+2n}(z)` on the slit plane (DLMF 10.6.7), alongside the ladder relations 10.6.6. ([`Complex.iteratedDeriv_besselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Basic.html#Complex.iteratedDeriv_besselJ))
- **`I_ν` as `J_ν` on the rotated argument**: `I_ν(z) = e^{−νπi/2} J_ν(iz)` whenever `iz` keeps principal phase (DLMF 10.27.6, with the lower-sign companion). ([`Complex.besselI_eq_exp_mul_besselJ_I_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/ComplexI.html#Complex.besselI_eq_exp_mul_besselJ_I_mul))

### Notable definitions and infrastructure

- **The second solution `Y_ν`**: defined by 10.2.3 off the integers and by the order-derivative 10.2.4 at integers, and holomorphic on the slit plane. It is the base for the Hankel functions, the Wronskian and every connection formula. ([`Complex.besselY`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY))
- **Joint analyticity of `₀F₁`** in its parameter and argument. This is what makes `J_ν` analytic jointly in `ν` and `z`, and it supplies the continuity-in-the-order argument that the README uses to pass from non-integer to integer orders. ([`Complex.analyticAt_uncurry_regularizedHGFun_zero_singleton`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Basic.html#Complex.analyticAt_uncurry_regularizedHGFun_zero_singleton))

### Roadmap coverage

Layer 1 is partial. Of 1.1, Bessel's equation for `J_ν` is proved and `Y_ν` is holomorphic, but the equation for `Y_ν` and uniqueness with the span are not. 1.2 is done for `Y_ν`, though the Hankel functions are not yet defined. In 1.3, `I_ν` is related to `J_ν` and to the real `I_ν`, but `K_ν` on the cut plane is missing; only the positive-axis `K_ν` has its equation and the recurrences 10.29.1–10.29.2. 1.5 has 10.6.1, 10.6.6 and 10.6.7 for `J_ν` and the `k = 1` case of 10.29.4. The remaining identities, and every identity for `Y` and `H`, are open. 1.4, 1.6 and 1.7 are untouched. Layer 2 is partial: only `I_{1/2}` (10.39.1) has landed among the half-odd orders. Layer 4 is partial: 10.12.1–10.12.3 are proved, while 10.12.4–10.12.6, the `I_n` expansions 10.35 and sections 4.2–4.5 remain. Layers 3 and 5–11 are untouched.

## The frontier

- **Bessel's equation for `Y_ν` and the Wronskian `2/(πz)`**: with the equation for `J_ν` and `Y_ν` entire in the order, the non-integer case follows from 10.2.3 and the integer case by continuity. Uniqueness and the span (1.1) need the ordinary-point theory of AsymptoticExpansions §10.3.
- **Hankel functions and `K_ν` on the cut plane**: `H⁽¹⁾_ν`, `H⁽²⁾_ν` and the pinned `K_ν` of 10.27.4–10.27.5 are not yet defined. The agreement of `K_ν` with the positive-axis kernel is a 5.1 target.
- **Recurrences for `Y`, `H`, `I`, `K`**: only 10.6.1, 10.6.6 and 10.6.7 are proved, and only for `J_ν`. Of 10.29, only the `k = 1` case for `I_ν` is in; the generalized and cross-product recurrences are open for every function.
- **The half-odd orders**: `J_{1/2}`, `Y_{1/2}`, `K_{1/2}` and the forms for `n + ½` (2.3) are prerequisites for the spherical functions of Layer 3.
- **The rest of 4.1, then the addition theorems**: the generating function and Jacobi–Anger expansions for `I_n` (10.35) and 10.12.4–10.12.6, followed by Neumann's and Graf's addition theorems (4.2).
