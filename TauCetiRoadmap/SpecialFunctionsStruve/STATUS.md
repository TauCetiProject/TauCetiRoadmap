<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsStruve","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"holomorphy in the order stated for 𝐇, 𝐋, 𝐊, 𝐌, and the Lommel general solution 11.9.2","state":"partial"},{"id":"Layer 2","remaining":"S_{ν,ν} ∝ 𝐊_ν, links to s_{0,ν} and s_{−1,ν}, four of the five S recurrences, Neumann series (2.5), positivity 11.4.13","state":"partial"},{"id":"Layer 3","remaining":"the Hankel representation of S_{μ,ν} (3.2) and the Laplace integrals of 𝐊_ν, 𝐀_ν, S_{μ,ν} and S_{0,ν} (3.3)","state":"partial"},{"id":"Layer 4","remaining":"the bound in 11.9.9, 11.6.1 for 𝐊_ν, the Anger–Weber expansions (4.3) and the integrated Struve functions (4.4)","state":"partial"},{"id":"Layer 5","remaining":"11.7.9, the general Mellin transform 11.7.11, the product integral 11.7.12, and the Laplace transforms of 5.2","state":"partial"},{"id":"Layer 6","remaining":"the expansions at argument proportional to the order (6.2–6.3)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"18f81b63333fdc7476f7f0aa975d2b3ca8757e5ee5a5ec31bc7c3f1d14f6e334","roadmap":"SpecialFunctionsStruve","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SpecialFunctionsStruve

This file documents the status of the SpecialFunctionsStruve roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete: every family has its definitions, equations and Struve general solutions, and Lommel's S_{μ,ν} is now entire in both orders. Layers 2–6 are partial. Poisson's and Barnes's integrals, growth in the order at fixed argument and the first half-line integrals are done. The Laplace integrals, Neumann series and most large-argument theory are not. Layer 7 has not begun.

### Named results

- **The general solution of Struve's equation** — a function holomorphic on the slit plane solves Struve's equation exactly when it is 𝐇_ν + A J_ν + B Y_ν. The forms through 𝐊_ν, the Hankel functions and the modified functions are proved too ([`Complex.struve_general_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/GeneralSolution.html#Complex.struve_general_solution); DLMF 11.2.11–11.2.17).
- **Lommel's function S_{μ,ν} at every parameter** — for z ≠ 0, S_{μ,ν}(z) is jointly analytic in (μ, ν), so DLMF 11.9.5 has removable singularities at the exceptional parameters, and S solves Lommel's equation at all parameters ([`Complex.analyticAt_lommelCapitalS_param_order`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Lommel/Capital.html#Complex.analyticAt_lommelCapitalS_param_order), [`Complex.lommelCapitalS_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Lommel/Capital.html#Complex.lommelCapitalS_ode)).
- **The Barnes integral for 𝐇_ν** — 𝐇_ν(x) is an absolutely convergent Mellin–Barnes line integral of π csc(πs)/(Γ(3/2 + s)Γ(3/2 + ν + s)) against (x²/4)^s, and 𝐋_ν is the limit of the corresponding loop integral ([`Complex.struveH_mellinBarnes`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/MellinBarnes.html#Complex.struveH_mellinBarnes); DLMF 11.5.8–11.5.9).
- **Sonine's integral** — for −3/2 < Re ν < ½ and z ≠ 0, ∫₀^{π/2} 𝐇_ν(z sin θ)(sin θ)^{ν+1}(cos θ)^{−2ν} dθ = 2^{−ν}π^{−1/2}Γ(½ − ν) z^{ν−1}(1 − cos z) ([`Complex.integral_struveH_mul_sin_mul_sin_cpow_mul_cos_cpow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Integrals.html#Complex.integral_struveH_mul_sin_mul_sin_cpow_mul_cos_cpow); DLMF 11.7.7).
- **The Weber function at large order** — (πν/2)𝐄_ν(z) = sin²(πν/2) + (νz/(ν² − 1))cos²(πν/2) + O(e^{π|Im ν|}ν⁻²), correcting DLMF's error term, which fails for complex ν ([`Complex.isBigO_weberE_large_order`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/LargeOrder.html#Complex.isBigO_weberE_large_order); DLMF 11.11.6).

### Notable definitions and infrastructure

- **The Lommel kernel.** [`Complex.lommelKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.lommelKernel) is a two-parameter `₁F₂` series, jointly analytic in its parameters and argument. The Lommel and Struve functions are built on it and share its theory.
- **The Anger–Weber function.** [`Complex.angerWeberA`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/A.html#Complex.angerWeberA) is (𝐉_ν − J_ν)/sin νπ, completed at the integers by an order derivative and entire in ν. Its expansions in 4.3 and 6.3 are what remains of the Anger–Weber theory.
- **Mellin–Barnes integrals for ₁F₂(1; a, b; ·).** [`Complex.integral_mellinBarnes_one_pair`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/MellinBarnes.html#Complex.integral_mellinBarnes_one_pair) gives the line and loop integrals for the regularized series in general, with the bounds the README asks for.

### Roadmap coverage

**Layer 1 is partial, with two items left:** holomorphy in the order is not stated for 𝐇_ν, 𝐋_ν, 𝐊_ν, 𝐌_ν, and the Lommel general solution s_{μ,ν} + A J_ν + B Y_ν (11.9.2) is missing. **Layer 2 is partial.** Sections 2.3 and 2.4 are done. 2.1 lacks S_{ν,ν} ∝ 𝐊_ν and the links to s_{0,ν} and s_{−1,ν}. In 2.2, S has only its recurrence in μ. 2.5 has nothing, and 2.6 lacks the positivity 11.4.13. **Layer 3 is partial:** Poisson's integrals (3.1) and the Barnes integrals (3.4) are done, but the Hankel representation (3.2) and all of the Laplace integrals (3.3) are not. **Layer 4 is partial.** 11.6.2 for 𝐌_ν is proved for every ν. 11.9.9 has its terminating case and an exact remainder but no bound, and 11.6.1 for 𝐊_ν, 4.3 and 4.4 are untouched. **Layer 5 is partial:** 11.7.7, 11.7.8 and 11.7.10 are done. 11.7.9, the general Mellin transform 11.7.11, the product integral 11.7.12 and all of 5.2 are not. **Layer 6 is partial:** 6.1 is complete, and 6.2–6.3 are untouched. **Layer 7 is untouched.**

## The frontier

- **The Laplace integrals (3.3)** — 𝐊_ν = 2(z/2)^ν/(√π Γ(ν + ½)) ∫₀^∞ e^{−zt}(1 + t²)^{ν−1/2} dt, 𝐀_ν = π⁻¹∫₀^∞ e^{−νt−z sinh t} dt, the Laplace representation of S_{μ,ν} and the integrals of S_{0,ν}. They feed 11.6.1, 4.3, the bound in 11.9.9 and 6.2–6.3; the representation of S also needs 3.2.
- **The rest of S_{μ,ν} (2.1, 2.2)** — S_{ν,ν} = 2^{ν−1}√π Γ(ν + ½)𝐊_ν and the four remaining Lommel identities for S. The README derives them from the proved identities for s_{μ,ν} and continuity in μ.
- **The remaining half-line integrals (5.1, 5.2)** — ∫₀^∞ 𝐇_ν = −cot(πν/2) for −2 < Re ν < 0, the general Mellin transform, 11.7.12 under the corrected hypotheses, and the Laplace transforms of 𝐇₀, 𝐇₁, 𝐋₀, 𝐋₁.
- **Holomorphy in the order and the Lommel general solution (Layer 1)** — entireness in ν of the four Struve functions at each point of the slit plane, which the jointly analytic kernel should give, and 11.9.2 from superposition.
- **Neumann series and positivity (2.5, 2.6)** — the expansions 11.4.18–11.4.22 and 11.9.7–11.9.8 in Bessel functions, and 𝐇_ν(x) ≥ 0 for ν ≥ ½.
