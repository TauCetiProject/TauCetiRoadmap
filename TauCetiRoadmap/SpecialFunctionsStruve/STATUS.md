<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsStruve","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"superposition, the Lommel functions, 𝐊_ν and 𝐌_ν, holomorphy in the order, the general solutions, and 𝐀_ν","state":"partial"},{"id":"Layer 2","remaining":"Lommel and 𝐀_ν links, Lommel recurrences, primitives and 10.22.2, 𝐊/𝐋 at positive half-odd orders, Fresnel forms, Neumann series, positivity 11.4.13","state":"partial"},{"id":"Layer 3","remaining":"the 𝐌_ν integrals of 3.1, the Hankel and Laplace representations, the Laplace integrals of 𝐊_ν and 𝐀_ν, and the Barnes integrals","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"18f81b63333fdc7476f7f0aa975d2b3ca8757e5ee5a5ec31bc7c3f1d14f6e334","roadmap":"SpecialFunctionsStruve","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SpecialFunctionsStruve

This file documents the status of the SpecialFunctionsStruve roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the three families have their basic theory. 𝐇_ν, 𝐋_ν, 𝐉_ν and 𝐄_ν have their equations, series, recurrences and much of Layer 2's closed forms, and Poisson's integrals have opened Layer 3. Layers 1–3 are partial: nothing has landed for the Lommel functions, 𝐊_ν, 𝐌_ν, 𝐀_ν or the general solutions. Layers 4–7 have not begun.

### Named results

- **Struve's equation** — for every order ν, 𝐇_ν solves Bessel's equation on the slit plane with forcing `(z/2)^{ν−1}/(√π Γ(ν + ½))`, and 𝐋_ν solves the modified equation with the same forcing ([`Complex.struveH_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveH_ode); DLMF 11.2.7).
- **Poisson's integral for the Struve function** — for Re ν > −½ and every z, `𝐇_ν(z) = 2(z/2)^ν/(√π Γ(ν + ½)) ∫₀¹ (1 − t²)^{ν−1/2} sin(zt) dt`, and the same with sinh for 𝐋_ν ([`Complex.struveH_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Poisson.html#Complex.struveH_eq_integral); DLMF 11.5.1, 11.5.6).
- **The Anger–Weber power series** — at every order, 𝐉_ν and 𝐄_ν are combinations, with coefficients cos(πν/2) and sin(πν/2), of an even and an odd `₁F₂` series in `−z²/4` ([`Complex.angerJ_eq_regularizedHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Series.html#Complex.angerJ_eq_regularizedHGFun); DLMF 11.10.8–11.10.11).
- **The relative bound for 𝐇_ν, corrected** — if z ≠ 0 and 0 < d ≤ |ν + 3/2 + n| for all n, then `𝐇_ν(z) = 2(z/2)^{ν+1}(√π Γ(ν + 3/2))⁻¹(1 + ϑ)` with `|ϑ| < (2/3)(exp(|z|²/(4d)) − 1)`. This is the roadmap's correction of DLMF's printed 11.4.15 ([`Complex.struveH_relative_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/RelativeBound.html#Complex.struveH_relative_bound)).
- **Struve functions of half-odd order** — 𝐇_{−n−1/2} = (−1)ⁿ J_{n+1/2} and 𝐋_{−n−1/2} = I_{n+1/2} for every n ∈ ℕ, together with the elementary forms at ±½ and ±3/2, such as `𝐇_{1/2}(z) = (2/(πz))^{1/2}(1 − cos z)` ([`Complex.struveH_neg_natCast_sub_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/HalfInteger.html#Complex.struveH_neg_natCast_sub_one_half), [`Complex.struveH_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/HalfInteger.html#Complex.struveH_half); DLMF 11.4.3–11.4.12).

### Notable definitions and infrastructure

- **The Struve functions as `₁F₂` series.** [`Complex.struveH`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveH) and [`Complex.struveL`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveL) follow the roadmap's convention, `(z/2)^{ν+1} 𝐅₁₂(3/2, ν + 3/2; ∓z²/4)`. Equations, recurrences and bounds become coefficient identities.
- **The Anger and Weber integrals.** [`Complex.angerJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.angerJ) and [`Complex.weberE`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.weberE) are defined by their integrals over [0, π]. They are entire in the pair (ν, z), and their order derivatives are available ([`Complex.hasDerivAt_angerJ_order`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.hasDerivAt_angerJ_order)).
- **Term-by-term integration against `(1 − t²)^s`.** The moments of this weight are Gamma ratios ([`Complex.integral_one_sub_sq_cpow_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Beta/OneSubSq.html#Complex.integral_one_sub_sq_cpow_mul_pow)), and a series may be integrated against it term by term ([`Complex.hasSum_integral_one_sub_sq_cpow_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Beta/OneSubSq.html#Complex.hasSum_integral_one_sub_sq_cpow_mul)). This is the route to Poisson's integrals.

### Roadmap coverage

**Layer 1 is partial.** 𝐇_ν and 𝐋_ν (1.3–1.4) have their series, holomorphy on the slit plane, entireness at the orders −1, 0, 1, …, their equations, the rotation relating them and reality on the positive axis. 𝐉_ν and 𝐄_ν (1.5) have their definitions, joint entireness, the full-period integral and their equations. Superposition (1.1), the Lommel functions (1.2), 𝐊_ν, 𝐌_ν, holomorphy in the order, the general solutions and 𝐀_ν have not landed.

**Layer 2 is partial.** The Struve and Anger–Weber recurrences (2.2) are done. In 2.1, everything outside the Lommel and 𝐀_ν links is done: the Anger–Weber series and symmetries, 𝐄_{±n} through Struve functions, the values 𝐄₀ = −𝐇₀ and 𝐄₁ = 2/π − 𝐇₁, the order derivatives at ν = 0, and 𝐉_n = J_n. In 2.6, the corrected relative bound and the other-sheet relations, in principal-branch form, are done; the positivity 11.4.13 is not. In 2.4 the 𝐇 and 𝐋 forms at negative half-odd orders and at ±½, ±3/2 are done, but 𝐊_{n+1/2}, 𝐋_{n+1/2} and the Fresnel forms of 𝐉_{±1/2} are not. 2.3 has only the weighted derivatives; the Lommel recurrences and 2.5 have nothing.

**Layer 3 is partial.** Only the 𝐇_ν and 𝐋_ν integrals of 3.1 are done. **Layers 4–7 are untouched.**

## The frontier

- **The Lommel functions (1.2)** — define s_{μ,ν} and S_{μ,ν}, prove their series and equation, and show that S_{μ,ν} is entire across the exceptional parameters. This unlocks Struve-as-Lommel (2.1), Lommel's recurrences (2.2) and the Hankel and Laplace representations (3.2–3.3). It needs Y_ν from SpecialFunctionsBessel.
- **𝐊_ν, 𝐌_ν and the general solutions (1.1, 1.3–1.4)** — these need superposition and the Bessel functions Y_ν, I_ν, K_ν and the Hankel functions from SpecialFunctionsBessel. They lead on to 𝐊_{n+1/2} (2.4) and the integrals of 𝐌_ν and 𝐊_ν (3.1, 3.3).
- **The Anger–Weber function 𝐀_ν (1.5, 2.1)** — define it, show that the integer-order case glues to an entire function of ν, and prove `𝐉_ν = J_ν + sin(νπ) 𝐀_ν` and 11.10.15–11.10.18.
- **Holomorphy of 𝐇_ν and 𝐋_ν in the order (1.3)** — this rests on the joint holomorphy of `𝐅₁₂` in its parameters from SpecialFunctionsGeneralizedHypergeometric 1.3–1.4.
- **The rest of Layer 2** — the positivity 11.4.13, the Neumann-type series (2.5), the primitives f_ν and DLMF 10.22.2 (2.3), and the Fresnel forms of 𝐉_{±1/2}, which need the Fresnel integrals of SpecialFunctionsEiLiErfIncompleteGamma.
