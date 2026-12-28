<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsStruve","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"ν ↦ S_{μ,ν} entire, holomorphy in the order stated for 𝐇, 𝐋, 𝐊, 𝐌, and the Lommel general solution 11.9.2","state":"partial"},{"id":"Layer 2","remaining":"S_{ν,ν} ∝ 𝐊_ν, links to s_{0,ν} and s_{−1,ν}, four of the five S recurrences, Neumann series (2.5), positivity 11.4.13","state":"partial"},{"id":"Layer 3","remaining":"the Hankel and Laplace representations of S_{μ,ν}, the Laplace integrals of 𝐊_ν, 𝐀_ν and S_{0,ν}, and the Barnes integrals","state":"partial"},{"id":"Layer 4","remaining":"the large-argument bound in 11.9.9 (only the terminating case and an exact remainder are proved), and 4.2–4.4","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Anger–Weber at large order (11.11.5–11.11.7), and the scaled expansions of 6.2–6.3","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"18f81b63333fdc7476f7f0aa975d2b3ca8757e5ee5a5ec31bc7c3f1d14f6e334","roadmap":"SpecialFunctionsStruve","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: SpecialFunctionsStruve

This file documents the status of the SpecialFunctionsStruve roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is now almost complete. All three families have their definitions, equations and general solutions, including Lommel's S_{μ,ν} and the Anger–Weber function 𝐀_ν. Only a few statements about holomorphy in the order are missing. Layers 2, 3, 4 and 6 are partial: the half-odd orders, primitives and Poisson integrals are done, but the Laplace and Barnes integrals, the Neumann series and almost all of the asymptotics are not. Layers 5 and 7 have not begun.

### Named results

- **The general solution of Struve's equation** — a function holomorphic on the slit plane solves Struve's equation if and only if it is 𝐇_ν + A J_ν + B Y_ν. The equivalent forms through 𝐊_ν and the Hankel functions, and the modified forms through 𝐋_ν or 𝐌_ν with K_ν, I_ν, are proved as well ([`Complex.struve_general_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/GeneralSolution.html#Complex.struve_general_solution), [`Complex.modifiedStruve_general_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/GeneralSolution.html#Complex.modifiedStruve_general_solution); DLMF 11.2.11–11.2.17).
- **Lommel's function S_{μ,ν} across the exceptional parameters** — μ ↦ S_{μ,ν}(z) is entire, and at every parameter S solves w″ + w′/z + (1 − ν²/z²)w = z^{μ−1} on the slit plane ([`Complex.differentiable_lommelCapitalS`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Lommel/Capital.html#Complex.differentiable_lommelCapitalS), [`Complex.lommelCapitalS_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Lommel/Capital.html#Complex.lommelCapitalS_ode); DLMF 11.9.1, 11.9.5).
- **The Anger function through the Anger–Weber function** — 𝐉_ν = J_ν + sin(νπ)𝐀_ν for every order, with 𝐀_ν entire in ν, and the companion 𝐄_ν = −Y_ν − cos(νπ)𝐀_ν − 𝐀_{−ν} ([`Complex.angerJ_eq_besselJ_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/A.html#Complex.angerJ_eq_besselJ_add); DLMF 11.10.15–11.10.16).
- **Poisson's integrals** — for Re ν > −½, 𝐇_ν(z) = 2(z/2)^ν/(√π Γ(ν + ½)) ∫₀¹ (1 − t²)^{ν−1/2} sin(zt) dt. The same holds with sinh for 𝐋_ν and with −e^{−zt} for 𝐌_ν ([`Complex.struveH_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Poisson.html#Complex.struveH_eq_integral); DLMF 11.5.1, 11.5.4, 11.5.6).
- **Growth of the Struve functions in the order** — 𝐇_ν(z) ∼ 𝐋_ν(z) ∼ (z/(πν√2))(ez/(2ν))^ν as ν → ∞ in |arg ν| ≤ π − δ ([`Complex.isEquivalent_struveH_large_order`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/LargeOrder.html#Complex.isEquivalent_struveH_large_order); DLMF 11.6.5).

### Notable definitions and infrastructure

- **The Lommel kernel.** [`Complex.lommelKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.lommelKernel) is a two-parameter `₁F₂` series, now jointly analytic in its parameters and argument. s_{μ,ν}, S_{μ,ν} and the Struve functions are special cases of it, so they share one theory of equations, recurrences and holomorphy.
- **Superposition for Bessel-type equations.** [`IsOpen.inhomogeneous_bessel_iff_homogeneous_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Inhomogeneous.html#IsOpen.inhomogeneous_bessel_iff_homogeneous_sub) holds on any open set. Combined with the spanning of the homogeneous solutions by J_ν, Y_ν or K_ν, I_ν, it turns any particular solution into a general one.
- **The Anger–Weber function.** [`Complex.angerWeberA`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/A.html#Complex.angerWeberA) is the quotient (𝐉_ν − J_ν)/sin νπ, completed at the integers by an order derivative. It is jointly analytic, satisfies its own inhomogeneous equation, and is what the expansions of 4.3 and 6.3 are about.

### Roadmap coverage

**Layer 1 is partial, with little left.** Superposition, all definitions, series, equations and the general solutions of Struve's equations are done, as are S_{μ,ν} with its removable singularities in μ and 𝐀_ν with its gluing and equation. Three things remain: ν ↦ S_{μ,ν} entire, holomorphy in the order stated for the four Struve functions, and the Lommel general solution s_{μ,ν} + A J_ν + B Y_ν (11.9.2). **Layer 2 is partial.** Sections 2.3 and 2.4 are done. In 2.1, S_{ν,ν} ∝ 𝐊_ν and the links to s_{0,ν}, s_{−1,ν} are missing. In 2.2, S has only its recurrence in μ. Section 2.5 has nothing, and 2.6 lacks the positivity 11.4.13. **Layer 3 is partial:** only Poisson's integrals (3.1) are done. **Layer 4 is partial.** In 4.1 the terminating case of 11.9.9 and an exact remainder formula are proved, but the large-argument bound is not. Sections 4.2–4.4 are untouched. **Layer 6 is partial:** only 11.6.5 is done. **Layers 5 and 7 are untouched.**

## The frontier

- **The rest of S_{μ,ν} (1.2, 2.1, 2.2)** — entireness in ν, the four remaining Lommel identities for S, and S_{ν,ν} = 2^{ν−1}√π Γ(ν + ½)𝐊_ν. The README proves the S identities from those for s_{μ,ν}, which are already proved, together with continuity in μ.
- **The Laplace integrals (3.3)** — 𝐊_ν as ∫₀^∞ e^{−zt}(1 + t²)^{ν−1/2} dt, 𝐀_ν as π⁻¹∫₀^∞ e^{−νt−z sinh t} dt, and the Laplace representation of S_{μ,ν}. They feed all of Layer 4 and 6.2–6.3.
- **Large argument (4.1–4.3)** — the O-bound for S_{μ,ν} − (partial sum of 11.9.9), which now has an exact remainder to start from, and Watson's lemma for 𝐊_ν, 𝐌_ν and 𝐀_ν. The interval integral of 𝐌_ν is the README's route to 11.6.2.
- **The Anger and Weber functions at large order (6.1)** — 11.11.5–11.11.7, with the corrected error term of 11.11.6, from the Anger–Weber series that are already proved.
- **Neumann series and positivity (2.5, 2.6)** — the expansions 11.4.18–11.4.22 and 11.9.7–11.9.8 in Bessel functions, and 𝐇_ν(x) ≥ 0 for ν ≥ ½.
