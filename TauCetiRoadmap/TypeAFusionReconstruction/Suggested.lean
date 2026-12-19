import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.Ring.Parity

/-!
# Suggested interfaces for TypeAFusionReconstruction

The README is definitive. These suggested forms are not an exhaustive
checklist. They state the scalar cyclic pentagon/hexagon interfaces of
section 0.2 against existing scalar APIs. The reconstruction headlines
need the actual marked Verlinde-ring/quantum-model carriers of 0.1 and
the centralizer towers of 1.1, which are not native at the pins. The
marked ribbon-equivalence statement also needs their specified dimension
and twist data; it is not replaced by an unspecified `Prop` field.

These signatures have not been Lean-checked by the author on this head.
Prepared aided by Muse Spark and Codex.
-/

namespace TauCetiRoadmap.TypeAFusionReconstruction

def cyclicAssociator (N : ℕ) (η : ℂ) (i j l : ℕ) : ℂ :=
  if i + j < N then 1 else η ^ l

def cyclicCrossing (s : ℂ) (i j : ℕ) : ℂ := s ^ (i * j)

theorem cyclic_pentagon (N : ℕ) (hN : 0 < N) (η : ℂ)
    (hη : η ^ N = 1) (i j k l : ℕ)
    (hi : i < N) (hj : j < N) (hk : k < N) (hl : l < N) :
    cyclicAssociator N η ((i + j) % N) k l *
      cyclicAssociator N η i j ((k + l) % N) =
    cyclicAssociator N η i j k *
      cyclicAssociator N η i ((j + k) % N) l *
      cyclicAssociator N η j k l := by
  sorry

theorem cyclic_crossing_unit (s : ℂ) (i : ℕ) :
    cyclicCrossing s 0 i = 1 ∧ cyclicCrossing s i 0 = 1 := by
  simp [cyclicCrossing]

theorem sign_hexagons (N : ℕ) (hN : 0 < N) (hEven : Even N)
    (s : ℂ) (hs : s ^ N = -1) (i j k : ℕ)
    (hi : i < N) (hj : j < N) (hk : k < N) :
    (cyclicCrossing s i ((j + k) % N) *
      cyclicAssociator N (-1) i j k * cyclicAssociator N (-1) j k i =
      cyclicAssociator N (-1) j i k *
        cyclicCrossing s i j * cyclicCrossing s i k) ∧
    (cyclicCrossing s ((i + j) % N) k * cyclicAssociator N (-1) i k j =
      cyclicAssociator N (-1) i j k * cyclicCrossing s j k *
        cyclicCrossing s i k * cyclicAssociator N (-1) k i j) := by
  sorry

end TauCetiRoadmap.TypeAFusionReconstruction
