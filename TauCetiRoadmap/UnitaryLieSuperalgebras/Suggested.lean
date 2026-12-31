import TauCetiRoadmap.LieSuperalgebras.Suggested
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.InnerProductSpace.Basic

/-!
# Unitary representations of Lie superalgebras

The roadmap is `README.md`, which is definitive. This file suggests forms for selected targets.
It is not an exhaustive checklist. Statements with `sorry` are goals.

Modules of `gl(m|n)` and `osp(2|2n)` are given by operators, as in LieSuperalgebras. The sign `s` is `1`
for the star operation of type (1) and `-1` for the one of type (2). A block of size `m + 1` has the last
index `m`, and indices start at zero.
-/

namespace UnitaryLieSuperalgebras

open LieSuperalgebras

/-! ## Contravariant forms -/

section Forms

variable {m n : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V]

/-- A positive definite even Hermitian form, conjugate-linear in the first argument. -/
structure PositiveForm (P : Module.End ℂ V) where
  h : V →ₗ⋆[ℂ] V →ₗ[ℂ] ℂ
  hermitian : ∀ x y, h x y = star (h y x)
  positive : ∀ x, x ≠ 0 → 0 < (h x x).re
  graded : ∀ x y, h (P x) (P y) = h x y

/-- Contravariance for the star operation `E_ab ↦ E_ba`, with the sign `s` on odd units (§0.2). -/
def GlContravariant (A : GlAction ℂ m n V) (s : ℤˣ) (H : PositiveForm A.P) : Prop :=
  ∀ i j x y, H.h (A.X i j x) y = (if oddUnit i j then (s : ℂ) else 1) * H.h x (A.X j i y)

def GlUnitary (A : GlAction ℂ m n V) (s : ℤˣ) : Prop :=
  ∃ H : PositiveForm A.P, GlContravariant A s H

/-- Contravariance for the star operations of `osp(2|2n)` (§0.2). -/
structure OspContravariant (A : OspAction ℂ n V) (s : ℤˣ) (H : PositiveForm A.P) : Prop where
  a : ∀ i j x y, H.h (A.a i j x) y = H.h x (A.a j i y)
  Ω : ∀ x y, H.h (A.Ω x) y = H.h x (A.Ω y)
  ψ : ∀ i x y, H.h (A.ψ i x) y = (s : ℂ) * H.h x (A.φ i y)

def OspUnitary (A : OspAction ℂ n V) (s : ℤˣ) : Prop :=
  ∃ H : PositiveForm A.P, OspContravariant A s H

/-- Modules of both types (§1.3). -/
theorem GlUnitary.odd_eq_zero_of_both [FiniteDimensional ℂ V] {A : GlAction ℂ m n V}
    (h₁ : GlUnitary A 1) (h₂ : GlUnitary A (-1)) (i j : Idx m n) (hij : oddUnit i j = true) :
    A.X i j = 0 := by
  sorry

end Forms

/-! ## The general linear Lie superalgebra -/

section GeneralLinear

variable {m n : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V]
  (a : Fin (m + 1) → ℝ) (b : Fin (n + 1) → ℝ)

def HasGlWeight (A : GlAction ℂ (m + 1) (n + 1) V) : Prop :=
  ∃ p v, A.Highest (fun i => (a i : ℂ)) (fun j => (b j : ℂ)) p v

/-- The condition of the summary for type (1). -/
def GlAdmissibleOne : Prop :=
  a (Fin.last m) + b (Fin.last n) > (n : ℝ) ∨
    ∃ j : Fin (n + 1), a (Fin.last m) + b j = ((j : ℕ) : ℝ) ∧ b j = b (Fin.last n)

/-- The condition of §3.5 for type (2). -/
def GlAdmissibleTwo : Prop :=
  a 0 + b 0 < -(m : ℝ) ∨ ∃ i : Fin (m + 1), a 0 + b 0 = ((i : ℕ) : ℝ) - m ∧ a i = a 0

/-- Necessity (§3.1), without assumptions of simplicity, integrality or finite dimension. -/
theorem glAdmissibleOne_of_unitary (A : GlAction ℂ (m + 1) (n + 1) V) (hu : GlUnitary A 1)
    (hb : Antitone b) (hv : HasGlWeight a b A) : GlAdmissibleOne a b := by
  sorry

theorem gl_unitary_one_iff [FiniteDimensional ℂ V] (A : GlAction ℂ (m + 1) (n + 1) V)
    (hA : A.Simple) (hv : HasGlWeight a b A) : GlUnitary A 1 ↔ GlAdmissibleOne a b := by
  sorry

theorem gl_unitary_two_iff [FiniteDimensional ℂ V] (A : GlAction ℂ (m + 1) (n + 1) V)
    (hA : A.Simple) (hv : HasGlWeight a b A) : GlUnitary A (-1) ↔ GlAdmissibleTwo a b := by
  sorry

/-- The classification for type (1) as an existence statement (§3.4). -/
theorem exists_gl_unitary_one_iff :
    (∃ d : ℕ, ∃ A : GlAction ℂ (m + 1) (n + 1) (Fin d → ℂ),
      A.Simple ∧ GlUnitary A 1 ∧ HasGlWeight a b A) ↔
      TauCeti.IsGlDominantIntegral a ∧ TauCeti.IsGlDominantIntegral b ∧ GlAdmissibleOne a b := by
  sorry

theorem GlUnitary.exists_real_weight [FiniteDimensional ℂ V] (A : GlAction ℂ (m + 1) (n + 1) V)
    (hA : A.Simple) {s : ℤˣ} (hu : GlUnitary A s) :
    ∃ (a : Fin (m + 1) → ℝ) (b : Fin (n + 1) → ℝ), HasGlWeight a b A := by
  sorry

end GeneralLinear

/-! ## The orthosymplectic family -/

section Orthosymplectic

variable {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] (l : Fin (n + 1) → ℕ) (w : ℝ)

def HasOspWeight (A : OspAction ℂ (n + 1) V) : Prop :=
  ∃ p v, A.Highest (fun i => (l i : ℂ)) (w : ℂ) p v

/-- §4.1. -/
theorem osp_unitary_one_iff [FiniteDimensional ℂ V] (A : OspAction ℂ (n + 1) V) (hA : A.Simple)
    (hv : HasOspWeight l w A) : OspUnitary A 1 ↔ w ≤ -(l 0 : ℝ) := by
  sorry

/-- §4.3. The rank is `n + 1`, and `j` starts at zero. -/
theorem osp_unitary_two_iff [FiniteDimensional ℂ V] (A : OspAction ℂ (n + 1) V) (hA : A.Simple)
    (hv : HasOspWeight l w A) :
    OspUnitary A (-1) ↔
      w > (l 0 : ℝ) + 2 * (n + 1) ∨
      (∃ j : Fin (n + 1), l j = l 0 ∧ w = (l 0 : ℝ) + 2 * (n + 1) - (j : ℕ)) ∨
      (l = 0 ∧ w = 0) := by
  sorry

end Orthosymplectic

end UnitaryLieSuperalgebras
