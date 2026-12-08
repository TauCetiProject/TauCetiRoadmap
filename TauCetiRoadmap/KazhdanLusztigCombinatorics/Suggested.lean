import Mathlib
import TauCeti.GroupTheory.Coxeter.Bruhat

/-! Target signatures for the combinatorial R and Kazhdan–Lusztig families.
The Coxeter system, reduced words and descents are native Mathlib objects.
Bruhat order and its subword/lifting theorems are native TauCeti objects;
local finiteness must be proved
before the finite-support interval convolution is used in the existence proof.
The bounded reciprocal is a polynomial, avoiding informal negative powers.
The README additionally constructs reflection orders, distinguished masks and
path/lattice-path enumerators; they are not existing declarations at these pins.
All `sorry` declarations are unproved specifications.
-/

namespace TauCetiRoadmap.KazhdanLusztigCombinatorics
noncomputable section
variable {B W : Type*} [Group W] {M : CoxeterMatrix B}

/-- The existing TauCeti Bruhat order, used without rebuilding its relation. -/
abbrev Bruhat (cs : CoxeterSystem M W) (u v : W) : Prop := cs.BruhatLE u v

/-- The defining counting-polynomial recurrence, with right descents. -/
def RConditions (cs : CoxeterSystem M W) (R : W → W → Polynomial ℤ) : Prop := by
  classical
  exact (∀ u v, ¬ Bruhat cs u v → R u v = 0) ∧
    (∀ u, R u u = 1) ∧
    (∀ u v i, cs.IsRightDescent v i →
      R u v = if cs.IsRightDescent u i then R (u * cs.simple i) (v * cs.simple i)
        else Polynomial.X * R (u * cs.simple i) (v * cs.simple i) +
          (Polynomial.X - 1) * R u (v * cs.simple i))

/-- The polynomial x^d p(1/x), for polynomials of degree at most d. -/
def reciprocal (d : ℕ) (p : Polynomial ℤ) : Polynomial ℤ :=
  ∑ i ∈ Finset.range (d + 1), Polynomial.C (p.coeff i) * Polynomial.X ^ (d - i)

/-- Interval convolution; Bruhat local finiteness supplies finite support. -/
def intervalConvolution (cs : CoxeterSystem M W)
    (R P : W → W → Polynomial ℤ) (u v : W) : Polynomial ℤ := by
  classical
  exact ∑ᶠ a : W, if Bruhat cs u a ∧ Bruhat cs a v then R u a * P a v else 0

/-- Support, diagonal, strict half-degree bound and the reciprocal identity. -/
def PConditions (cs : CoxeterSystem M W)
    (R P : W → W → Polynomial ℤ) : Prop :=
  (∀ u v, ¬ Bruhat cs u v → P u v = 0) ∧
  (∀ u, P u u = 1) ∧
  (∀ u v, Bruhat cs u v → u ≠ v →
    2 * (P u v).natDegree < cs.length v - cs.length u) ∧
  (∀ u v, Bruhat cs u v →
    reciprocal (cs.length v - cs.length u) (P u v) = intervalConvolution cs R P u v)

/-- Every Bruhat interval is finite, even in an infinite Coxeter group. -/
theorem interval_finite (cs : CoxeterSystem M W) (u v : W) :
    Set.Finite {a : W | Bruhat cs u a ∧ Bruhat cs a v} := by
  sorry

/-- Existence includes consistency across different right-descent choices. -/
theorem exists_unique_R (cs : CoxeterSystem M W) :
    ∃! R : W → W → Polynomial ℤ, RConditions cs R := by
  sorry

/-- The combinatorial KL family is characterized without representation theory. -/
theorem exists_unique_P (cs : CoxeterSystem M W)
    (R : W → W → Polynomial ℤ) (hR : RConditions cs R) :
    ∃! P : W → W → Polynomial ℤ, PConditions cs R P := by
  sorry

/-- The constant coefficient is one on every nonempty comparable interval. -/
theorem P_constant (cs : CoxeterSystem M W) (R P : W → W → Polynomial ℤ)
    (hR : RConditions cs R) (hP : PConditions cs R P)
    (u v : W) (huv : Bruhat cs u v) : (P u v).coeff 0 = 1 := by
  sorry

end
end TauCetiRoadmap.KazhdanLusztigCombinatorics
