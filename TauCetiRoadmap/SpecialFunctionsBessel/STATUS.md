<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsBessel","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the ladders 10.6.6 beyond J and 10.29.4 for k \u003e 1, the generalized recurrences 10.6.4–10.6.5, and the cross-products 10.6.8–10.6.10","state":"partial"},{"id":"Layer 2","remaining":"Frobenius expansions (2.1), limits at the origin beyond the positive-axis K_ν (2.2), and order derivatives beyond 10.15.5 (2.4)","state":"partial"},{"id":"Layer 3","remaining":"3.2 beyond the order-zero values and 10.51: finite sums, Rayleigh's formulas, squares, Wronskians, limiting forms, power series","state":"partial"},{"id":"Layer 4","remaining":"4.2 beyond integer-order Neumann and Graf, Gegenbauer (4.3), Neumann series (4.4), the normalized fractions 10.10.2 and 10.33.2","state":"partial"},{"id":"Layer 5","remaining":"Poisson's integral for J_ν, Schläfli's 10.9.6–10.9.7, Mehler–Sonine, and all of 5.2–5.4","state":"partial"},{"id":"Layer 6","remaining":"H⁽¹⁾ below ph z = −π/2 + δ (and mirror), hence J, Y on |ph z| ≤ π − δ and the I_ν forms; b_k derivative expansions; recessive characterizations; 6.3–6.5","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the K and H forms of the Airy functions and the rest of 8.2, the Kummer forms (8.1), 8.3 and 8.4","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"zeros of Y_ν, J′_ν, Y′_ν, I_ν, K_ν and reality of zeros; 10.2–10.6; convergence of Fourier–Bessel series; Dini series (10.8)","state":"partial"},{"id":"Layer 11","remaining":"the rest of 11.1 beyond Lommel's 10.22.4–10.22.5 and Sonine's 10.22.19, and 11.2–11.5 beyond the Mellin transform of K_ν (10.43.19)","state":"partial"}],"readme_sha":"886bd4764c3a17ea6e9fc92c78992af10a8f0ce07cea5301ad607e1805d6a0a6","roadmap":"SpecialFunctionsBessel","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SpecialFunctionsBessel

This file documents the status of the SpecialFunctionsBessel roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete, and Hankel's expansions (Layer 6) have their core statements for all six functions. Real zeros (Layer 10) and integrals (Layer 11) have begun, with the zeros of `J_ν` and Lommel's integrals. Layers 2–5 and 8 are partial; the Kelvin functions and Debye's expansions (Layers 7 and 9) have not begun.

### Named results

- **Hankel's expansions** — for every complex order and every truncation `N`, `H⁽¹⁾_ν`, `H⁽²⁾_ν`, `K_ν`, and now `J_ν` and `Y_ν`, agree with their first `N` asymptotic terms up to the next order as `z → ∞` in sectors (DLMF 10.17.3–10.17.6, 10.40.2). ([`Complex.isBigO_hankelH1_sub_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/LargeArgument/Hankel.html#Complex.isBigO_hankelH1_sub_sum))
- **The solution space of Bessel's equation** — on every preconnected open subset of the slit plane, each holomorphic solution is a unique combination `c₁ J_ν + c₂ Y_ν`, at every complex order. ([`Complex.existsUnique_eqOn_mul_besselJ_add_mul_besselY_of_bessel_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/SolutionSpace.html#Complex.existsUnique_eqOn_mul_besselJ_add_mul_besselY_of_bessel_ode))
- **The positive zeros of `J_ν`** — for every real order they are infinitely many and simple, and `j_{ν,1} < j_{ν,2} < ⋯` lists all of them (DLMF §10.21(i)), by a Sturm comparison. ([`Real.besselJZero_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zeros/Basic.html#Real.besselJZero_spec))
- **Orthogonality at zeros** — if `ax` and `bx` are zeros of `J_ν` with `a² ≠ b²`, then `∫₀ˣ t J_ν(at) J_ν(bt) dt = 0` (DLMF 10.22.37), from Lommel's integrals 10.22.4–10.22.5. ([`Complex.integral_mul_besselJ_mul_besselJ_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/LommelIntegral.html#Complex.integral_mul_besselJ_mul_besselJ_eq_zero))
- **Schläfli's integral for `K_ν`** — `K_ν(z) = ∫₀^∞ e^{−z cosh t} cosh(νt) dt` for `|ph z| < π/2` and every complex order (DLMF 10.32.9). ([`Complex.besselK_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Schlafli.html#Complex.besselK_eq_integral))

### Notable definitions and infrastructure

- **The second solutions `Y_ν` and `K_ν`** — each is defined by its quotient off the integers and by a derivative in the order at integers, and each is entire in the order. ([`Complex.besselY`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Y.html#Complex.besselY), [`Complex.besselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Basic.html#Complex.besselK))
- **The seven spherical functions** — defined by regularized `₀F₁` series, tied to `J`, `Y`, `H`, `I`, `K` at order `n + ½`, and now with the recurrences of DLMF 10.51. ([`Complex.sphericalBesselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Spherical/Basic.html#Complex.sphericalBesselJ))
- **Enumerating positive zeros** — the `m`th positive zero of any real function with finitely many positive zeros below each bound; it gives `j_{ν,m}` and can give the zeros of `Y_ν`, `J′_ν` and Dini functions. ([`Real.positiveZero`](https://taucetiproject.org/docs/TauCeti/Analysis/Real/PositiveZero.html#Real.positiveZero))

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.4, 1.6 and 1.7 are done, now including 10.4.6 ([`hankelH1_neg_left`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Hankel.html#Complex.hankelH1_neg_left)) and 10.13.8. 1.5 lacks the ladders 10.6.6 beyond `J`, 10.29.4 for `k > 1`, the generalized recurrences 10.6.4–10.6.5 and the cross-products 10.6.8–10.6.10.
- **Layer 2** is partial. 2.3 is done, now with [`H_{±1/2}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HalfOrder.html#Complex.hankelH1_one_half); 2.4 has 10.15.5, 2.2 only the positive-axis limit of `K_ν`, and 2.1 nothing.
- **Layer 3** is partial. 3.1 is done; 3.2 has the order-zero values and the recurrences 10.51, but not the finite sums, Rayleigh's formulas, 10.50, 10.52 or 10.53.
- **Layers 4 and 5** are partial. 4.1 and most of 4.5 are done, 4.2 has Neumann and Graf at integer order, and 4.3–4.4 have not begun; Layer 5 has Bessel's and Poisson's (`I_ν`) integrals and 10.32.8–10.32.9, but not Mehler–Sonine or 5.2–5.4.
- **Layer 6** is partial. 6.1 has `K_ν` on `|ph z| ≤ π − δ` and `H⁽¹⁾_ν`, `H⁽²⁾_ν` on sectors a quarter turn short; 6.2 has `J_ν`, `Y_ν` on `|ph z| ≤ π/2 − δ` and 10.7.8. The `b_k` expansions, the `I_ν` forms and 6.3–6.5 are missing.
- **Layer 8** is partial: only the `I` and `J` forms of the Airy functions.
- **Layer 10** is partial: 10.1 for `J_ν` only, and 10.7's orthogonality and normalization but not the series. 10.2–10.6 and 10.8 have not begun.
- **Layer 11** is partial. It has Lommel's 10.22.4–10.22.5, [Sonine's first finite integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/J/Sonine.html#Complex.integral_besselJ_mul_cpow_mul_one_sub_sq_cpow) (10.22.19) and the Mellin transform of `K_ν` (10.43.19). Nothing else is in.
- **Layers 7 and 9** are untouched.

## The frontier

- **The full Hankel sectors (6.1–6.2)**: `H⁽¹⁾_ν` on `−π + δ ≤ ph z < −π/2 + δ`, and `H⁽²⁾_ν` on the mirror sector. These carry `J_ν`, `Y_ν` to `|ph z| ≤ π − δ` and give the `I_ν` forms; the ray-rotated binomial-kernel Laplace integral is in place.
- **The other real zeros (10.1)**: the zeros of `Y_ν`, `J′_ν`, `Y′_ν`, `I_ν`, `K_ν`, and reality of the zeros of `J_ν` for `ν ≥ −1`, which the roadmap routes through Lommel's integral, now proved for complex arguments.
- **Spacing and interlacing (10.2–10.3)**: with the Sturm comparison in, the gap comparison with `π` and 10.21.2 are next.
- **Spherical closed forms (3.2)**: with 10.51 proved, the finite sums 10.49 follow by induction from `n = 0, 1`, and with them 10.50 and 10.52.
- **Frobenius expansions at the origin (2.1)**: the logarithmic series for `Y_n` and `K_n`, needed for 2.2 and 2.4.
