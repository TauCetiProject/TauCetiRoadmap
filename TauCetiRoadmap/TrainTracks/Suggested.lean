module

import Mathlib

/-!
# TrainTracks: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

`IsTrainTrack` is given here in the form of the criterion of §1.2, by iterated substitution;
the definition by legal turns is in `README.md`. Iterates of an endomorphism are written with
function iteration, `(⇑φ)^[k]`.

Stated here: substitution and the transition matrix (§1.1); the train track property and
positive endomorphisms (§1.2); exact stretching (§1.3); growth (§2.2); the example of the book
(§3.1). Not stated here: turns (§1.2), the growth rate (§2.3).
-/

namespace TauCetiRoadmap.TrainTracks

variable {α : Type*} [DecidableEq α]

/-! ## Layer 1: substitution and train tracks -/

/-- Substitution without reduction (§1.1). -/
def subst (φ : FreeGroup α →* FreeGroup α) (l : List (α × Bool)) : List (α × Bool) :=
  l.flatMap fun x ↦
    if x.2 then (φ (FreeGroup.of x.1)).toWord else (φ (FreeGroup.of x.1))⁻¹.toWord

/-- The transition matrix: entry `(i, j)` counts the letters at `i` in the image of `j`
(§1.1). -/
def transitionMatrix (φ : FreeGroup α →* FreeGroup α) : Matrix α α ℕ :=
  Matrix.of fun i j ↦ (φ (FreeGroup.of j)).toWord.countP fun x ↦ x.1 = i

theorem mk_subst (φ : FreeGroup α →* FreeGroup α) (l : List (α × Bool)) :
    FreeGroup.mk (subst φ l) = φ (FreeGroup.mk l) := by
  sorry

theorem norm_apply_le (φ : FreeGroup α →* FreeGroup α) (g : FreeGroup α) :
    FreeGroup.norm (φ g) ≤ (subst φ g.toWord).length := by
  sorry

/-- The train track property, in the form of the criterion of §1.2: no generator is sent to
`1`, and no cancellation occurs in the iterated substitutions of the generators. -/
def IsTrainTrack (φ : FreeGroup α →* FreeGroup α) : Prop :=
  (∀ a, φ (FreeGroup.of a) ≠ 1) ∧
    ∀ (k : ℕ) (a : α), FreeGroup.IsReduced ((subst φ)^[k] [(a, true)])

/-- Endomorphisms with nonempty positive images are train track maps (§1.2). -/
theorem isTrainTrack_of_positive (φ : FreeGroup α →* FreeGroup α)
    (h : ∀ a, (φ (FreeGroup.of a)).toWord ≠ [] ∧
      ∀ x ∈ (φ (FreeGroup.of a)).toWord, x.2 = true) :
    IsTrainTrack φ := by
  sorry

/-- For a train track map, word lengths of iterated images are column sums of powers of the
transition matrix (§1.3). -/
theorem norm_iterate_of [Fintype α] (φ : FreeGroup α →* FreeGroup α) (h : IsTrainTrack φ)
    (k : ℕ) (a : α) :
    FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) = ∑ i, (transitionMatrix φ ^ k) i a := by
  sorry

/-! ## Layer 2: growth -/

/-- A train track map with irreducible transition matrix grows like the powers of a number
`r ≥ 1`, the Perron–Frobenius eigenvalue (§§2.1, 2.2). -/
theorem exists_growth_bounds [Fintype α] [Nonempty α] (φ : FreeGroup α →* FreeGroup α)
    (h : IsTrainTrack φ)
    (hM : ((transitionMatrix φ).map (Nat.cast : ℕ → ℝ)).IsIrreducible) :
    ∃ r : ℝ, 1 ≤ r ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ (k : ℕ) (a : α),
      c * r ^ k ≤ FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) ∧
      (FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) : ℝ) ≤ C * r ^ k := by
  sorry

/-! ## Layer 3: examples -/

/-- The automorphism `x ↦ z y`, `y ↦ z`, `z ↦ x` of §3.1, with `x, y, z = 0, 1, 2`. -/
def bookExample : FreeGroup (Fin 3) →* FreeGroup (Fin 3) :=
  FreeGroup.lift ![FreeGroup.of 2 * FreeGroup.of 1, FreeGroup.of 2, FreeGroup.of 0]

theorem isTrainTrack_bookExample : IsTrainTrack bookExample := by
  sorry

/-- The characteristic polynomial of its transition matrix is `X³ − X − 1` (§3.1). -/
theorem charpoly_transitionMatrix_bookExample :
    ((transitionMatrix bookExample).map (Nat.cast : ℕ → ℤ)).charpoly =
      Polynomial.X ^ 3 - Polynomial.X - 1 := by
  sorry

end TauCetiRoadmap.TrainTracks
