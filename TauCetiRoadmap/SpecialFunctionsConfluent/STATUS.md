<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsConfluent","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.6: W_{κ,±n/2} (13.14.8–9), continuation of W (13.14.12–13), terminating Gauss form of 13.14.6","state":"partial"},{"id":"Layer 2","remaining":"the Laplace integral 13.4.4 and agreement with QuantumFoundations §9.4; 13.4.2–13.4.7, Barnes and loop integrals (2.2–2.3), most of 2.4","state":"partial"},{"id":"Layer 3","remaining":"limits at 0 (3.1), other pairs and Wronskians of 3.2, 13.2.43–44, Whittaker forms (3.4)","state":"partial"},{"id":"Layer 4","remaining":"derivatives 13.3.24–29 for U and 13.15.21–26 for W; continued fractions (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"rest of 6.1 (13.6.2, the Whittaker forms besides 13.18.2, the DLMF 6/7/8 rearrangements) and all of 6.2–6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"00447fa1cbf7f0957040e1ed84e45b7668e9e5a70d10d2ea11b21dbba9eeaa91","roadmap":"SpecialFunctionsConfluent","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: SpecialFunctionsConfluent

This file documents the status of the SpecialFunctionsConfluent roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Tricomi's `U` and the Whittaker functions are built and tied to `𝐌` by the Wronskian, Kummer's second transformation and the connection formula. Most of Layer 4's identities are in. Layer 1 lacks only some special cases of `W`. Layers 2, 3 and 6 are partial, and nothing has been found for Layers 5 and 7–9.

### Named results

- **The connection formula** — for all complex `a`, `b`, every `z ≠ 0` and both signs, `𝐌(a, b, z)` is `e^{∓πia} U(a, b, z)/Γ(b − a) + e^{±πi(b−a)} e^z U(b − a, b, e^{±πi} z)/Γ(a)` (DLMF 13.2.41; [`Complex.regularizedHGFun_eq_kummerU_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Connection.html#Complex.regularizedHGFun_eq_kummerU_add)).
- **`𝐌` and `U` form a basis** — for `a ∉ {0, −1, −2, …}` and every `b`, each holomorphic solution of Kummer's equation on a connected open piece of the slit plane is `c₁ 𝐌 + c₂ U`. The proof uses the Wronskian `−z^{−b} e^z/Γ(a)` of DLMF 13.2.34 ([`IsOpen.exists_eq_mul_add_mul_kummerU_of_kummerEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Wronskian.html#IsOpen.exists_eq_mul_add_mul_kummerU_of_kummerEquation)).
- **Kummer's second transformation** — `U(a, b, z) = z^{1−b} U(a − b + 1, 2 − b, z)` on the principal branch, for all `a`, `b` and `z ≠ 0` (DLMF 13.2.40; [`Complex.kummerU_eq_cpow_mul_kummerU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Transformation.html#Complex.kummerU_eq_cpow_mul_kummerU)).
- **Kummer's equation for Tricomi's function** — on the slit plane, `U(a, b, z)` solves `z w″ + (b − z) w′ − a w = 0` for every `a` and `b`, integer `b` included ([`Complex.kummerU_kummer_equation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Equation.html#Complex.kummerU_kummer_equation)).
- **Continuation of `U` across the sheets** — DLMF 13.2.12 expresses `U(a, b, e^{w+2πim})` through `𝐌` and `U` on the original sheet. It is proved for `b ∉ ℤ` and, through the limiting coefficient, for integer `b` ([`Complex.kummerULog_add_two_pi_mul_I`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Continuation.html#Complex.kummerULog_add_two_pi_mul_I)).

### Notable definitions and infrastructure

- **Tricomi's function on the logarithmic plane** ([`Complex.kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerULog)) is entire in `(a, b, w)`. It is the coordinate in which every DLMF formula involving `e^{±πi} z` is stated, the connection formula among them.
- **Whittaker's `W` on the logarithmic plane** ([`Complex.whittakerWLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerWLog)) is entire in `(κ, μ, w)`. This gives the continuation formulas 13.14.12–13.14.13 a place to live.
- **The regularized Whittaker function** ([`Complex.regularizedWhittakerM`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/Regularized.html#Complex.regularizedWhittakerM)) is entire in its parameters. This is why the recurrences of 13.15 hold for every `μ`.

### Roadmap coverage

**Layer 1** is partial. 1.1–1.5 are done, now including the logarithmic-coordinate equation and the conjugation symmetry of `U`. Section 1.6 is missing `W_{κ,±n/2}` (13.14.8–13.14.9), the continuation 13.14.12–13.14.13 of `W` and the terminating Gauss form of 13.14.6. **Layer 4** is partial:

- 4.1 has every contiguous relation it targets for `M` and `U`, together with the derivatives 13.3.15–13.3.23. Still missing are 13.3.24–13.3.29.
- 4.2 has 13.15.1–13.15.20, but the derivatives 13.15.21–13.15.26 of `W` are missing.
- 4.3 is untouched.

**Layer 3** is partial. 3.2 has the Wronskians 13.2.34 and 13.2.36 and the `𝐌`, `U` basis, and 3.3 has 13.2.40 and 13.2.41. Still missing are:

- the limits at the origin of 3.1
- the other pairs and Wronskians of 3.2
- 13.2.43–13.2.44
- 3.4, apart from the leading term `M_{κ,μ}(z) ∼ z^{½+μ}`

**Layer 6** is partial. 6.1 has 13.6.3 for `U`, 13.6.4, 13.6.6 and 13.6.8, which include real-argument forms, together with 13.18.2 and `M_{0,1/2}(z) = 2 sinh(z/2)`. Nothing was found for 6.2–6.4. **Layer 2** is partial. It has [Euler's integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/EulerIntegral.html#Complex.regularizedHGFun_singleton_eq_integral) 13.4.1 and the Euler-type integral 13.16.1 for `M_{κ,μ}`, but not the Laplace integral 13.4.4 or anything in 2.2–2.3. **Layers 5, 7, 8 and 9** are untouched: a search of the index found none of their formulas.

## The frontier

- **The Laplace integral of `U` (2.1)**: prove 13.4.4 for `kummerU` and identify it with the `U` of QuantumFoundations §9.4. It still feeds the integer-`b` series behind 3.1, the relation 13.3.7 and the bounds that 4.3 needs, though 13.2.34 and 13.2.41 were reached without it.
- **Finishing 1.6**: `W_{κ,±n/2}` (13.14.8–13.14.9), the continuation 13.14.12–13.14.13 on `whittakerWLog`, and the terminating Gauss form of 13.14.6.
- **The remaining derivatives (4.1–4.2)**: 13.3.24–13.3.29 for `U`, and 13.15.21–13.15.26 for `W`. These should follow from the contiguous relations already in place.
- **Whittaker functions at the origin and infinity (3.4)**: the symmetry `W_{κ,μ} = W_{κ,−μ}` (13.14.31), the connection 13.14.33 and the regularized Wronskians 13.14.25–13.14.30. These translate the Layer 3 results now available.
- **Continued fractions (4.3)**: the `U` relations are now in, and the library has a theory of minimal solutions in its Pincherle module. What remains is identifying the minimal solutions, which the README routes through the integral bounds of 2.1.
