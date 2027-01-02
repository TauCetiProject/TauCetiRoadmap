module

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Order.Ring.Defs
public import Mathlib.Data.Fintype.Card
public import Mathlib.Topology.MetricSpace.BundledFun

import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring.RingNF

/-!
# Extraction of Gaussian flags, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and with `sorry`, the headline theorems of the README that are statable at the pins, with the one
definition they need.

Stated here (README 4.27): the consensus theorem, for a pseudometric with values in a linearly
ordered field (Mathlib's bundled `PseudoMetric`), with a midpoint map that is nonexpanding at
midpoints and a finite nonempty type of seeds: the structure `MidpointPseudometric`, which
extends `PseudoMetric` by the midpoint map, and the theorem
`MidpointPseudometric.exists_seeds_consensus`. It is the consensus step of Gossip (README
4.15(b)) in its form for finite averages.

Not statable at the pins:

* *Exact prefix sums and Writes* (README 3.11): they need objects of a length category at a
  scale with their lattices of subobjects, testable types and legal families, integral flags on
  `[a, b]` and their sum (HyperfiniteLengthCategories §§3.8 and 4.9–4.11,
  HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9, HyperfiniteLengthCategoriesPartIV §1.4,
  HyperfiniteLengthCategoriesPartVI §4.12), vertical arrows, stacks and equipment
  (ExtractionOfGaussianFlags §§2.3–2.5) and depth completeness (GlobalAndLocalRegisters §4.11);
  none of these is in Mathlib or Tau Ceti.
* *Gossip* (README 4.15(c)–(d)): besides those carriers, it needs the residue field `R_G` of a
  scale (HyperfiniteLengthCategoriesPartII §2.6), the named size `iterCap` = Slack_680000000
  (ExtractionOfGaussianFlags, Conventions; HyperfiniteLengthCategoriesPartII §5.14 for Slack_i),
  and the distance and midpoints of flags (HyperfiniteLengthCategoriesPartVI §4.13).
* *Carrying flags and Carries* (README 5.26(c)): besides those carriers, it needs recipients,
  windows and live cuts, and flag transfers (ExtractionOfGaussianFlags §§2.3 and 2.5–2.7), with the
  scales `QS_i` and the bound `Cloud_685000000` (HyperfiniteLengthCategoriesPartII §5.14).
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ExtractionOfGaussianFlagsPartII

/-! ## Layer 4: midpoints to any precision -/

/-- README 4.27: a *midpoint pseudometric* on a type `M`, with values in a linearly ordered field
`K`: a pseudometric on `M` with values in `K` (Mathlib's bundled `PseudoMetric M K`: zero on the
diagonal, symmetric, with the triangle inequality), with a midpoint map `μ` that is nonexpanding
at midpoints, `d (μ x y) (μ a b) ≤ (d x a + d y b) / 2` (Busemann convexity at `t = 1/2`). A
normed space over `ℝ` with `μ x y = (x + y) / 2` is one, and so is a CAT(0) space with `μ x y`
the midpoint of a geodesic segment from `x` to `y`. The map `μ` need not be a metric midpoint (a
constant map satisfies the inequality): the consensus theorem uses the inequality alone. -/
structure MidpointPseudometric (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (M : Type*) extends PseudoMetric M K where
  /-- The midpoint map. -/
  μ : M → M → M
  /-- The midpoint inequality. -/
  d_mid : ∀ x y a b, toFun (μ x y) (μ a b) ≤ (toFun x a + toFun y b) / 2

/-- The real line with `d x y = |x - y|` and `μ x y = (x + y) / 2` is a midpoint pseudometric, so
the hypotheses of `MidpointPseudometric.exists_seeds_consensus` are met by its motivating
example. -/
example : MidpointPseudometric ℝ ℝ where
  toFun x y := |x - y|
  refl' x := by simp
  symm' x y := abs_sub_comm x y
  triangle' x y z := abs_sub_le x y z
  μ x y := (x + y) / 2
  d_mid x y a b := by
    show |(x + y) / 2 - (a + b) / 2| ≤ (|x - a| + |y - b|) / 2
    rw [show (x + y) / 2 - (a + b) / 2 = ((x - a) + (y - b)) / 2 by ring, abs_div, abs_two]
    gcongr
    exact abs_add_le _ _

/-- README 4.27, consensus: let `P` be a midpoint pseudometric on `M` with values in `K`, with
distance `P.toPseudoMetric`, `S` a finite nonempty type of seeds, `I` any type of vertices,
`n ∈ ℕ`, `r ∈ K`, `a b : ℕ → I → I` the parents and `x₀ : I → M` the start. Let `Y t i s` start
at `x₀ i` and have, for every `t < n` and every `i`, the average over the seeds `s` of the
midpoint error `d (Y (t + 1) i s) (μ (Y t (a t i) s) (Y t (b t i) s))` at most `r`. Then one seed
`σ t i` per time and vertex makes `Z t i = Y t i (σ t i)` have every midpoint error
`d (Z (t + 1) i) (μ (Z t (a t i)) (Z t (b t i)))`, `t < n`, at most `(1 + 4 n) r`; `Z` starts at
`x₀` whatever `σ` is, by `hY₀`. No sign condition on `r` is needed: the hypothesis at any
`t < n` and any vertex `i` forces `r ≥ 0`, and when `n = 0` or `I` is empty the conclusion asks
nothing. The residue form over testable seed types and legal families of flags is README
4.15(b). -/
theorem MidpointPseudometric.exists_seeds_consensus {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {M : Type*} (P : MidpointPseudometric K M) {S : Type*} [Fintype S]
    [Nonempty S] {I : Type*} (n : ℕ) (r : K) (a b : ℕ → I → I) (x₀ : I → M)
    (Y : ℕ → I → S → M) (hY₀ : ∀ i s, Y 0 i s = x₀ i)
    (hY : ∀ t < n, ∀ i,
      (∑ s, P.toPseudoMetric (Y (t + 1) i s) (P.μ (Y t (a t i) s) (Y t (b t i) s))) /
        Fintype.card S ≤ r) :
    ∃ σ : ℕ → I → S, ∀ t < n, ∀ i, P.toPseudoMetric (Y (t + 1) i (σ (t + 1) i))
      (P.μ (Y t (a t i) (σ t (a t i))) (Y t (b t i) (σ t (b t i)))) ≤ (1 + 4 * n) * r := by
  sorry

end TauCetiRoadmap.ExtractionOfGaussianFlagsPartII

