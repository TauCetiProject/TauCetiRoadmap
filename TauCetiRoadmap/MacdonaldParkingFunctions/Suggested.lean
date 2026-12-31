import Mathlib

/-! # Finite parking-polynomial signatures

These are finite-alphabet source conventions and symmetry targets. The README
specifies the rational power-sum substitutions and coefficient inversions;
these signatures encode only the finite parking-word part. The stable
modified Macdonald basis, plethystic operators, partial-path representation and
compositional shuffle theorem require the carriers and proofs in README; they
are not claimed to be available at the pins. Labels in Fin m encode 1,...,m.
The source uses decreasing vertical labels and ordered attack pairs.
Every sorry below is an unproved specification.
-/
namespace TauCetiRoadmap.MacdonaldParkingFunctions
noncomputable section
open scoped BigOperators
/-- Integer polynomial coefficients in the two independent parameters q,t. -/
abbrev Coefficients := MvPolynomial (Fin 2) ℤ
/-- Finite-alphabet polynomials over the q,t coefficient ring. -/
abbrev ParkingPoly (m : ℕ) := MvPolynomial (Fin m) Coefficients
/-- The dinv parameter. -/
def q : Coefficients := MvPolynomial.X 0
/-- The area parameter. -/
def t : Coefficients := MvPolynomial.X 1

/-- Area sequences of paths above the diagonal, in zero-indexed rows. -/
def DyckArea {n : ℕ} (a : Fin n → Fin n) : Prop :=
  (∀ i : Fin n, (a i).val ≤ i.val) ∧
  ∀ i j : Fin n, j.val = i.val + 1 → (a j).val ≤ (a i).val + 1

/-- Decreasing labels on successive vertical North steps. -/
def wordParking {n m : ℕ} (a : Fin n → Fin n) (w : Fin n → Fin m) : Prop :=
  ∀ i j : Fin n, j.val = i.val + 1 →
    i.val + 1 - (a i).val = j.val + 1 - (a j).val → w j < w i

/-- Both types are ordered, matching Carlsson–Mellit §2.2. -/
def attack {n : ℕ} (a : Fin n → Fin n) (i j : Fin n) : Prop :=
  (i < j ∧ a i = a j) ∨ (j < i ∧ (a j).val = (a i).val + 1)

/-- Sum of the Dyck area sequence. -/
def area {n : ℕ} (a : Fin n → Fin n) : ℕ := ∑ i, (a i).val

/-- Number of ordered attacks with strictly decreasing word labels. -/
def wordDinv {n m : ℕ} (a : Fin n → Fin n) (w : Fin n → Fin m) : ℕ := by
  classical
  exact (Finset.univ.filter (fun ij : Fin n × Fin n =>
    attack a ij.1 ij.2 ∧ w ij.2 < w ij.1)).card

/-- Sum over all Dyck area sequences and their decreasing-column parking words,
weighted by q^dinv t^area and the product of word-label variables. -/
def parkingPolynomial (n m : ℕ) : ParkingPoly m := by
  classical
  exact ∑ a ∈ (Finset.univ.filter (fun a : Fin n → Fin n => DyckArea a)),
    ∑ w ∈ (Finset.univ.filter (fun w : Fin n → Fin m => wordParking a w)),
      MvPolynomial.C (q ^ wordDinv a w * t ^ area a) * ∏ i, MvPolynomial.X (w i)

/-- Source characteristic-function symmetry, before the shuffle endpoint. -/
theorem parkingPolynomial_isSymmetric (n m : ℕ) :
    (parkingPolynomial n m).IsSymmetric := by
  sorry

/-- Finite size-one sanity check of the label convention. -/
theorem parkingPolynomial_one (m : ℕ) :
    parkingPolynomial 1 m = ∑ i : Fin m, MvPolynomial.X i := by
  sorry

/-- Finite size-two sanity check of the label and attack conventions. -/
theorem parkingPolynomial_two (m : ℕ) :
    parkingPolynomial 2 m = (∑ i : Fin m, MvPolynomial.X i ^ 2) +
      MvPolynomial.C (1 + q + t) *
        ∑ ij ∈ (Finset.univ.filter (fun ij : Fin m × Fin m => ij.1 < ij.2)),
          MvPolynomial.X ij.1 * MvPolynomial.X ij.2 := by
  sorry

/-- Layer 3's q,t-symmetry consequence on the finite parking carrier. -/
theorem parkingPolynomial_qt_symm (n m : ℕ) :
    MvPolynomial.map (MvPolynomial.rename (Equiv.swap (0 : Fin 2) 1) :
      Coefficients →ₐ[ℤ] Coefficients).toRingHom (parkingPolynomial n m) =
      parkingPolynomial n m := by
  sorry

end
end TauCetiRoadmap.MacdonaldParkingFunctions
