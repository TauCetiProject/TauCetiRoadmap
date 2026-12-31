module

public import Mathlib.Data.Rat.Floor
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
The roadmap is README.md; this file is not the roadmap. These are suggested declaration
forms for selected targets. They are not exhaustive, and discharging them does not
complete the roadmap.
-/

public noncomputable section

namespace TauCetiRoadmap.QuantumLefschetz

variable {R : Type*} [CommRing R]

/-- Euler modification for a nef line bundle of degree d and equivariant root u. -/
def eulerFactor (u z : R) (d : ℕ) : R :=
  ∏ k ∈ Finset.range d, (u + ((k : R) + 1) * z)

theorem eulerFactor_add (u z : R) (d e : ℕ) :
    eulerFactor u z (d + e) = eulerFactor u z d * eulerFactor (u + d * z) z e := by
  sorry

/-- Coefficientwise modification. The degree functions are intersections with nef summands. -/
def modify {D ι : Type*} [Fintype ι] (J : D → R) (deg : ι → D → ℕ)
    (u : ι → R) (z : R) : D → R :=
  fun d => J d * ∏ i, eulerFactor (u i) z (deg i d)

theorem modify_map {D ι A : Type*} [Fintype ι] [CommRing A] (φ : R →+* A)
    (J : D → R) (deg : ι → D → ℕ) (u : ι → R) (z : R) :
    φ ∘ modify J deg u z = modify (φ ∘ J) deg (φ ∘ u) (φ z) := by
  sorry

/-- Euler modification at a nonnegative orbifold degree, including input weights. -/
def orbifoldEulerFactor (ι : ℚ →+* R) (u z : R) (b : ℚ) : R :=
  ∏ a ∈ Finset.range ⌈b⌉₊, (u + ι (b - a) * z)

theorem orbifoldEulerFactor_nat (ι : ℚ →+* R) (u z : R) (d : ℕ) :
    orbifoldEulerFactor ι u z d = eulerFactor u z d := by
  sorry

theorem orbifoldEulerFactor_half (ι : ℚ →+* R) (u z : R) :
    orbifoldEulerFactor ι u z (1/2) = u + ι (1/2) * z := by
  sorry

end TauCetiRoadmap.QuantumLefschetz
