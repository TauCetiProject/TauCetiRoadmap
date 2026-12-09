<!--tauceti-status:v1 {"roadmap":"NevanlinnaPickInterpolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: the inverse step schurUnstep, its Schur step, and the bijection with the Schur step for |f(0)| \u003c 1","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"1f1991e718cb49df1562da43ee2b3ff21719bdbdc0a8bd5ae2e4a491f94a239d","roadmap":"NevanlinnaPickInterpolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: NevanlinnaPickInterpolation

This file documents the status of the NevanlinnaPickInterpolation roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two thirds of Layer 1 are in place: Schur functions with their basic properties, and the Schur step with the theorem that it preserves Schur functions. The inverse step is missing, and Layers 2, 3 and 4 (Schur parameters and Schur's theorem, Pick's theorem, the Carathéodory–Fejér problem) have not begun.

### Named results

- **The Schur step preserves Schur functions** — if `f` is holomorphic on the disc with values in the closed disc, so is its Schur step, including when `|f(0)| = 1`, where the step is zero on the disc; at the origin this is the derivative form of the Schwarz–Pick lemma ([`IsSchurFunction.schurStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.schurStep), TauCeti#52987).
- **Rigidity at the boundary value** — a Schur function with `|f(0)| = 1` is constant on the disc, by the maximum modulus principle ([`IsSchurFunction.eqOn_const_of_norm_apply_zero_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.eqOn_const_of_norm_apply_zero_eq_one)).
- **The Cauchy bound on Taylor coefficients** — the `n`-th derivative of a Schur function at the origin has modulus at most `n!`, so every Taylor coefficient has modulus at most one ([`IsSchurFunction.norm_iteratedDeriv_zero_le_factorial`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.norm_iteratedDeriv_zero_le_factorial)).

### Notable definitions and infrastructure

- **Schur functions** — the predicate [`IsSchurFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction), holomorphic on the open disc with values in the closed disc, is the class every later statement quantifies over.
- **The Schur step** — [`schurStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.schurStep) divides the Möbius normalization of `f` at `f(0)` by `z`, with the value `f′(0)/(1 − |f(0)|²)` at the origin. It is identified with [the divided difference at zero of the Schwarz–Pick conjugate](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.schurStep_eq_dslope_schwarzPickConjugate), so the Schwarz lemma and removable-singularity tools apply to it directly. Iterating it is how the Schur parameters of Layer 2 will be defined.

### Roadmap coverage

Layer 1 is partial: 1.1 (Schur functions, constancy when `|f(0)| = 1`, the coefficient bound) and 1.2 (the Schur step and its preservation theorem) are done, and 1.3 (the inverse step `schurUnstep` and the bijection it gives) is not. Layers 2, 3 and 4 are untouched: nothing for Schur parameters, Schur's theorem, finite Blaschke products, the Pick matrix, positive Pick kernels or the Toeplitz coefficient criterion has landed.

## The frontier

- **The inverse step (1.3)** — define `schurUnstep γ g = (γ + z g)/(1 + conj(γ) z g)`, show it is a Schur function with value `γ` at the origin whose Schur step is `g`, and that it inverts the Schur step when `|f(0)| < 1`. It needs only the Tau Ceti Möbius lemmas the README names, and it unlocks every later layer.
- **Schur parameters (2.1)** — iterate the Schur step and show the parameters form a Schur sequence, stopping at the first one of modulus one. Everything this needs (1.1, 1.2) is now in place.
- **Pick's theorem (3.1)** — the Pick-matrix criterion for interpolation, by induction on the number of points through the Schur step and its inverse. It depends on 1.2 and 1.3 but not on Layer 2, so it can start as soon as 1.3 lands.
- **Schur's theorem (2.2–2.3)** — uniqueness and existence from parameters, needing 1.3 and the Taylor-coefficient formula for the inverse step, then a locally uniform limit for sequences that stay in the disc.
- **Finite Blaschke products (2.4)** — the predicate `IsFiniteBlaschkeProduct` and its characterization by the first parameter of modulus one. It depends on ConformalMappingPartII 3.2 and feeds the singular cases 3.3 and 4.3.
