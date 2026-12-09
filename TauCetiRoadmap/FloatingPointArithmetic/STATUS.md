<!--tauceti-status:v1 {"roadmap":"FloatingPointArithmetic","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 spacing: successor x + quantum x, uniform and relative spacing of adjacent normals; the binary32 and binary64 formats","state":"partial"},{"id":"Layer 2","remaining":"ties to even: IsTiesToEven and the existence and uniqueness of the round-to-nearest-even function","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Rump's (n - 1)u bound and a stated pairwise γ_r bound; Horner's rule; Kahan, cascaded and Priest summation","state":"partial"}],"readme_sha":"d0e18865cc0f494ab87371af24d2b284894562d57689e514bb462e5fa78ac60c","roadmap":"FloatingPointArithmetic","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: FloatingPointArithmetic

This file documents the status of the FloatingPointArithmetic roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The calculus of accumulated rounding factors (Layer 5) is complete, and the format-free part of summation on trees has its backward, forward and a posteriori bounds. Formats and rounding functions are mostly in place, but spacing and ties to even are missing. Nothing yet connects a format's rounding to the standard model (Layer 3), and the exactness results and error-free transformations (Layer 4) have not begun.

### Named results

- **Backward error of summation**: any summation scheme of `n` terms under the standard model with `(n - 1)u < 1` returns `∑ xᵢ(1 + εᵢ)` with `|εᵢ| ≤ γ_{n-1}`, the depth of the tree being at most `n - 1` ([`FreeAddMagma.exists_roundedEval_eq_sum_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.exists_roundedEval_eq_sum_mul); Higham, p. 90).
- **Forward error of summation**: the computed sum is within `γ_depth ∑ |xᵢ|`, hence within `γ_{n-1} ∑ |xᵢ|`, of the exact sum ([`FreeAddMagma.abs_roundedEval_sub_sum_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.abs_roundedEval_sub_sum_le)).
- **The a posteriori summation bound**: under the inverse model at every addition, the error is at most `u` times the sum of the absolute computed partial sums ([`FreeAddMagma.abs_roundedEval_sub_sum_le_computed`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.abs_roundedEval_sub_sum_le_computed)).
- **Higham's lemma on products of rounding factors**: `∏ (1 + δᵢ)^{±1} = 1 + θ` with `|θ| ≤ γ_n` when `|δᵢ| ≤ u` and `nu < 1`, the engine behind every `γ_n` bound ([`hasRelativeError_prod_zpow`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Error.html#TauCeti.hasRelativeError_prod_zpow)).
- **Existence and uniqueness of rounding functions**: every rounding mode has a rounding function on a format, and rounding down, up and toward zero are unique ([`FloatingPointFormat.exists_isRounding`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Basic.html#TauCeti.FloatingPointFormat.exists_isRounding)).

### Notable definitions and infrastructure

- **Floating-point formats as sets of reals.** [`FloatingPointFormat`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat) has subnormals built in and a canonical exponent and integral significand. The canonical exponent is shown to be the least exponent of any representation, and every number is a multiple of the least subnormal: the lattice fact that Hauser's lemma needs.
- **Rounding as a predicate.** [`IsRounding`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Basic.html#TauCeti.FloatingPointFormat.IsRounding) covers all four modes, with directed roundings valued in the format extended by `±∞`. That makes overflow explicit and gives the outward-rounding identities `RD(-x) = -RU(x)` and faithfulness `RD x ≤ x ≤ RU x`.
- **Summation trees.** The roadmap's summation trees are implemented as the free additive magma, with [rounded evaluation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.roundedEval) under an arbitrary `rnd : ℝ → ℝ`. Recursive and pairwise summation are the left comb and the balanced tree. Downstream inner-product analyses can reuse these trees.

### Roadmap coverage

Layer 5 is done: `γ_n`, products of rounding factors, the product and quotient rules, the five inequalities and the `1.01nu` bound. Layers 1, 2 and 6 are partial. Layer 1 has the format, its extremal numbers, the lattice and the canonical representation, but none of §1.2: the successor `x + quantum x`, uniform and relative spacing, and the binary32 and binary64 formats. Layer 2 has everything except ties to even. Layer 6 has the definitions and the backward, forward and a posteriori bounds of §6.1. It lacks Rump's `(n - 1)u` bound and a stated pairwise bound `γ_r`, as well as all of Horner's rule (§6.2) and compensated summation (§6.3). Layers 3 and 4 are untouched: the relative-error predicate exists, but no theorem about the relative error of rounding, Hauser's, Sterbenz's or an error-free transformation has landed.

## The frontier

- **Horner's rule**: the backward bounds with `γ_{2n}`, and with `γ_n` for the fused multiply-add. Like the summation bounds, these are format-free and need only Layer 5, so they can be done now.
- **Spacing of a format**: the successor of `x` is `x + quantum x`, consecutive numbers are evenly spaced within a binade, and adjacent normals satisfy `β^(-p)|x| ≤ |y - x| ≤ β^(1-p)|x|`. This section also defines binary32 and binary64.
- **The relative error of rounding and the standard model**: `|δ| < u` on the normal range, `u/(1 + u)` for rounding to nearest, Hauser's lemma, and the standard model for addition. This is what makes the summation bounds apply to real floating-point sums. It needs the spacing results above.
- **Ties to even**: exactly one round-to-nearest function breaks ties to even, in either parity of the radix.
- **Sterbenz's lemma and the error-free transformations**: exact subtraction, representability of the errors of a sum and a product, then Fast2Sum, 2Sum and 2MultFMA. These feed Rump's bound and the compensated summation algorithms.
