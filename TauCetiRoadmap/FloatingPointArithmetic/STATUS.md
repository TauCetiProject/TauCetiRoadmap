<!--tauceti-status:v1 {"roadmap":"FloatingPointArithmetic","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Fast2Sum (fastTwoSum and fastTwoSum_add) for radix at most 3","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Rump's (n - 1)u bound for correctly rounded summation; Kahan, cascaded and Priest summation (§6.3)","state":"partial"}],"readme_sha":"d0e18865cc0f494ab87371af24d2b284894562d57689e514bb462e5fa78ac60c","roadmap":"FloatingPointArithmetic","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: FloatingPointArithmetic

This file documents the status of the FloatingPointArithmetic roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Formats, rounding, the relative error and standard model, and the calculus of accumulated rounding factors (Layers 1, 2, 3 and 5) are complete. The exact-operation layer lacks only Fast2Sum. Summation and Horner's rule have their standard-model bounds, but Rump's `(n - 1)u` bound and compensated summation have not begun.

### Named results

- **The standard model for addition and subtraction**: for numbers `a, b` with `|a + b| ≤ Ω`, the rounded sum is `(a + b)(1 + δ)` with `|δ| ≤ u` and satisfies the inverse model too, even below the normal range, thanks to Hauser's lemma that such small sums are exact ([`IsRounding.hasRelativeError_add`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/StandardModel.html#TauCeti.FloatingPointFormat.IsRounding.hasRelativeError_add), [`add_mem_numbers_of_abs_lt`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Spacing.html#TauCeti.FloatingPointFormat.add_mem_numbers_of_abs_lt)).
- **2Sum is an error-free transformation**: in every radix and under any tie rule, its two outputs sum exactly to `a + b` whenever its intermediate results do not overflow ([`twoSum_add`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/TwoSum.html#TauCeti.FloatingPointFormat.twoSum_add)). Its multiplicative counterpart [2MultFMA](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/ProductError.html#TauCeti.FloatingPointFormat.twoMultFMA_add) is exact under the exponent condition.
- **The relative error of rounding**: on the normal range a rounded value is `x(1 + δ)` with `|δ| < u` in every mode, with the inverse form and the sharper `u/(1 + u)` for rounding to nearest, a bound that is attained at `1 + u` ([`IsRounding.relativeError`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/RelativeError.html#TauCeti.FloatingPointFormat.IsRounding.relativeError)).
- **Sterbenz's lemma**: if `y/2 ≤ x ≤ 2y` then `x - y` is a number, with no underflow hypothesis because subnormals are part of the format ([`sub_mem_numbers_of_half_le_of_le_two_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Sterbenz.html#TauCeti.FloatingPointFormat.sub_mem_numbers_of_half_le_of_le_two_mul)).
- **Backward error of summation**: any summation scheme of `n` terms under the standard model with `(n - 1)u < 1` returns `∑ xᵢ(1 + εᵢ)` with `|εᵢ| ≤ γ_{n-1}` ([`FreeAddMagma.exists_roundedEval_eq_sum_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.exists_roundedEval_eq_sum_mul)). Since [correctly rounded summation satisfies the standard model](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.hasStableEvaluation_of_isRoundToNearest) when no addition overflows, this holds for actual floating-point sums.

### Notable definitions and infrastructure

- **Formats with a quantum.** A [`FloatingPointFormat`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat) is a set of reals with subnormals built in. Its [quantum](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat.quantum) gives the exact gap to the next number, and it drives every representability argument, from Hauser's lemma to the error of a product.
- **Rounding as a predicate.** [`IsRounding`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Basic.html#TauCeti.FloatingPointFormat.IsRounding) covers all four modes, with directed roundings valued in the format extended by `±∞`, so overflow is explicit. The [round-to-nearest-even function](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/TiesToEven.html#TauCeti.FloatingPointFormat.IsTiesToEven) is a special case, and it exists and is unique.
- **Summation trees.** Summation schemes are the free additive magma with [rounded evaluation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.roundedEval) under an arbitrary `rnd : ℝ → ℝ`. Recursive and pairwise summation are the left comb and the balanced tree. Higham's lemma on [products of rounding factors](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Error.html#TauCeti.hasRelativeError_prod_zpow) turns the per-node errors into `γ_n` bounds.

### Roadmap coverage

Layers 1, 2, 3 and 5 are done. Layer 2 gained ties to even, with its existence, uniqueness and oddness. Layer 3 gained Hauser's lemma and the standard model for addition and subtraction. For `×`, `÷`, `√` and the fused multiply-add, the standard model is the relative-error theorem applied to the exact result. Layer 4 is done except for Fast2Sum. Sterbenz's lemma, exact subtraction, the representable errors of a rounded sum and a rounded product, 2Sum and 2MultFMA are all in. Layer 6 is partial. In §6.1 everything except Rump's `(n - 1)u` bound is in, including the backward, forward, pairwise and a posteriori bounds and their application to correctly rounded sums. Horner's rule (§6.2) is done, with and without a fused multiply-add. Compensated summation (§6.3) is untouched.

## The frontier

- **Fast2Sum**: for `β ≤ 3` and `exponent b ≤ exponent a`, the two outputs sum to `a + b`. The representable error of a rounded sum, the last ingredient, is now in place.
- **Rump's `(n - 1)u` bound**: summation in any order with correct rounding to nearest, by induction on the tree. The pointwise ingredient, [the error of a rounded sum is at most either summand](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/SumError.html#TauCeti.FloatingPointFormat.IsRoundToNearest.abs_sub_add_le_min), has landed. The induction itself has not.
- **Cascaded summation**: its steps are 2Sum, which is now exact, so the `u|S| + γ_{n-1}² ∑ |xᵢ|` bound has its prerequisites.
- **Kahan's compensated summation**: the `2u + Cnu²` bound with an absolute constant `C`, which needs the step algorithms and their no-overflow argument lists to be defined first.
- **Priest's doubly compensated summation**: radix 2 only, with sorted terms and `n ≤ 2^(p - 3)`. It uses Fast2Sum steps, so it waits on Fast2Sum.
