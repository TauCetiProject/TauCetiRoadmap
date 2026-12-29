<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsConfluent","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"W_{κ,±n/2} (13.14.8–13.14.9) and the terminating Gauss form of 13.14.6","state":"partial"},{"id":"Layer 2","remaining":"13.4.2–13.4.3, 13.4.5–13.4.7, Barnes and loop integrals (2.2–2.3), most of 2.4","state":"partial"},{"id":"Layer 3","remaining":"limits at 0 (3.1), other pairs and Wronskians of 3.2, 13.2.43–44; in 3.4 limits at 0, 13.14.22–24, 13.14.27, 13.14.29–30, 13.14.34–35","state":"partial"},{"id":"Layer 4","remaining":"the continued fractions of 4.3 (13.5.1–13.5.4, 13.17.1–13.17.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"rest of 6.1, 6.2 beyond 13.6.9, all of 6.3, Hermite and Whittaker forms of 6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"00447fa1cbf7f0957040e1ed84e45b7668e9e5a70d10d2ea11b21dbba9eeaa91","roadmap":"SpecialFunctionsConfluent","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: SpecialFunctionsConfluent

This file documents the status of the SpecialFunctionsConfluent roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kummer's `𝐌`, Tricomi's `U` and the Whittaker functions are built, with their connection formulas, Wronskians and continuation across the sheets. The Laplace integral of `U` is proved, and the contiguity and differentiation formulas of Layer 4 are complete. Layers 1, 2, 3 and 6 are each missing named pieces, the continued fractions of 4.3 have not begun, and nothing has been found for Layers 5 and 7–9.

### Named results

- **The connection formula for Kummer's functions**: for all complex `a`, `b`, every `z ≠ 0` and both signs, `𝐌(a, b, z)` is a combination of `U(a, b, z)` and `e^z U(b − a, b, e^{±πi} z)` (DLMF 13.2.41; [`Complex.regularizedHGFun_eq_kummerU_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Connection.html#Complex.regularizedHGFun_eq_kummerU_add)).
- **`𝐌` and `U` form a basis**: for `a ∉ {0, −1, −2, …}` and every `b`, integer `b` included, each holomorphic solution of Kummer's equation on a connected open piece of the slit plane is `c₁ 𝐌 + c₂ U`. The proof goes through the Wronskian 13.2.34 ([`IsOpen.exists_eq_mul_add_mul_kummerU_of_kummerEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Wronskian.html#IsOpen.exists_eq_mul_add_mul_kummerU_of_kummerEquation)).
- **The Laplace integral of Tricomi's function**: `U(a, b, z) = Γ(a)⁻¹ ∫₀^∞ e^{−zt} t^{a−1} (1 + t)^{b−a−1} dt` for `Re a > 0` and `Re z > 0` (DLMF 13.4.4; [`Complex.kummerU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/LaplaceIntegral.html#Complex.kummerU_eq_integral)).
- **Whittaker's `W` through `M_{κ,±μ}`**: for `2μ ∉ ℤ`, `W_{κ,μ} = Γ(−2μ)/Γ(½ − μ − κ) M_{κ,μ} + Γ(2μ)/Γ(½ + μ − κ) M_{κ,−μ}` (DLMF 13.14.33; [`Complex.whittakerW_eq_whittakerM_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/Connection.html#Complex.whittakerW_eq_whittakerM_add)). Its converse 13.14.32 holds for every `μ`.
- **Weber's function as Tricomi's**: `U(a/2 + ¼, ½, z²/2) = 2^{a/2+¼} e^{z²/4} U(a, z)` for `−π/2 < arg z ≤ π/2`, with a companion at `b = 3/2` (DLMF 13.6.12–13.6.13; [`Complex.kummerU_one_half_eq_parabolicCylinderU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/ParabolicCylinder.html#Complex.kummerU_one_half_eq_parabolicCylinderU)).

### Notable definitions and infrastructure

- **Tricomi's function on the logarithmic plane** ([`Complex.kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerULog)) is entire in `(a, b, w)`. Every formula involving `e^{±πi} z` is stated in this coordinate, the connection formulas among them.
- **Whittaker's `W` on the logarithmic plane** ([`Complex.whittakerWLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerWLog)) is entire in `(κ, μ, w)`. The continuation 13.14.12–13.14.13 is proved in it for every integer `m`, with no condition on `μ`.
- **The operator identity** `(x d/dx x)ⁿ = xⁿ (d/dx)ⁿ xⁿ` (DLMF 13.3.29; [`TauCeti.iterate_smul_deriv_smul_eqOn_pow_smul_iteratedDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/IteratedDeriv/Basic.html#TauCeti.iterate_smul_deriv_smul_eqOn_pow_smul_iteratedDeriv)) turns the `(z d/dz z)ⁿ` formulas of 13.3 and 13.15 into ordinary iterated derivatives.

### Roadmap coverage

- **Layer 4** is done except for 4.3. 4.1 and 4.2 hold every contiguous relation and derivative they target, 13.3.24–13.3.29 and 13.15.21–13.15.26 included. Nothing has been found for the continued fractions of 4.3.
- **Layer 1** is partial. The only gaps left in 1.6 are `W_{κ,±n/2}` (13.14.8–13.14.9) and the terminating Gauss form of 13.14.6.
- **Layer 3** is partial.
  - 3.2 has 13.2.34, 13.2.36 and the `𝐌`, `U` basis, and 3.3 has 13.2.40–13.2.41.
  - 3.4 has 13.14.25, 13.14.26 and 13.14.28 with their regularized forms, the symmetry 13.14.31, and the connection formulas 13.14.32–13.14.33.
  - Still missing are the limits at the origin of 3.1, the pairs 13.2.24–13.2.32 and Wronskians 13.2.35, 13.2.37 and 13.2.38, 13.2.43–13.2.44, and in 3.4 the limiting forms beyond `M_{κ,μ} ∼ z^{½+μ}`, the pairs 13.14.22–13.14.24, 13.14.27, 13.14.29–13.14.30 and 13.14.34–13.14.35.
- **Layer 2** is partial. It has 13.4.1, 13.4.4, 13.16.1 and 13.16.5. No separate identification with QuantumFoundations' `U` was found. Nothing was found for 13.4.2–13.4.3, 13.4.5–13.4.7, Barnes's integrals or the loop integrals, or for the rest of 2.4.
- **Layer 6** is partial.
  - 6.1 has 13.6.3 for `U`, 13.6.4, 13.6.6, 13.6.8 and 13.18.2.
  - 6.2 has 13.6.9 in regularized form ([`Complex.exp_neg_mul_kummer_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/SecondTransformation.html#Complex.exp_neg_mul_kummer_two_mul)).
  - 6.4 has 13.6.12–13.6.15 and the first two forms of 12.7.14. Its Hermite cases and Whittaker forms are missing.
  - Nothing was found for 6.3.
- **Layers 5, 7, 8 and 9** are untouched: the index holds none of their formulas.

## The frontier

- **Finishing 1.6**: `W_{κ,±n/2}` by the logarithmic series and in the polynomial case (13.14.8–13.14.9), and the terminating Gauss form of 13.14.6.
- **The rest of 3.4**: the Wronskians 13.14.27 and 13.14.29–13.14.30, the connection formulas 13.14.34–13.14.35 and the pairs 13.14.22–13.14.24. The README obtains these from Layer 3 results already in place, through the definitions of 1.6.
- **Hermite and Whittaker forms in 6.4**: 13.6.16–13.6.18, 13.6.21, the Whittaker forms 13.18.11–13.18.17 and the last form of 12.7.14. The Weber case they extend is now in.
- **Limits at the origin (3.1) and 13.2.43–13.2.44**: at integer `b` the README routes 3.1 through the logarithmic series 13.2.9, which is not in the index.
- **Continued fractions (4.3)**: this is all that remains of Layer 4. The README identifies the minimal solutions by integral bounds from 2.1, and the Laplace integral those bounds need is now proved.
