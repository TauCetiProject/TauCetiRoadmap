<!--tauceti-status:v1 {"roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Gauss–Weierstrass integrals of measures and continuous data of Gaussian growth solve the equation on (0, 1/(4c)) (1.1, 1.2)","state":"untouched"},{"id":"Layer 2","remaining":"representation in Tychonoff's class (2.2) and Tychonoff's non-uniqueness example (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Widder's uniqueness for nonnegative solutions (3.1) and his representation theorem (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"Appell transform, heat polynomials, nonnegative ancient solutions and the Liouville corollary","state":"untouched"}],"readme_sha":"96086a5e2629b0e72c0bc8048e2d609bd5145c7a0c7f46f4d6b7d012fc89f2fd","roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: HeatEquationOnTheLineAndWidder

This file documents the status of the HeatEquationOnTheLineAndWidder roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Tychonoff's comparison principle and the uniqueness theorem that follows from it (milestone 2.1) are proved, so Layer 2 is partly done. The Gauss–Weierstrass existence theory of Layer 1, the rest of Layer 2, Widder's theorems and the ancient-solution layer have not begun.

### Named results

- **Tychonoff's comparison principle** ([`nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp)) — a subsolution of `∂ₜu = ∂ₓ²u` on `[0, T) × ℝ`, continuous up to time zero, bounded above by `C exp(a x²)` and nonpositive at time zero is nonpositive everywhere. This is the roadmap's milestone 2.1 (TauCeti#54259).
- **Comparison in Tychonoff's class** ([`le_of_deriv_sub_iteratedDeriv_two_le_of_sub_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.le_of_deriv_sub_iteratedDeriv_two_le_of_sub_le_mul_exp)) — the two-function form: if `∂ₜu − ∂ₓ²u ≤ ∂ₜv − ∂ₓ²v`, `u ≤ v` at time zero and `u − v` has Gaussian growth, then `u ≤ v` throughout.
- **Uniqueness in Tychonoff's class** ([`eq_of_deriv_sub_iteratedDeriv_two_eq_of_abs_sub_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.eq_of_deriv_sub_iteratedDeriv_two_eq_of_abs_sub_le_mul_exp)) — two solutions with the same initial values whose difference satisfies `|u − v| ≤ C exp(a x²)` agree on `[0, T) × ℝ`. This is the corollary stated under 2.1.

### Roadmap coverage

Layer 2 is partial: 2.1 is done. Still missing are 2.2, the representation of a solution in Tychonoff's class as the Gauss–Weierstrass integral of an earlier slice over time steps shorter than `1/(4a)`, and 2.3, Tychonoff's non-uniqueness example. Layers 1, 3 and 4 are untouched. No Gauss–Weierstrass integrals of measures or growing data, no Widder theorems, and no Appell transform, heat polynomials or ancient-solution results have landed.

## The frontier

- **Gauss–Weierstrass integrals of growing data (1.1, 1.2)** — for a measure with `∫ exp(−c y²) dν < ∞`, prove that its Gauss–Weierstrass integral is smooth and solves the heat equation on `(0, 1/(4c)) × ℝ`, with the stated Gaussian bound. Then do the same for continuous data, with continuity up to time zero. Everything after Layer 2.1 depends on this.
- **Representation in Tychonoff's class (2.2)** — combine 1.2 with the uniqueness theorem now available to show that `u(t, ·)` is the heat potential of `u(s, ·)` when `t − s < 1/(4a)`. Blocked only on 1.2.
- **Tychonoff's example (2.3)** — the series `Σ φ⁽ᵏ⁾(t) x²ᵏ/(2k)!` as a smooth solution on `ℝ²` that vanishes for `t ≤ 0` without vanishing identically. It needs Gevrey bounds on `exp(−1/t²)` via Cauchy estimates, and it is independent of Layer 1.
- **Widder's theorems (3.1, 3.2)** — nonnegative solutions are determined by their initial values, and every nonnegative solution is the Gauss–Weierstrass integral of a unique measure. These need 1.1, 1.2 and 2.1.
- **Appell transform and heat polynomials (4.1, 4.2)** — both are self-contained and could start now. The ancient-solution representation and its Liouville corollary (4.3, 4.4) wait on Widder's representation theorem.
