<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsStruve","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"superposition, the Lommel functions, 𝐊_ν and 𝐌_ν, holomorphy in the order, the general solutions, and 𝐀_ν","state":"partial"},{"id":"Layer 2","remaining":"Lommel links and recurrences, 𝐀_ν relations, 𝐄_n via 𝐇_{±n}, primitives, half-odd forms, Neumann series, relative bound","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"a3bd8390d2c8de6682edad13eea88399f546517811b2f06c0755a555db0bcab9","roadmap":"SpecialFunctionsStruve","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsStruve

This file documents the status of the SpecialFunctionsStruve roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The basic theory of two of the three families now exists. The Struve functions 𝐇_ν and 𝐋_ν, and the Anger and Weber functions 𝐉_ν and 𝐄_ν, have been defined and come with their equations, power series, recurrences and main symmetries. Layers 1 and 2 are both partial: nothing has landed for the Lommel functions, for 𝐊_ν, 𝐌_ν or 𝐀_ν, or for the general solutions. Layers 3 to 7 have not begun.

### Named results

- **Struve's equation** — for every order ν, 𝐇_ν solves Bessel's equation on the slit plane with forcing `(z/2)^{ν−1}/(√π Γ(ν + ½))`, and 𝐋_ν solves the modified equation with the same forcing ([`Complex.struveH_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveH_ode), [`Complex.struveL_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveL_ode); DLMF 11.2.7).
- **The power series of the Struve function** — `𝐇_ν(z) = ∑ₖ (−1)ᵏ (z/2)^{2k+ν+1} / (Γ(k + 3/2) Γ(k + ν + 3/2))` for z ≠ 0. At order 0 it holds for every z, in the double-factorial form ([`Complex.hasSum_struveH`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.hasSum_struveH); DLMF 11.2.1).
- **The equations of the Anger and Weber functions** — 𝐉_ν and 𝐄_ν solve inhomogeneous Bessel equations with forcings `(z − ν) sin(πν)/π` and `−(z + ν + (z − ν) cos πν)/π`. Both are stated multiplied by z², so they hold at every argument ([`Complex.angerJ_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.angerJ_ode), [`Complex.weberE_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.weberE_ode); DLMF 11.10.5–11.10.7).
- **The Anger–Weber power series** — at every order, 𝐉_ν and 𝐄_ν are combinations, with coefficients cos(πν/2) and sin(πν/2), of an even and an odd `₁F₂` series in `−z²/4` ([`Complex.angerJ_eq_regularizedHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Series.html#Complex.angerJ_eq_regularizedHGFun), [`Complex.weberE_eq_regularizedHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Series.html#Complex.weberE_eq_regularizedHGFun); DLMF 11.10.8–11.10.11).
- **The Anger function at integer order** — at every integer order n, 𝐉_n(z) is the Bessel function J_n(z) ([`Complex.angerJ_intCast`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Series.html#Complex.angerJ_intCast); DLMF 11.10.29).

### Notable definitions and infrastructure

- **The Struve functions as `₁F₂` series.** [`Complex.struveH`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveH) and [`Complex.struveL`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/Basic.html#Complex.struveL) follow the roadmap's convention, `(z/2)^{ν+1} 𝐅₁₂(3/2, ν + 3/2; ∓z²/4)`. This reduces the equations and recurrences to coefficient identities.
- **The Anger and Weber integrals.** [`Complex.angerJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.angerJ) and [`Complex.weberE`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Struve/AngerWeber/Basic.html#Complex.weberE) are defined by their integrals over [0, π] and shown to be entire in the pair (ν, z).
- **The reciprocal Gamma reflection formula.** `Γ(x)⁻¹ Γ(1 − x)⁻¹ = sin(πx)/π` holds at every complex x, the integers included ([`Complex.inv_Gamma_mul_inv_Gamma_one_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/Reflection.html#Complex.inv_Gamma_mul_inv_Gamma_one_sub)). With the sine-power moments `∫₀^π sinⁿθ cos νθ dθ`, it makes the Anger–Weber series hold at every order.

### Roadmap coverage

Layer 1 is partial. In 1.3 and 1.4, 𝐇_ν and 𝐋_ν are in place: their series (including order 0), holomorphy on the slit plane, entireness at the orders −1, 0, 1, …, their equations, the relation 𝐋_ν(z) = −i e^{−iνπ/2} 𝐇_ν(iz) for ph z ≤ π/2, and reality on the positive axis. Still missing are 𝐊_ν, 𝐌_ν, holomorphy in the order, and the general solutions. In 1.5, the definitions of 𝐉_ν and 𝐄_ν, their joint entireness, the full-period integral 11.10.3 and their equations are done, but 𝐀_ν is not. Nothing has landed for the superposition principle of 1.1 or for the Lommel functions of 1.2. Layer 2 is partial. In 2.1, the Anger–Weber series, the symmetries 11.10.12–11.10.14, the values at z = 0 and the integer-order identity are done; the links to the Lommel functions, to 𝐀_ν and to 𝐇_{±n} are not. In 2.2, the Struve and Anger–Weber recurrences and derivative identities are done, but the Lommel identities are not. In 2.3, only the weighted derivatives `(z^ν 𝐇_ν)′ = z^ν 𝐇_{ν−1}` and their companions have landed. Nothing has landed for 2.4–2.6. Layers 3–7 are untouched. Part of the record for the Struve work is truncated, so smaller lemmas may be missing here.

## The frontier

- **The Lommel functions (1.2)** — define s_{μ,ν} and S_{μ,ν}, prove their series and equations, and show that S_{μ,ν} is entire across the exceptional parameters. After that, the Struve-as-Lommel identity in 2.1 and Lommel's recurrences in 2.2 become reachable. This needs J_ν and Y_ν from SpecialFunctionsBessel.
- **𝐊_ν, 𝐌_ν and the general solutions (1.1, 1.3–1.4)** — this needs the superposition principle, and Y_ν, I_ν, K_ν and the Hankel functions from SpecialFunctionsBessel.
- **The Anger–Weber function 𝐀_ν (1.5, 2.1)** — define it, show that its integer-order case glues to an entire function of ν, then prove `𝐉_ν = J_ν + sin(νπ) 𝐀_ν` and the relations 11.10.15–11.10.18.
- **Holomorphy of 𝐇_ν and 𝐋_ν in the order (1.3)** — this rests on the joint holomorphy of `𝐅₁₂` in its parameters from SpecialFunctionsGeneralizedHypergeometric 1.3–1.4.
- **The rest of Layer 2, then Poisson's integrals (3.1)** — the remaining items are the half-odd closed forms (the Fresnel forms of 𝐉_{±1/2} need the Fresnel integrals of SpecialFunctionsEiLiErfIncompleteGamma), the Neumann-type series, the corrected relative bound 11.4.15, and the primitive 10.22.2.
