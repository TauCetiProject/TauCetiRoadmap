import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Ring.Parity

/-!
# Suggested interfaces for TypeAFusionReconstruction

The README is definitive. These suggested forms are not an exhaustive
checklist. They state the scalar cyclic pentagon/hexagon interfaces of
section 0.2 against existing scalar APIs. The other headline statements
need carriers that are not native at the pins: the reconstruction of 1.1
needs the marked Verlinde-ring and quantum-model carriers of 0.1 and the
centralizer towers; the 2N braidings of 1.2, the ribbon recognition of
2.1, the counts and modularity criterion of 2.2 and the factorization of
3.1 need the tilting quotient and the Kac–Walton ring, which the pinned
Tau Ceti does not provide. The marked ribbon-equivalence statement also
needs their specified dimension and twist data; it is not replaced by an
unspecified `Prop` field.
-/

namespace TauCetiRoadmap.TypeAFusionReconstruction

/-- The normalized cyclic cocycle `ωη(i,j,l) = η^(l·⌊(i+j)/N⌋)` on representatives
`i, j, l < N` of `ℤ/N` (README, Conventions and §0.2). -/
def cyclicAssociator (N : ℕ) (η : ℂ) (i j l : ℕ) : ℂ :=
  if i + j < N then 1 else η ^ l

/-- The scalar hexagon correction `r(i,j) = s^(ij)` of README §0.2. -/
def cyclicCrossing (s : ℂ) (i j : ℕ) : ℂ := s ^ (i * j)

/-- The pentagon (cocycle) identity for `cyclicAssociator` when `η^N = 1` (README §0.2). -/
theorem cyclic_pentagon (N : ℕ) (hN : 0 < N) (η : ℂ)
    (hη : η ^ N = 1) (i j k l : ℕ)
    (hi : i < N) (hj : j < N) (hk : k < N) (hl : l < N) :
    cyclicAssociator N η ((i + j) % N) k l *
      cyclicAssociator N η i j ((k + l) % N) =
    cyclicAssociator N η i j k *
      cyclicAssociator N η i ((j + k) % N) l *
      cyclicAssociator N η j k l := by
  sorry

/-- Sanity check of the normalization `r(0,j) = r(i,0) = 1` of README §0.2; it holds by
definition and asks for nothing. -/
theorem cyclic_crossing_unit (s : ℂ) (i : ℕ) :
    cyclicCrossing s 0 i = 1 ∧ cyclicCrossing s i 0 = 1 := by
  simp [cyclicCrossing]

/-- Both hexagon identities for the sign cocycle `ω₋₁` and the correction `r(i,j) = s₀^(ij)`
with `s₀^N = −1`, for even `N` (README §0.2). -/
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
