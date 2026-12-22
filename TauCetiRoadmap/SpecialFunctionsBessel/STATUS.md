<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsBessel","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"10.4.6, ladders beyond J and 10.29.4 for k \u003e 1, 10.6.4–10.6.5 and 10.6.8–10.6.10, and 10.13.8","state":"partial"},{"id":"Layer 2","remaining":"H_{±1/2}, Frobenius expansions (2.1), limits at the origin (2.2), and order derivatives beyond 10.15.5 (2.4)","state":"partial"},{"id":"Layer 3","remaining":"all of 3.2 beyond the order-zero values: finite sums, Rayleigh's formulas, squares, Wronskians, recurrences, limiting forms, power series","state":"partial"},{"id":"Layer 4","remaining":"4.2 beyond integer-order Neumann and Graf, Gegenbauer (4.3), Neumann series (4.4), the normalized fractions 10.10.2 and 10.33.2","state":"partial"},{"id":"Layer 5","remaining":"Poisson's integral for J_ν, Schläfli's 10.9.6–10.9.7, Mehler–Sonine, and all of 5.2–5.4","state":"partial"},{"id":"Layer 6","remaining":"H⁽¹⁾ for ph z \u003c −π/2 + δ and H⁽²⁾ for ph z \u003e π/2 − δ, derivative expansions with b_k, recessive characterizations, and all of 6.2–6.5","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the K and H forms of the Airy functions and the rest of 8.2, the Kummer forms (8.1), 8.3 and 8.4","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"everything except the Mellin transform of K_ν (10.43.19)","state":"partial"}],"readme_sha":"886bd4764c3a17ea6e9fc92c78992af10a8f0ce07cea5301ad607e1805d6a0a6","roadmap":"SpecialFunctionsBessel","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SpecialFunctionsBessel

This file documents the status of the SpecialFunctionsBessel roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete: the six standard solutions, their equations, the solution space, the Wronskians, crossing the cut and the transformed equations are proved. Hankel's expansions (Layer 6) have their core statements. Layers 2–5, 8 and 11 are partial. The Kelvin functions, Debye's expansions and the real zeros (Layers 7, 9 and 10) have not begun.

### Named results

- **Hankel's expansions** — for every complex order and every truncation `N`, `H⁽¹⁾_ν`, `H⁽²⁾_ν` and `K_ν` agree with their first `N` asymptotic terms up to the next order as `z → ∞` in sectors (DLMF 10.17.5–10.17.6, 10.40.2). ([`Complex.isBigO_hankelH1_sub_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/LargeArgument/Hankel.html#Complex.isBigO_hankelH1_sub_sum))
- **The solution space of Bessel's equation** — on every preconnected open subset of the slit plane, each holomorphic solution is a unique combination `c₁ J_ν + c₂ Y_ν`, at every complex order. ([`Complex.existsUnique_eqOn_mul_besselJ_add_mul_besselY_of_bessel_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/SolutionSpace.html#Complex.existsUnique_eqOn_mul_besselJ_add_mul_besselY_of_bessel_ode))
- **The Wronskian of `J_ν` and `Y_ν`** — `J_ν Y′_ν − J′_ν Y_ν = 2/(πz)` on the slit plane (DLMF 10.5.2), with the other Wronskians of 10.5 and 10.28. ([`Complex.besselJ_mul_deriv_besselY_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselJ_mul_deriv_besselY_sub))
- **Schläfli's integral for `K_ν`** — `K_ν(z) = ∫₀^∞ e^{−z cosh t} cosh(νt) dt` for `|ph z| < π/2` and every complex order (DLMF 10.32.9). It identifies `K_ν` with AnalyticNumberTheoryPartI's positive-axis kernel. ([`Complex.besselK_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Schlafli.html#Complex.besselK_eq_integral))
- **The generating function of `J_m`** — `∑_{m∈ℤ} tᵐ J_m(z) = e^{z(t − t⁻¹)/2}`, which gives all of DLMF 10.12; its `I_m` analogue gives 10.35. ([`Complex.hasSum_besselJ_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselJ_generating))

### Notable definitions and infrastructure

- **The second solution `Y_ν`** — defined by 10.2.3 off the integers and by the order derivative at integers, and entire in the order. ([`Complex.besselY`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY))
- **`K_ν` on the cut plane** — defined in the same way from `I_ν`, now holomorphic, with its equation, rotations and Laplace form. ([`Complex.besselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Basic.html#Complex.besselK))
- **The seven spherical functions** — all of `𝗃_n`, `𝗒_n`, `𝗁⁽¹⁾_n`, `𝗁⁽²⁾_n`, `𝗂⁽¹⁾_n`, `𝗂⁽²⁾_n`, `𝗄_n`, defined by regularized `₀F₁` series and tied to `J`, `Y`, `H`, `I`, `K` at order `n + ½`. ([`Complex.sphericalBesselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Spherical/Basic.html#Complex.sphericalBesselJ))

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.3 are done, and 1.6 covers all of 10.11 and the main formulas of 10.34. 1.4 lacks only 10.4.6: [`J_{−ν}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselJ_neg_left) and `Y_{−ν}` (10.4.7–10.4.8) are in. 1.5 lacks the ladders beyond `J`, 10.29.4 for `k > 1`, and 10.6.4–10.6.5 and 10.6.8–10.6.10. 1.7 has everything except 10.13.8.
- **Layer 2** is partial. Every `±½` closed form except `H_{±1/2}` is in, as is 10.15.5. 2.1, 2.2 and the rest of 2.4 have not begun.
- **Layer 3** is partial. 3.1 is done. 3.2 has only the order-zero values of all seven functions.
- **Layer 4** is partial. 4.1 is done, and so is 4.5 apart from the normalized fractions 10.10.2 and 10.33.2. 4.2 has [Neumann's](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Bessel.html#Complex.hasSum_besselJ_intCast_add) and [Graf's](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Bessel.html#Complex.hasSum_besselJ_intCast_mul_besselJ_mul_exp) addition theorems at integer order only. 4.3 and 4.4 have not begun.
- **Layer 5** is partial. It has Bessel's integral 10.9.1–10.9.2, [Poisson's integral for `I_ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PoissonI.html#Complex.besselI_eq_integral), and the Laplace and `cosh` forms 10.32.8–10.32.9 of `K_ν`. Poisson's integral for `J_ν`, Schläfli's 10.9.6–10.9.7, Mehler–Sonine and 5.2–5.4 are missing.
- **Layer 6** is partial. 6.1 has the expansions of `K_ν` on `|ph z| ≤ π − δ` and of `H⁽¹⁾_ν` on `−π/2 + δ ≤ ph z < π`, with the mirror sector for `H⁽²⁾_ν`. The derivatives of `H` have only their leading term. 6.2–6.5 have not begun.
- **Layer 8** is partial. The [`I` and `J` forms of the Airy functions](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Bessel.html#TauCeti.airyAi_eq_besselI) are proved; the `K` and `H` forms, 8.1, 8.3 and 8.4 are not.
- **Layer 11** is partial, though previously recorded as untouched: it holds [the Mellin transform of `K_ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.hasMellin_positiveAxisBesselK) (10.43.19), stated for the positive-axis kernel. Nothing else from it is in.
- **Layers 7, 9 and 10** are untouched.

## The frontier

- **`J_ν`, `Y_ν`, `I_ν` for large argument (6.2)**: the connection formulas 10.4.4 and 10.27.6 are proved, so this mainly needs `H⁽¹⁾_ν` expanded on `−π + δ ≤ ph z < −π/2 + δ` too, and `H⁽²⁾_ν` on the mirror sector.
- **The rest of 6.1**: the derivative expansions with `b_k(ν)` (10.17.11–10.17.12, 10.40.4), and the recessive characterizations 10.2.5–10.2.6 and 10.25.3.
- **Spherical closed forms (3.2)**: with all seven functions defined, the finite trigonometric sums, Rayleigh's formulas, the recurrences 10.51 and the limiting forms 10.52 are next.
- **Frobenius expansions at the origin (2.1)**: the logarithmic series for `Y_n` and `K_n` are needed for the limits 2.2, the order derivatives 2.4 and the bounds behind Gegenbauer's theorem.
- **Small Layer 1–2 gaps**: `H⁽¹⁾_{−ν} = e^{νπi} H⁽¹⁾_ν` (10.4.6) and `H_{±1/2}` (10.16.2), which should follow from the proved closed forms of `J_{±1/2}` and `Y_{±1/2}`.
