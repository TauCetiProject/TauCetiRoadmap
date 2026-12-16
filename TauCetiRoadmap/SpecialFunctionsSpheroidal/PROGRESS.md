# Progress log: SpecialFunctionsSpheroidal

An append-only record of what landed on the SpecialFunctionsSpheroidal roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7ebad0fa6bb69f99a0e0dc69c26ea03f16397194","prs":[60493],"roadmap":"SpecialFunctionsSpheroidal","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
## SpecialFunctionsSpheroidal: 2026-12-15 to 2026-12-15 (`7ebad0f` to `c123f34`)

The roadmap's first work is its coordinate systems. The prolate spheroidal map [`prolateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap) is shown to be a bijection from `(1, ∞) × (−1, 1) × [0, 2π)` onto space minus the `z`-axis ([`prolateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap_bijOn), DLMF 30.13.2). Its oblate counterpart is a bijection from `(0, ∞) × (−1, 1) × [0, 2π)` onto space minus the `z`-axis and the focal disk ([`oblateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.oblateMap_bijOn), DLMF 30.14.2). Both maps also get their coordinate formulas and the reflection under `c ↦ −c` (TauCeti#60493).

The proof needed a small amount of polar-coordinate support: a polar form with the angle in any prescribed window `[a, a + 2π)` ([`Real.exists_mem_Ico_sqrt_mul_cos_eq_and_sqrt_mul_sin_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Angle.html#Real.exists_mem_Ico_sqrt_mul_cos_eq_and_sqrt_mul_sin_eq)), and injectivity of `(r, φ) ↦ (r cos φ, r sin φ)` on half-open angular intervals of length at most `2π`. The explicit inverse through focal distances and the metric coefficients of §1.1 are not among the new declarations. Neither is the separation of the Helmholtz equation, and nothing has started on the spheroidal equation itself.
