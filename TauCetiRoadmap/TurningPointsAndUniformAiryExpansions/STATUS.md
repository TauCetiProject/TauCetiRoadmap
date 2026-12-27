<!--tauceti-status:v1 {"roadmap":"TurningPointsAndUniformAiryExpansions","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"airyCrossing, airyWeight, airyEnvModulus/airyEnvDerivModulus, envAi/envBi, the constant λ and Lemma 5.1 monotonicity","state":"untouched"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"weighted Volterra bounds on finite intervals and Olver's Theorem 3.1 (exists_airyAi_approx, exists_airyBi_approx)","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Olver's Theorem 7.1 (exists_airyAi_expansion, exists_airyBi_expansion) and the envelope form §5.3","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"airyValleyDomain, the compound uniform expansion (airyRayIntegral_uniform_expansion) and the two-saddle application §8.4","state":"partial"}],"readme_sha":"3225ce6d1edf9a94350bb30d0509bb7918af6797af6860af0c9309b35692812b","roadmap":"TurningPointsAndUniformAiryExpansions","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: TurningPointsAndUniformAiryExpansions

This file documents the status of the TurningPointsAndUniformAiryExpansions roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the Langer variable, is done: the variable, its smoothness through the turning point, the coefficient `ψ` and the transformed equation. Two layers are partial. Layer 8 has Bleistein's division and his exact identity but not the uniform expansion, and Layer 5 has only the averaging operator and its smoothness lemma. Layers 1, 3, 4, 6 and 7 have not begun. Layer 3 holds Olver's error-bounded Airy approximation, which blocks Layers 4 to 7.

### Named results

- **Olver's Lemma 3.1**: the Langer variable factors as `ζ(x) = (x − x₀) h(x)` with `h` positive and `Cⁿ` whenever `p` is, so `ζ` is `C³` for `C²` coefficients ([`exists_langerZeta_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Langer/Variable.html#TauCeti.exists_langerZeta_eq_mul)).
- **The coefficient ψ**: for continuous `g`, Olver's `ψ` extends continuously across the turning point and off it equals `−F^{−3/4} d²(F^{−1/4})/dx² + g/F` with `F = (dζ/dx)²` ([`langerPsi_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Langer/Psi.html#TauCeti.langerPsi_spec)).
- **The Langer transformation**: the substitution carries `w″ = (u² f + g) w` to the Langer coordinate and back, including at the turning point ([`iteratedDeriv_two_langer_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Langer/Transformation.html#TauCeti.iteratedDeriv_two_langer_iff)). The inverse coordinate is as smooth as the forward one.
- **Bleistein's division**: a function holomorphic on an open set containing both square roots of `ζ` is uniquely `a + b t + (t² − ζ) ψ(t)` with `ψ` holomorphic there ([`exists_unique_bleistein_division`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/Division.html#TauCeti.exists_unique_bleistein_division)).
- **Bleistein's identity**: repeated division gives `J(φ₀)` exactly as `2πi` times the `Ai` sum `x^{−1/3} ∑ a_m x^{−m}` minus the `Ai′` sum `x^{−2/3} ∑ b_m x^{−m}`, plus the remainder `x^{−n} J(φ_n)`, with the Airy functions at `x^{2/3} ζ` ([`airyRayIntegral_eq_bleistein`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/AiryRayIntegral.html#TauCeti.airyRayIntegral_eq_bleistein)).

### Notable definitions and infrastructure

- **The Langer variable** ([`langerZeta`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Langer/Variable.html#TauCeti.langerZeta)): `(2/3) ζ^{3/2} = ∫_{x₀}^x f^{1/2}` to the right of `x₀` and the mirror formula to the left. It is the coordinate every later layer works in, and the error density [`langerErrorDensity`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Langer/Psi.html#TauCeti.langerErrorDensity) is defined in it, ready for Olver's variation `𝒱(H)`.
- **The Airy ray integral** ([`airyRayIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Bleistein/AiryRayIntegral.html#TauCeti.airyRayIntegral)): `∫ exp(x (t³/3 − ζ t)) φ(t) dt` over the two rays `r e^{±πi/3}`. It is linear in polynomially bounded amplitudes and evaluates to `Ai` and `Ai′` on `1` and `t`. It is the integral the uniform expansion of Layer 8 will bound.
- **The turning-point average** ([`turningPointAverage`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Average.html#TauCeti.turningPointAverage)): `I(ζ) = ζ^{−1/2} ∫₀^ζ h(v) v^{−1/2} dv`, extended through `0` and to negative `ζ`. Olver's Lemma 7.1 ([`contDiffOn_turningPointAverage`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/Average.html#TauCeti.contDiffOn_turningPointAverage)) shows it preserves `Cⁿ`, which is what makes the coefficients `B_s` of the higher approximations smooth.

### Roadmap coverage

Layer 2 is done: §§2.1–2.4 are all proved. Layer 8 is partial. §8.1 (division) and §8.2 (the exact identity) are proved. §8.3, the compound uniform expansion, is not: the tree index has no `airyValleyDomain` and no remainder bound for `J(φ_{n+1})`. §8.4 (two coalescing saddles) is also open. Layer 5 is partial: §5.1 (Lemma 7.1) is proved, and Olver's Theorem 7.1 (§5.2) and the envelope form (§5.3) are not. Layers 1, 3, 4, 6 and 7 are untouched. The tree index has no declarations for:

- the Airy crossing point, weight, moduli, envelopes or the constant `λ`;
- a weighted Volterra theorem on finite intervals (the existing Volterra theory is on half-lines);
- Olver's Airy approximations or their zeros;
- the Gans–Jeffreys formulas;
- `semiclassicalAction`.

Its only Bohr–Sommerfeld material is a theta-line geometric-quantization statement, which is a different notion.

## The frontier

- **The uniform expansion (§8.3)**: bound `|J(φ_{n+1})|` by `C x (x^{−1/3} |Ai| + x^{−2/3} |Ai′|)` uniformly for `|ζ| ≤ ζ₀`. This needs `airyValleyDomain`, Cauchy estimates for the iterated `φ_m`, and the large-argument Airy forms of SpecialFunctionsAiry §§3.2–3.4. It is the nearest milestone, since §§8.1–8.2 are in place.
- **Airy auxiliary functions (Layer 1)**: the crossing point `c`, the weight `E`, the moduli `M` and `N`, the envelopes, the constant `λ ∈ (1.0395, 1.0396)` and Lemma 5.1. This layer is independent of the others. The bracket for `λ` needs the error-bounded Airy asymptotics of SpecialFunctionsAiry §3.5.
- **Weighted Volterra bounds (§3.1)**: extend [`exists_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.exists_volterra_solution) from a half-line to finite intervals, with weights `P₀`, `P₁`, `Q` and coefficients that are only integrable. The uses in §3.2 and §5.2 have `|v|^{−1/2} ψ(v)` unbounded at the turning point.
- **Olver's Theorem 3.1 (§3.2)**: the Airy-type solutions with envelope error bounds. With Layer 2 done, its remaining prerequisites are §§1.1–1.3 and §3.1. It unlocks the zeros, the connection formulas and the Bohr–Sommerfeld rule.
- **Olver's Theorem 7.1 (§5.2)**: build the coefficients `A_s`, `B_s` from the turning-point average and bound the remainders by envelopes times `u^{−2n−1}`. It needs §§3.1–3.2.
