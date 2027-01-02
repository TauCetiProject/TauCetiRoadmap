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

The following results of the README have no statement here.
* The theorems of §1.4 on trivial modules, for `osp(M|2n)` with `M ≠ 2`, for `psl(n|n)` and for type II, and the
  restriction to `sl(m|n)` in §5.1. LieSuperalgebras suggests no form for these algebras or their modules, and the
  operators of `GlAction` and `OspAction` do not cover them.
* Star operations on a Lie superalgebra and the uniqueness of the compact ones (§§0.1–0.5). Here a star operation
  occurs only through its values on the generators, in `GlContravariant` and `OspContravariant`.
* The induced form and the positivity criterion (§§2.2–2.3), which refer to the Kac module.
* The simple constituents of tensor powers (§3.7), which need the tensor product of modules.
* The lowest components (§3.6 and §4.2), which are steps towards §3.7 and §4.3.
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

/-- A module of `gl(m|n)` is unitary of type (1) for `s = 1`, and of type (2) for `s = -1` (§1.1). -/
def GlUnitary (A : GlAction ℂ m n V) (s : ℤˣ) : Prop :=
  ∃ H : PositiveForm A.P, GlContravariant A s H

/-- Contravariance for the star operations of `osp(2|2n)` (§0.2). -/
structure OspContravariant (A : OspAction ℂ n V) (s : ℤˣ) (H : PositiveForm A.P) : Prop where
  a : ∀ i j x y, H.h (A.a i j x) y = H.h x (A.a j i y)
  Ω : ∀ x y, H.h (A.Ω x) y = H.h x (A.Ω y)
  ψ : ∀ i x y, H.h (A.ψ i x) y = (s : ℂ) * H.h x (A.φ i y)

/-- A module of `osp(2|2n)` is unitary of type (1) for `s = 1`, and of type (2) for `s = -1` (§1.1). -/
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

/-- The module has a highest weight vector of the real weight `(a | b)`, of either parity. -/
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

/-- The classification for type (1) (§3.4). -/
theorem gl_unitary_one_iff [FiniteDimensional ℂ V] (A : GlAction ℂ (m + 1) (n + 1) V)
    (hA : A.Simple) (hv : HasGlWeight a b A) : GlUnitary A 1 ↔ GlAdmissibleOne a b := by
  sorry

/-- The classification for type (2) (§3.5). -/
theorem gl_unitary_two_iff [FiniteDimensional ℂ V] (A : GlAction ℂ (m + 1) (n + 1) V)
    (hA : A.Simple) (hv : HasGlWeight a b A) : GlUnitary A (-1) ↔ GlAdmissibleTwo a b := by
  sorry

/-- The classification for type (1) as an existence statement (§3.4). -/
theorem exists_gl_unitary_one_iff :
    (∃ d : ℕ, ∃ A : GlAction ℂ (m + 1) (n + 1) (Fin d → ℂ),
      A.Simple ∧ GlUnitary A 1 ∧ HasGlWeight a b A) ↔
      TauCeti.IsGlDominantIntegral a ∧ TauCeti.IsGlDominantIntegral b ∧ GlAdmissibleOne a b := by
  sorry

/-- The highest weight of a simple unitary module is real (§3.4). -/
theorem GlUnitary.exists_real_weight [FiniteDimensional ℂ V] (A : GlAction ℂ (m + 1) (n + 1) V)
    (hA : A.Simple) {s : ℤˣ} (hu : GlUnitary A s) :
    ∃ (a : Fin (m + 1) → ℝ) (b : Fin (n + 1) → ℝ), HasGlWeight a b A := by
  sorry

end GeneralLinear

/-! ## The orthosymplectic family -/

section Orthosymplectic

variable {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] (l : Fin (n + 1) → ℕ) (w : ℝ)

/-- The module has a highest weight vector of the weight `(l | w)` with natural numbers `l i` and real `w`,
of either parity. -/
def HasOspWeight (A : OspAction ℂ (n + 1) V) : Prop :=
  ∃ p v, A.Highest (fun i => (l i : ℂ)) (w : ℂ) p v

/-- The classification for type (1) (§4.1). -/
theorem osp_unitary_one_iff [FiniteDimensional ℂ V] (A : OspAction ℂ (n + 1) V) (hA : A.Simple)
    (hv : HasOspWeight l w A) : OspUnitary A 1 ↔ w ≤ -(l 0 : ℝ) := by
  sorry

/-- The classification for type (2) (§4.3). The rank is `n + 1`, and `j` starts at zero. -/
theorem osp_unitary_two_iff [FiniteDimensional ℂ V] (A : OspAction ℂ (n + 1) V) (hA : A.Simple)
    (hv : HasOspWeight l w A) :
    OspUnitary A (-1) ↔
      w > (l 0 : ℝ) + 2 * (n + 1) ∨
      (∃ j : Fin (n + 1), l j = l 0 ∧ w = (l 0 : ℝ) + 2 * (n + 1) - (j : ℕ)) ∨
      (l = 0 ∧ w = 0) := by
  sorry

end Orthosymplectic

end UnitaryLieSuperalgebras
