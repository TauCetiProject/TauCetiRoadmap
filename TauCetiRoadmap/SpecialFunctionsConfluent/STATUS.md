<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsConfluent","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"define kummerULog/kummerU and prove U entire and solving Kummer's equation (1.4); polynomial cases and continuation (1.5); 𝐌_{κ,μ}, W_{κ,μ} (1.6)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"50f67269b62d8fec0898a69e5268fba923fa9abbde28838251b5f55a6b86e1f8","roadmap":"SpecialFunctionsConfluent","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsConfluent

This file documents the status of the SpecialFunctionsConfluent roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first three sections of Layer 1 are done for Olver's regularized function `𝐌`: holomorphy in all three variables at once, its value at the poles of `Γ(b)`, Gauss's confluence limit, and the solution space of Kummer's equation with its Wronskian. Tricomi's `U` exists only as its bracket, not yet as a function, and Whittaker's `W_{κ,μ}` is absent. This is the roadmap's first report, and Layers 2–9 have not yet been checked against the README.

### Named results

- **The solution space of Kummer's equation** — for `b ∉ ℤ`, every holomorphic solution of `z w″ + (b − z) w′ − a w = 0` on a preconnected open subset of the slit plane is `c₁ 𝐌(a, b, z) + c₂ z^{1−b} 𝐌(a − b + 1, 2 − b, z)`, with unique constants ([`IsOpen.exists_eq_mul_add_mul_of_kummerEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/SolutionSpace.html#IsOpen.exists_eq_mul_add_mul_of_kummerEquation)).
- **The Wronskian of the regularized pair** — on the slit plane it equals `sin(πb) z^{−b} e^z/π` for all `a`, `b` (DLMF 13.2.33), so the pair is a basis exactly when `b ∉ ℤ` ([`Complex.wronskian_regularizedHGFun_singleton_cpow_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/SolutionSpace.html#Complex.wronskian_regularizedHGFun_singleton_cpow_mul)).
- **Abel's identity for Kummer's equation** — for two solutions on a preconnected open subset of the slit plane, `z^b e^{−z}` times their Wronskian is constant, which is what reduces every later Wronskian to a leading-term computation ([`IsOpen.exists_cpow_mul_exp_neg_mul_wronskian_eq_of_kummerEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/SolutionSpace.html#IsOpen.exists_cpow_mul_exp_neg_mul_wronskian_eq_of_kummerEquation)).
- **Gauss's confluence limit** — `𝐅(a, t; c; z/t) → 𝐌(a, c, z)` as `t → ∞`, at every `c` including the poles of `Γ(c)`, locally uniformly in `z` and with all derivatives ([`Complex.tendsto_regularizedGaussHGFun_div_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Confluence.html#Complex.tendsto_regularizedGaussHGFun_div_atTop)).
- **Kummer's function at a pole of `Γ(b)`** — `𝐌(a, −n, z) = (a)ₙ₊₁ zⁿ⁺¹ 𝐌(a + n + 1, n + 2, z)` for all `a`, `z` (DLMF 13.2.5) ([`Complex.regularizedHGFun_singleton_neg_natCast_right`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/LowerParameterPole.html#Complex.regularizedHGFun_singleton_neg_natCast_right)).

### Notable definitions and infrastructure

- **Tricomi's bracket** — `F(a, b, w) = 𝐌(a, b, e^w)/Γ(a − b + 1) − e^{(1−b)w} 𝐌(a − b + 1, 2 − b, e^w)/Γ(a)` ([`Complex.kummerUBracket`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/TricomiBracket.html#Complex.kummerUBracket)). It is holomorphic on ℂ³ and [vanishes at every integer `b`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/TricomiBracket.html#Complex.kummerUBracket_intCast), the two facts that let `U = (π/sin πb) F` glue across the integers to an entire function. It already gives `U(0, b, z) = 1` and Kummer's second transformation in bracket form.

### Roadmap coverage

Layer 1 is partial. 1.1–1.3 are done: joint holomorphy of `𝐌` was already in the library, and 13.2.5, the confluence limit (including the `z/t²` check) and the solution space are new. 1.4 has the bracket with its integer zeros and holomorphy, but not `kummerULog` or `kummerU`, the integer-`b` limit, Kummer's equation for `U`, or its reality. 1.5 is untouched, since it needs `U`. 1.6 has `M_{κ,μ}` with Whittaker's equation and `M_{0,1/2}(z) = 2 sinh(z/2)`, but not `𝐌_{κ,μ}`, `W_{κ,μ}` or the logarithmic versions. Layers 2–9 are unassessed. The library has related material, such as Euler's integral for `𝐌` and some contiguous relations and derivatives of `𝐌`, but no report has yet compared it with the README's targets. Every target there that involves `U` or `W_{κ,μ}` waits on 1.4. Beyond 1.4, Layer 3 has only the bracket form of 13.2.40.

## The frontier

- **Tricomi's `U` (1.4)** — define `kummerULog` from the bracket, with `(−1)ⁿ ∂_b F` at integer `b`. Then prove it entire in `(a, b, w)` and that the integer case is the limit, and show that `U` solves Kummer's equation on the slit plane, by continuity in `b` from the two-term case. The bracket's integer zeros and joint holomorphy are in place.
- **The Laplace integral and the agreement with QuantumFoundations §9.4 (2.1)** — prove 13.4.4 for `kummerU`, fixing the two coefficients with the new solution-space theorem. This imports the Wronskian 13.2.34, the connection formula 13.2.41 and the integer-`b` forms that Layers 3 and 4 consume.
- **Whittaker's normal form (1.6)** — define `𝐌_{κ,μ}`, `W_{κ,μ}` and their logarithmic versions, and prove Whittaker's equation for `W_{κ,μ}` and joint holomorphy in `(κ, μ, w)`. This needs `U`.
- **Polynomial cases and continuation across the sheets (1.5)** — prove 13.2.7, 13.2.8 and the logarithmic continuation 13.2.12 with its integer-`b` limit, once `kummerULog` exists.
