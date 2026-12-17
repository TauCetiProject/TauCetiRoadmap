<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsBessel","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"10.4.6–10.4.8, the Y, H and K rotations of 1.6, ladders beyond J and 10.6.4–10.6.10 in 1.5, and all of 1.7","state":"partial"},{"id":"Layer 2","remaining":"H_{1/2}, Frobenius expansions (2.1), limits at the origin (2.2), and order derivatives beyond 10.15.5 (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the spherical h⁽¹⁾, h⁽²⁾, k and 10.47.10–10.47.17, and all of 3.2 beyond the order-zero values","state":"partial"},{"id":"Layer 4","remaining":"4.2 beyond integer-order Neumann and Graf, Gegenbauer (4.3), Neumann series (4.4), the normalized fractions 10.10.2 and 10.33.2","state":"partial"},{"id":"Layer 5","remaining":"Poisson for J_ν, Schläfli and Mehler–Sonine, 10.32.9 on the cut plane, and all of 5.2–5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the K and H forms of the Airy functions and the rest of 8.2, the Kummer forms (8.1), 8.3 and 8.4","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"886bd4764c3a17ea6e9fc92c78992af10a8f0ce07cea5301ad607e1805d6a0a6","roadmap":"SpecialFunctionsBessel","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SpecialFunctionsBessel

This file documents the status of the SpecialFunctionsBessel roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is close to complete. All six standard solutions satisfy their equations on the slit plane, `J_ν` and `Y_ν` span the solutions, and the Wronskians are proved. Some connection formulas, rotation formulas and higher recurrences remain. Layers 2–5 and 8 are partial. Hankel's and Debye's asymptotics, the Kelvin functions, the zeros and the integrals of Bessel functions (Layers 6, 7, 9, 10, 11) have not begun.

### Named results

- **The solution space of Bessel's equation** — on every preconnected open subset of the slit plane, each holomorphic solution is a unique combination `c₁ J_ν + c₂ Y_ν`, at every complex order. ([`Complex.existsUnique_eqOn_mul_besselJ_add_mul_besselY_of_bessel_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/SolutionSpace.html#Complex.existsUnique_eqOn_mul_besselJ_add_mul_besselY_of_bessel_ode))
- **The Wronskian of `J_ν` and `Y_ν`** — `J_ν Y′_ν − J′_ν Y_ν = 2/(πz)` on the slit plane (DLMF 10.5.2). The other Wronskians of 10.5 and 10.28 are also proved, including `𝒲{K_ν, I_ν} = 1/z`. ([`Complex.besselJ_mul_deriv_besselY_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselJ_mul_deriv_besselY_sub))
- **`K_ν` as a Hankel function on the imaginary axis** — `K_ν(z) = ½πi e^{νπi/2} H⁽¹⁾_ν(iz)` for `ph z ≤ π/2` (DLMF 10.27.8). The companion formulas 10.27.9–10.27.11 are also proved. ([`Complex.besselK_eq_hankelH1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Hankel.html#Complex.besselK_eq_hankelH1))
- **The generating function of `J_m`** — `∑_{m∈ℤ} tᵐ J_m(z) = e^{z(t − t⁻¹)/2}`. It gives all of DLMF 10.12, and its `I_m` analogue gives 10.35. ([`Complex.hasSum_besselJ_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselJ_generating))
- **The continued fraction for `J_ν/J_{ν−1}`** — DLMF 10.10.1 as the limit of the convergents, proved by Pincherle's theorem. The `I_ν` version 10.33.1 is also proved. ([`Complex.tendsto_convs_besselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/ContinuedFraction.html#Complex.tendsto_convs_besselJ))

### Notable definitions and infrastructure

- **The second solution `Y_ν`** — defined by 10.2.3 off the integers and by the order derivative at integers, entire in the order. ([`Complex.besselY`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY))
- **`K_ν` on the cut plane** — even and entire in the order, now holomorphic in `z` and a solution of the modified equation. ([`Complex.besselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Basic.html#Complex.besselK))
- **The spherical functions** `𝗃_n`, `𝗒_n`, `𝗂⁽¹⁾_n`, `𝗂⁽²⁾_n` — defined by regularized `₀F₁` series and tied to `J`, `Y` and `I` at order `n + ½`. ([`Complex.sphericalBesselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Spherical.html#Complex.sphericalBesselJ))

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.3 are done.
  - 1.4 lacks 10.4.6–10.4.8, among them `H⁽¹⁾_{−ν} = e^{νπi} H⁽¹⁾_ν`.
  - 1.5 has 10.6.1 and 10.29.1–10.29.2 for all six functions, but the ladders 10.6.6–10.6.7 only for `J`, 10.29.4 only at `k = 1`, and none of 10.6.4–10.6.5 or 10.6.8–10.6.10.
  - 1.6 covers the rotations of `J` and `I` and the conjugation of `J`, `Y` and `I`, but nothing for `H` or `K`, nor the rotation of `Y`.
  - 1.7 has not begun.
- **Layer 2** is partial. Every `±½` closed form except `H_{1/2}` is proved, as are `Y_{n+½} = (−1)^{n+1} J_{−n−½}` and `Y_0` as an order derivative (10.15.5). 2.1, 2.2 and the rest of 2.4 have not begun.
- **Layer 3** is partial. 3.1 is done for `𝗃`, `𝗒`, `𝗂⁽¹⁾` and `𝗂⁽²⁾`, but `𝗁⁽¹⁾`, `𝗁⁽²⁾`, `𝗄` and 10.47.10–10.47.17 are missing, and 3.2 has only the order-zero values.
- **Layer 4** is partial.
  - 4.1 is done, and 4.5 is done except the normalized fractions 10.10.2 and 10.33.2.
  - 4.2 has [Neumann's](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Bessel.html#Complex.hasSum_besselJ_intCast_add) and [Graf's](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Bessel.html#Complex.hasSum_besselJ_intCast_mul_besselJ_mul_exp) addition theorems at integer order only.
  - 4.3 and 4.4 have not begun.
- **Layer 5** is partial, though it was previously recorded as untouched. It has [Bessel's integral at integer order](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/J.html#Complex.integral_exp_mul_sub_mul_sin_mul_I) (in phase form), [Poisson's integral for `I_ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PoissonI.html#Complex.besselI_eq_integral) (10.32.2), and the `cosh` form 10.32.9 for the positive-axis `K_ν`.
- **Layer 8** is partial, though it was previously recorded as untouched. The [complex `I` forms of the Airy functions](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Bessel.html#TauCeti.airyAi_eq_besselI) (9.6.2–9.6.5) are proved; the `K` and `H` forms, 8.1, 8.3 and 8.4 are not.
- **Layers 6, 7, 9, 10 and 11** are untouched.

## The frontier

- **Rotations of `Y`, `H` and `K`**: the rotations of `J` and `I` are in. From them and the definitions of `Y`, `H` and `K`, the rest of 10.11 and 10.34 and the formulas 10.4.6–10.4.8 should follow. The same is true of `H_{1/2}`.
- **The cut-plane `cosh` form of `K_ν`**: the positive-axis `K_ν` has [Schläfli's `cosh` integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.positiveAxisBesselK_eq_integral_cosh), but nothing yet identifies it with the cut-plane `K_ν` or extends 10.32.9 to `|ph z| < π/2`.
- **Frobenius expansions at the origin (2.1)**: the logarithmic series for `Y_n` and `K_n` are needed for the limits 2.2, the order derivatives 2.4 and the bounds behind Gegenbauer's theorem.
- **The remaining spherical functions**: `𝗁⁽¹⁾_n`, `𝗁⁽²⁾_n` and `𝗄_n`, then the finite trigonometric sums, Rayleigh's formulas and the recurrences of 3.2.
- **Addition theorems at general order (4.2)**: the multiplication theorem 10.23.1 and Neumann's theorem for non-integer `ν`. The integer-order cases are available, and Graf's general form needs the `H` rotations of 1.6.
