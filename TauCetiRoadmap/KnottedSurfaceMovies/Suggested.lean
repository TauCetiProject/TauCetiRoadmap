import Mathlib

/-!
# Movies of knotted surfaces relative to the boundary: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These definitions fix the conventions of the Morse Euler count of README §2.2 on words of Morse
events, which the geometric theorems refine.

* `MorseEvent` lists the three elementary Morse events of §2.1, and `MorseEvent.index` the index
  of each event's critical point.
* `morseEulerCount` is `#births − #saddles + #deaths` (§2.2).

The combinatorial facts about the count (additivity under concatenation, invariance under
reordering, the values on the cancelling pairs of §2.4 and on the sphere, torus and `ℝP²` movies)
are immediate computations, so no theorem target is stated for them here; the README carries the
sphere and `ℝP²` values as Checks of §§2.1 and 2.3.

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

end TauCetiRoadmap.KnottedSurfaceMovies
