<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsConfluent","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: kummerULog's equation in w, reality and conjugation of U; 1.6: W_{κ,±n/2} (13.14.8–9), continuation of W (13.14.12–13)","state":"partial"},{"id":"Layer 2","remaining":"the Laplace integral 13.4.4 for kummerU and agreement with QuantumFoundations §9.4","state":"unassessed"},{"id":"Layer 3","remaining":"limits at 0 (3.1), Wronskians (3.2), 13.2.40 on the principal branch, connection 13.2.41, Whittaker forms (3.4)","state":"partial"},{"id":"Layer 4","remaining":"contiguous relations and derivatives for U (13.3.8–14, 13.3.22–28), Whittaker recurrences (4.2), continued fractions (4.3)","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"everything in 6.1–6.3 beyond U(0, b, z) = 1 and M_{0,1/2} = 2 sinh","state":"partial"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"00447fa1cbf7f0957040e1ed84e45b7668e9e5a70d10d2ea11b21dbba9eeaa91","roadmap":"SpecialFunctionsConfluent","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SpecialFunctionsConfluent

This file documents the status of the SpecialFunctionsConfluent roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. `𝐌`, Tricomi's `U` and the Whittaker functions are all defined, and each is shown holomorphic and shown to solve its equation. What remains is a few items in 1.4 and 1.6. Layer 4 has its contiguous relations and derivatives for `𝐌` but nothing yet for `U` or for the Whittaker functions. Layers 3 and 6 have one or two isolated results each, and Layers 2, 5 and 7–9 have not been assessed.

### Named results

- **Kummer's equation for Tricomi's function**: on the slit plane, `U(a, b, z)` solves `z w″ + (b − z) w′ − a w = 0` for every `a` and `b`, integer `b` included ([`Complex.kummerU_kummer_equation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Equation.html#Complex.kummerU_kummer_equation)).
- **Joint holomorphy of Tricomi's function**: `(a, b, w) ↦ U(a, b, e^w)` is entire. At integer `b`, the derivative form is the limit of the bracket formula DLMF 13.2.42 ([`Complex.differentiable_kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.differentiable_kummerULog)).
- **Whittaker's equation for `W_{κ,μ}`**: on the slit plane, `W_{κ,μ}` solves `w″ + (−¼ + κ/z + (¼ − μ²)/z²) w = 0` for all complex `κ`, `μ` ([`Complex.whittakerW_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerW_ode)).
- **The solution space of Kummer's equation**: for `b ∉ ℤ`, every holomorphic solution on a preconnected open subset of the slit plane is a unique combination of `𝐌(a, b, z)` and `z^{1−b} 𝐌(a − b + 1, 2 − b, z)` ([`IsOpen.exists_eq_mul_add_mul_of_kummerEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/SolutionSpace.html#IsOpen.exists_eq_mul_add_mul_of_kummerEquation)).
- **Continuation of `U` across the sheets**: DLMF 13.2.12 expresses `U(a, b, e^{w+2πim})` through `𝐌` and `U` on the original sheet. It is proved for `b ∉ ℤ` and, through the limiting coefficient, for integer `b` ([`Complex.kummerULog_add_two_pi_mul_I`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Continuation.html#Complex.kummerULog_add_two_pi_mul_I)).

### Notable definitions and infrastructure

- **Tricomi's function on the logarithmic plane** ([`Complex.kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerULog)) is the pinned bracket definition, with [`Complex.kummerU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerU) as its principal branch. Every formula of DLMF involving `e^{±πi} z` or other sheets can be stated in this coordinate.
- **Whittaker's `W` on the logarithmic plane** ([`Complex.whittakerWLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerWLog)) is entire in `(κ, μ, w)` and gives the continuation formulas of 13.14 and Layers 3–4 for `W` a place to live.
- **The regularized Whittaker function** ([`Complex.regularizedWhittakerM`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/Regularized.html#Complex.regularizedWhittakerM)) is entire in its parameters. It covers `2μ ∈ {−1, −2, …}`, where `M_{κ,μ}` takes a junk value.

### Roadmap coverage

**Layer 1** is partial. 1.1–1.3 and 1.5 are done. For 1.4, the definitions, the joint holomorphy, the integer-`b` limit and Kummer's equation on the slit plane are in. Still missing are the transported equation for `kummerULog` in `w` and the reality and conjugation symmetry of `U`. For 1.6, the definitions, Whittaker's equation for all three functions, 13.14.4–13.14.7, the continuation 13.14.10–13.14.11 of `𝐌_{κ,μ}` and the joint holomorphy are in. Missing are `W_{κ,±n/2}` (13.14.8–13.14.9) and the continuation 13.14.12–13.14.13 of `W`, and the terminating Gauss form of 13.14.6 is not established. **Layer 4** is partial: 4.1 has 13.3.1–13.3.6 and 13.3.13 for `𝐌` in both forms and the derivatives 13.3.16–13.3.21. 4.1 has nothing yet for `U`, and 4.2 and 4.3 are untouched. **Layer 3** is partial, with only Kummer's second transformation 13.2.40 in its logarithmic form. **Layer 6** is partial: 6.1 has `U(0, b, z) = 1` and, from earlier work, `M_{0,1/2}(z) = 2 sinh(z/2)`. **Layers 2, 5 and 7–9** are unassessed. The library has some related material, such as Euler's integral for `𝐌`, but no report has compared it with the README's targets.

## The frontier

- **The Laplace integral of `U` (2.1)**: prove 13.4.4 for `kummerU` and identify it with QuantumFoundations §9.4. With `U` now defined, this is the gate to the Wronskian 13.2.34, the connection formula 13.2.41, the relation 13.3.7 and the integer-`b` series 13.2.9–13.2.11 that Layers 3–5 consume.
- **Finishing 1.4 and 1.6**: prove the logarithmic-coordinate equation for `kummerULog` and the reality and conjugation symmetry of `U`, plus `W_{κ,±n/2}` and the continuation of `W` (13.14.8–13.14.9, 13.14.12–13.14.13).
- **Contiguity for `U` and the Whittaker functions (4.1–4.2)**: prove 13.3.8–13.3.12, 13.3.14 and the derivatives 13.3.22–13.3.28 for `U` from the bracket and continuity in `b`, then translate them to 13.15.
- **Kummer's second transformation on the principal branch and the connection formulas (3.3)**: 13.2.40 needs restating for `kummerU`. 13.2.41 and 13.2.43–13.2.44 wait on 2.1.
- **Continued fractions (4.3)**: these need the `U` relations of 4.1, the integral bounds of 2.1 and Pincherle's theorem from SpecialFunctionsEiLiErfIncompleteGamma.
