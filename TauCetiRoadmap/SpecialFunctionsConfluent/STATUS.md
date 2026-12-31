<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsConfluent","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"W_{κ,±n/2} (13.14.8–13.14.9) and the terminating Gauss form of 13.14.6","state":"partial"},{"id":"Layer 2","remaining":"13.4.2–13.4.3, 13.4.5–13.4.7, Barnes and loop integrals (2.2–2.3), most of 2.4","state":"partial"},{"id":"Layer 3","remaining":"log cases at Re b = 1 and O-terms in 3.1; pairs 13.2.24–32, 13.14.22–24; 13.2.43–44, 13.14.34–35","state":"partial"},{"id":"Layer 4","remaining":"the continued fractions of 4.3 (13.5.1–13.5.4, 13.17.1–13.17.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"rest of 6.1; Airy and 13.18.8, 13.18.10 in 6.2; 13.11.1–2 and 13.24 in 6.3; 13.6.21, 13.18.11–13, 13.18.17 in 6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"00447fa1cbf7f0957040e1ed84e45b7668e9e5a70d10d2ea11b21dbba9eeaa91","roadmap":"SpecialFunctionsConfluent","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SpecialFunctionsConfluent

This file documents the status of the SpecialFunctionsConfluent roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kummer's `𝐌`, Tricomi's `U` and the Whittaker functions are built. They have their connection formulas, every Wronskian of Layer 3, continuation across the sheets and the Laplace integral of `U`. The contiguity and differentiation formulas of Layer 4 are complete. Layers 1, 2, 3 and 6 each lack named pieces, and the continued fractions of 4.3 have not begun. The index holds nothing for Layers 5 and 7–9.

### Named results

- **The connection formula for Kummer's functions**: for all complex `a`, `b`, every `z ≠ 0` and both signs, `𝐌(a, b, z)` is a combination of `U(a, b, z)` and `e^z U(b − a, b, e^{±πi} z)` (DLMF 13.2.41; [`Complex.regularizedHGFun_eq_kummerU_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Connection.html#Complex.regularizedHGFun_eq_kummerU_add)).
- **`𝐌` and `U` form a basis**: for `a ∉ {0, −1, −2, …}` and every `b`, each holomorphic solution of Kummer's equation on a connected open piece of the slit plane is `c₁ 𝐌 + c₂ U` ([`IsOpen.exists_eq_mul_add_mul_kummerU_of_kummerEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Wronskian.html#IsOpen.exists_eq_mul_add_mul_kummerU_of_kummerEquation)).
- **The Laplace integral of Tricomi's function**: `U(a, b, z) = Γ(a)⁻¹ ∫₀^∞ e^{−zt} t^{a−1} (1 + t)^{b−a−1} dt` for `Re a > 0` and `Re z > 0` (DLMF 13.4.4; [`Complex.kummerU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/LaplaceIntegral.html#Complex.kummerU_eq_integral)).
- **Buchholz's expansion**: `𝐌(a, b, z) = e^{z/2} ∑ₛ Aₛ (z/2)ˢ 𝐅(b + s, −(b − 2a) z/2)` for all complex `a`, `b`, `z`. The printed Bessel-`J` form also holds where its branches agree (DLMF 13.11.3; [`Complex.hasSum_regularizedHGFun_buchholz`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Buchholz.html#Complex.hasSum_regularizedHGFun_buchholz)).
- **Whittaker's `W` through `M_{κ,±μ}`**: for `2μ ∉ ℤ`, `W_{κ,μ} = Γ(−2μ)/Γ(½ − μ − κ) M_{κ,μ} + Γ(2μ)/Γ(½ + μ − κ) M_{κ,−μ}` (DLMF 13.14.33; [`Complex.whittakerW_eq_whittakerM_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/Connection.html#Complex.whittakerW_eq_whittakerM_add)).

### Notable definitions and infrastructure

- **Tricomi's function on the logarithmic plane** ([`Complex.kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerULog)) is entire in `(a, b, w)`. Every formula involving `e^{±πi} z` is stated in this coordinate, including the new Wronskians of the solutions recessive at infinity.
- **Whittaker's `W` on the logarithmic plane** ([`Complex.whittakerWLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerWLog)) is entire in `(κ, μ, w)`, which lets the continuation 13.14.12–13.14.13 hold for every integer `m` with no condition on `μ`.
- **The operator identity** `(x d/dx x)ⁿ = xⁿ (d/dx)ⁿ xⁿ` (DLMF 13.3.29; [`TauCeti.iterate_smul_deriv_smul_eqOn_pow_smul_iteratedDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/IteratedDeriv/Basic.html#TauCeti.iterate_smul_deriv_smul_eqOn_pow_smul_iteratedDeriv)) reduces the `(z d/dz z)ⁿ` formulas of 13.3 and 13.15 to ordinary iterated derivatives.

### Roadmap coverage

- **Layer 4** is done except for the continued fractions of 4.3. The index has general continued-fraction lemmas, but none for 13.5 or 13.17.
- **Layer 1** is partial. 1.2 now covers the confluence of the equations as well as of the functions. The only gaps are in 1.6: `W_{κ,±n/2}` (13.14.8–13.14.9) and the terminating Gauss form of 13.14.6.
- **Layer 3** is partial.
  - Every Wronskian is in: 13.2.33–13.2.38 and 13.14.25–13.14.30.
  - The connection formulas 13.2.40–13.2.41 and 13.14.31–13.14.33 are in.
  - At the origin, the index has the limit of `U` for `Re b < 1`, the leading term for `Re b > 1`, and `M_{κ,μ} ∼ z^{½+μ}` and the leading term of `W_{κ,μ}` for `Re μ > 0`.
  - Still missing:
    - the logarithmic cases at `Re b = 1`, the cases 13.2.14–13.2.15 and the `O`-term forms of 3.1;
    - the pairs 13.2.24–13.2.32 and 13.14.22–13.14.24;
    - 13.2.43–13.2.44 and 13.14.34–13.14.35.
- **Layer 2** is partial. It has 13.4.1, 13.4.4, 13.16.1 and 13.16.5. Nothing was found for 13.4.2–13.4.3, 13.4.5–13.4.7, Barnes's integrals, the loop integrals or the rest of 2.4.
- **Layer 6** is partial.
  - 6.1 has 13.6.3 for `U`, 13.6.4, 13.6.6, 13.6.8 and 13.18.2.
  - 6.2 has 13.6.9 in all forms, 13.6.10, 10.39.6, 10.39.8 and 13.18.9. Airy's function, 13.18.8, 13.18.10, 10.16.6–10.16.8 and 10.39.7 are missing.
  - 6.3 has Buchholz's 13.11.3–13.11.4 but not 13.11.1–13.11.2 or 13.24.
  - 6.4 has 13.6.12–13.6.18, 13.18.14–13.18.16 and the first two forms of 12.7.14. It lacks 13.6.21, 13.18.11–13.18.13, 13.18.17 and the last form of 12.7.14.
- **Layers 5, 7, 8 and 9** are untouched: the index holds none of their formulas.

## The frontier

- **Finishing 1.6**: `W_{κ,±n/2}` by the logarithmic series and in the polynomial case (13.14.8–13.14.9), and the terminating Gauss form of 13.14.6.
- **The rest of 3.4 and 3.3**: the connection formulas 13.14.34–13.14.35 and 13.2.43–13.2.44. The Wronskians the README derives them from are now all in place.
- **The rest of 6.3**: the `I_ν` expansions 13.11.1–13.11.2 and Whittaker's 13.24.1–13.24.3. Buchholz's expansion and the `I_ν` form of 13.6.9 are already in.
- **Weber and Laguerre in Whittaker form (6.4)**: 13.18.11–13.18.13, 13.18.17, 13.6.21 and the last form of 12.7.14. The Hermite cases they sit beside have landed.
- **Logarithmic cases at the origin (3.1)**: at `Re b = 1` and integer `b` the README routes these through the logarithmic series 13.2.9, which is not in the index.
