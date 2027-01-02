module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Probability.ProbabilityMassFunction.Basic

/-!
# Extraction of Gaussian flags, part III: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti: each one that is statable there is
stated, with `sorry`.

The headline theorems of the roadmap are these four.

* *The power law* (README 1.7): let `c` be a clock at a scale `G` and `V` an object with
  `dim V = 1` and the gossip property such that no net of the port's sizes expands on `V` at `c`.
  Then every net whose lazy walk of a `G`-moderate length `n` with `1 ≤ n ≤ iterCap` fits the
  room of `c` has a family of flags within `[0, 1]`, of variance not negligible at `c`, with
  `res(n)·edge ≤ 100·variance`; README 1.7(a) states the same for every object, without
  `dim V = 1`.
* *The charge theorem* (README 1.8(b)): if `ledgerD ≤ G` and `V` has no port and the gossip
  property, every file of row gates has a charge.
* *The raw cube theorem* (README 2.17(c)): under the same hypotheses every file has a raw cube on
  a stack of `V`.
* *Two-sided sampling* (README 2.16(a) and 2.16(c)): finitely many bounded averages are
  approximated simultaneously, to within `1/b`, by the empirical mean of `n ≥ b⁸` points of the
  support; the residue form 2.16(a) is the one the freeze 2.16(b) and the raw cube theorem use.

The first three, and the residue form 2.16(a) of the fourth, are not statable at the pins. Their
carriers are the internal types, testable types and legal families of the hyperreal universe
(HyperfiniteLengthCategories), scales with their residue fields `R_G`, residue sums and averages
and internal permutations (HyperfiniteLengthCategoriesPartII), length categories at a scale and
their objects with `dim` (HyperfiniteLengthCategoriesPartIII), flags (HyperfiniteLengthCategoriesPartIV),
the distance and midpoints of flags and tapes (HyperfiniteLengthCategoriesPartVI), clocks, nets,
expansion and ports (SamplingFromExpandingNets), stacks and the absence of a port
(ExtractionOfGaussianFlags) and the gossip property (ExtractionOfGaussianFlagsPartII). None of
these is in the pinned Mathlib or the pinned Tau Ceti, and none can be defined here in a few
lines. The standard form 2.16(c) of two-sided sampling lives over finite types and real numbers
and is stated below.
-/

@[expose] public section

namespace TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII

/-- 2.16(c) Two-sided sampling of finitely many averages. Let `I` be a finite type, `P` a
finitely supported probability on a type `J`, `b ≥ 10` a real number, and `f : I → J → ℝ` with
`|f i j| ≤ b` for every `i` and every `j` in the support of `P`. If `log |I| ≤ b` and `n ≥ b⁸`,
then some `n` points `x₀, …, x_(n-1)` of the support of `P` have
`|(1/n)·Σ_k f(i, x_k) − E_P f(i, ·)| ≤ 1/b` for every `i`. It follows from the sampling theorem
of ApproximateNashEquilibria §3.1 applied to the `2|I|` functions `(b ± f(i, ·))/(2b)`. -/
theorem exists_sample_abs_sub_tsum_le {I J : Type*} [Fintype I] (P : PMF J)
    (hP : P.support.Finite) {b : ℝ} (hb : 10 ≤ b) (f : I → J → ℝ)
    (hf : ∀ i, ∀ j ∈ P.support, |f i j| ≤ b) (hI : Real.log (Fintype.card I) ≤ b)
    {n : ℕ} (hn : b ^ 8 ≤ n) :
    ∃ x : Fin n → J, (∀ k, x k ∈ P.support) ∧
      ∀ i, |(∑ k, f i (x k)) / n - ∑' j, (P j).toReal * f i j| ≤ 1 / b := sorry

end TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII

end
