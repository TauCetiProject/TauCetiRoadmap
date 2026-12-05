import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Data.List.Perm.Basic

/-!
# Movies of knotted surfaces relative to the boundary: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements fix the bookkeeping of the Morse Euler count of README §§2.2–2.4 on words of
Morse events, which the geometric theorems refine.

* `MorseEvent` lists the three elementary Morse events of §2.1 with their indices.
* `morseEulerCount` is `#births − #saddles + #deaths` (§2.2).
* It is additive under concatenation of movies, invariant under distant interchange (any
  permutation of the events), and zero on each cancelling pair of §2.4.

The geometric headlines need carriers that the pinned libraries do not have: tangles in a
3-manifold relative to boundary points and the cornered product `M × [0, 1]` (Layer 1), Morse
movies and their realization as surfaces (Layer 2), diagrams on surfaces with boundary ports
(Layer 3), and diagram movies with the Carter–Saito relations (Layer 4). In particular the
identification of the count with `χ(Σ) − |E|/2` (§2.3) and the presentation and completeness
theorems (§§2.3, 2.4, 4.2) are not stated here, and nothing is stated in their place.
-/

namespace TauCetiRoadmap.KnottedSurfaceMovies

/-- The elementary Morse events of a movie (README §2.1). -/
inductive MorseEvent
  /-- A birth: an index-`0` critical point of the time function. -/
  | birth
  /-- A saddle along a band: an index-`1` critical point. -/
  | saddle
  /-- A death: an index-`2` critical point. -/
  | death
  deriving DecidableEq, Repr

/-- The Morse index of the critical point of the time function at an event. -/
def MorseEvent.index : MorseEvent → ℕ
  | .birth => 0
  | .saddle => 1
  | .death => 2

/-- The Morse Euler count `#births − #saddles + #deaths` of the events of a movie, in order
(README §2.2). -/
def morseEulerCount (w : List MorseEvent) : ℤ :=
  (w.map fun e => (-1 : ℤ) ^ e.index).sum

/-- The count is additive under concatenation of movies. -/
theorem morseEulerCount_append (w w' : List MorseEvent) :
    morseEulerCount (w ++ w') = morseEulerCount w + morseEulerCount w' := by
  sorry

/-- Distant interchange reorders events; the count does not see the order. -/
theorem morseEulerCount_perm {w w' : List MorseEvent} (h : w.Perm w') :
    morseEulerCount w = morseEulerCount w' := by
  sorry

/-- A birth followed by a saddle, the cancelling pair of README §2.4, has count `0`, as a path
does. -/
theorem morseEulerCount_birth_saddle : morseEulerCount [.birth, .saddle] = 0 := by
  sorry

/-- A saddle followed by a death, the time reversal of the cancelling pair, has count `0`. -/
theorem morseEulerCount_saddle_death : morseEulerCount [.saddle, .death] = 0 := by
  sorry

/-- The torus movie (birth, split, merge, death) has count `0 = χ(T²)`, while the sphere movie
(birth, death) has count `2 = χ(S²)` (README §2.3, Checks). -/
theorem morseEulerCount_torus_sphere :
    morseEulerCount [.birth, .saddle, .saddle, .death] = 0 ∧
      morseEulerCount [.birth, .death] = 2 := by
  sorry

/-- The projective plane movie (birth, saddle along a half-twisted band, death) has count
`1 = χ(ℝP²)`: in the unoriented setting the count also computes the Euler characteristic of
non-orientable surfaces (README §2.1, Checks). -/
theorem morseEulerCount_projectivePlane : morseEulerCount [.birth, .saddle, .death] = 1 := by
  sorry

end TauCetiRoadmap.KnottedSurfaceMovies
