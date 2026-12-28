<!--tauceti-status:v1 {"roadmap":"FloatingPointArithmetic","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Kahan's global 2u + Cnu² bound (exists_kahanSum_eq_sum_mul); Priest's doubly compensated summation, its definitions and the 2u|S| bound in radix 2","state":"partial"}],"readme_sha":"d0e18865cc0f494ab87371af24d2b284894562d57689e514bb462e5fa78ac60c","roadmap":"FloatingPointArithmetic","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: FloatingPointArithmetic

This file documents the status of the FloatingPointArithmetic roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the six layers are done. Formats, rounding, the relative error and standard model, the exact operations with all three error-free transformations, and the calculus of accumulated rounding factors are complete. Layer 6 has summation on trees including Rump's bound, Horner's rule and cascaded summation. It still needs Kahan's global bound and all of Priest's doubly compensated summation.

### Named results

- **Rump's bound**: correctly rounded summation in any order of `n` numbers has error at most `(n - 1)u ∑ |xᵢ|` whenever no addition overflows. It holds for every `n`, with no condition `(n - 1)u < 1` ([`abs_roundedEval_sub_sum_le_of_isRoundToNearest`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.abs_roundedEval_sub_sum_le_of_isRoundToNearest)).
- **Backward error of summation**: any summation scheme on `n` terms under the standard model with `(n - 1)u < 1` returns `∑ xᵢ(1 + εᵢ)` with `|εᵢ| ≤ γ_{n-1}`. Since correctly rounded sums satisfy the standard model, this is a theorem about actual floating-point sums ([`exists_roundedEval_eq_sum_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.exists_roundedEval_eq_sum_mul)).
- **The error-free transformations**: 2Sum is exact in every radix whenever its intermediate results do not overflow ([`twoSum_add`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/TwoSum.html#TauCeti.FloatingPointFormat.twoSum_add)). Fast2Sum is exact in radix two or three when `b = 0` or the exponent of `b` is at most that of `a` ([`fastTwoSum_add`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/FastTwoSum.html#TauCeti.FloatingPointFormat.fastTwoSum_add)). 2MultFMA recovers a product under the exponent condition.
- **The standard model for addition**: a rounded sum of two numbers that does not overflow is `(a + b)(1 + δ)` with `|δ| ≤ u`, even below the normal range. This rests on Hauser's lemma that small sums are exact ([`IsRounding.hasRelativeError_add`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Rounding/StandardModel.html#TauCeti.FloatingPointFormat.IsRounding.hasRelativeError_add)).
- **Sterbenz's lemma**: if `y/2 ≤ x ≤ 2y` then `x - y` is a number. No underflow hypothesis is needed, because subnormals are part of the format ([`sub_mem_numbers_of_half_le_of_le_two_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Sterbenz.html#TauCeti.FloatingPointFormat.sub_mem_numbers_of_half_le_of_le_two_mul)).

### Notable definitions and infrastructure

- **Formats with a quantum.** A [`FloatingPointFormat`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat) is a set of reals with subnormals built in. Its [quantum](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/Format.html#TauCeti.FloatingPointFormat.quantum) gives the exact gap to the next number, and it drives every representability argument, from Hauser's lemma to the exactness of Fast2Sum.
- **Summation trees.** Summation schemes are the free additive magma with [rounded evaluation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/SumTree.html#FreeAddMagma.roundedEval) under an arbitrary `rnd : ℝ → ℝ`. The same tree carries the standard-model bounds and Rump's nearest-rounding bound.
- **Compensated summation algorithms with their argument lists.** [Kahan's sum](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/KahanSum.html#TauCeti.kahanSum) and [cascaded summation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/CascadedSum.html#TauCeti.cascadedSum) come with lists of the exact results each step rounds. These lists state the no-overflow hypotheses, and for nearest rounding they reduce to the first few operations of a step.

### Roadmap coverage

Layers 1 through 5 are done. Fast2Sum, which was the last gap in Layer 4, is now in. Layer 6 is partial. §6.1 is complete: the backward, forward, pairwise and a posteriori bounds are in, along with their application to correctly rounded sums and now Rump's `(n - 1)u` bound. Horner's rule (§6.2) is done, with and without a fused multiply-add. In §6.3, the [cascaded summation bound of Ogita, Rump and Oishi](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/CascadedSum.html#TauCeti.FloatingPointFormat.abs_cascadedSum_sub_sum_le) is proved. Kahan's algorithm is defined and analysed one step at a time, but its global bound is not proved. Priest's algorithm is not defined.

## The frontier

- **Kahan's compensated summation**: the bound `∑ (1 + μᵢ) xᵢ` with `|μᵢ| ≤ 2u + Cnu²` for an absolute constant `C` is still open. The step lemmas are in place: a step's corrected sum is within `(1 + 2u)` times the rounding error of the new running sum ([`abs_kahanStep_add_sub_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FloatingPoint/KahanSum.html#TauCeti.FloatingPointFormat.abs_kahanStep_add_sub_le)), the correction stays small, and the no-overflow hypotheses reduce to three operations. What remains is the induction over the list that accumulates these per-step errors into the global bound.
- **Priest's doubly compensated summation**: `priestStep`, `priestSum` and the bound `|sₙ - S| ≤ 2u|S|` are all still open. The bound is for radix 2, terms sorted by decreasing magnitude and `n ≤ 2^(p - 3)`. Its Fast2Sum steps are now available, so nothing upstream blocks it.
