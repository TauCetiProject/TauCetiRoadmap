<!--tauceti-status:v1 {"roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the predicates of 1.1, convergence implies stability (1.4), and the Lax equivalence theorem (1.5)","state":"partial"},{"id":"Layer 2","remaining":"stencil symbols and matrices (2.1), then the norm of powers on ZMod N (2.2) and the von Neumann criterion","state":"untouched"}],"readme_sha":"0b4b4a6831b385c78bb9019cb9a1fd1e9b405efe22068cf89425b375b0747dcd","roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: LaxEquivalenceAndFiniteDifferenceSchemes

This file documents the status of the LaxEquivalenceAndFiniteDifferenceSchemes roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two quantitative theorems of Layer 1, the global error bound and the stability of `O(τ)` perturbations, are proved. The definitions of stability, consistency and convergence, the direction "convergence implies stability" and the Lax equivalence theorem itself have not landed. Layer 2, von Neumann analysis on periodic grids, has not begun.

### Named results

- **The global error bound for a stable scheme** — if the powers `C(τ)ⁿ` are bounded by `K` for `0 < τ ≤ τ₀` and `nτ ≤ T`, and the one-step error along the orbit of `x` is at most `c τ^(p+1)`, then the error after `n` steps is at most `K c T τ^p`; this is roadmap item 1.2, the quantitative form of Trefethen's Theorem 4.2 ([`TauCeti.Semigroups.norm_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_pow_apply_sub_le)).
- **Stability under perturbations of size O(τ)** — a scheme whose powers are bounded stays stable when a perturbation `B(τ)` with `‖B(τ)‖ ≤ Lτ` is added, with an explicit constant; this is item 1.3 ([`TauCeti.Semigroups.norm_add_pow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_add_pow_le)).
- **The fixed-step error bound** — the same estimate `K c T τ^p` at a single positive step size `τ`, with the power and local-error bounds assumed only at that step ([`TauCeti.norm_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.norm_pow_apply_sub_le)).

### Notable definitions and infrastructure

- **The noncommutative telescoping identity** — `∑_{i<n} xⁱ (x − y) y^(n−1−i) = xⁿ − yⁿ` in any ring, the algebraic core of every error-accumulation argument here ([`TauCeti.sum_range_pow_mul_sub_mul_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/GeomSum.html#TauCeti.sum_range_pow_mul_sub_mul_pow)).
- **Accumulation of one-step errors** — for operators, bounded powers and a per-step defect `δ` along an orbit give an error at most `n K δ` after `n` steps, independent of any semigroup ([`ContinuousLinearMap.norm_pow_apply_sub_pow_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerError.html#ContinuousLinearMap.norm_pow_apply_sub_pow_apply_le)).
- **Perturbation of power-bounded elements** — in a seminormed ring, `‖cᵏ‖ ≤ K` for `k ≤ n` and `‖b‖ ≤ L` give `‖(c + b)ⁿ‖ ≤ K (1 + K L)ⁿ`, the estimate behind item 1.3 ([`TauCeti.norm_add_pow_le_mul_one_add_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/PowerPerturbation.html#TauCeti.norm_add_pow_le_mul_one_add_mul_pow)).

### Roadmap coverage

Layer 1 (the Lax–Richtmyer theorem) is partial: items 1.2 and 1.3 are proved, while the predicates `IsStableScheme`, `IsConsistentScheme` and `IsConvergentScheme` of 1.1, the Banach–Steinhaus argument of 1.4 and the equivalence theorem 1.5 are not established here. Layer 2 (von Neumann analysis on periodic grids) is untouched: none of the stencil symbols, the norm formula for powers on `ℤ/N`, the von Neumann criterion or the worked heat and transport schemes has landed.

## The frontier

- **Stability, consistency and convergence (1.1)** — the three predicates are the next step; they are pure definitions over Tau Ceti's strongly continuous semigroups and unlock 1.4 and 1.5.
- **Convergence implies stability (1.4)** — needs 1.1, then a compactness argument on `[0, T]` and Mathlib's Banach–Steinhaus theorem on a Banach space.
- **The Lax equivalence theorem (1.5)** — needs 1.1 and 1.4; the error bound it uses with `p = 0` is now available, and the density argument needs Tau Ceti's growth bound and orbit continuity.
- **Stencils and the norm of powers on periodic grids (2.1, 2.2)** — the entry point to Layer 2, which is independent of Layer 1; it depends on Parseval's identity and the diagonalisation of circulant matrices from SamplingAndDiscreteFourierAnalysis, whose availability is not established here.
- **The von Neumann criterion and worked schemes (2.3–2.5)** — the stability thresholds for the weighted heat scheme and for the upwind, Lax–Wendroff and centred transport schemes, all waiting on 2.2.
