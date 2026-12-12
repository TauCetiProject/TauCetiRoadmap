<!--tauceti-status:v1 {"roadmap":"FloatingPointArithmetic","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"ties to even: IsTiesToEven and the existence and uniqueness of the round-to-nearest-even function","state":"partial"},{"id":"Layer 3","remaining":"Hauser's lemma and the standard model for addition and subtraction (IsRounding.hasRelativeError_add)","state":"partial"},{"id":"Layer 4","remaining":"representable errors of a rounded sum and product; Fast2Sum, 2Sum and 2MultFMA","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Rump's (n - 1)u bound; Kahan, cascaded and Priest summation","state":"partial"}],"readme_sha":"d0e18865cc0f494ab87371af24d2b284894562d57689e514bb462e5fa78ac60c","roadmap":"FloatingPointArithmetic","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: FloatingPointArithmetic

This file documents the status of the FloatingPointArithmetic roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Formats with their spacing (Layer 1) and the calculus of accumulated rounding factors (Layer 5) are complete. The relative error of rounding, Sterbenz's lemma, Horner's rule and the format-free summation bounds have all landed. Still missing are ties to even, Hauser's lemma with the standard model for addition, the representable errors and error-free transformations, Rump's bound and compensated summation.

### Named results

- **The relative error of rounding**: on the normal range, a rounded value is `x(1 + δ)` with `|δ| < u` in every mode, satisfies the inverse form `x = y(1 + ε)`, and has `|δ| ≤ u/(1 + u)` for rounding to nearest under any tie rule ([`IsRounding.relativeError`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/RelativeError.html#TauCeti.FloatingPointFormat.IsRounding.relativeError)). The `u/(1 + u)` bound is [attained at `1 + u`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/RelativeError.html#TauCeti.FloatingPointFormat.IsRoundToNearest.relativeError_one_add).
- **Sterbenz's lemma**: if `x` and `y` are numbers with `y/2 ≤ x ≤ 2y`, then `x - y` is a number, so every rounding function subtracts them exactly. No underflow hypothesis is needed, since subnormals are part of the format ([`sub_mem_numbers_of_half_le_of_le_two_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Sterbenz.html#TauCeti.FloatingPointFormat.sub_mem_numbers_of_half_le_of_le_two_mul)).
- **Horner's rule**: under the standard model with `2nu < 1`, the computed value of `∑ aᵢxⁱ` is within `γ_{2n} ∑ |aᵢ||x|ⁱ` of the exact value ([`horner_backward`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Horner.html#TauCeti.horner_backward)). The bound drops to `γ_n` [with a fused multiply-add](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Horner.html#TauCeti.hornerFMA_backward).
- **Backward error of summation**: any summation scheme of `n` terms under the standard model with `(n - 1)u < 1` returns `∑ xᵢ(1 + εᵢ)` with `|εᵢ| ≤ γ_{n-1}` ([`FreeAddMagma.exists_roundedEval_eq_sum_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.exists_roundedEval_eq_sum_mul)). The corresponding forward bounds include the `γ_r` bound for [pairwise summation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.abs_roundedEval_balanced_sub_sum_le).
- **Higham's lemma on products of rounding factors**: `∏ (1 + δᵢ)^{±1} = 1 + θ` with `|θ| ≤ γ_n` when `|δᵢ| ≤ u` and `nu < 1`. This drives every `γ_n` bound above ([`hasRelativeError_prod_zpow`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Error.html#TauCeti.hasRelativeError_prod_zpow)).

### Notable definitions and infrastructure

- **Formats with a quantum.** A [`FloatingPointFormat`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat) is a set of reals with subnormals built in. Its [quantum](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat.quantum), the unit in the last place, describes the gap to the next number exactly, both within a binade and among the subnormals.
- **Rounding as a predicate.** [`IsRounding`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/Basic.html#TauCeti.FloatingPointFormat.IsRounding) covers all four modes, with directed roundings valued in the format extended by `±∞`. Overflow is therefore explicit, and the outward-rounding identities that interval arithmetic will consume come for free.
- **Summation trees.** Summation schemes are the free additive magma, with [rounded evaluation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.roundedEval) under an arbitrary `rnd : ℝ → ℝ`. Recursive and pairwise summation are the left comb and the balanced tree.

### Roadmap coverage

Layers 1 and 5 are done. Layer 1 now includes the successor `x + quantum x`, uniform and relative spacing, and binary32 and binary64. Layer 2 is done except for ties to even. Layer 3 is partial. §3.1 is complete: the relative error, its attainment, the absolute error below the normal range, and the relative-plus-absolute model. Of §3.2, Hauser's lemma and the standard model for addition and subtraction are missing. For `×`, `÷`, `√` and the fused multiply-add, the standard model is the relative-error theorem applied to the exact result. Layer 4 is partial: Sterbenz's lemma and exact subtraction are in, but the representability of the errors of a sum and a product, and Fast2Sum, 2Sum and 2MultFMA, are not. Layer 6 is partial. §6.1 is done except for Rump's `(n - 1)u` bound, and §6.2 (Horner's rule, with and without a fused multiply-add) is done. Compensated summation (§6.3) is untouched.

## The frontier

- **Hauser's lemma and the standard model for addition**: a sum of two numbers that lands below `β^emin` is itself a number, and so a rounded sum satisfies both relative-error models whenever it does not overflow. This is what makes the summation and Horner bounds statements about genuine floating-point addition.
- **Representable errors**: `a + b - RN(a + b)` is a number, and so is the error of a rounded product under the exponent condition.
- **Fast2Sum, 2Sum and 2MultFMA**: the error-free transformations follow from the representable errors and, for 2Sum with underflow, from Hauser's lemma.
- **Rump's `(n - 1)u` bound**: summation in any order with correct rounding to nearest, by induction on the tree with the nearest-point property at each node. Below the normal range it uses Hauser's lemma, which makes such sums exact.
- **Ties to even, then compensated summation**: the uniqueness of the round-to-nearest-even function is independent of the rest. Kahan's, cascaded and Priest's summation wait on 2Sum and Hauser's lemma.
