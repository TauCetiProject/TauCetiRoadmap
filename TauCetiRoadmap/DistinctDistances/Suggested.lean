import Mathlib
import TauCeti.RingTheory.MvPolynomial.Finrank
import TauCeti.RingTheory.MvPolynomial.Line.Restriction

/-!
# Distinct distances in the plane: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need; every definition has a real body. The README's API lists, the rigid
motions of 2.1 and the coordinates on rotations of 2.2, the vector field of 2.3 and the Checks
are not restated.

Distances are values of `dist` on a metric space. The plane is `EuclideanSpace ℝ (Fin 2)`, and
Layer 2 computes in `ℂ`. Points of `K³` are functions `Fin 3 → K`, and a line is an affine
subspace whose direction has dimension `1`. Counts are natural numbers, cast to `ℝ` in the
bounds.
-/

noncomputable section

open MvPolynomial

open scoped Classical

namespace TauCetiRoadmap.DistinctDistances

/-! ## Layer 1: distances and distance quadruples -/

/-- 1.1 The set of distances between distinct points of a finite subset of a metric space. -/
def distinctDistances {α : Type*} [MetricSpace α] (P : Finset α) : Finset ℝ :=
  P.offDiag.image fun x => dist x.1 x.2

/-- 1.1 Erdős's elementary bound in the plane. -/
theorem card_sub_two_le_two_mul_sq (P : Finset (EuclideanSpace ℝ (Fin 2))) (hP : 2 ≤ P.card) :
    P.card - 2 ≤ 2 * (distinctDistances P).card ^ 2 := by
  sorry

/-- 1.2 The quadruples `(p, q, r, s)` of points of `P` with `p ≠ q` and
`dist p q = dist r s`. -/
def distanceQuadruples {α : Type*} [MetricSpace α] (P : Finset α) : Finset (α × α × α × α) :=
  (P ×ˢ P ×ˢ P ×ˢ P).filter fun x => x.1 ≠ x.2.1 ∧ dist x.1 x.2.1 = dist x.2.2.1 x.2.2.2

/-- 1.2 The Cauchy–Schwarz bound relating distances and distance quadruples. -/
theorem sq_le_card_distinctDistances_mul_card_distanceQuadruples {α : Type*} [MetricSpace α]
    (P : Finset α) :
    (P.card ^ 2 - P.card) ^ 2 ≤ (distinctDistances P).card * (distanceQuadruples P).card := by
  sorry

/-- 1.3 The square grid `{0, …, n − 1}²` in the plane. -/
def grid (n : ℕ) : Finset (EuclideanSpace ℝ (Fin 2)) :=
  (Finset.range n ×ˢ Finset.range n).image fun x => !₂[(x.1 : ℝ), (x.2 : ℝ)]

/-- 1.3 The square grid with `N = n²` points has at most `C N / √(log N)` distances. -/
theorem card_distinctDistances_grid_le :
    ∃ C : ℝ, ∀ n : ℕ, 2 ≤ n →
      ((distinctDistances (grid n)).card : ℝ) ≤
        C * (n : ℝ) ^ 2 / Real.sqrt (Real.log ((n : ℝ) ^ 2)) := by
  sorry

/-! ## Lines in three-space -/

/-- A line of `K³`: an affine subspace whose direction has dimension `1`. -/
def IsLine {K : Type*} [Field K] (ℓ : AffineSubspace K (Fin 3 → K)) : Prop :=
  Module.finrank K ℓ.direction = 1

/-- A plane of `K³`. -/
def IsPlane {K : Type*} [Field K] (H : AffineSubspace K (Fin 3 → K)) : Prop :=
  Module.finrank K H.direction = 2

/-- The points lying on at least `k` lines of a finite family. -/
def richPoints {K : Type*} [Field K] (𝔏 : Finset (AffineSubspace K (Fin 3 → K))) (k : ℕ) :
    Set (Fin 3 → K) :=
  {x | k ≤ (𝔏.filter fun ℓ => x ∈ ℓ).card}

/-! ## Layer 2: the reduction of Elekes and Sharir -/

/-- 2.2 The line of `ℝ³` attached to a pair of points of `ℂ`: through `((p + q)/2, 0)` with
direction `(i (q − p)/2, 1)`. Its points are the coordinates of the rotations taking `p` to
`q`. -/
def esLine (p q : ℂ) : AffineSubspace ℝ (Fin 3 → ℝ) :=
  AffineSubspace.mk' ![((p + q) / 2).re, ((p + q) / 2).im, 0]
    (Submodule.span ℝ {![(Complex.I * (q - p) / 2).re, (Complex.I * (q - p) / 2).im, 1]})

/-- 2.2 The `N²` lines attached to the pairs of points of a finite set. -/
def esLines (P : Finset ℂ) : Finset (AffineSubspace ℝ (Fin 3 → ℝ)) :=
  (P ×ˢ P).image fun x => esLine x.1 x.2

/-- 2.2 The number of lines is `N²`. -/
theorem card_esLines (P : Finset ℂ) : (esLines P).card = P.card ^ 2 := by
  sorry

/-- 2.2 The reduction: distance quadruples are counted by translations and by rich points of the
attached lines. -/
theorem card_distanceQuadruples_le (P : Finset ℂ) :
    (distanceQuadruples P).card ≤
      P.card ^ 3 + ∑ k ∈ Finset.Icc 2 P.card, (2 * k - 2) * (richPoints (esLines P) k).ncard := by
  sorry

/-- 2.3 At most `N` of the attached lines lie in a plane. -/
theorem card_esLines_in_plane_le (P : Finset ℂ) (H : AffineSubspace ℝ (Fin 3 → ℝ))
    (hH : IsPlane H) : ((esLines P).filter fun ℓ => ℓ ≤ H).card ≤ P.card := by
  sorry

/-- 2.3 At most `6N` of the attached lines lie in the zero set of an irreducible polynomial of
degree `2`. -/
theorem card_esLines_in_quadric_le (P : Finset ℂ) (f : MvPolynomial (Fin 3) ℝ)
    (hf : Irreducible f) (hdeg : f.totalDegree = 2) :
    ((esLines P).filter fun ℓ => ∀ x ∈ ℓ, eval x f = 0).card ≤ 6 * P.card := by
  sorry

/-! ## Layer 3: lines in three-space -/

/-- 3.1 Points on at least `k ≥ 2` lines of a family of `L` lines in `ℝ³`. -/
theorem card_richPoints_le :
    ∃ C : ℝ, ∀ (𝔏 : Finset (AffineSubspace ℝ (Fin 3 → ℝ))) (k : ℕ), 2 ≤ k →
      (∀ ℓ ∈ 𝔏, IsLine ℓ) →
      ((richPoints 𝔏 k).ncard : ℝ) ≤ C * ((𝔏.card : ℝ) ^ 2 / (k : ℝ) ^ 3 + 𝔏.card / k) := by
  sorry

/-- 3.2 Degree reduction: if every line of a family of `L` lines contains at least `A` points
lying on other lines of the family, a nonzero polynomial of degree at most `C L / A` vanishes on
all of them. -/
theorem exists_polynomial_vanishing_on_lines :
    ∃ C : ℝ, ∀ (K : Type) [Field K] [Infinite K] (𝔏 : Finset (AffineSubspace K (Fin 3 → K)))
      (A : ℝ), 1 ≤ A → (∀ ℓ ∈ 𝔏, IsLine ℓ) →
      (∀ ℓ ∈ 𝔏, ∃ S : Finset (Fin 3 → K), A ≤ S.card ∧
        ∀ y ∈ S, y ∈ ℓ ∧ ∃ ℓ' ∈ 𝔏, ℓ' ≠ ℓ ∧ y ∈ ℓ') →
      ∃ P : MvPolynomial (Fin 3) K, P ≠ 0 ∧ (P.totalDegree : ℝ) ≤ C * 𝔏.card / A ∧
        ∀ ℓ ∈ 𝔏, ∀ x ∈ ℓ, eval x P = 0 := by
  sorry

/-- 3.3 Points on two lines, for a family with at most `B ≥ √L` lines in any plane and in the
zero set of any irreducible polynomial of degree `2`. -/
theorem card_richPoints_two_le :
    ∃ K₀ : ℝ, ∀ (𝔏 : Finset (AffineSubspace ℝ (Fin 3 → ℝ))) (B : ℝ),
      (∀ ℓ ∈ 𝔏, IsLine ℓ) → Real.sqrt 𝔏.card ≤ B →
      (∀ H : AffineSubspace ℝ (Fin 3 → ℝ), IsPlane H →
        ((𝔏.filter fun ℓ => ℓ ≤ H).card : ℝ) ≤ B) →
      (∀ Q : MvPolynomial (Fin 3) ℝ, Irreducible Q → Q.totalDegree = 2 →
        ((𝔏.filter fun ℓ => ∀ x ∈ ℓ, eval x Q = 0).card : ℝ) ≤ B) →
      ((richPoints 𝔏 2).ncard : ℝ) ≤ K₀ * B * 𝔏.card := by
  sorry

/-- 3.3 Points on three lines, for a family with at most `B ≥ √L` lines in any plane. -/
theorem card_richPoints_three_le :
    ∃ K₀ : ℝ, ∀ (𝔏 : Finset (AffineSubspace ℝ (Fin 3 → ℝ))) (B : ℝ),
      (∀ ℓ ∈ 𝔏, IsLine ℓ) → Real.sqrt 𝔏.card ≤ B →
      (∀ H : AffineSubspace ℝ (Fin 3 → ℝ), IsPlane H →
        ((𝔏.filter fun ℓ => ℓ ≤ H).card : ℝ) ≤ B) →
      ((richPoints 𝔏 3).ncard : ℝ) ≤ K₀ * B * 𝔏.card := by
  sorry

/-- 3.4 Points on `k ≥ 3` lines, for a family with at most `B` lines in any plane. -/
theorem card_richPoints_le_of_plane_bound :
    ∃ C : ℝ, ∀ (𝔏 : Finset (AffineSubspace ℝ (Fin 3 → ℝ))) (B : ℝ) (k : ℕ),
      (∀ ℓ ∈ 𝔏, IsLine ℓ) → 1 ≤ B → 3 ≤ k →
      (∀ H : AffineSubspace ℝ (Fin 3 → ℝ), IsPlane H →
        ((𝔏.filter fun ℓ => ℓ ≤ H).card : ℝ) ≤ B) →
      ((richPoints 𝔏 k).ncard : ℝ) ≤
        C * ((𝔏.card : ℝ) ^ ((3 : ℝ) / 2) / (k : ℝ) ^ 2 + 𝔏.card * B / (k : ℝ) ^ 3 +
          𝔏.card / k) := by
  sorry

/-! ## Layer 4: the theorem of Guth and Katz -/

/-- 4.1 The number of distance quadruples of `N ≥ 2` points is at most `C N³ log N`. -/
theorem card_distanceQuadruples_le_mul_log :
    ∃ C : ℝ, ∀ P : Finset ℂ, 2 ≤ P.card →
      ((distanceQuadruples P).card : ℝ) ≤ C * (P.card : ℝ) ^ 3 * Real.log P.card := by
  sorry

/-- 4.2 The theorem of Guth and Katz in `ℂ`. -/
theorem card_distinctDistances_ge_complex :
    ∃ c : ℝ, 0 < c ∧ ∀ P : Finset ℂ, 2 ≤ P.card →
      c * P.card / Real.log P.card ≤ (distinctDistances P).card := by
  sorry

/-- 4.2 The theorem of Guth and Katz: a set of `N ≥ 2` points of the Euclidean plane determines
at least `c N / log N` distinct distances. -/
theorem card_distinctDistances_ge :
    ∃ c : ℝ, 0 < c ∧ ∀ P : Finset (EuclideanSpace ℝ (Fin 2)), 2 ≤ P.card →
      c * P.card / Real.log P.card ≤ (distinctDistances P).card := by
  sorry

end TauCetiRoadmap.DistinctDistances
