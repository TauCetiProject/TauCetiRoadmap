<!--tauceti-status:v1 {"roadmap":"LinearMultistepMethods","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the discrete stability bound norm_sub_le_of_isZeroStable of 2.2","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"root condition and consistency of the Adams methods; the closed formula for the BDF ρ and its root condition for 1 ≤ k ≤ 6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"75a8fe972b0c82a9e1060b8d3d436255d7ab486d7c16432551fe6613e8bb435f","roadmap":"LinearMultistepMethods","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LinearMultistepMethods

This file documents the status of the LinearMultistepMethods roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (methods, consistency and order) is done. In Layer 2, the root condition is now proved equivalent to zero-stability, but the discrete stability estimate is missing. The Adams and backward differentiation families have their exact orders; their root conditions are still missing. Convergence (Dahlquist's equivalence theorem and the rate) and the barriers with A-stability have not begun.

### Named results

- **The zero-stability theorem** — [`rootCondition_iff_isZeroStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/RootCondition.html#TauCeti.LinearMultistepMethod.rootCondition_iff_isZeroStable): the solutions of `∑ α_j y_(n+j) = 0` are bounded by a fixed multiple of their starting values exactly when the roots of `ρ` lie in the closed unit disc and those on the circle are simple. No hypothesis on `α_k` is needed.
- **The order theorem** — [`hasOrder_iff_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Order.html#TauCeti.LinearMultistepMethod.hasOrder_iff_orderConditions): a method's defect along every smooth curve is `O(h^(p+1))` exactly when `∑ α_j j^q = q ∑ β_j j^(q−1)` for all `q ≤ p`.
- **The defect bound** — [`norm_defect_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Order.html#TauCeti.LinearMultistepMethod.norm_defect_le): under the order conditions up to `p`, the defect of a `C^(p+1)` solution in a normed space is at most an explicit multiple of `h^(p+1)`. The rate of convergence in Layer 3 will use this bound.
- **The orders of the Adams methods** — [`adamsBashforth_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Adams.html#TauCeti.adamsBashforth_orderConditions) and [`adamsMoulton_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Adams.html#TauCeti.adamsMoulton_orderConditions): the `k`-step Adams–Bashforth and Adams–Moulton methods have order exactly `k` and `k + 1`.
- **The order of the backward differentiation formulas** — [`bdf_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/BDF.html#TauCeti.bdf_orderConditions): the `k`-step formula has order exactly `k`.

### Notable definitions and infrastructure

- **Methods and the sequences they generate** — a [linear multistep method](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod) stores unnormalised coefficients, together with `ρ`, `σ` and the uniform-mesh residual. An explicit method with `α_k ≠ 0` has a unique [generated sequence](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Generated.html#TauCeti.LinearMultistepMethod.generatedSeq) for any starting values. This is the object the convergence checks will reason about.
- **Zero-stability with an explicit constant** — [`IsZeroStableWith`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/ZeroStability.html#TauCeti.LinearMultistepMethod.IsZeroStableWith) names the constant `K`. The constant bounds vector-valued solutions as well, and `K ≥ 1` when `α_k ≠ 0`. The discrete stability estimate of 2.2 takes exactly this as input.
- **Bounded remainders of powers** — [`Polynomial.Splits.exists_l1Norm_X_pow_mod_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/PowerRemainder.html#Polynomial.Splits.exists_l1Norm_X_pow_mod_le): under the root condition, the remainders of `X^n` modulo a split polynomial have uniformly bounded ℓ¹-norm. This bound supplies the zero-stability constant. It replaces the `n^i z^n` basis of the roadmap's route.

### Roadmap coverage

Layer 1 is done: 1.1 (the residual's linearity and affinity, the generated sequence and its uniqueness), 1.2 and 1.3. Layer 2 is partial: 2.1 is done in both directions, and the discrete stability bound of 2.2 (`norm_sub_le_of_isZeroStable`) is absent. Layer 4 is partial. The definitions of `adamsBashforth`, `adamsMoulton` and `bdf`, their exact orders, and the identification of the one-step members with explicit and implicit Euler are done. Not yet stated are the root condition and consistency of the Adams methods, the closed formula for the BDF `ρ`, and the BDF root condition for `1 ≤ k ≤ 6`. Layers 3 and 5 are untouched: no convergence statement, stability region, A-stability or barrier appears in the tree. A G-stability module with a two-step BDF example sits beside the code, but the README places G-stability out of scope.

## The frontier

- **Discrete stability for Lipschitz fields** — the estimate `norm_sub_le_of_isZeroStable` of 2.2. Every input it needs now exists: a zero-stability constant, its bound on vector-valued solutions, and `K ≥ 1`.
- **Root conditions for the families** — for the Adams methods this follows from `ρ = X^(k−1)(X − 1)` and needs only to be stated. For `bdf k` with `k ≤ 6`, the closed form `ρ = ∑ (1/j) X^(k−j)(X − 1)^j` must come first, followed by the positivity argument on the unit circle and the maximum modulus step.
- **Dahlquist's equivalence theorem and the rate** — `isConvergent_iff` and `exists_norm_sub_le_of_orderConditions` of Layer 3. Both wait on 2.2. The root condition equivalence and the defect bound are already in place.
- **A-stability of the two-step BDF** — 5.2 and 5.3 need the stability region and `IsAStable` defined. After that, `isAStable_bdf_two` is an elementary inequality; the second barrier also needs the Phragmén–Lindelöf argument.
- **The first barrier** — `not_orderConditions_of_rootCondition` of 5.1. It needs the Cayley-transform reformulation and the sign of the coefficients of `z / log((1 + z)/(1 − z))` via Kaluza's lemma. Neither is in the tree yet.
