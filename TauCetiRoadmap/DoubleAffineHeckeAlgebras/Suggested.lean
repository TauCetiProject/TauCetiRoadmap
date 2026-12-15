import Mathlib

/-! Target signatures for the cyclic GL_N presentation and normalized Y-elements.
The README is the roadmap. PBW needs the affine quotient and its transport;
faithfulness and E_a need the Laurent action of AffineHeckePolynomialRepresentations.
Symmetrization, evaluation, principal evaluation, Pieri and Hall norms need the
P-basis and difference operators planned by MacdonaldPolynomials §§1.1–1.2.
The alcove expansion additionally constructs walk and root-sequence carriers.
These are not existing declarations at the pins. No opaque DAHA/E carrier is
assumed. `sorry` marks unproved roadmap specifications.
-/
universe u
namespace TauCetiRoadmap.DoubleAffineHeckeAlgebras
noncomputable section
/-- The affine relations are repeated as input fields of the DAHA presentation,
not a second construction or PBW theorem for the affine algebra. -/
structure CyclicData (k A : Type u) [CommRing k] [Ring A] [Algebra k A]
    (q t : kˣ) (n : ℕ) where
  X : Fin (n + 1) → Aˣ
  T : Fin n → Aˣ
  x_comm : ∀ i j, X i * X j = X j * X i
  quadratic : ∀ i, (T i : A) * (T i : A) =
    algebraMap k A ((t : k) - 1) * (T i : A) + algebraMap k A (t : k)
  braid : ∀ i j, i.val + 1 = j.val → T i * T j * T i = T j * T i * T j
  distant : ∀ i j, i.val + 1 < j.val → T i * T j = T j * T i
  cross : ∀ i, (T i : A) * (X i.castSucc : A) * (T i : A) =
    algebraMap k A (t : k) * (X i.succ : A)
  cross_distant : ∀ i j, j ≠ i.castSucc → j ≠ i.succ →
    (T i : A) * (X j : A) = (X j : A) * (T i : A)
  π : Aˣ
  cyclic_x : ∀ i : Fin n, π * X i.castSucc * π⁻¹ = X i.succ
  wrap_x : (π : A) * (X (Fin.last n) : A) * ((π⁻¹ : Aˣ) : A) =
    algebraMap k A (↑(q⁻¹) : k) * (X 0 : A)
  cyclic_t : ∀ i j : Fin n, i.val + 1 = j.val → π * T i * π⁻¹ = T j
  wrap_t : ∀ i : Fin n, i.val + 1 = n →
    π^2 * T i * (π⁻¹)^2 = T ⟨0, Nat.lt_of_le_of_lt (Nat.zero_le i.val) i.isLt⟩

variable {k A : Type u} [CommRing k] [Ring A] [Algebra k A]
  {q t : kˣ} {n : ℕ}
/-- The normalized Y-element with increasing products and a unit scalar. -/
def Y (d : CyclicData k A q t n) (i : Fin (n + 1)) : A :=
  algebraMap k A (↑(t ^ ((i.val : ℤ) - n)) : k) *
    ((List.finRange n).filter (fun j => i.val ≤ j.val)).foldl
      (fun a j => a * (d.T j : A)) 1 * ((d.π⁻¹ : Aˣ) : A) *
    ((List.finRange n).filter (fun j => j.val < i.val)).foldl
      (fun a j => a * (((d.T j)⁻¹ : Aˣ) : A)) 1

/-- Commuting Y's follow from the cyclic relations, including the n=0 torus case. -/
theorem Y_commute (d : CyclicData k A q t n) (i j : Fin (n + 1)) :
    Y d i * Y d j = Y d j * Y d i := by
  sorry

/-- A definition-level check of the scalar, not a relation-dependent theorem. -/
theorem Y_cross (d : CyclicData k A q t n) (i : Fin n) :
    (((d.T i)⁻¹ : Aˣ) : A) * Y d i.castSucc * (((d.T i)⁻¹ : Aˣ) : A) =
      algebraMap k A (↑(t⁻¹) : k) * Y d i.succ := by
  sorry
end
end TauCetiRoadmap.DoubleAffineHeckeAlgebras
