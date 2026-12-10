import Mathlib.Data.Int.Interval
import Mathlib.Data.Finset.Sort
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Logic.Function.Iterate
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega
import TauCeti.Combinatorics.Additive.Sidon.Basic
import TauCeti.Combinatorics.Additive.Sidon.Singer
import TauCeti.Combinatorics.Additive.Sidon.SidonNumber

/-!
# Golomb rulers and planar gap certificates: suggested interfaces

**The roadmap is `README.md`, which is definitive.** This file only checks that its proposed
mathematical interfaces can be stated at the repository pins. The 96 admitted targets are a
research programme, not a proof of those targets and not a solution of Erdős #30. Every
definition has a body; `sorry` occurs only at roadmap targets. Numerical statements are narrow
finite examples in the scopes documented by the roadmap.

Linear rulers use ordered integer marks and noncyclic windows. Cyclic planar difference sets use
oriented `ZMod` arcs. In particular, Layer 3 assumes invariance directly and does not silently
import the Hall multiplier theorem from Layer 2.
-/

noncomputable section

open Finset Filter Asymptotics
open scoped BigOperators

namespace TauCetiRoadmap.GolombRulersAndPlanarGapCertificates

/-! ## Layer 1: ordered rulers and the exact linear window ledger -/

/-! ### 1.1 Ordered Golomb rulers -/

/-- A ruler with `k` gaps, hence `k + 1` ordered integer marks. -/
structure OrderedRuler (k : ℕ) where
  mark : Fin (k + 1) → ℤ
  strictMono : StrictMono mark

namespace OrderedRuler

variable {k : ℕ} (x : OrderedRuler k)

/-- The oriented distance between two positions in an ordered ruler. -/
def distance (i j : Fin (k + 1)) : ℤ := x.mark j - x.mark i

/-- The diameter of an ordered ruler, with no cyclic reduction. -/
def diameter : ℤ := x.mark (Fin.last k) - x.mark 0

/-- The finite set of marks, used to connect ordered rulers to the Sidon API. -/
def marks : Finset ℤ := Finset.univ.image x.mark

end OrderedRuler

/-- Distinct increasing pairs of marks have distinct positive distances. -/
def IsGolomb {k : ℕ} (x : OrderedRuler k) : Prop :=
  ∀ i j i' j' : Fin (k + 1), i < j → i' < j' →
    x.distance i j = x.distance i' j' → (i, j) = (i', j')

/-- Least integer diameter among normalized rulers with `k` gaps; `0` if the set is empty. -/
def leastRulerDiameter (k : ℕ) : ℕ :=
  sInf {d : ℕ | ∃ x : OrderedRuler k, IsGolomb x ∧ x.mark 0 = 0 ∧ x.diameter = d}

/-- Target 1.1.1: ordered Golomb rulers induce the existing `Finset.IsSidon` predicate. -/
theorem isSidon_marks_of_isGolomb {k : ℕ} {x : OrderedRuler k} (hx : IsGolomb x) :
    x.marks.IsSidon := by
  sorry

/-- Target 1.1.2: a finite integer Sidon set has an ordered Golomb enumeration. -/
theorem exists_orderedRuler_isGolomb {A : Finset ℤ} (hA : A.IsSidon) (hnon : A.Nonempty) :
    ∃ x : OrderedRuler (A.card - 1), IsGolomb x ∧ x.marks = A := by
  sorry

/-- Target 1.1.3: the existing `sidonNumber` asymptotic and the bridge give diameter `n²`. -/
theorem leastRulerDiameter_isEquivalent_sq :
    (fun n : ℕ => (leastRulerDiameter n : ℝ)) ~[atTop] fun n : ℕ => (n : ℝ) ^ 2 := by
  sorry

/-- Target 1.1.4: the least-diameter search is attained, with the left mark normalized to zero. -/
theorem leastRulerDiameter_spec (k : ℕ) :
    ∃ x : OrderedRuler k, IsGolomb x ∧ x.mark 0 = 0 ∧
      x.diameter = leastRulerDiameter k := by
  sorry

/-- Target 1.1.5: every normalized Golomb ruler obeys the least-diameter bound. -/
theorem leastRulerDiameter_le {k : ℕ} {x : OrderedRuler k} (hx : IsGolomb x)
    (hx0 : x.mark 0 = 0) : leastRulerDiameter k ≤ x.diameter.toNat := by
  sorry

/-- Target 1.1.6: the finite-size/inversion bridge, with `N` consecutive sites. -/
theorem sidonNumber_leastRulerDiameter_bridge {N k : ℕ} (hN : 0 < N) :
    k + 1 ≤ TauCeti.sidonNumber N ↔ leastRulerDiameter k ≤ N - 1 := by
  sorry

/-- Target 1.1.7: translation of a Golomb ruler preserves Golombness and diameter. -/
theorem isGolomb_translate {k : ℕ} (x : OrderedRuler k) (a : ℤ) (hx : IsGolomb x) :
    IsGolomb ⟨fun i => x.mark i + a, x.strictMono.add_const a⟩ ∧ x.diameter =
      (⟨fun i => x.mark i + a, x.strictMono.add_const a⟩ : OrderedRuler k).diameter := by
  sorry

/-- Target 1.1.8: an ordered `k`-gap Golomb ruler has exactly `Nat.choose (k+1) 2` distances. -/
theorem card_distance_image_of_isGolomb {k : ℕ} {x : OrderedRuler k} (hx : IsGolomb x) :
    (((Finset.univ : Finset (Fin (k + 1) × Fin (k + 1))).filter
      (fun p => p.1 < p.2)).image (fun p => x.distance p.1 p.2) |>.card) =
        (k + 1).choose 2 := by
  sorry

/-! ### 1.2 Linear windows and lag counts -/

/-- A linear window of `u` sites: `Icc t (t + u - 1)`, never an arc modulo `N`. -/
def linearWindow (u : ℕ) (t : ℤ) : Finset ℤ := Finset.Icc t (t + (u : ℤ) - 1)

/-- All starts meeting `{0, …, N-1}`: `-(u-1), …, N-1`. -/
def windowStarts (N u : ℕ) : Finset ℤ := Finset.Icc (-((u : ℤ) - 1)) ((N : ℤ) - 1)

/-- Starts of windows entirely contained in `{0, …, N-1}`. -/
def interiorStarts (N u : ℕ) : Finset ℤ := Finset.Icc 0 ((N : ℤ) - u)

/-- Edge starts are the remaining starts, not a cyclic wrap-around. -/
def edgeStarts (N u : ℕ) : Finset ℤ := windowStarts N u \ interiorStarts N u

/-- Number of marks in the window at `t`. -/
def windowCount (A : Finset ℤ) (u : ℕ) (t : ℤ) : ℕ := (A ∩ linearWindow u t).card

/-- Positive lags shorter than the window length. -/
def shortLags (u : ℕ) : Finset ℤ := Finset.Icc 1 ((u : ℤ) - 1)

/-- Number of ordered pairs `(x,x+d)` in `A`. -/
def lagCount (A : Finset ℤ) (d : ℤ) : ℕ := (A.filter (fun x => x + d ∈ A)).card

/-- Mean window count, `k*u/(N+u-1)`. -/
def windowMean (A : Finset ℤ) (N u : ℕ) : ℚ :=
  (A.card : ℚ) * u / ((N : ℚ) + u - 1)

/-- The pair weight `P(u)`. -/
def usedLagWeight (A : Finset ℤ) (u : ℕ) : ℚ :=
  ∑ d ∈ shortLags u, (((u : ℤ) - d : ℤ) : ℚ) * (lagCount A d : ℚ)

/-- The signed lag deficit `Δ(u)`; Sidonness later makes every `1-r(d)` nonnegative. -/
def shortLagDeficit (A : Finset ℤ) (u : ℕ) : ℚ :=
  ∑ d ∈ shortLags u, (((u : ℤ) - d : ℤ) : ℚ) * (1 - (lagCount A d : ℚ))

/-- Variance over a specified set of starts, always about the global mean. -/
def windowVarianceOn (s : Finset ℤ) (A : Finset ℤ) (N u : ℕ) : ℚ :=
  ∑ t ∈ s, ((windowCount A u t : ℚ) - windowMean A N u) ^ 2

/-- Variance over all starts. -/
def windowVariance (A : Finset ℤ) (N u : ℕ) : ℚ := windowVarianceOn (windowStarts N u) A N u

/-- Target 1.2.1: a positive-length linear window has exactly `u` sites. -/
theorem card_linearWindow {u : ℕ} (hu : 0 < u) (t : ℤ) : (linearWindow u t).card = u := by
  sorry

/-- Target 1.2.2: there are `N+u-1` starts in the stated nondegenerate range. -/
theorem card_windowStarts {N u : ℕ} (hNu : 1 ≤ N + u) :
    (windowStarts N u).card = N + u - 1 := by
  sorry

/-- Target 1.2.3: the interior and edge start counts have their exact noncyclic values. -/
theorem card_interiorStarts_and_edgeStarts {N u : ℕ} (hu : 0 < u) (huN : u ≤ N) :
    (interiorStarts N u).card = N - u + 1 ∧ (edgeStarts N u).card = 2 * (u - 1) := by
  sorry

/-- Target 1.2.4: each of the `k` marks occurs in exactly `u` starts. -/
theorem sum_windowCount {A : Finset ℤ} {N u : ℕ}
    (hA : A ⊆ Finset.Icc 0 ((N : ℤ) - 1)) :
    ∑ t ∈ windowStarts N u, (windowCount A u t : ℚ) = A.card * u := by
  sorry

/-- Target 1.2.5: the second window moment is `k*u+2P(u)`. -/
theorem sum_windowCount_sq {A : Finset ℤ} {N u : ℕ}
    (hA : A ⊆ Finset.Icc 0 ((N : ℤ) - 1)) :
    ∑ t ∈ windowStarts N u, (windowCount A u t : ℚ) ^ 2 =
      A.card * u + 2 * usedLagWeight A u := by
  sorry

/-- Target 1.2.6: Sidon sets have at most one supplier of every nonzero lag. -/
theorem lagCount_le_one_of_isSidon {A : Finset ℤ} (hA : A.IsSidon) {d : ℤ} (hd : d ≠ 0) :
    lagCount A d ≤ 1 := by
  sorry

/-- Target 1.2.7: in a Sidon set, used and missing short lags give the triangular budget. -/
theorem usedLagWeight_add_shortLagDeficit {A : Finset ℤ} (hA : A.IsSidon) (u : ℕ) :
    usedLagWeight A u + shortLagDeficit A u = (u : ℚ) * (u - 1) / 2 := by
  sorry

/-- Target 1.2.8: variance splits and has its exact second-moment formula. -/
theorem windowVariance_split {A : Finset ℤ} {N u : ℕ} (hu : 0 < u) (huN : u ≤ N)
    (hA : A ⊆ Finset.Icc 0 ((N : ℤ) - 1)) :
    (windowVarianceOn (edgeStarts N u) A N u +
        windowVarianceOn (interiorStarts N u) A N u = windowVariance A N u) ∧
      windowVariance A N u = A.card * u + 2 * usedLagWeight A u -
        ((A.card : ℚ) * u) ^ 2 / ((N : ℚ) + u - 1) := by
  sorry

/-! ### 1.3 The concrete exact ledger -/

/-- `BOUND(u)`, with `T=N+u-1` implicit in the expression. -/
def BOUND (N u k : ℕ) : ℚ :=
  ((u : ℚ) - 1) ^ 2 / u - (N : ℚ) / u + k * ((N : ℚ) + u - 1) / u

/-- `EDGE(u) = T*V_edge/u²`. -/
def EDGE (A : Finset ℤ) (N u : ℕ) : ℚ :=
  ((N : ℚ) + u - 1) * windowVarianceOn (edgeStarts N u) A N u / (u : ℚ) ^ 2

/-- `LAG(u) = 2*T*Δ(u)/u²`. -/
def LAG (A : Finset ℤ) (N u : ℕ) : ℚ :=
  2 * ((N : ℚ) + u - 1) * shortLagDeficit A u / (u : ℚ) ^ 2

/-- `INTERIOR(u) = T*V_int/u²`. -/
def INTERIOR (A : Finset ℤ) (N u : ℕ) : ℚ :=
  ((N : ℚ) + u - 1) * windowVarianceOn (interiorStarts N u) A N u / (u : ℚ) ^ 2

/-- Target 1.3.1: the exact concrete ledger `k²-N=BOUND-EDGE-LAG-INTERIOR`. -/
theorem window_ledger_identity {A : Finset ℤ} {N u : ℕ} (hu : 0 < u) (huN : u ≤ N)
    (hA : A ⊆ Finset.Icc 0 ((N : ℤ) - 1)) (hSidon : A.IsSidon) :
    (A.card : ℚ) ^ 2 - N = BOUND N u A.card - EDGE A N u - LAG A N u - INTERIOR A N u := by
  sorry

/-- Target 1.3.2: the edge variance term is nonnegative. -/
theorem EDGE_nonneg (A : Finset ℤ) (N u : ℕ) (hu : 0 < u) (hN : 0 < N) : 0 ≤ EDGE A N u := by
  sorry

/-- Target 1.3.3: Sidonness makes the lag term nonnegative. -/
theorem LAG_nonneg {A : Finset ℤ} (N u : ℕ) (hu : 0 < u) (hN : 0 < N)
    (hSidon : A.IsSidon) : 0 ≤ LAG A N u := by
  sorry

/-- Target 1.3.4: the interior variance term is nonnegative. -/
theorem INTERIOR_nonneg (A : Finset ℤ) (N u : ℕ) (hu : 0 < u) (hN : 0 < N) :
    0 ≤ INTERIOR A N u := by
  sorry

/-- Target 1.3.5: dropping the three nonnegative terms yields the window bound. -/
theorem card_sq_sub_le_BOUND {A : Finset ℤ} {N u : ℕ} (hu : 0 < u) (huN : u ≤ N)
    (hA : A ⊆ Finset.Icc 0 ((N : ℤ) - 1)) (hSidon : A.IsSidon) :
    (A.card : ℚ) ^ 2 - N ≤ BOUND N u A.card := by
  sorry

/-- Target 1.3.6: a lower bound on `EDGE+LAG` at a window survives in the estimate. -/
theorem card_sq_sub_le_of_EDGE_add_LAG_ge {A : Finset ℤ} {N u : ℕ} (θ : ℚ)
    (hu : 0 < u) (huN : u ≤ N) (hA : A ⊆ Finset.Icc 0 ((N : ℤ) - 1))
    (hSidon : A.IsSidon) (hθ : θ * u ≤ EDGE A N u + LAG A N u) :
    (A.card : ℚ) ^ 2 - N ≤ BOUND N u A.card - θ * u := by
  sorry

/-- Target 1.3.7: the small `{0,1,4}` ledger instance, with `N=5,u=2,T=6`. -/
theorem window_ledger_014 : ({0, 1, 4} : Finset ℤ).card ^ 2 - 5 =
    BOUND 5 2 3 -
      ((6 : ℚ) * windowVarianceOn (edgeStarts 5 2) {0, 1, 4} 5 2 / 2 ^ 2) -
      ((12 : ℚ) * shortLagDeficit {0, 1, 4} 2 / 2 ^ 2) -
      ((6 : ℚ) * (2 : ℚ) / 2 ^ 2) := by
  sorry

/-- Target 1.3.8: the same small set has the pair moments `Σa=6`, `Σa²=8`, and `Δ=0`. -/
theorem window_014_moments :
    (∑ t ∈ windowStarts 5 2, (windowCount {0, 1, 4} 2 t : ℚ)) = 6 ∧
      (∑ t ∈ windowStarts 5 2, (windowCount {0, 1, 4} 2 t : ℚ) ^ 2) = 8 ∧
      shortLagDeficit {0, 1, 4} 2 = 0 := by
  sorry

/-- A separate window-arithmetic check: `611` is not an inventory cap. -/
example : 81 * 611 ^ 3 < (8 * 131 ^ 2 - 8 * 131 + 2) ^ 2 := by norm_num

/-- The planar modulus is always nonzero, including at order zero. -/
instance neZero_planarModulus (q : ℕ) : NeZero (q ^ 2 + q + 1) := ⟨by omega⟩

/-! ## Layer 2: general cyclic planar difference sets, gaps, cuts and multipliers -/

/-! ### 2.1 Oriented gaps -/

/-- A planar perfect difference set, stated independently of any Singer construction. -/
def IsCyclicPlanar (q : ℕ) (D : Finset (ZMod (q ^ 2 + q + 1))) : Prop :=
  D.card = q + 1 ∧ ∀ g : ZMod (q ^ 2 + q + 1), g ≠ 0 →
    ∃! p : ZMod (q ^ 2 + q + 1) × ZMod (q ^ 2 + q + 1),
      p.1 ∈ D ∧ p.2 ∈ D ∧ p.1 - p.2 = g

section Cyclic

variable {v : ℕ} [NeZero v]

/-- Forward modular distance from `x` to `y`, in `{0, …, v-1}`. -/
def cyclicDistance (x y : ZMod v) : ℕ := (y - x).val

/-- The open clockwise arc from `x` to `x+d`. -/
def cyclicInterior (x d : ZMod v) : Finset (ZMod v) :=
  Finset.univ.filter fun z => 0 < (z - x).val ∧ (z - x).val < d.val

/-- `(x,x+d)` is an oriented gap: both endpoints are marks and no mark is strictly inside. -/
def IsOrientedGap (D : Finset (ZMod v)) (x d : ZMod v) : Prop :=
  x ∈ D ∧ x + d ∈ D ∧ d ≠ 0 ∧ ∀ z ∈ D, z ∉ cyclicInterior x d

/-- All oriented gaps, retaining their start and ordered length. -/
def orientedGaps (D : Finset (ZMod v)) : Finset (ZMod v × ZMod v) := by
  classical
  exact (D ×ˢ Finset.univ).filter fun xd => IsOrientedGap D xd.1 xd.2

/-- The gap-length inventory; multiplicities, if any, are forgotten. -/
def gapInventory (D : Finset (ZMod v)) : Finset ℕ := (orientedGaps D).image fun xd => xd.2.val

/-- Successor of a mark, using the empty-gap fallback `x` when there is no outgoing gap. -/
def nextMark (D : Finset (ZMod v)) (x : ZMod v) : ZMod v := by
  classical
  exact if h : ∃ d, IsOrientedGap D x d then x + Classical.choose h else x

/-- Oriented sum of `w` consecutive gaps starting at `x`, represented by its two endpoints. -/
def orientedBlockSum (D : Finset (ZMod v)) (w : ℕ) (x : ZMod v) : ℕ :=
  cyclicDistance x (Nat.iterate (nextMark D) w x)

/-- Sum of oriented gap lengths, before forgetting multiplicities. -/
def gapLengthSum (D : Finset (ZMod v)) : ℕ := ∑ xd ∈ orientedGaps D, xd.2.val

/-- Largest oriented gap length, with `0` for the empty gap collection. -/
def largestGap (D : Finset (ZMod v)) : ℕ := (orientedGaps D).sup fun xd => xd.2.val

/-- Multiplication of all residues by `p`. -/
def dilate (p : ℕ) (D : Finset (ZMod v)) : Finset (ZMod v) := D.image fun x => (p : ZMod v) * x

/-- Translation of all residues by `b`. -/
def translate (b : ZMod v) (D : Finset (ZMod v)) : Finset (ZMod v) := D.image fun x => x + b

/-- The explicit common Hall center `c = -q * ∑D`. -/
def planarCenter (q : ℕ) (D : Finset (ZMod (q ^ 2 + q + 1))) : ZMod (q ^ 2 + q + 1) :=
  -(q : ZMod (q ^ 2 + q + 1)) * ∑ x ∈ D, x

/-- The translate `D-c`, centered by the explicit formula above. -/
def centeredPlanarSet (q : ℕ) (D : Finset (ZMod (q ^ 2 + q + 1))) :
    Finset (ZMod (q ^ 2 + q + 1)) := translate (-planarCenter q D) D

/-- Cut at the far endpoint of a gap and take ordinary integer representatives. -/
def cutAt (D : Finset (ZMod v)) (x d : ZMod v) : Finset ℤ :=
  D.image fun z => ((z - (x + d)).val : ℤ)

/-- Positive ordinary differences of a finite integer set. -/
def positiveDifferences (A : Finset ℤ) : Finset ℕ := by
  classical
  exact ((A ×ˢ A).filter fun p => p.1 < p.2).image fun p => (p.2 - p.1).toNat

/-- Least missing positive difference; `0` if there is no missing positive integer. -/
def leastMissingPositiveDifference (A : Finset ℤ) : ℕ :=
  sInf {r : ℕ | 0 < r ∧ r ∉ positiveDifferences A}

end Cyclic

/-- Target 2.1.1: planarity is the existing Sidon property with equality in the difference count. -/
theorem isCyclicPlanar_iff {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) :
    IsCyclicPlanar q D ↔ D.IsSidon ∧ D.card = q + 1 := by
  sorry

/-- Target 2.1.2: every mark starts exactly one oriented gap in a nonempty planar set. -/
theorem card_orientedGaps_of_isCyclicPlanar {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D) :
    (orientedGaps D).card = q + 1 := by
  sorry

/-- Target 2.1.3: oriented gap lengths of a planar set are pairwise distinct. -/
theorem card_gapInventory_of_isCyclicPlanar {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D) :
    (gapInventory D).card = q + 1 := by
  sorry

/-- Target 2.1.4: oriented gaps tile the whole circumference. -/
theorem gapLengthSum_of_isCyclicPlanar {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D) :
    gapLengthSum D = q ^ 2 + q + 1 := by
  sorry

/-- Target 2.1.5: every mark has its oriented successor and a positive gap length. -/
theorem nextMark_spec {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 2 ≤ q) (hD : IsCyclicPlanar q D) {x : ZMod (q ^ 2 + q + 1)} (hx : x ∈ D) :
    IsOrientedGap D x (nextMark D x - x) ∧ 0 < (nextMark D x - x).val ∧
      (nextMark D x - x).val < q ^ 2 + q + 1 := by
  sorry

/-- Target 2.1.6: every proper block width gives positive pairwise-distinct oriented sums. -/
theorem orientedBlockSum_pos_and_injOn {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 2 ≤ q) (hD : IsCyclicPlanar q D) {w : ℕ} (hw : 1 ≤ w) (hwq : w ≤ q) :
    (∀ x ∈ D, 0 < orientedBlockSum D w x) ∧ Set.InjOn (fun x => orientedBlockSum D w x) D := by
  sorry

/-- Target 2.1.7: block sums, the largest gap, and the elementary triangular envelope. -/
theorem sum_orientedBlockSum_and_largestGap {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 2 ≤ q) (hD : IsCyclicPlanar q D)
    {w : ℕ} (hw : 1 ≤ w) (hwq : w ≤ q) :
    (∑ x ∈ D, orientedBlockSum D w x) = w * (q ^ 2 + q + 1) ∧
      (∃ x d, IsOrientedGap D x d ∧ d.val = largestGap D) ∧
      ∀ I : Finset ℕ, I.Nonempty → (∀ x ∈ I, 0 < x) →
        (I.sum id) + I.card * (I.card - 1) / 2 ≤ I.card * I.sup id := by
  sorry

/-- Target 2.1.8: scoped exhaustive all-planar minima at orders `32,64,81,128`. -/
theorem planar_census_examples_scoped :
    ((∀ D : Finset (ZMod (32 ^ 2 + 32 + 1)), IsCyclicPlanar 32 D → 76 ≤ largestGap D) ∧
      ∃ D : Finset (ZMod (32 ^ 2 + 32 + 1)), IsCyclicPlanar 32 D ∧ largestGap D = 76) ∧
    ((∀ D : Finset (ZMod (64 ^ 2 + 64 + 1)), IsCyclicPlanar 64 D → 185 ≤ largestGap D) ∧
      ∃ D : Finset (ZMod (64 ^ 2 + 64 + 1)), IsCyclicPlanar 64 D ∧ largestGap D = 185) ∧
    ((∀ D : Finset (ZMod (81 ^ 2 + 81 + 1)), IsCyclicPlanar 81 D → 245 ≤ largestGap D) ∧
      ∃ D : Finset (ZMod (81 ^ 2 + 81 + 1)), IsCyclicPlanar 81 D ∧ largestGap D = 245) ∧
    ((∀ D : Finset (ZMod (128 ^ 2 + 128 + 1)), IsCyclicPlanar 128 D → 464 ≤ largestGap D) ∧
      ∃ D : Finset (ZMod (128 ^ 2 + 128 + 1)), IsCyclicPlanar 128 D ∧ largestGap D = 464) := by
  sorry

/-! ### 2.2 Cuts as linear Sidon rulers -/

/-- Target 2.2.1: cutting and taking representatives preserves the number of marks. -/
theorem card_cutAt_of_isCyclicPlanar {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    {x d : ZMod (q ^ 2 + q + 1)} (hg : IsOrientedGap D x d) :
    (cutAt D x d).card = q + 1 := by
  sorry

/-- Target 2.2.2: the integer representatives after a cut form a Sidon ruler. -/
theorem isSidon_cutAt_of_isCyclicPlanar {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    {x d : ZMod (q ^ 2 + q + 1)} (hg : IsOrientedGap D x d) :
    (cutAt D x d).IsSidon := by
  sorry

/-- Target 2.2.3: all cut marks lie in the integer interval `[0,v-G]`. -/
theorem cutAt_subset_Icc {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D x d) :
    cutAt D x d ⊆ Finset.Icc 0 (((q ^ 2 + q + 1 : ℕ) : ℤ) - d.val) := by
  sorry

/-- Target 2.2.4: the cut is anchored at both endpoints `0` and `v-G`. -/
theorem cutAt_endpoints {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D x d) :
    0 ∈ cutAt D x d ∧ (((q ^ 2 + q + 1 : ℕ) : ℤ) - d.val) ∈ cutAt D x d := by
  sorry

/-- Target 2.2.5: hence the cut occupies exactly `N=v-G+1` consecutive sites. -/
theorem cutAt_diameter_sites {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D x d) :
    ∃ E : OrderedRuler q, IsGolomb E ∧ E.mark 0 = 0 ∧ E.marks = cutAt D x d ∧
      E.diameter = (q ^ 2 + q + 1 : ℤ) - d.val := by
  sorry

/-- Target 2.2.6: the algebraic excess identity `k²-N=q+G-1`. -/
theorem cutAt_excess_identity {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D x d) :
    ((q : ℤ) + 1) ^ 2 - ((q ^ 2 + q + 1 : ℤ) - d.val + 1) = q + d.val - 1 := by
  sorry

/-- Target 2.2.7: the cut gap itself is not an ordinary difference of the cut ruler. -/
theorem cutGap_not_mem_differences {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D x d) : d.val ∉ positiveDifferences (cutAt D x d) := by
  sorry

/-- Target 2.2.8: every smaller length occurs, so the least missing positive difference is `g`. -/
theorem mex_differences_cutAtGap {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D x d) : leastMissingPositiveDifference (cutAt D x d) = d.val := by
  sorry

/-! ### 2.3 Hall multipliers and one explicit common center -/

/-- Target 2.3.1: every prime divisor of the order is a numerical multiplier up to translation. -/
theorem exists_translate_dilate_prime_of_dvd {q p : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    (hp : p.Prime) (hpq : p ∣ q) : ∃ b, dilate p D = translate b D := by
  sorry

/-- Target 2.3.2: the explicit centered translate has zero sum. -/
theorem sum_centeredPlanarSet {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) : ∑ x ∈ centeredPlanarSet q D, x = 0 := by
  sorry

/-- Target 2.3.3: all the Hall translations are determined by that same center. -/
theorem dilate_eq_translate_center {q p : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) (hp : p.Prime) (hpq : p ∣ q) :
    dilate p D = translate (((p : ZMod (q ^ 2 + q + 1)) - 1) * planarCenter q D) D := by
  sorry

/-- Target 2.3.4: after centering, every prime `p|q` fixes the set exactly. -/
theorem dilate_centeredPlanarSet {q p : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) (hp : p.Prime) (hpq : p ∣ q) :
    dilate p (centeredPlanarSet q D) = centeredPlanarSet q D := by
  sorry

/-- Target 2.3.5: centering is a translation, so it preserves planarity. -/
theorem isCyclicPlanar_centeredPlanarSet {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D) :
    IsCyclicPlanar q (centeredPlanarSet q D) := by
  sorry

/-- Target 2.3.6: iterating a centered prime multiplier gives the prime-power action. -/
theorem dilate_primePow_centeredPlanarSet {q p e : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : q = p ^ e) (he : 0 < e)
    (hD : IsCyclicPlanar q D) (hp : p.Prime) :
    dilate (p ^ e) (centeredPlanarSet q D) = centeredPlanarSet q D := by
  sorry

/-- Target 2.3.7: translation preserves oriented gaps and their lengths. -/
theorem orientedGaps_centeredPlanarSet {q : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {x d : ZMod (q ^ 2 + q + 1)} :
    IsOrientedGap D x d ↔
      IsOrientedGap (centeredPlanarSet q D) (x - planarCenter q D) d := by
  sorry

/-- Target 2.3.8: a zero-sum multiplier-fixed translate is the explicit centered translate. -/
theorem eq_centeredPlanarSet_of_zero_sum_of_dilate {q p : ℕ}
    {D E : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    (hp : p.Prime) (hpq : p ∣ q) (hE : ∃ b, E = translate b D)
    (hsum : ∑ x ∈ E, x = 0) (hfix : dilate p E = E) : E = centeredPlanarSet q D := by
  sorry

/-! ## Layer 3: invariance, prime-root chains and signed score certificates -/

/-! ### 3.1 Gap division without a Hall dependency -/

section Invariance

variable {v p : ℕ} [NeZero v]

/-- Exact invariance of a set under multiplication by `p`; planarity is not assumed. -/
def IsMultiplierInvariant (D : Finset (ZMod v)) (p : ℕ) : Prop := dilate p D = D

/-- Number of directed suppliers of `d`. -/
def supplierCount (D : Finset (ZMod v)) (d : ZMod v) : ℕ :=
  (D.filter fun x => x + d ∈ D).card

end Invariance

/-- Target 3.1.1: coprime dilation preserves cardinalities and cannot identify marks. -/
theorem card_dilate_of_coprime {v p : ℕ} [NeZero v] (hpv : Nat.Coprime p v)
    (D : Finset (ZMod v)) : (dilate p D).card = D.card := by
  sorry

/-- Target 3.1.2: coprime invariance transports directed supplier counts. -/
theorem supplierCount_dilate_of_invariant {v p : ℕ} [NeZero v]
    {D : Finset (ZMod v)} (hpv : Nat.Coprime p v) (hD : IsMultiplierInvariant D p)
    (d : ZMod v) : supplierCount D ((p : ZMod v) * d) = supplierCount D d := by
  sorry

/-- Target 3.1.3: an invariant gap of length `p*d` pulls back to one of length `d`. -/
theorem exists_gap_prime_division {v p : ℕ} [NeZero v] {D : Finset (ZMod v)}
    (hpv : Nat.Coprime p v) (hD : IsMultiplierInvariant D p) {x d : ZMod v}
    (hg : IsOrientedGap D x ((p : ZMod v) * d)) (hlen : p * d.val < v) :
    ∃ y, IsOrientedGap D y d := by
  sorry

/-- Target 3.1.4: doubling-invariance alone gives the even-gap halving lemma. -/
theorem exists_gap_halving_of_doubling_invariant {v : ℕ} [NeZero v] (hv : Odd v)
    {D : Finset (ZMod v)} (hD : IsMultiplierInvariant D 2) {x d : ZMod v}
    (hg : IsOrientedGap D x (2 * d)) (hlen : 2 * d.val < v) :
    ∃ y, IsOrientedGap D y d := by
  sorry

/-- Target 3.1.5: the actual gap inventory of a doubling-invariant set is halving-closed. -/
theorem half_mem_gapInventory_of_doubling_invariant {v : ℕ} [NeZero v] (hv : Odd v)
    {D : Finset (ZMod v)} (hD : IsMultiplierInvariant D 2) {g : ℕ}
    (hg : g ∈ gapInventory D) (hge : Even g) : g / 2 ∈ gapInventory D := by
  sorry

/-- Target 3.1.6: repeated prime division pulls back a `p^e*d` gap. -/
theorem exists_gap_primePow_division {v p e : ℕ} [NeZero v] {D : Finset (ZMod v)}
    (hpv : Nat.Coprime p v) (hD : IsMultiplierInvariant D p) {x d : ZMod v}
    (hg : IsOrientedGap D x (((p ^ e : ℕ) : ZMod v) * d)) (hlen : p ^ e * d.val < v) :
    ∃ y, IsOrientedGap D y d := by
  sorry

/-- Target 3.1.7: repeated halving reaches the odd root of a gap. -/
theorem exists_gap_odd_root {v : ℕ} [NeZero v] (hv : Odd v)
    {D : Finset (ZMod v)} (hD : IsMultiplierInvariant D 2) {x d : ZMod v}
    {e : ℕ} (hd : Odd d.val) (hg : IsOrientedGap D x (((2 ^ e : ℕ) : ZMod v) * d))
    (hlen : 2 ^ e * d.val < v) : ∃ y, IsOrientedGap D y d := by
  sorry

/-- Target 3.1.8: the division conclusion does not use a planar or Singer premise. -/
theorem gap_division_of_invariant_not_planar {v p : ℕ} [NeZero v] {D : Finset (ZMod v)}
    (hpv : Nat.Coprime p v) (hD : IsMultiplierInvariant D p) {x d : ZMod v}
    (hg : IsOrientedGap D x ((p : ZMod v) * d)) (hlen : p * d.val < v) :
    ∃ y d', y ∈ D ∧ IsOrientedGap D y d' ∧ d' = d := by
  sorry

/-! ### 3.2 Prime-root chains and signed integer scores -/

/-- Remove every factor `p` from `g`; for `g=0` this has the conventional value zero. -/
def primeRoot (p g : ℕ) : ℕ := g / p ^ g.factorization p

/-- Roots indexing chains below a cap. -/
def chainRoots (p G : ℕ) : Finset ℕ := (Finset.Icc 1 G).filter fun r => ¬ p ∣ r

/-- The first `m` terms of the root chain `r,p*r,p²*r,…`. -/
def rootPrefix (p r m : ℕ) : Finset ℕ := (Finset.range m).image fun i => r * p ^ i

/-- A finite inventory `I` selects an initial segment from every prime-root chain. -/
def PrimeChainClosed (p : ℕ) (I : Finset ℕ) : Prop := ∀ g ∈ I, p ∣ g → g / p ∈ I

/-- Signed integer score `b*g-a*G`, with no rational rounding. -/
def chainScore (a b G g : ℕ) : ℤ := (b : ℤ) * g - (a : ℤ) * G

/-- A root prefix restricted to the terms within the trial cap. -/
def rootPrefixWithin (p G r m : ℕ) : Finset ℕ := (rootPrefix p r m).filter fun g => g ≤ G

/-- Number of terms of this root chain lying within the cap. -/
def chainLength (p G r : ℕ) : ℕ :=
  ((Finset.range (G + 1)).filter fun i => r * p ^ i ≤ G).card

/-- Score of a selected cap-restricted root prefix. -/
def rootPrefixScore (a b G p r m : ℕ) : ℤ :=
  ∑ g ∈ rootPrefixWithin p G r m, chainScore a b G g

/-- Maximum of zero and the scores of precisely the prefixes wholly inside the cap. -/
def bestRootPrefixScore (a b G p r : ℕ) : ℤ :=
  (List.range (chainLength p G r + 1)).foldl
    (fun z m => max z (rootPrefixScore a b G p r m)) 0

/-- The independent-root sum in the signed score certificate. -/
def signedScoreCeiling (a b G k p : ℕ) : ℤ :=
  (a : ℤ) * G * k + ∑ r ∈ chainRoots p G, bestRootPrefixScore a b G p r

/-- Exact binary quadratic coefficient `C₂ = 295507/2177280`. -/
def binaryC2 : ℚ := 295507 / 2177280

/-- Exact ternary coefficient at the recorded score `47/120`. -/
def ternaryC3 : ℚ := 152063 / 1010880

/-- Exact five-characteristic coefficient at the recorded score `11/30`. -/
def characteristicFiveC5 : ℚ := 458299 / 2615625

/-- The improved coefficient in the joint binary/ternary-chain argument. -/
def jointSixC : ℚ := binaryC2 - 1 / 1296

/-- Positive root of `C*x²+t*x-1`, for `C>0`. -/
def quadraticRoot (C t : ℝ) : ℝ := (-t + Real.sqrt (t ^ 2 + 4 * C)) / (2 * C)

/-- Leading root associated with `binaryC2` and `t=11/27`. -/
def binaryRoot : ℝ := quadraticRoot binaryC2 (11 / 27)

/-- Leading root for the joint chains when `6|q`. -/
def jointSixRoot : ℝ := quadraticRoot jointSixC (11 / 27)

/-- Target 3.2.1: every nonzero integer has a unique `p`-free root and exponent. -/
theorem eq_primeRoot_mul_pow_factorization {p g : ℕ} (hp : 1 < p) (hg : 0 < g) :
    g = primeRoot p g * p ^ g.factorization p ∧ ¬ p ∣ primeRoot p g := by
  sorry

/-- Target 3.2.2: a chain-closed capped inventory is exactly a union of root prefixes. -/
theorem primeChainClosed_iff_prefix_selection {p G : ℕ} (hp : 1 < p) (I : Finset ℕ) :
    I ⊆ Finset.Icc 1 G ∧ PrimeChainClosed p I ↔
      ∀ r ∈ chainRoots p G, ∃ m, m ≤ chainLength p G r ∧
        I.filter (fun g => primeRoot p g = r) = rootPrefixWithin p G r m := by
  sorry

/-- Target 3.2.3: the sum of lengths in a root prefix is its geometric sum. -/
theorem sum_rootPrefix {p G r m : ℕ} (hp : 1 < p) (hr : 0 < r)
    (hm : m ≤ chainLength p G r) :
    ∑ g ∈ rootPrefixWithin p G r m, g = ∑ i ∈ Finset.range m, r * p ^ i := by
  sorry

/-- Target 3.2.4: an increasing-chain score is maximized by the empty or full prefix. -/
theorem rootPrefixScore_le_max_zero_full {a b G p r m n : ℕ} (hp : 1 < p)
    (hmn : m ≤ n) (hn : n ≤ chainLength p G r) :
    rootPrefixScore a b G p r m ≤ max 0 (rootPrefixScore a b G p r n) := by
  sorry

/-- Target 3.2.5: the signed integer certificate inequality over all root classes. -/
theorem inventory_sum_le_signedScoreCeiling {a b G p : ℕ} (hp : 1 < p)
    {I : Finset ℕ} (hI : I ⊆ Finset.Icc 1 G) (hclosed : PrimeChainClosed p I) :
    (b : ℤ) * I.sum id ≤ (a : ℤ) * G * I.card +
      ∑ r ∈ chainRoots p G, bestRootPrefixScore a b G p r := by
  sorry

/-- Target 3.2.6: a strict score violation excludes the cap and every smaller cap at once. -/
theorem largestGap_gt_of_signedScore_violation {q a b G p : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    (hp : 1 < p) (hpv : Nat.Coprime p (q ^ 2 + q + 1))
    (hinv : IsMultiplierInvariant D p) (hcap : largestGap D ≤ G)
    (hviol : (b : ℤ) * (q ^ 2 + q + 1) > signedScoreCeiling a b G (q + 1) p) : False := by
  sorry

/-- Target 3.2.7: the coefficient is `295507/2177280` and its two closed forms agree. -/
theorem binaryC2_exact : binaryC2 = (295507 : ℚ) / 2177280 ∧
    binaryRoot = 2 / ((11 : ℝ) / 27 +
      Real.sqrt (((11 : ℝ) / 27) ^ 2 + 4 * (binaryC2 : ℝ))) := by
  sorry

/-- Target 3.2.8: the exact binary certificate gives `G≥52457` for every planar set at `q=32768`. -/
theorem largestGap_32768_floor {D : Finset (ZMod (32768 ^ 2 + 32768 + 1))}
    (hD : IsCyclicPlanar 32768 D) :
    signedScoreCeiling 11 27 52456 32769 2 = 28991824944 ∧
      (27 : ℤ) * (32768 ^ 2 + 32768 + 1) = 28991914011 ∧ 52457 ≤ largestGap D := by
  sorry

/-! ### 3.3 Fully quantified leading-order floors -/

/-- Target 3.3.1: the defining quadratic for the binary root vanishes exactly. -/
theorem binaryRoot_quadratic : (binaryC2 : ℝ) * binaryRoot ^ 2 + (11 / 27 : ℝ) * binaryRoot - 1 = 0 := by
  sorry

/-- Target 3.3.2: the binary root is positive and lies in its recorded decimal enclosure. -/
theorem binaryRoot_pos : 0 < binaryRoot ∧
    (1.600828236 : ℝ) < binaryRoot ∧ binaryRoot < 1.600828237 := by
  sorry

/-- Target 3.3.3: every even planar order has the `binaryRoot*q-O(1)` floor, with one constant. -/
theorem exists_add_const_even_order_gap_floor :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ q : ℕ, ∀ D : Finset (ZMod (q ^ 2 + q + 1)), 0 < q → Even q →
      IsCyclicPlanar q D → binaryRoot * q - B ≤ largestGap D := by
  sorry

/-- Target 3.3.4: every fixed odd prime divisor gives a constant strictly above `3/2`. -/
theorem exists_root_gt_three_halves_odd_prime {p : ℕ} (hp : p.Prime) (hpodd : Odd p) :
    ∃ c : ℝ, 3 / 2 < c ∧ ∃ B : ℝ, 0 ≤ B ∧ ∀ q : ℕ,
      ∀ D : Finset (ZMod (q ^ 2 + q + 1)),
      0 < q → p ∣ q → IsCyclicPlanar q D → c * q - B ≤ largestGap D := by
  sorry

/-- Target 3.3.5: the ternary coefficient and its exact `q=81` integer-floor instance. -/
theorem ternaryC3_and_q81_floor :
    ternaryC3 = (152063 : ℚ) / 1010880 ∧
      ∀ D : Finset (ZMod (81 ^ 2 + 81 + 1)), IsCyclicPlanar 81 D →
        129 ≤ largestGap D := by
  sorry

/-- Target 3.3.6: the characteristic-five coefficient and its exact `q=625` instance. -/
theorem characteristicFiveC5_and_q625_floor :
    characteristicFiveC5 = (458299 : ℚ) / 2615625 ∧
      ∀ D : Finset (ZMod (625 ^ 2 + 625 + 1)), IsCyclicPlanar 625 D →
        977 ≤ largestGap D := by
  sorry

/-- Target 3.3.7: the joint coefficient in lowest terms, `C₂ - 1/1296 = 293827/2177280`. -/
theorem jointSixC_exact : jointSixC = (293827 : ℚ) / 2177280 := by
  sorry

/-- Target 3.3.8: the joint floor is uniform over all planar orders divisible by six. -/
theorem exists_add_const_six_order_gap_floor :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ q : ℕ, ∀ D : Finset (ZMod (q ^ 2 + q + 1)), 0 < q → 6 ∣ q →
      IsCyclicPlanar q D → jointSixRoot * q - B ≤ largestGap D := by
  sorry

/-! ## Layer 4: labelled runs, anchored suppliers, envelopes and inventories -/

/-! ### 4.1 Positional suppliers in one or several runs -/

/-- Sum of the first `i` gaps of a word. -/
def prefixSum (g : List ℕ) (i : ℕ) : ℕ := (g.take i).sum

/-- Ordered positional pairs in a run that supply `d` as one contiguous sum. -/
def runSuppliers (g : List ℕ) (d : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range (g.length + 1) ×ˢ Finset.range (g.length + 1)).filter fun p =>
    p.1 < p.2 ∧ prefixSum g p.2 = prefixSum g p.1 + d

/-- Number of contiguous suppliers in one run; positions, not merely its set of infix sums. -/
def runSupplyCount (g : List ℕ) (d : ℕ) : ℕ := (runSuppliers g d).card

/-- Supplier count added over separate runs, without identifying positions across runs. -/
def multiRunSupplyCount (runs : List (List ℕ)) (d : ℕ) : ℕ :=
  (runs.map fun g => runSupplyCount g d).sum

/-- A nonempty run of strictly positive integer gaps. -/
def PositiveRunVector (g : List ℕ) : Prop := g ≠ [] ∧ ∀ x ∈ g, 0 < x

/-- Every run in the family is nonempty and all its gaps are positive. -/
def WellFormedRuns (runs : List (List ℕ)) : Prop := ∀ g ∈ runs, PositiveRunVector g

/-- Every label `1,…,L` is supplied exactly once inside some nonempty positive-gap run. -/
def MultiRunCover (runs : List (List ℕ)) (L : ℕ) : Prop :=
  WellFormedRuns runs ∧ ∀ d ∈ Finset.Icc 1 L, multiRunSupplyCount runs d = 1

/-- Difference bases share positivity but ask only for at least one supplier. -/
def AtLeastOnceCover (runs : List (List ℕ)) (L : ℕ) : Prop :=
  WellFormedRuns runs ∧ ∀ d ∈ Finset.Icc 1 L, 1 ≤ multiRunSupplyCount runs d

/-- A single run all of whose positive contiguous distances are distinct. -/
def IsGolombWord (g : List ℕ) : Prop := ∀ d, 0 < d → runSupplyCount g d ≤ 1

/-- Gaps of the 13-mark witness `0,35,36,44,54,59,66,87,91,93,104,107,133`. -/
def staircase60Gaps : List ℕ := [35, 1, 8, 10, 5, 7, 21, 4, 2, 11, 3, 26]

/-- Total number of gaps in all runs. -/
def totalRunGaps (runs : List (List ℕ)) : ℕ := (runs.map List.length).sum

/-- Maximum cutoff for one normalized `k`-mark Golomb ruler. -/
def singleRunCoverMaximumMarks (k : ℕ) : ℕ :=
  sSup {L : ℕ | ∃ g : List ℕ, g.length + 1 = k ∧ IsGolombWord g ∧ MultiRunCover [g] L}

/-- Maximum cutoff covered by a well-formed configuration with at most `g` positive gaps. -/
def relaxedCoverMaximum (g : ℕ) : ℕ :=
  sSup {L : ℕ | ∃ runs, totalRunGaps runs ≤ g ∧ MultiRunCover runs L}

/-- The multi-run relaxed maximum with gap budget `k-1`; not the one-run `L_max(k)`. -/
def relaxedCoverMaximumMarks (k : ℕ) : ℕ := relaxedCoverMaximum (k - 1)

/-- Target 4.1.1: summing all positive supplier counts counts all positional pairs once. -/
theorem sum_runSupplyCount {g : List ℕ} (hg : ∀ x ∈ g, 0 < x) :
    ∑ d ∈ Finset.Icc 1 g.sum, runSupplyCount g d = (g.length + 1).choose 2 := by
  sorry

/-- Target 4.1.2: one supplier is equivalent to a unique pair of prefix positions. -/
theorem runSupplyCount_eq_one_iff (g : List ℕ) (d : ℕ) :
    runSupplyCount g d = 1 ↔ ∃! p : ℕ × ℕ,
      p.1 < g.length + 1 ∧ p.2 < g.length + 1 ∧ p.1 < p.2 ∧
        prefixSum g p.2 = prefixSum g p.1 + d := by
  sorry

/-- Target 4.1.3: exact-once covers are monotone downward in the cutoff. -/
theorem MultiRunCover.mono {runs : List (List ℕ)} {L M : ℕ} (hLM : L ≤ M)
    (h : MultiRunCover runs M) : MultiRunCover runs L := by
  sorry

/-- Target 4.1.4: a planar cut longer than `L` leaves an exact-once short-run cover. -/
theorem exists_multiRunCover_planar_short_gaps {q L : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    {x d : ZMod (q ^ 2 + q + 1)} (hg : IsOrientedGap D x d) (hL : L < d.val) :
    ∃ runs, MultiRunCover runs L ∧
      totalRunGaps runs = ((gapInventory D).filter fun g => g ≤ L).card := by
  sorry

/-- Target 4.1.5: the bounded-cardinality relaxed maxima are `47` and `60`. -/
theorem relaxedCoverMaximum_eleven_and_twelve :
    relaxedCoverMaximum 11 = 47 ∧ relaxedCoverMaximum 12 = 60 ∧
      MultiRunCover [staircase60Gaps] 60 ∧ IsGolombWord staircase60Gaps ∧
      runSupplyCount staircase60Gaps 61 = 0 := by
  sorry

/-- Target 4.1.6: no configuration with at most twelve gaps covers cutoff `61`. -/
theorem relaxed_staircase_sixty_one_exclusion :
    ¬ ∃ runs, totalRunGaps runs ≤ 12 ∧ MultiRunCover runs 61 := by
  sorry

/-- Target 4.1.7: consequently one normalized thirteen-mark Golomb ruler has `L_max = 60`. -/
theorem singleRunCoverMaximumMarks_thirteen : singleRunCoverMaximumMarks 13 = 60 := by
  sorry

/-- Target 4.1.8: difference bases differ, while thirteen relaxed gaps do cover cutoff `61`. -/
theorem atLeastOnce_not_exactOnce_example :
    AtLeastOnceCover [[1, 1]] 2 ∧ ¬ MultiRunCover [[1, 1]] 2 ∧
      totalRunGaps [staircase60Gaps, [61]] = 13 ∧
        MultiRunCover [staircase60Gaps, [61]] 61 := by
  sorry

/-! ### 4.2 Rotation-anchored cyclic suppliers and the two-window envelope -/

section Anchored

variable {v : ℕ} [NeZero v]

/-- The closed clockwise arc from `x` to `x+d`, including both endpoints. -/
def cyclicClosedArc (x d : ZMod v) : Finset (ZMod v) :=
  Finset.univ.filter fun z => (z - x).val ≤ d.val

/-- A directed supplier whose consecutive cyclic steps are all at most `L`. -/
def ShortArcSupplier (D : Finset (ZMod v)) (L : ℕ) (x d : ZMod v) : Prop :=
  x ∈ D ∧ x + d ∈ D ∧ d ≠ 0 ∧ d.val ≤ L ∧
    ∀ y ∈ D, y ∈ cyclicClosedArc x d → y ≠ x + d →
      ∀ e, IsOrientedGap D y e → e.val ≤ L

end Anchored

/-- Target 4.2.1: with a gap above `L`, every short label has one rotation-anchored supplier. -/
theorem existsUnique_shortArcSupplier {q L : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    (hL : L < largestGap D) (d : ZMod (q ^ 2 + q + 1)) (hd : d ≠ 0) (hdL : d.val ≤ L) :
    ∃! x, ShortArcSupplier D L x d := by
  sorry

/-- Target 4.2.2: every anchored short supplier becomes an ordinary supplier after a long cut. -/
theorem shortArcSupplier_mem_cutAt {q L : ℕ} {D : Finset (ZMod (q ^ 2 + q + 1))}
    (hq : 0 < q) (hD : IsCyclicPlanar q D) {y g x d : ZMod (q ^ 2 + q + 1)}
    (hg : IsOrientedGap D y g) (hL : L < g.val) (hx : ShortArcSupplier D L x d) :
    ∃ a ∈ cutAt D y g, ∃ b ∈ cutAt D y g, b - a = d.val := by
  sorry

/-- Target 4.2.3: a planar wheel has infixes that are not members of the short anchored family. -/
theorem rotationAnchoredSuppliers_not_all_infixes :
    supplierCount ({0, 1, 3} : Finset (ZMod 7)) 2 = 1 ∧
      ∀ x, ¬ ShortArcSupplier ({0, 1, 3} : Finset (ZMod 7)) 1 x 2 := by
  sorry

/-- The normalized two-window run capacity `f`, with overlapping cases chosen consistently. -/
def twoWindowEnvelope (x : ℝ) : ℝ :=
  if x ≤ 1 then x ^ 2 / 2
  else if x ≤ Real.sqrt 2 then x - 1 / 2
  else x / Real.sqrt 2 - (Real.sqrt 2 - 1) ^ 2 / 2

/-- Critical normalized run length for two windows. -/
def twoWindowLambda : ℝ := 5 / Real.sqrt 2 - 2

/-- The two-window square-root coefficient. -/
def twoWindowConstant : ℝ := (5 - 2 * Real.sqrt 2) / 6

/-- The one-window square-root coefficient, retained for comparison. -/
def oneWindowConstant : ℝ := 1 / (2 * Real.sqrt 2)

/-- Target 4.2.4: the piecewise envelope has matching joins and is continuous. -/
theorem continuous_twoWindowEnvelope : Continuous twoWindowEnvelope := by
  sorry

/-- Target 4.2.5: `f(x)/x` is nondecreasing, so splitting runs cannot improve capacity. -/
theorem monotoneOn_twoWindowEnvelope_div_self :
    MonotoneOn (fun x => twoWindowEnvelope x / x) (Set.Ioi 0) := by
  sorry

/-- Target 4.2.6: `λ=5/√2-2` is the unique third-branch solution of `f(λ)=1`. -/
theorem twoWindowEnvelope_lambda :
    Real.sqrt 2 < twoWindowLambda ∧ twoWindowEnvelope twoWindowLambda = 1 ∧
      ∀ x, Real.sqrt 2 ≤ x → twoWindowEnvelope x = 1 → x = twoWindowLambda := by
  sorry

/-- Target 4.2.7: the coefficient is exactly `λ/(3√2)=(5-2√2)/6`. -/
theorem twoWindowConstant_eq : twoWindowConstant = twoWindowLambda / (3 * Real.sqrt 2) := by
  sorry

/-- Target 4.2.8: both planar-gap floors, with explicit powers and a uniform additive constant. -/
theorem exists_add_const_one_and_two_window_gap_floor :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ q : ℕ, ∀ D : Finset (ZMod (q ^ 2 + q + 1)), 0 < q →
      IsCyclicPlanar q D →
        ((3 / 2 : ℝ) * q + oneWindowConstant * Real.sqrt q -
            B * (q : ℝ) ^ ((1 : ℝ) / 4) ≤ largestGap D) ∧
        ((3 / 2 : ℝ) * q + twoWindowConstant * Real.sqrt q -
            B * (q : ℝ) ^ ((1 : ℝ) / 4) ≤ largestGap D) := by
  sorry

/-! ### 4.3 Rank soundness and scoped inventory certificates -/

/-- Generic triangular threshold `1+j(j-1)/2`. -/
def triangularRankThreshold (j : ℕ) : ℕ := 1 + j * (j - 1) / 2

/-- The checked sharper staircase, ending with the newly checked thirteenth cap; `0` is unused. -/
def checkedStaircaseCaps : List ℕ := [0, 1, 2, 4, 7, 10, 14, 19, 22, 29, 38, 46, 48, 61]

/-- Use the checked caps where available and only the generic triangular cap thereafter. -/
def labelledRankThreshold (j : ℕ) : ℕ :=
  checkedStaircaseCaps.getD j (triangularRankThreshold j)

/-- Positive cardinality-`k` inventory satisfying rank rows generated by `T`. -/
def RankedInventory (T : ℕ → ℕ) (k : ℕ) (I : Finset ℕ) : Prop :=
  I.card = k ∧ (∀ g ∈ I, 0 < g) ∧
    ∀ j ∈ Finset.Icc 1 k, j ≤ (I.filter fun g => g ≤ T j).card

/-- Halving closure of an inventory, independently of its rank rows. -/
def HalvingClosed (I : Finset ℕ) : Prop := ∀ g ∈ I, Even g → g / 2 ∈ I

/-- Generic triangular ranks used by the `k=129` exact LP/integer model. -/
def GenericHalvingInventory (k : ℕ) (I : Finset ℕ) : Prop :=
  RankedInventory triangularRankThreshold k I ∧ HalvingClosed I

/-- Stronger checked labelled ranks used in the `211`, `418` and related models. -/
def LabelledHalvingInventory (k : ℕ) (I : Finset ℕ) : Prop :=
  RankedInventory labelledRankThreshold k I ∧ HalvingClosed I

/-- All entries lie below the trial cap. -/
def InventoryCap (M : ℕ) (I : Finset ℕ) : Prop := ∀ g ∈ I, g ≤ M

/-- A general signed rank weight, with all arithmetic in `ℤ`. -/
def rankWeight (d u : ℤ) (w : ℕ → ℤ) (T : ℕ → ℕ) (J g : ℕ) : ℤ :=
  d * g - u + ∑ j ∈ Finset.Icc 1 J, w j * if g ≤ T j then 1 else 0

/-- Target 4.3.1: planar gap inventories satisfy every generic triangular rank row. -/
theorem rankedInventory_triangular_planar_gaps {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D) :
    RankedInventory triangularRankThreshold (q + 1) (gapInventory D) := by
  sorry

/-- Target 4.3.2: the exact multi-run cap transfer makes the stronger labelled rows sound. -/
theorem rankedInventory_labelled_planar_gaps {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D) :
    RankedInventory labelledRankThreshold (q + 1) (gapInventory D) := by
  sorry

/-- Target 4.3.3: adding doubling invariance gives a sound labelled halving inventory. -/
theorem labelledHalvingInventory_planar_gaps {q : ℕ}
    {D : Finset (ZMod (q ^ 2 + q + 1))} (hq : 0 < q) (hD : IsCyclicPlanar q D)
    (hinv : IsMultiplierInvariant D 2) :
    LabelledHalvingInventory (q + 1) (gapInventory D) := by
  sorry

/-- Target 4.3.4: nonnegative rank multipliers give the signed weighted inventory inequality. -/
theorem inventory_rankWeight_bound {d u : ℤ} {w : ℕ → ℤ} {T : ℕ → ℕ} {J k : ℕ}
    {I : Finset ℕ} (hI : I.card = k) (hJ : J ≤ k) (hd : 0 ≤ d) (hw : ∀ j, 0 ≤ w j)
    (hrank : ∀ j ∈ Finset.Icc 1 J, j ≤ (I.filter fun g => g ≤ T j).card) :
    d * I.sum id ≤ u * k - (∑ j ∈ Finset.Icc 1 J, j * w j) +
      ∑ g ∈ I, rankWeight d u w T J g := by
  sorry

/-- Target 4.3.5: generic rank-plus-halving inventories at cap `209` cannot reach `16513`. -/
theorem generic_k129_cap209_exclusion : ¬ ∃ I,
    GenericHalvingInventory 129 I ∧ InventoryCap 209 I ∧ 16513 ≤ I.sum id := by
  sorry

/-- Target 4.3.6: the scoped generic cap-`210` witness has sum `16538`. -/
theorem generic_k129_cap210_witness : ∃ I,
    GenericHalvingInventory 129 I ∧ InventoryCap 210 I ∧ I.sum id = 16538 := by
  sorry

/-- Target 4.3.7: the stronger labelled model has exact-sum relaxation cap `211` at order `128`. -/
theorem labelled_q128_exactSum_cap211 :
    (¬ ∃ I, LabelledHalvingInventory 129 I ∧ InventoryCap 210 I ∧ 16513 ≤ I.sum id) ∧
      ∃ I, LabelledHalvingInventory 129 I ∧ InventoryCap 211 I ∧ I.sum id = 16513 := by
  sorry

/-- Target 4.3.8: the stronger labelled model has exact-sum relaxation cap `418` at order `256`. -/
theorem labelled_q256_exactSum_cap418 :
    (¬ ∃ I, LabelledHalvingInventory 257 I ∧ InventoryCap 417 I ∧ 65793 ≤ I.sum id) ∧
      ∃ I, LabelledHalvingInventory 257 I ∧ InventoryCap 418 I ∧ I.sum id = 65793 := by
  sorry

end TauCetiRoadmap.GolombRulersAndPlanarGapCertificates
