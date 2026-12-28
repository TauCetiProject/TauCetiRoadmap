import Mathlib
import TauCeti.MeasureTheory.Function.Lp.Dilation
import TauCeti.MeasureTheory.Function.Lp.Translation

/-!
# Splines and multiresolution: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs, together
with the definitions those statements need; every definition has a real body. The README's other
headlines are targets of the same standing, stated in prose. Three of them are prose by choice,
as corollaries of stated theorems: the function form of the Curry–Schoenberg theorem (§3.2),
Schoenberg–Whitney interpolation (§3.3) and uniform convergence of complete splines (§4.3). The
interpolation description `A^γ_q = (E, ℓ_τ(E))_{γ/α,q}` of §7.4 is prose by necessity: the pinned
Mathlib and Tau Ceti have no approximation schemes, approximation quasi-norms, K-functionals or
real interpolation spaces to state it with.

Conventions (README, Conventions). Divided differences are taken on nondecreasing nodes
`x : Fin (n + 1) → ℝ`; a repeated block of nodes uses derivatives (`iteratedDeriv`), which the
headlines only evaluate under `ContDiffOn` on an open set containing the nodes. A knot sequence is
a monotone `t : ℕ → ℝ`; `bSpline t k i` has degree `k` (order `k + 1`) and knots
`t i, …, t (i + k + 1)`, is right-continuous, and uses the convention `x / 0 = 0` of the
Cox–de Boor recurrence. Spline spaces are spaces of tuples of polynomial pieces, so that their
dimension is a `Module.finrank`. Interval smoothness is `ContDiffOn` on the closed interval with
one-sided derivatives `derivWithin`, `iteratedDerivWithin`. Errors of best approximation are
`Metric.infDist`; quantities that can be infinite (coefficient quasi-norms) live in `ℝ≥0∞`.
Wavelets live in `L²(ℝ)` as `MeasureTheory.Lp ℝ 2 volume`, with Tau Ceti's normalized dilation
`Measure.dilateLp` and translation `Measure.translateLp`.

No definition of this file is owned elsewhere: the B-spline recurrence matches the one of the
lean-NASC project (module `NASC/SplinesAndKernels`), and the approximation-space and Besov
objects that the README consumes from its suppliers enter only in prose.

Supplier declarations named in the README are pinned by the `#check` lines below: Mathlib's
`Lagrange.nodalWeight`, `Lagrange.interpolate`, `dslope`, `Polynomial.degreeLE`, `Matrix.det`,
`AbsolutelyContinuousOnInterval`, `Submodule.topologicalClosure`, `HilbertBasis`, `HolderWith`,
`UnconditionalSchauderBasis` and `UnconditionalSchauderBasis.exists_norm_proj_le`, and Tau
Ceti's `MeasureTheory.Measure.dilateLp` and `MeasureTheory.Measure.translateLp`.
-/

#check @Lagrange.nodalWeight
#check @Lagrange.interpolate
#check @dslope
#check @Polynomial.degreeLE
#check @Matrix.det
#check @AbsolutelyContinuousOnInterval
#check @Submodule.topologicalClosure
#check @HilbertBasis
#check @HolderWith
#check @MeasureTheory.Measure.dilateLp
#check @MeasureTheory.Measure.translateLp
#check @UnconditionalSchauderBasis
#check @UnconditionalSchauderBasis.exists_norm_proj_le

noncomputable section

open Polynomial Set Filter Topology MeasureTheory
open scoped BigOperators ENNReal NNReal FourierTransform

namespace TauCetiRoadmap.SplinesAndMultiresolution

attribute [local instance] Classical.propDecidable

/-! ## Layer 1: divided differences -/

/-- 1.1 The divided difference `[x₀, …, xₙ] f` on nondecreasing nodes: `f (x 0)` for one node; on
a block of equal nodes the normalized derivative `f⁽ⁿ⁾(x₀) / n!`; otherwise the quotient of the
divided differences on the last and the first `n` nodes by `xₙ − x₀`. -/
def dividedDifference (f : ℝ → ℝ) : (n : ℕ) → (Fin (n + 1) → ℝ) → ℝ
  | 0, x => f (x 0)
  | n + 1, x =>
    if x 0 = x (Fin.last (n + 1)) then
      iteratedDeriv (n + 1) f (x 0) / (n + 1).factorial
    else
      (dividedDifference f n (Fin.tail x) - dividedDifference f n (Fin.init x)) /
        (x (Fin.last (n + 1)) - x 0)

/-- Check (1.1): one node gives the value. -/
example (f : ℝ → ℝ) (x : Fin 1 → ℝ) :
    dividedDifference f 0 x = f (x 0) := rfl

/-- Check (1.1): the first divided difference is Mathlib's `dslope`. -/
theorem dividedDifference_one_eq_dslope (f : ℝ → ℝ) (a b : ℝ) :
    dividedDifference f 1 ![a, b] = dslope f a b := by
  by_cases h : a = b
  · subst h; simp [dividedDifference, dslope_same]
  · rw [dslope_of_ne f (Ne.symm h), slope_def_field]
    simp [dividedDifference, h, Fin.tail, Fin.init]

/-- 1.2 The explicit formula on distinct nodes. -/
theorem dividedDifference_eq_sum_nodalWeight (f : ℝ → ℝ) (n : ℕ) {x : Fin (n + 1) → ℝ}
    (hx : Function.Injective x) :
    dividedDifference f n x = ∑ i, f (x i) * Lagrange.nodalWeight Finset.univ x i := by
  sorry

/-- 1.2 On distinct nodes the divided difference is the leading coefficient of the Lagrange
interpolant. -/
theorem dividedDifference_eq_coeff_interpolate (f : ℝ → ℝ) (n : ℕ) {x : Fin (n + 1) → ℝ}
    (hx : Function.Injective x) :
    dividedDifference f n x = (Lagrange.interpolate Finset.univ x (fun i => f (x i))).coeff n := by
  sorry

/-- 1.3 On a polynomial of degree at most `n` the divided difference of order `n` is the
coefficient of `Xⁿ`, at all nondecreasing nodes. -/
theorem dividedDifference_polynomial (p : ℝ[X]) (n : ℕ) (hp : p.natDegree ≤ n)
    {x : Fin (n + 1) → ℝ} (hx : Monotone x) :
    dividedDifference (fun y => p.eval y) n x = p.coeff n := by
  sorry

/-- 1.3 The mean value theorem for divided differences. -/
theorem exists_dividedDifference_eq_iteratedDeriv (f : ℝ → ℝ) (n : ℕ) {x : Fin (n + 1) → ℝ}
    (hx : Monotone x) {U : Set ℝ} (hU : IsOpen U) (hxU : Icc (x 0) (x (Fin.last n)) ⊆ U)
    (hf : ContDiffOn ℝ n f U) :
    ∃ ξ ∈ Icc (x 0) (x (Fin.last n)),
      dividedDifference f n x = iteratedDeriv n f ξ / n.factorial := by
  sorry

/-- 1.3 Continuity in the nodes: for `f` of class `C^n` on an open set `U`, the divided
difference is continuous on the nondecreasing tuples with entries in `U`. -/
theorem continuousOn_dividedDifference (f : ℝ → ℝ) (n : ℕ) {U : Set ℝ} (hU : IsOpen U)
    (hf : ContDiffOn ℝ n f U) :
    ContinuousOn (dividedDifference f n) {x | Monotone x ∧ ∀ i, x i ∈ U} := by
  sorry

/-- 1.3 Leibniz's formula for divided differences. -/
theorem dividedDifference_mul (f g : ℝ → ℝ) (n : ℕ) {x : Fin (n + 1) → ℝ} (hx : Monotone x)
    {U : Set ℝ} (hU : IsOpen U) (hxU : Icc (x 0) (x (Fin.last n)) ⊆ U)
    (hf : ContDiffOn ℝ n f U) (hg : ContDiffOn ℝ n g U) :
    dividedDifference (fun y => f y * g y) n x =
      ∑ k : Fin (n + 1),
        dividedDifference f k (fun i : Fin (k + 1) => x (Fin.castLE (Nat.succ_le_of_lt k.isLt) i)) *
          dividedDifference g (n - k)
            (fun i : Fin (n - k + 1) => x ⟨k + i, by have := i.isLt; have := k.isLt; omega⟩) := by
  sorry

/-! ## Layer 2: B-splines -/

/-- 2.1 The normalized B-spline of degree `k` with knots `t i, …, t (i + k + 1)`, by the
Cox–de Boor recurrence (convention `x / 0 = 0`). -/
def bSpline (t : ℕ → ℝ) : ℕ → ℕ → ℝ → ℝ
  | 0, i, x => if t i ≤ x ∧ x < t (i + 1) then 1 else 0
  | k + 1, i, x =>
    (x - t i) / (t (i + k + 1) - t i) * bSpline t k i x +
      (t (i + k + 2) - x) / (t (i + k + 2) - t (i + 1)) * bSpline t k (i + 1) x

/-- Check (2.1): the hat function on the knots `0, 1, 2` takes the value `1/2` at `1/2`. -/
example : bSpline (fun j : ℕ => (j : ℝ)) 1 0 (1 / 2) = 1 / 2 := by
  norm_num [bSpline]

/-- 2.1 The polynomial piece of `bSpline t k i` on the knot interval `[t l, t (l + 1))`, by the
same recurrence with polynomial coefficients. -/
def bSplinePoly (t : ℕ → ℝ) : ℕ → ℕ → ℕ → ℝ[X]
  | 0, i, l => if i = l then 1 else 0
  | k + 1, i, l =>
    C (t (i + k + 1) - t i)⁻¹ * (X - C (t i)) * bSplinePoly t k i l +
      C (t (i + k + 2) - t (i + 1))⁻¹ * (C (t (i + k + 2)) - X) * bSplinePoly t k (i + 1) l

/-- 2.1 `bSpline t k i` is the polynomial `bSplinePoly t k i l`, of degree at most `k`, on each
knot interval. -/
theorem bSpline_eq_eval_bSplinePoly {t : ℕ → ℝ} (ht : Monotone t) (k i l : ℕ) :
    (bSplinePoly t k i l).natDegree ≤ k ∧
      ∀ x ∈ Ico (t l) (t (l + 1)), bSpline t k i x = (bSplinePoly t k i l).eval x := by
  sorry

/-- 2.2 Nonnegativity and local support. -/
theorem bSpline_nonneg_and_eq_zero {t : ℕ → ℝ} (ht : Monotone t) (k i : ℕ) (x : ℝ) :
    0 ≤ bSpline t k i x ∧ (x ∉ Ico (t i) (t (i + k + 1)) → bSpline t k i x = 0) := by
  sorry

/-- 2.2 Positivity inside the support. -/
theorem bSpline_pos {t : ℕ → ℝ} (ht : Monotone t) (k i : ℕ) {x : ℝ}
    (hx : x ∈ Ioo (t i) (t (i + k + 1))) : 0 < bSpline t k i x := by
  sorry

/-- 2.2 Smoothness: at a point that occurs `μ ≤ k` times among the knots of the B-spline, it is
of class `C^{k − μ}`. -/
theorem contDiffAt_bSpline {t : ℕ → ℝ} (ht : Monotone t) (k i : ℕ) {x : ℝ}
    (hμ : ((Finset.range (k + 2)).filter (fun j => t (i + j) = x)).card ≤ k) :
    ContDiffAt ℝ (k - ((Finset.range (k + 2)).filter (fun j => t (i + j) = x)).card : ℕ)
      (bSpline t k i) x := by
  sorry

/-- 2.3 The B-spline is the scaled divided difference of the truncated power, at every point
that is not one of its knots. -/
theorem bSpline_eq_dividedDifference {t : ℕ → ℝ} (ht : Monotone t) (k i : ℕ) {x : ℝ}
    (hx : ∀ j ≤ k + 1, t (i + j) ≠ x) :
    bSpline t k i x = (t (i + k + 1) - t i) *
      dividedDifference (fun y => if x < y then (y - x) ^ k else 0) (k + 1)
        (fun j : Fin (k + 2) => t (i + j)) := by
  sorry

/-- 2.3 The derivative formula. -/
theorem hasDerivAt_bSpline {t : ℕ → ℝ} (ht : Monotone t) (k i : ℕ) {x : ℝ}
    (hx : ∀ j ≤ k + 2, t (i + j) ≠ x) :
    HasDerivAt (bSpline t (k + 1) i)
      ((k + 1) * (bSpline t k i x / (t (i + k + 1) - t i) -
        bSpline t k (i + 1) x / (t (i + k + 2) - t (i + 1)))) x := by
  sorry

/-- 2.3 The Peano kernel of the divided difference is the B-spline. -/
theorem dividedDifference_eq_integral_bSpline {t : ℕ → ℝ} (ht : Monotone t) (n i : ℕ)
    (hne : t i < t (i + n + 1)) (f : ℝ → ℝ) {U : Set ℝ} (hU : IsOpen U)
    (hxU : Icc (t i) (t (i + n + 1)) ⊆ U) (hf : ContDiffOn ℝ (n + 1) f U) :
    dividedDifference f (n + 1) (fun j : Fin (n + 2) => t (i + j)) =
      (∫ y in t i..t (i + n + 1), iteratedDeriv (n + 1) f y * bSpline t n i y) /
        (n.factorial * (t (i + n + 1) - t i)) := by
  sorry

/-- 2.4 Partition of unity. -/
theorem sum_bSpline_eq_one {t : ℕ → ℝ} (ht : Monotone t) {k n : ℕ} {x : ℝ}
    (hx : x ∈ Ico (t k) (t n)) : ∑ i ∈ Finset.range n, bSpline t k i x = 1 := by
  sorry

/-- 2.4 Marsden's identity. -/
theorem marsden_identity {t : ℕ → ℝ} (ht : Monotone t) {k n : ℕ} {x : ℝ}
    (hx : x ∈ Ico (t k) (t n)) (y : ℝ) :
    (y - x) ^ k =
      ∑ i ∈ Finset.range n, (∏ j ∈ Finset.Icc 1 k, (y - t (i + j))) * bSpline t k i x := by
  sorry

/-- 2.4 The de Boor–Fix functional of index `i` at the point `ξ`. -/
def deBoorFix (t : ℕ → ℝ) (k i : ℕ) (ξ : ℝ) (f : ℝ → ℝ) : ℝ :=
  ∑ ν ∈ Finset.range (k + 1),
    (-1) ^ ν * (derivative^[k - ν] (∏ j ∈ Finset.Icc 1 k, (X - C (t (i + j))))).eval ξ *
      iteratedDeriv ν f ξ / k.factorial

/-- Check (2.4): in degree `0` the de Boor–Fix functional is evaluation. -/
example (t : ℕ → ℝ) (i : ℕ) (ξ : ℝ) (f : ℝ → ℝ) :
    deBoorFix t 0 i ξ f = f ξ := by
  simp [deBoorFix]

/-- 2.4 The de Boor–Fix functionals are dual to the B-splines. -/
theorem deBoorFix_bSpline {t : ℕ → ℝ} (ht : Monotone t) (k i j : ℕ) {ξ : ℝ}
    (hξ : ξ ∈ Ioo (t i) (t (i + k + 1))) (hξt : ∀ m, t m ≠ ξ) :
    deBoorFix t k i ξ (bSpline t k j) = if i = j then 1 else 0 := by
  sorry

/-! ## Layer 3: spline spaces -/

/-- 3.1 The `j`-th piece of a tuple of polynomial pieces. -/
abbrev piece (K : ℕ) (j : Fin (K + 1)) : (Fin (K + 1) → ℝ[X]) →ₗ[ℝ] ℝ[X] :=
  LinearMap.proj (R := ℝ) (φ := fun _ : Fin (K + 1) => ℝ[X]) j

/-- 3.1 Splines of degree `n` on the breakpoints `x 0 < ⋯ < x (K + 1)` with multiplicities
`mult`, as tuples of polynomial pieces: each piece has degree at most `n`, and at the interior
breakpoint `x (i + 1)` the two adjacent pieces agree to order `n − mult i`. -/
def splineSpace (n K : ℕ) (x : Fin (K + 2) → ℝ) (mult : Fin K → ℕ) :
    Submodule ℝ (Fin (K + 1) → ℝ[X]) :=
  (⨅ j : Fin (K + 1), (degreeLE ℝ (n : WithBot ℕ)).comap (piece K j)) ⊓
    ⨅ i : Fin K,
      ((Ideal.span {(X - C (x i.succ.castSucc)) ^ (n + 1 - mult i)}).restrictScalars ℝ).comap
        (piece K i.succ - piece K i.castSucc)

/-- 3.1 The dimension of a spline space. -/
theorem finrank_splineSpace (n K : ℕ) (x : Fin (K + 2) → ℝ) (mult : Fin K → ℕ)
    (hmult : ∀ i, mult i ≤ n + 1) :
    Module.finrank ℝ (splineSpace n K x mult) = n + 1 + ∑ i, mult i := by
  sorry

/-- 3.2 The index of the knot interval that carries the piece `j`. -/
def pieceKnot (n K : ℕ) (mult : Fin K → ℕ) (j : Fin (K + 1)) : ℕ :=
  n + ∑ i ∈ Finset.univ.filter (fun i : Fin K => i.val < j.val), mult i

/-- 3.2 The tuple of polynomial pieces of `bSpline t n j` on the breakpoint intervals. -/
def bSplinePieces (t : ℕ → ℝ) (n K : ℕ) (mult : Fin K → ℕ) (j : ℕ) : Fin (K + 1) → ℝ[X] :=
  fun j' => bSplinePoly t n j (pieceKnot n K mult j')

/-- 3.2 An extended partition: `n + 1` knots at or left of `x 0`, each interior breakpoint
repeated according to its multiplicity, then knots at or right of `x (K + 1)`. -/
structure IsExtendedPartition (t : ℕ → ℝ) (n K : ℕ) (x : Fin (K + 2) → ℝ) (mult : Fin K → ℕ) :
    Prop where
  monotone : Monotone t
  left : t n ≤ x 0
  right : x (Fin.last (K + 1)) ≤ t (n + 1 + ∑ i, mult i)
  interior : ∀ i : Fin K, ∀ r < mult i,
    t (pieceKnot n K mult i.castSucc + 1 + r) = x i.succ.castSucc

/-- 3.2 The Curry–Schoenberg theorem. -/
theorem curry_schoenberg {n K : ℕ} {x : Fin (K + 2) → ℝ} {mult : Fin K → ℕ} {t : ℕ → ℝ}
    (hx : StrictMono x) (hmult : ∀ i, mult i ≤ n + 1) (ht : IsExtendedPartition t n K x mult) :
    (∀ j : Fin (n + 1 + ∑ i, mult i), bSplinePieces t n K mult j ∈ splineSpace n K x mult) ∧
      LinearIndependent ℝ (fun j : Fin (n + 1 + ∑ i, mult i) => bSplinePieces t n K mult j) ∧
      Submodule.span ℝ (Set.range fun j : Fin (n + 1 + ∑ i, mult i) =>
        bSplinePieces t n K mult j) = splineSpace n K x mult := by
  sorry

/-- 3.3 The Schoenberg–Whitney theorem. -/
theorem det_bSpline_collocation_ne_zero_iff {t : ℕ → ℝ} (ht : Monotone t) (k N : ℕ)
    {τ : Fin N → ℝ} (hτ : StrictMono τ) :
    (Matrix.of fun r j : Fin N => bSpline t k j (τ r)).det ≠ 0 ↔
      ∀ r : Fin N, bSpline t k r (τ r) ≠ 0 := by
  sorry

/-! ## Layer 4: cubic splines -/

section Cubic

variable {n : ℕ}

/-- 4.1 A cubic spline on the breakpoints `x`: of class `C²` on `[x 0, x n]` and a cubic
polynomial on each `[x i, x (i + 1)]`. -/
def IsCubicSpline (x : Fin (n + 1) → ℝ) (s : ℝ → ℝ) : Prop :=
  ContDiffOn ℝ 2 s (Icc (x 0) (x (Fin.last n))) ∧
    ∀ i : Fin n, ∃ p : ℝ[X], p.natDegree ≤ 3 ∧
      ∀ y ∈ Icc (x i.castSucc) (x i.succ), s y = p.eval y

/-- 4.1 The class `K²[a, b]`: `f'` absolutely continuous and `f''` square integrable. -/
structure IsK2 (a b : ℝ) (f : ℝ → ℝ) : Prop where
  contDiffOn : ContDiffOn ℝ 1 f (Icc a b)
  absolutelyContinuous : AbsolutelyContinuousOnInterval (derivWithin f (Icc a b)) a b
  intervalIntegrable_sq :
    IntervalIntegrable (fun y => deriv (derivWithin f (Icc a b)) y ^ 2) volume a b

/-- 4.1 The bending energy `∫_a^b f''²`. -/
def bendingEnergy (a b : ℝ) (f : ℝ → ℝ) : ℝ :=
  ∫ y in a..b, deriv (derivWithin f (Icc a b)) y ^ 2

/-- 4.1 The three end conditions. -/
inductive EndCondition
  | natural
  | periodic
  | complete (α β : ℝ)

/-- 4.1 The end condition `e` for `s` on `[a, b]`. -/
def EndCondition.Holds (a b : ℝ) (s : ℝ → ℝ) : EndCondition → Prop
  | .natural =>
    iteratedDerivWithin 2 s (Icc a b) a = 0 ∧ iteratedDerivWithin 2 s (Icc a b) b = 0
  | .periodic =>
    derivWithin s (Icc a b) a = derivWithin s (Icc a b) b ∧
      iteratedDerivWithin 2 s (Icc a b) a = iteratedDerivWithin 2 s (Icc a b) b
  | .complete α β => derivWithin s (Icc a b) a = α ∧ derivWithin s (Icc a b) b = β

/-- 4.1 Existence and uniqueness of the interpolating cubic spline under each end condition. -/
theorem existsUnique_cubicSpline {x : Fin (n + 1) → ℝ} (hx : StrictMono x) (hn : 0 < n)
    (y : Fin (n + 1) → ℝ) (e : EndCondition) (hper : e = .periodic → y 0 = y (Fin.last n)) :
    (∃ s, IsCubicSpline x s ∧ (∀ i, s (x i) = y i) ∧ e.Holds (x 0) (x (Fin.last n)) s) ∧
      ∀ s₁ s₂, IsCubicSpline x s₁ → IsCubicSpline x s₂ → (∀ i, s₁ (x i) = y i) →
        (∀ i, s₂ (x i) = y i) → e.Holds (x 0) (x (Fin.last n)) s₁ →
        e.Holds (x 0) (x (Fin.last n)) s₂ → EqOn s₁ s₂ (Icc (x 0) (x (Fin.last n))) := by
  sorry

/-- 4.2 Holladay's identity for a function of `K²` and a cubic spline interpolating it. -/
theorem bendingEnergy_sub_cubicSpline {x : Fin (n + 1) → ℝ} (hx : StrictMono x) {f s : ℝ → ℝ}
    (hf : IsK2 (x 0) (x (Fin.last n)) f) (hs : IsCubicSpline x s)
    (hfs : ∀ i, f (x i) = s (x i)) :
    bendingEnergy (x 0) (x (Fin.last n)) (f - s) =
      bendingEnergy (x 0) (x (Fin.last n)) f - bendingEnergy (x 0) (x (Fin.last n)) s -
        2 * ((derivWithin f (Icc (x 0) (x (Fin.last n))) (x (Fin.last n)) -
              derivWithin s (Icc (x 0) (x (Fin.last n))) (x (Fin.last n))) *
            iteratedDerivWithin 2 s (Icc (x 0) (x (Fin.last n))) (x (Fin.last n)) -
          (derivWithin f (Icc (x 0) (x (Fin.last n))) (x 0) -
              derivWithin s (Icc (x 0) (x (Fin.last n))) (x 0)) *
            iteratedDerivWithin 2 s (Icc (x 0) (x (Fin.last n))) (x 0)) := by
  sorry

/-- 4.2 The minimum-norm property of interpolating cubic splines, with its equality case. -/
theorem bendingEnergy_cubicSpline_le {x : Fin (n + 1) → ℝ} (hx : StrictMono x) {f s : ℝ → ℝ}
    (hf : IsK2 (x 0) (x (Fin.last n)) f) (hs : IsCubicSpline x s)
    (hfs : ∀ i, f (x i) = s (x i))
    (hend : EndCondition.natural.Holds (x 0) (x (Fin.last n)) s ∨
      (EndCondition.periodic.Holds (x 0) (x (Fin.last n)) s ∧
        derivWithin f (Icc (x 0) (x (Fin.last n))) (x 0) =
          derivWithin f (Icc (x 0) (x (Fin.last n))) (x (Fin.last n))) ∨
      (EndCondition.complete (derivWithin f (Icc (x 0) (x (Fin.last n))) (x 0))
        (derivWithin f (Icc (x 0) (x (Fin.last n))) (x (Fin.last n)))).Holds
          (x 0) (x (Fin.last n)) s) :
    bendingEnergy (x 0) (x (Fin.last n)) (f - s) =
        bendingEnergy (x 0) (x (Fin.last n)) f - bendingEnergy (x 0) (x (Fin.last n)) s ∧
      bendingEnergy (x 0) (x (Fin.last n)) s ≤ bendingEnergy (x 0) (x (Fin.last n)) f ∧
      (bendingEnergy (x 0) (x (Fin.last n)) s = bendingEnergy (x 0) (x (Fin.last n)) f ↔
        EqOn f s (Icc (x 0) (x (Fin.last n)))) := by
  sorry

/-- 4.3 The error constants of Hall and Meyer for the complete cubic spline. -/
def hallMeyerConst : ℕ → ℝ
  | 0 => 5 / 384
  | 1 => 1 / 24
  | _ => 3 / 8

/-- 4.3 Error bounds for the complete cubic spline with the constant `2`. -/
theorem completeSpline_error_le_two {x : Fin (n + 1) → ℝ} (hx : StrictMono x) (hn : 0 < n)
    {f s : ℝ → ℝ} {L h K : ℝ}
    (hf : ContDiffOn ℝ 4 f (Icc (x 0) (x (Fin.last n))))
    (hL : ∀ y ∈ Icc (x 0) (x (Fin.last n)),
      |iteratedDerivWithin 4 f (Icc (x 0) (x (Fin.last n))) y| ≤ L)
    (hh : ∀ i : Fin n, x i.succ - x i.castSucc ≤ h)
    (hK : ∀ i : Fin n, h ≤ K * (x i.succ - x i.castSucc))
    (hs : IsCubicSpline x s) (hfs : ∀ i, s (x i) = f (x i))
    (hend : (EndCondition.complete (derivWithin f (Icc (x 0) (x (Fin.last n))) (x 0))
      (derivWithin f (Icc (x 0) (x (Fin.last n))) (x (Fin.last n)))).Holds
        (x 0) (x (Fin.last n)) s) :
    (∀ k ≤ 2, ∀ y ∈ Icc (x 0) (x (Fin.last n)),
      |iteratedDerivWithin k f (Icc (x 0) (x (Fin.last n))) y -
        iteratedDerivWithin k s (Icc (x 0) (x (Fin.last n))) y| ≤ 2 * L * h ^ (4 - k)) ∧
    ∀ i : Fin n, ∀ y ∈ Ioo (x i.castSucc) (x i.succ),
      |iteratedDerivWithin 3 f (Icc (x 0) (x (Fin.last n))) y - iteratedDeriv 3 s y| ≤
        2 * K * L * h := by
  sorry

/-- 4.3 The error bounds of Hall and Meyer for the complete cubic spline. -/
theorem completeSpline_error_le_hallMeyer {x : Fin (n + 1) → ℝ} (hx : StrictMono x) (hn : 0 < n)
    {f s : ℝ → ℝ} {L h K : ℝ}
    (hf : ContDiffOn ℝ 4 f (Icc (x 0) (x (Fin.last n))))
    (hL : ∀ y ∈ Icc (x 0) (x (Fin.last n)),
      |iteratedDerivWithin 4 f (Icc (x 0) (x (Fin.last n))) y| ≤ L)
    (hh : ∀ i : Fin n, x i.succ - x i.castSucc ≤ h)
    (hK : ∀ i : Fin n, h ≤ K * (x i.succ - x i.castSucc))
    (hs : IsCubicSpline x s) (hfs : ∀ i, s (x i) = f (x i))
    (hend : (EndCondition.complete (derivWithin f (Icc (x 0) (x (Fin.last n))) (x 0))
      (derivWithin f (Icc (x 0) (x (Fin.last n))) (x (Fin.last n)))).Holds
        (x 0) (x (Fin.last n)) s) :
    (∀ k ≤ 2, ∀ y ∈ Icc (x 0) (x (Fin.last n)),
      |iteratedDerivWithin k f (Icc (x 0) (x (Fin.last n))) y -
        iteratedDerivWithin k s (Icc (x 0) (x (Fin.last n))) y| ≤
          hallMeyerConst k * L * h ^ (4 - k)) ∧
    ∀ i : Fin n, ∀ y ∈ Ioo (x i.castSucc) (x i.succ),
      |iteratedDerivWithin 3 f (Icc (x 0) (x (Fin.last n))) y - iteratedDeriv 3 s y| ≤
        (K + K⁻¹) / 2 * L * h := by
  sorry

/-- 4.3 The constants `5/384` and `1/24` are optimal: on unit meshes no smaller constant bounds the
error of the function and of its derivative. -/
theorem hallMeyerConst_sharp (k : ℕ) (hk : k ≤ 1) {c : ℝ} (hc : c < hallMeyerConst k) :
    ∃ (m : ℕ) (f s : ℝ → ℝ) (y : ℝ), 0 < m ∧
      ContDiffOn ℝ 4 f (Icc 0 m) ∧
      (∀ z ∈ Icc (0 : ℝ) m, |iteratedDerivWithin 4 f (Icc 0 m) z| ≤ 1) ∧
      IsCubicSpline (fun i : Fin (m + 1) => (i : ℝ)) s ∧ (∀ i : Fin (m + 1), s i = f i) ∧
      (EndCondition.complete (derivWithin f (Icc 0 m) 0) (derivWithin f (Icc 0 m) m)).Holds
        0 m s ∧
      y ∈ Icc (0 : ℝ) m ∧
      c < |iteratedDerivWithin k f (Icc 0 m) y - iteratedDerivWithin k s (Icc 0 m) y| := by
  sorry

end Cubic

/-! ## Layer 5: multiresolution analysis -/

/-- 5.1 The Hilbert space `L²(ℝ)`. -/
abbrev L2R : Type := Lp ℝ 2 (volume : Measure ℝ)

/-- 5.1 The atom `g_{j,k} = 2^{j/2} g(2^j · − k)`: translation by `k`, then the normalized
dilation by `2^{−j}`. -/
def waveletAtom (j k : ℤ) (g : L2R) : L2R :=
  (volume : Measure ℝ).dilateLp ℝ 2 ((2 : ℝ) ^ (-j)) (zpow_pos two_pos _)
    ((volume : Measure ℝ).translateLp 2 (-(k : ℝ)) g)

/-- 5.1 An orthonormal multiresolution analysis of `L²(ℝ)` with scaling function `φ`. -/
structure IsOrthonormalMRA (V : ℤ → Submodule ℝ L2R) (φ : L2R) : Prop where
  le_succ : ∀ j, V j ≤ V (j + 1)
  isClosed : ∀ j, IsClosed (V j : Set L2R)
  dense : (⨆ j, V j).topologicalClosure = ⊤
  iInf_eq_bot : ⨅ j, V j = ⊥
  scale : ∀ j (f : L2R), f ∈ V j ↔ waveletAtom 1 0 f ∈ V (j + 1)
  orthonormal : Orthonormal ℝ (fun k : ℤ => waveletAtom 0 k φ)
  span_eq : (Submodule.span ℝ (Set.range fun k : ℤ => waveletAtom 0 k φ)).topologicalClosure = V 0

/-- 5.2 The refinement mask: `φ = ∑ hₙ φ(2 · − n)`, with the orthogonality relations of the
mask. -/
theorem exists_refinementMask {V : ℤ → Submodule ℝ L2R} {φ : L2R} (hV : IsOrthonormalMRA V φ) :
    ∃ h : ℤ → ℝ, HasSum (fun n : ℤ => (h n / √2) • waveletAtom 1 n φ) φ ∧
      ∀ k : ℤ, HasSum (fun n : ℤ => h n * h (n + 2 * k)) (if k = 0 then 2 else 0) := by
  sorry

/-- 5.2 A compactly supported scaling function has a finite refinement mask. -/
theorem exists_finite_refinementMask {V : ℤ → Submodule ℝ L2R} {φ : L2R}
    (hV : IsOrthonormalMRA V φ) {R : ℝ} (hR : ∀ᵐ y : ℝ, R < |y| → (φ : ℝ → ℝ) y = 0) :
    ∃ h : ℤ → ℝ, {n | h n ≠ 0}.Finite ∧
      HasSum (fun n : ℤ => (h n / √2) • waveletAtom 1 n φ) φ ∧
      ∀ k : ℤ, HasSum (fun n : ℤ => h n * h (n + 2 * k)) (if k = 0 then 2 else 0) := by
  sorry

/-- 5.3 The mother wavelet `ψ = ∑ (−1)ⁿ h_{1−n} φ(2 · − n)` of a mask `h`. -/
def motherWavelet (h : ℤ → ℝ) (φ : L2R) : L2R :=
  ∑' n : ℤ, ((-1 : ℝ) ^ n * h (1 - n) / √2) • waveletAtom 1 n φ

/-- 5.3 The translates of the mother wavelet are an orthonormal basis of the detail space
`V 1 ⊓ (V 0)ᗮ`. -/
theorem orthonormal_motherWavelet {V : ℤ → Submodule ℝ L2R} {φ : L2R} (hV : IsOrthonormalMRA V φ)
    {h : ℤ → ℝ} (hφ : HasSum (fun n : ℤ => (h n / √2) • waveletAtom 1 n φ) φ) :
    Orthonormal ℝ (fun k : ℤ => waveletAtom 0 k (motherWavelet h φ)) ∧
      (Submodule.span ℝ
          (Set.range fun k : ℤ => waveletAtom 0 k (motherWavelet h φ))).topologicalClosure =
        V 1 ⊓ (V 0)ᗮ := by
  sorry

/-- 5.4 The wavelets `ψ_{j,k}` form a Hilbert basis of `L²(ℝ)`. -/
theorem exists_hilbertBasis_wavelet {V : ℤ → Submodule ℝ L2R} {φ : L2R}
    (hV : IsOrthonormalMRA V φ) {h : ℤ → ℝ}
    (hφ : HasSum (fun n : ℤ => (h n / √2) • waveletAtom 1 n φ) φ) :
    ∃ b : HilbertBasis (ℤ × ℤ) ℝ L2R, ∀ jk : ℤ × ℤ,
      b jk = waveletAtom jk.1 jk.2 (motherWavelet h φ) := by
  sorry

/-- 5.4 The scaling functions of level `j₀` with the wavelets of the levels `j ≥ j₀` form a
Hilbert basis of `L²(ℝ)`. -/
theorem exists_hilbertBasis_scaling_wavelet {V : ℤ → Submodule ℝ L2R} {φ : L2R}
    (hV : IsOrthonormalMRA V φ) {h : ℤ → ℝ}
    (hφ : HasSum (fun n : ℤ => (h n / √2) • waveletAtom 1 n φ) φ) (j₀ : ℤ) :
    ∃ b : HilbertBasis (ℤ ⊕ (ℕ × ℤ)) ℝ L2R,
      (∀ k : ℤ, b (.inl k) = waveletAtom j₀ k φ) ∧
        ∀ (m : ℕ) (k : ℤ), b (.inr (m, k)) = waveletAtom (j₀ + m) k (motherWavelet h φ) := by
  sorry

/-! ## Layer 6: Daubechies wavelets -/

/-- 6.1 A Daubechies mask of order `N`: supported in `[0, 2N − 1]`, sum `2`, the orthogonality
relations, and the symbol divisible by `(1 + X)^N`. -/
structure IsDaubechiesMask (N : ℕ) (h : ℤ → ℝ) : Prop where
  support : ∀ n : ℤ, h n ≠ 0 → 0 ≤ n ∧ n ≤ 2 * N - 1
  sum_eq : ∑ n ∈ Finset.Icc (0 : ℤ) (2 * N - 1), h n = 2
  orthogonal : ∀ k : ℤ,
    ∑ n ∈ Finset.Icc (0 : ℤ) (2 * N - 1), h n * h (n + 2 * k) = if k = 0 then 2 else 0
  flat : (X + 1) ^ N ∣ ∑ n ∈ Finset.range (2 * N), C (h n) * X ^ n

/-- 6.1 Daubechies masks exist in every order `N ≥ 1`. -/
theorem exists_isDaubechiesMask {N : ℕ} (hN : 1 ≤ N) : ∃ h, IsDaubechiesMask N h := by
  sorry

/-- 6.2 A Daubechies mask has a refinable function of integral `1` supported in `[0, 2N − 1]`;
it is the scaling function of an orthonormal multiresolution analysis. -/
theorem exists_daubechiesScaling {N : ℕ} {h : ℤ → ℝ} (hh : IsDaubechiesMask N h) :
    ∃ φ : L2R,
      φ = ∑ n ∈ Finset.Icc (0 : ℤ) (2 * N - 1), (h n / √2) • waveletAtom 1 n φ ∧
      (∀ᵐ y : ℝ, y ∉ Icc (0 : ℝ) (2 * N - 1) → (φ : ℝ → ℝ) y = 0) ∧
      ∫ y, (φ : ℝ → ℝ) y = 1 ∧ ∃ V, IsOrthonormalMRA V φ := by
  sorry

/-- 6.2 For a Daubechies mask of order `N` and any `φ` vanishing outside `[0, 2N − 1]`, the
function `motherWavelet h φ` is supported in `[1 − N, N]` and has `N` vanishing moments;
refinability and the normalization of `φ` are not needed. -/
theorem daubechiesWavelet_support_moments {N : ℕ} {h : ℤ → ℝ}
    (hh : IsDaubechiesMask N h) {φ : L2R}
    (hsupp : ∀ᵐ y : ℝ, y ∉ Icc (0 : ℝ) (2 * N - 1) → (φ : ℝ → ℝ) y = 0) :
    (∀ᵐ y : ℝ, y ∉ Icc (1 - (N : ℝ)) N → (motherWavelet h φ : ℝ → ℝ) y = 0) ∧
      ∀ q < N, ∫ y, y ^ q * (motherWavelet h φ : ℝ → ℝ) y = 0 := by
  sorry

/-- 6.3 Fourier decay of the Daubechies scaling function of order `N`, the refinable function
of a Daubechies mask with integral `1`: every exponent below `N (1 − log₂ 3 / 2)`. -/
theorem daubechiesScaling_fourier_decay {N : ℕ} {h : ℤ → ℝ}
    (hh : IsDaubechiesMask N h) {φ : L2R}
    (hφ : φ = ∑ n ∈ Finset.Icc (0 : ℤ) (2 * N - 1), (h n / √2) • waveletAtom 1 n φ)
    (hint : ∫ y, (φ : ℝ → ℝ) y = 1) {s : ℝ} (hs : s < N * (1 - Real.logb 2 3 / 2)) :
    ∃ C : ℝ, ∀ ω : ℝ, ‖𝓕 (fun y : ℝ => ((φ : ℝ → ℝ) y : ℂ)) ω‖ ≤ C * (1 + |ω|) ^ (-s) := by
  sorry

/-- 6.3 Hölder continuity of the Daubechies scaling function of order `N`. -/
theorem daubechiesScaling_holderWith {N : ℕ} {h : ℤ → ℝ}
    (hh : IsDaubechiesMask N h) {φ : L2R}
    (hφ : φ = ∑ n ∈ Finset.Icc (0 : ℤ) (2 * N - 1), (h n / √2) • waveletAtom 1 n φ)
    (hint : ∫ y, (φ : ℝ → ℝ) y = 1) {μ : ℝ≥0} (hμ0 : 0 < μ) (hμ1 : μ < 1)
    (hμ : (μ : ℝ) + 1 < N * (1 - Real.logb 2 3 / 2)) :
    ∃ g : ℝ → ℝ, (φ : ℝ → ℝ) =ᵐ[volume] g ∧ ∃ C : ℝ≥0, HolderWith C μ g := by
  sorry

/-- 6.4 The Daubechies mask of order `1` is the Haar mask `h 0 = h 1 = 1`. -/
theorem isDaubechiesMask_one_iff (h : ℤ → ℝ) :
    IsDaubechiesMask 1 h ↔ h = fun n => if n = 0 ∨ n = 1 then 1 else 0 := by
  sorry

/-- 6.4 A refinable function of the Haar mask with integral `1` is the indicator of `[0, 1)`
almost everywhere. -/
theorem daubechiesScaling_one_eq_indicator {φ : L2R}
    (hφ : φ = ∑ n ∈ Finset.Icc (0 : ℤ) 1, (1 / √2 : ℝ) • waveletAtom 1 n φ)
    (hint : ∫ y, (φ : ℝ → ℝ) y = 1) :
    (φ : ℝ → ℝ) =ᵐ[volume] (Ico (0 : ℝ) 1).indicator 1 := by
  sorry

/-! ## Layer 7: `n`-term approximation from an unconditional basis -/

section NTerm

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {ι : Type*}

/-- 7.1 Temlyakov's `p`-property: a sum over `#Λ` indices with coefficients of modulus at most
(at least) `M` has norm at most (at least) a constant times `M (#Λ)^{1/p}`. -/
def IsTemlyakov (e : ι → E) (p : ℝ) : Prop :=
  ∃ C₁ C₂ : ℝ, 0 < C₁ ∧ ∀ (Λ : Finset ι) (a : ι → ℝ) (M : ℝ),
    ((∀ i ∈ Λ, |a i| ≤ M) → ‖∑ i ∈ Λ, a i • e i‖ ≤ C₂ * M * (Λ.card : ℝ) ^ (1 / p)) ∧
    ((∀ i ∈ Λ, M ≤ |a i|) → C₁ * M * (Λ.card : ℝ) ^ (1 / p) ≤ ‖∑ i ∈ Λ, a i • e i‖)

/-- 7.1 The sums of at most `N` basis terms. -/
def nTermSet (e : ι → E) (N : ℕ) : Set E :=
  {g | ∃ Λ : Finset ι, Λ.card ≤ N ∧ ∃ a : ι → ℝ, g = ∑ i ∈ Λ, a i • e i}

/-- 7.1 The error of best `N`-term approximation. -/
def nTermError (e : ι → E) (N : ℕ) (f : E) : ℝ :=
  Metric.infDist f (nTermSet e N)

/-- 7.1 The `ℓ_τ` quasi-norm of the coefficients, in `ℝ≥0∞`. -/
def coeffNorm (b : UnconditionalSchauderBasis ι ℝ E) (τ : ℝ) (f : E) : ℝ≥0∞ :=
  (∑' i, ‖b.coord i f‖ₑ ^ τ) ^ (1 / τ)

/-- 7.2 Jackson's inequality for `N`-term approximation. -/
theorem nTermError_le_coeffNorm (b : UnconditionalSchauderBasis ι ℝ E)
    {p τ : ℝ} (hT : IsTemlyakov b p) (hτ : 0 < τ) (hτp : τ < p) :
    ∃ C : ℝ≥0, ∀ (f : E) (N : ℕ), 1 ≤ N →
      ENNReal.ofReal (nTermError b N f) ≤
        C * (N : ℝ≥0∞) ^ (-(1 / τ - 1 / p)) * coeffNorm b τ f := by
  sorry

/-- 7.2 Bernstein's inequality for `N`-term approximation. -/
theorem coeffNorm_le_of_mem_nTermSet (b : UnconditionalSchauderBasis ι ℝ E)
    {p τ : ℝ} (hT : IsTemlyakov b p) (hτ : 0 < τ) (hτp : τ < p) :
    ∃ C : ℝ≥0, ∀ N : ℕ, 1 ≤ N → ∀ g ∈ nTermSet b N,
      coeffNorm b τ g ≤ C * (N : ℝ≥0∞) ^ (1 / τ - 1 / p) * ‖g‖ₑ := by
  sorry

/-- 7.3 Thresholding: keeping the `N` largest coefficients is a near-best `N`-term
approximation. -/
theorem norm_sub_threshold_le (b : UnconditionalSchauderBasis ι ℝ E)
    {p : ℝ} (hT : IsTemlyakov b p) :
    ∃ C : ℝ, ∀ (f : E) (Λ : Finset ι), (∀ i ∈ Λ, ∀ j ∉ Λ, |b.coord j f| ≤ |b.coord i f|) →
      ‖f - ∑ i ∈ Λ, b.coord i f • b i‖ ≤ C * nTermError b Λ.card f := by
  sorry

/-- 7.3 The lower estimate: the `2N`-th largest coefficient is at most a constant times
`N^{−1/p} σ_N(f)`. -/
theorem coeff_le_nTermError (b : UnconditionalSchauderBasis ι ℝ E)
    {p : ℝ} (hT : IsTemlyakov b p) :
    ∃ C : ℝ, ∀ (f : E) (N : ℕ) (Λ : Finset ι) (M : ℝ), Λ.card = 2 * N →
      (∀ i ∈ Λ, M ≤ |b.coord i f|) → (N : ℝ) ^ (1 / p) * M ≤ C * nTermError b N f := by
  sorry

/-- 7.4 The `ℓ_τ` coefficient quasi-norm is equivalent to the dyadic approximation quasi-norm of
order `α = 1/τ − 1/p` and fine index `τ`. -/
theorem coeffNorm_equiv_dyadic (b : UnconditionalSchauderBasis ι ℝ E)
    {p τ : ℝ} (hT : IsTemlyakov b p) (hτ : 0 < τ) (hτp : τ < p) :
    ∃ C : ℝ≥0, ∀ f : E,
      coeffNorm b τ f ≤ C * (‖f‖ₑ + (∑' j : ℕ, ((2 : ℝ≥0∞) ^ ((j : ℝ) * (1 / τ - 1 / p)) *
        ENNReal.ofReal (nTermError b (2 ^ j) f)) ^ τ) ^ (1 / τ)) ∧
      ‖f‖ₑ + (∑' j : ℕ, ((2 : ℝ≥0∞) ^ ((j : ℝ) * (1 / τ - 1 / p)) *
        ENNReal.ofReal (nTermError b (2 ^ j) f)) ^ τ) ^ (1 / τ) ≤ C * coeffNorm b τ f := by
  sorry

end NTerm

end TauCetiRoadmap.SplinesAndMultiresolution
