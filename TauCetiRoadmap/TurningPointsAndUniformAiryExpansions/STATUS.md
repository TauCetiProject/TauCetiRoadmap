<!--tauceti-status:v1 {"roadmap":"TurningPointsAndUniformAiryExpansions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"airyCrossing, airyWeight, airyEnvModulus/airyEnvDerivModulus, envAi/envBi, the constant λ and Lemma 5.1 monotonicity","state":"untouched"},{"id":"Layer 2","remaining":"langerPsi with its continuous extension, langerErrorDensity, and the transformed equation d²W/dζ² = (u²ζ + ψ)W (§§2.3–2.4)","state":"partial"},{"id":"Layer 3","remaining":"weighted Volterra bounds and Olver's Theorem 3.1 (exists_airyAi_approx, exists_airyBi_approx)","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"airyRayIntegral, Bleistein's division by t² − ζ, the exact identity and the uniform expansion","state":"untouched"}],"readme_sha":"3225ce6d1edf9a94350bb30d0509bb7918af6797af6860af0c9309b35692812b","roadmap":"TurningPointsAndUniformAiryExpansions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TurningPointsAndUniformAiryExpansions

This file documents the status of the TurningPointsAndUniformAiryExpansions roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first half of Layer 2 has landed: the Langer variable, with its defining equation and Olver's smoothness lemma through the turning point. The coefficient `ψ` and the transformed equation are still missing. Nothing has started in the other seven layers: the Airy auxiliary functions, Olver's error bounds, zeros, higher approximations, connection formulas, the Bohr–Sommerfeld rule and coalescing saddles.

### Named results

- **Olver's Lemma 3.1** ([`exists_langerZeta_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.exists_langerZeta_eq_mul)): the Langer variable factors as `ζ(x) = (x − x₀) h(x)` with `h` positive and `Cⁿ` whenever `p` is. As a corollary, [`ζ` is `C^{n+1}`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.contDiffOn_langerZeta), in particular `C³` for `C²` coefficients. This is the smoothness through the turning point that every later error bound relies on.
- **The Langer equation** ([`langerZeta_mul_deriv_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.langerZeta_mul_deriv_sq)): `ζ (dζ/dx)² = f`. Together with [positivity of `dζ/dx`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.deriv_langerZeta_pos), strict monotonicity and `ζ(x₀) = 0`, this gives the whole of the roadmap's §2.1 specification.

### Notable definitions and infrastructure

- **The Langer variable** ([`langerZeta`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.langerZeta)): defined by `(2/3) ζ^{3/2} = ∫_{x₀}^x f^{1/2}` to the right of `x₀` and `(2/3) (−ζ)^{3/2} = ∫_x^{x₀} (−f)^{1/2}` to the left. The two integral identities are available as rewriting lemmas, and the linear case `f = c (x − x₀)`, `ζ = c^{1/3} (x − x₀)`, is checked. It is the change of variable that every later layer works in.

### Roadmap coverage

Layer 2 is partial. Its §2.1 (definition and defining equation) and §2.2 (Lemma 3.1) are proved. Its §2.3 (`langerPsi`, its continuous extension across `x₀`, and `langerErrorDensity`) and §2.4 (the transformed equation `d²W/dζ² = (u² ζ + ψ) W`) are not. Layers 1, 3, 4, 5, 6, 7 and 8 are untouched. The tree index has no declarations for the Airy crossing point, weight, modulus or envelope functions, or for the constant `λ`. It also has none for weighted Volterra bounds, Olver's Airy-type approximations or their zeros, the averaging operator `turningPointAverage`, the Gans–Jeffreys formulas, `semiclassicalAction` and the Bohr–Sommerfeld rule, `airyRayIntegral` or Bleistein's division by `t² − ζ`. The only Bohr–Sommerfeld material in the index is a theta-line geometric-quantization statement, which is a different notion.

## The frontier

- **The coefficient `ψ` (§2.3)**: define `langerPsi` and `langerErrorDensity`, and prove that `ψ` extends continuously across `x₀` and equals the `f̂^{−3/4} d²(f̂^{−1/4})/dx²` form. Lemma 3.1 now supplies the `C²` factor `h` this argument needs.
- **The transformed equation (§2.4)**: show that `W = (dζ/dx)^{1/2} w` solves `d²W/dζ² = (u² ζ + ψ) W`. The tree has the Liouville rescaling ([`deriv_deriv_liouvilleTransform_of_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Transformation.html#TauCeti.deriv_deriv_liouvilleTransform_of_eq)), but only Case I is stated as a normalized transformation. Case II (`ż² f = ζ`) still has to be stated and composed with the inverse of `ζ`.
- **Airy auxiliary functions (Layer 1)**: the crossing point `c`, the weight `E`, the moduli `M` and `N`, the envelopes, and the constant `λ ∈ (1.0395, 1.0396)`. This layer is independent of Layer 2, and the numerical bracket for `λ` needs the error-bounded Airy asymptotics of SpecialFunctionsAiry §3.5.
- **Weighted Volterra bounds (§3.1)**: extend [`exists_volterra_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Volterra.html#TauCeti.exists_volterra_solution), which is stated on a half-line, to finite intervals with weights `P₀`, `P₁`, `Q` and coefficients that are only integrable. Together with Layers 1–2, this is the last prerequisite for Olver's theorem (§3.2).
- **Bleistein's division and identity (Layer 8)**: this layer is independent of the turning-point theory and can start now from [the ray integral of `Ai`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/RayIntegral.html#TauCeti.airyAi_eq_ray_integral). No `airyRayIntegral` or division lemma exists yet.
