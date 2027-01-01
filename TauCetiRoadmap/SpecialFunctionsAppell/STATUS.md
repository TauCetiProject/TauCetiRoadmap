<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAppell","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the coupled series summing to 𝐅(α, β; γ; x + y) (1.7)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Euler's integral over the triangle and the principal branch of 𝐅₃ (4.1), its system (4.2), reductions (4.3)","state":"untouched"},{"id":"Layer 5","remaining":"Euler's double integral and the principal branch of 𝐅₂ on appellDomain2 (5.1), then 5.2–5.4","state":"untouched"},{"id":"Layer 6","remaining":"the Burchnall–Chaundy expansion (6.2), the Euler integral (6.3), the fibre sum and connection at infinity (6.4)","state":"partial"},{"id":"Layer 7","state":"done"}],"readme_sha":"b8c9dda44b7b7856d1e63ff9e2992f178e3ef5a212141364f06ea0df095056ea","roadmap":"SpecialFunctionsAppell","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: SpecialFunctionsAppell

This file documents the status of the SpecialFunctionsAppell roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3 and 7 are done, so `F₁` has its full theory on its principal domain and Horn's `G₂` and `G₃` are finished. Layer 1 lacks only the coupled series, and Layer 6 has only the system of `𝐅₄`. Layers 4 and 5, the principal branches of `F₃` and `F₂`, have not begun.

### Named results

- **The principal branch of `F₁` and its Euler integral** — the regularized function [`𝐅₁`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/PrincipalBranch.html#Complex.regularizedAppellF1) continues the series, for all parameters, to the domain where neither `1 − x` nor `1 − y` lies on `(−∞, 0]`. It [equals Euler's integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/PrincipalBranch.html#Complex.regularizedAppellF1_eq_eulerIntegral) there when `0 < Re α < Re γ` (DLMF 16.15.1), and it is [jointly holomorphic](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/Joint.html#Complex.differentiableOn_regularizedAppellF1) on `ℂ⁴ × appellDomain1`.
- **The system of `F₁`** — on the principal domain and for all parameters, `𝐅₁` satisfies the three equations of DLMF 16.14.1. One of them is the [mixed equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/System.html#Complex.regularizedAppellF1_pde_mixed) `(x − y) ∂ₓ∂ᵧF − β′ ∂ₓF + β ∂ᵧF = 0`, which is not a consequence of the other two in general.
- **The transformations of `F₁` (DLMF 16.16.8)** — the [first](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/Transformation.html#Complex.regularizedAppellF1_transform_16_16_8), under `(x, y) ↦ (x/(x − 1), y/(y − 1))`, holds on all of `appellDomain1`. The [second](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/SecondTransformation.html#Complex.regularizedAppellF1_transform_16_16_8_snd), under `(x, y) ↦ (x/(x − 1), (y − x)/(1 − x))`, holds on the connected component of the origin where both sides are defined.
- **The reduction of `F₁` at `γ = β + β′`** — [`𝐅₁(α; β, β′; β + β′; x, y) = (1 − y)^{−α} 𝐅(α, β; β + β′; (x − y)/(1 − y))`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/SecondTransformation.html#Complex.regularizedAppellF1_reduction_16_16_1) (DLMF 16.16.1), on the connected component of the origin of its natural set.
- **The systems of `𝐅₄`, `G₂` and `G₃`** — `𝐅₄` satisfies its pair of equations (DLMF 16.14.4) for all parameters ([`regularizedAppellF4_pde_fst`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F4/System.html#Complex.regularizedAppellF4_pde_fst)). Horn's `G₂` and `G₃` satisfy theirs on their convergence domains ([`hornG3_pde_fst`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Horn/Systems.html#Complex.hornG3_pde_fst)).

### Notable definitions and infrastructure

- **The four regularized series.** They run from [`regularizedAppellF1Series`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.regularizedAppellF1Series) to `regularizedAppellF4`. Each is [jointly analytic](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Analytic.html#Complex.analyticOnNhd_uncurry_regularizedAppellF4) on its convergence domain and has its derivatives, Gauss-function expansions and contiguous relations. The relations raising `γ − β` and `γ − β − β′` in every term are the inputs to the shift constructions that Layers 4 and 5 will need.
- **Principal domains and continuation.** [`appellDomain1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/PrincipalDomains.html#Complex.appellDomain1) and `appellDomain2` are open, connected and star-shaped. Together with [`IsAppellContinuation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Continuation.html#Complex.IsAppellContinuation) and its uniqueness theorem, they are where the principal branches live.
- **Extension from the Euler region.** An entire function of `(α, γ)` that matches the regularized Euler integral on `0 < Re α < Re γ` [equals `𝐅₁` everywhere](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/Joint.html#Complex.regularizedAppellF1_eq_of_eq_eulerIntegral). This is how integral identities became identities for all parameters, and it is the pattern for `F₂` and `F₃`.

### Roadmap coverage

- **Layers 2, 3 and 7** are done. In Layer 3, the second transformation of 3.4 and the reduction of 3.5 are stated on the connected component of the origin in the set `S`, not on all of `S`. This matches the roadmap's own summary.
- **Layer 1** is done except for 1.7, the coupled series summing to `𝐅(α, β; γ; x + y)`. The tree index holds nothing for it.
- **Layer 6** is partial: 6.1 is done. Nothing in the index realises the Burchnall–Chaundy expansion (6.2), the Euler integral of `F₄` (6.3) or the fibre sum and connection at infinity (6.4).
- **Layers 4 and 5** are untouched. Layer 1 supplies the groundwork: the series of `𝐅₃` and `𝐅₂`, their analyticity, derivatives and contiguous relations. There is no Euler integral, principal branch or system for either function.

## The frontier

- **The principal branch of `F₃` (4.1)**: define Euler's integral over the triangle and identify it with the series on the bidisc. Existence on `appellDomain1` then follows by the shift argument that worked for `𝐅₁`. The system (4.2) and the reduction to `F₁` at `α′ = γ − α` (4.3) can then draw on the finished Layer 3.
- **The principal branch of `F₂` (5.1)**: the same programme with the double integral over the square on `appellDomain2`, followed by its system, transformation and reductions (5.2–5.4).
- **The coupled series (1.7)**: group the double series by `k = m + n` and apply the binomial theorem. It is self-contained and needs only Layer 1 and the Gauss series.
- **The Burchnall–Chaundy expansion (6.2)**: it needs a coefficient identity and SpecialFunctionsHypergeometric 4.2 and 5.1. It opens the way to the Euler integral of `F₄` (6.3) and its connection at infinity (6.4).
