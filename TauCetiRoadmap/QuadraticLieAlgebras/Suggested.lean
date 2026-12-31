import Mathlib

/-!
# Quadratic Lie algebras: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives suggested forms, not an
exhaustive checklist: the quadratic carrier, radicals, the double-extension bracket and form, the
free nilpotent correspondence and the exponential-coordinate metric.
-/

noncomputable section

namespace TauCetiRoadmap.QuadraticLieAlgebras

open LinearMap (BilinForm)

variable (K : Type*) [Field K]

/-- §0.2: a quadratic structure on a Lie algebra. -/
structure InvariantScalarProduct (L : Type*) [LieRing L] [LieAlgebra K L] where
  form : BilinForm K L
  isSymm : form.IsSymm
  lieInvariant : form.lieInvariant L
  nondegenerate : form.Nondegenerate

/-- §0.2: the centre is the orthogonal of the derived algebra. -/
theorem center_eq_orthogonal_derived (L : Type*) [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] (Q : InvariantScalarProduct K L) :
    (LieAlgebra.center K L).toSubmodule =
      Q.form.orthogonal (LieAlgebra.derivedSeries K L 1).toSubmodule := by
  sorry

section DoubleExtension

variable {b w : Type*} [LieRing b] [LieAlgebra K b] [LieRing w] [LieAlgebra K w]

/-- §1.1: the cocycle `φ(x, y)(a) = B_w(π a x, y)`. -/
def cocycle (B : BilinForm K w) (π : b →ₗ⁅K⁆ LieDerivation K w w) (x y : w) : Module.Dual K b where
  toFun a := B (π a x) y
  map_add' a a' := by simp
  map_smul' c a := by simp

/-- §1.1: the double-extension bracket. -/
def bracket (B : BilinForm K w) (π : b →ₗ⁅K⁆ LieDerivation K w w)
    (p q : b × w × Module.Dual K b) : b × w × Module.Dual K b :=
  (⁅p.1, q.1⁆,
    ⁅p.2.1, q.2.1⁆ + π p.1 q.2.1 - π q.1 p.2.1,
    -(q.2.2 ∘ₗ LieAlgebra.ad K b p.1) + p.2.2 ∘ₗ LieAlgebra.ad K b q.1 +
      cocycle K B π p.2.1 q.2.1)

/-- §1.1: the double-extension bracket satisfies the Jacobi identity. -/
theorem bracket_leibniz (Q : InvariantScalarProduct K w) (π : b →ₗ⁅K⁆ LieDerivation K w w)
    (skew : ∀ a x y, Q.form (π a x) y = -Q.form x (π a y))
    (p q r : b × w × Module.Dual K b) :
    bracket K Q.form π p (bracket K Q.form π q r) =
      bracket K Q.form π (bracket K Q.form π p q) r +
        bracket K Q.form π q (bracket K Q.form π p r) := by
  sorry

end DoubleExtension

/-- §3: the free `t`-step nilpotent Lie algebra on `d` generators. -/
abbrev FreeNilpotent (d t : ℕ) : Type _ :=
  FreeLieAlgebra K (Fin d) ⧸
    LieModule.lowerCentralSeries K (FreeLieAlgebra K (Fin d)) (FreeLieAlgebra K (Fin d)) t

/-- §3.1: a nilpotent quadratic Lie algebra of nilpotency index at most `t` on `d` generators is
the quotient of the free nilpotent algebra by the radical of the pulled-back form. -/
theorem exists_surjective_freeNilpotent [CharZero K] (L : Type*) [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] (Q : InvariantScalarProduct K L) (d t : ℕ)
    (ht : LieModule.lowerCentralSeries K L L t = ⊥)
    (hd : Module.finrank K (L ⧸ LieAlgebra.derivedSeries K L 1) = d) :
    ∃ f : FreeNilpotent K d t →ₗ⁅K⁆ L, Function.Surjective f ∧
      ∀ x, (∀ y, Q.form (f x) (f y) = 0) ↔ f x = 0 := by
  sorry

/-- §4.2: the metric in exponential coordinates, `B(u, ∑ 2 (ad x)^{2n} v / (2n+2)!)`. -/
def expMetric (L : Type*) [LieRing L] [LieAlgebra ℝ L] (B : BilinForm ℝ L)
    (x u v : L) : ℝ :=
  ∑' n : ℕ, (2 / (Nat.factorial (2 * n + 2) : ℝ)) * B u (((LieAlgebra.ad ℝ L x) ^ (2 * n)) v)

/-- §4.2: the metric is even in the base point. -/
theorem expMetric_neg (L : Type*) [LieRing L] [LieAlgebra ℝ L] (B : BilinForm ℝ L) (x u v : L) :
    expMetric L B (-x) u v = expMetric L B x u v := by
  sorry

/-- §4.2: at the origin the metric is `B`. -/
theorem expMetric_zero (L : Type*) [LieRing L] [LieAlgebra ℝ L] (B : BilinForm ℝ L) (u v : L) :
    expMetric L B 0 u v = B u v := by
  sorry

end TauCetiRoadmap.QuadraticLieAlgebras
