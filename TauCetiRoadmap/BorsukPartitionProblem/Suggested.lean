import Mathlib

/-!
# Borsuk's partition problem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states every theorem of
the README against the pinned Mathlib, each with `sorry`, together with the four definitions they
need; the definitions have real bodies.

A set `S` of a metric space *splits into `m` smaller parts* when some colouring of the space by
`m` colours gives every colour class of `S` a diameter smaller than that of `S`. Mathlib's
`Metric.diam` is `0` for an unbounded set, so only bounded sets with at least two points can
split. The Borsuk number of `ℝᵈ` is the least `m` such that every set of positive diameter in
`ℝᵈ = EuclideanSpace ℝ (Fin d)` splits into `m` smaller parts.
-/

open Finset Metric

namespace TauCetiRoadmap.BorsukPartitionProblem

/-! ## Layer 1: the Borsuk number -/

/-- 1.1 The set `S` splits into `m` parts of smaller diameter: some map `c` from the space to
`Fin m` makes each colour class `{x ∈ S | c x = i}` of strictly smaller diameter than `S`. -/
def SplitsIntoSmaller {E : Type*} [PseudoMetricSpace E] (S : Set E) (m : ℕ) : Prop :=
  ∃ c : E → Fin m, ∀ i, diam {x ∈ S | c x = i} < diam S

/-- 1.2 The Borsuk number of `ℝᵈ`: the least `m` such that every set of positive diameter in
`EuclideanSpace ℝ (Fin d)` splits into `m` parts of smaller diameter. -/
noncomputable def borsukNumber (d : ℕ) : ℕ :=
  sInf {m : ℕ | ∀ S : Set (EuclideanSpace ℝ (Fin d)), 0 < diam S → SplitsIntoSmaller S m}

/-- 1.3 Every set of positive diameter in `ℝᵈ` splits into `(d + 1) ^ d` parts of smaller
diameter, by a grid of cubes. -/
theorem splitsIntoSmaller_pow {d : ℕ} {S : Set (EuclideanSpace ℝ (Fin d))} (hS : 0 < diam S) :
    SplitsIntoSmaller S ((d + 1) ^ d) := by
  sorry

/-- 1.4 The Borsuk number of `ℝᵈ` is at most `m` exactly when every set of positive diameter in
`ℝᵈ` splits into `m` parts of smaller diameter. -/
theorem borsukNumber_le_iff {d m : ℕ} :
    borsukNumber d ≤ m ↔
      ∀ S : Set (EuclideanSpace ℝ (Fin d)), 0 < diam S → SplitsIntoSmaller S m := by
  sorry

/-- 1.5 The vertices of a regular simplex: for `d ≥ 1` the Borsuk number of `ℝᵈ` is at least
`d + 1`. -/
theorem succ_le_borsukNumber {d : ℕ} (hd : 1 ≤ d) : d + 1 ≤ borsukNumber d := by
  sorry

/-- 1.6 Borsuk's theorem on the ball: for `d ≥ 1` the closed unit ball of `ℝᵈ` does not split into
`d` parts of smaller diameter. -/
theorem not_splitsIntoSmaller_closedBall {d : ℕ} (hd : 1 ≤ d) :
    ¬ SplitsIntoSmaller (closedBall (0 : EuclideanSpace ℝ (Fin d)) 1) d := by
  sorry

/-! ## Layer 2: the plane -/

/-- 2.1 Borsuk's theorem in the plane: every set of positive diameter in the plane splits into
three parts of smaller diameter, and three parts are needed, so the Borsuk number of `ℝ²` is
`3`. -/
theorem borsukNumber_two : borsukNumber 2 = 3 := by
  sorry

/-! ## Layer 3: the construction of Kahn and Kalai -/

/-- 3.1 The cut vector of a subset `A` of `{0, …, m - 1}`: the point of the Euclidean space
indexed by the pairs `u < v` whose coordinate at `(u, v)` is `1` when exactly one of `u`, `v`
lies in `A` and `0` otherwise, that is, the indicator of the edge set of the complete bipartite
graph between `A` and its complement. -/
def cutVector {m : ℕ} (A : Finset (Fin m)) :
    EuclideanSpace ℝ {q : Fin m × Fin m // q.1 < q.2} :=
  WithLp.toLp 2 fun q => if (q.1.1 ∈ A ↔ q.1.2 ∈ A) then 0 else 1

/-- 3.2 The Kahn–Kalai set for `p`: the cut vectors of the `(2p - 1)`-element subsets of
`{0, …, 4p - 1}`. -/
def kahnKalaiSet (p : ℕ) : Set (EuclideanSpace ℝ {q : Fin (4 * p) × Fin (4 * p) // q.1 < q.2}) :=
  (fun A => cutVector A) '' {A : Finset (Fin (4 * p)) | #A = 2 * p - 1}

/-- 3.3 The Kahn–Kalai set for `p` has diameter `2p`. -/
theorem diam_kahnKalaiSet (p : ℕ) : diam (kahnKalaiSet p) = 2 * p := by
  sorry

/-- 3.4 For a prime `p`, if the Kahn–Kalai set splits into `m` parts of smaller diameter, then
`C(4p, 2p - 1) ≤ m (C(4p, 0) + C(4p, 1) + ⋯ + C(4p, p - 1))`. -/
theorem choose_le_mul_sum_choose {p m : ℕ} (hp : p.Prime)
    (h : SplitsIntoSmaller (kahnKalaiSet p) m) :
    (4 * p).choose (2 * p - 1) ≤ m * ∑ i ∈ range p, (4 * p).choose i := by
  sorry

/-- 3.5 For a prime `p`, the Borsuk number of `ℝᵈ` with `d = C(4p, 2) - 1` satisfies
`C(4p, 2p - 1) ≤ f(d) (C(4p, 0) + C(4p, 1) + ⋯ + C(4p, p - 1))`. -/
theorem choose_le_borsukNumber_mul {p : ℕ} (hp : p.Prime) :
    (4 * p).choose (2 * p - 1) ≤
      borsukNumber ((4 * p).choose 2 - 1) * ∑ i ∈ range p, (4 * p).choose i := by
  sorry

/-- 3.6 Borsuk's conjecture fails in dimension `1325`: some set of positive diameter in `ℝ¹³²⁵`
needs at least `1663` parts of smaller diameter. -/
theorem le_borsukNumber_1325 : 1663 ≤ borsukNumber 1325 := by
  sorry

/-- 3.7 The theorem of Kahn and Kalai: the Borsuk number grows at least like `c ^ √d` for some
`c > 1`. -/
theorem exists_rpow_sqrt_le_borsukNumber :
    ∃ c : ℝ, 1 < c ∧ ∃ d₀ : ℕ, ∀ d : ℕ, d₀ ≤ d → c ^ Real.sqrt d ≤ (borsukNumber d : ℝ) := by
  sorry

end TauCetiRoadmap.BorsukPartitionProblem
