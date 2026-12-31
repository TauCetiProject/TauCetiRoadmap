import Mathlib
import TauCeti.Algebra.Lie.InvariantForm.Basic
import TauCeti.Geometry.Lie.Exponential.Basic
import TauCeti.Geometry.Manifold.VectorBundle.NondegenerateMetric.Basic

/-!
# Quadratic Lie algebras: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives suggested forms, not an
exhaustive checklist: the quadratic carrier, the double-extension bracket, the Medina–Revoy
theorem, the free nilpotent correspondence, the metric on a connected Lie group and the metric in
exponential coordinates.

One headline result is not stated here. The Lorentzian classification (§2.3) needs the oscillator
algebras as Lie algebras, that is, the double extension as a carrier and not only its bracket.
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

/-- §2.2: no proper nonzero ideal is nondegenerate. -/
def IsIndecomposable {K L : Type*} [Field K] [LieRing L] [LieAlgebra K L]
    (Q : InvariantScalarProduct K L) : Prop :=
  Nontrivial L ∧ ∀ I : LieIdeal K L,
    Disjoint I (LieAlgebra.InvariantForm.orthogonal Q.form Q.lieInvariant I) → I = ⊥ ∨ I = ⊤

/-- §2.2: the Medina–Revoy theorem. By §1.2, an isotropic ideal `I` together with a subalgebra `s`
complementary to `Iᗮ` presents `L` as a double extension by `s`. -/
theorem medina_revoy {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] (Q : InvariantScalarProduct K L) (h : IsIndecomposable Q) :
    LieAlgebra.IsSimple K L ∨ Module.finrank K L = 1 ∨
      ∃ (I : LieIdeal K L) (s : LieSubalgebra K L), I ≠ ⊥ ∧
        I ≤ LieAlgebra.InvariantForm.orthogonal Q.form Q.lieInvariant I ∧
        IsCompl s.toSubmodule
          (LieAlgebra.InvariantForm.orthogonal Q.form Q.lieInvariant I).toSubmodule ∧
        (LieAlgebra.IsSimple K s ∨ Module.finrank K s = 1) := by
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

/-- §3.1: a symmetric invariant form `B` on the free nilpotent algebra, with radical inside the
derived ideal and not containing `C^t`, gives a nilpotent quadratic Lie algebra of type `d` and
index `t`. -/
theorem quadratic_quotient_freeNilpotent [CharZero K] (d t : ℕ) (ht : 1 ≤ t)
    (B : BilinForm K (FreeNilpotent K d t)) (hsymm : B.IsSymm)
    (hinv : B.lieInvariant (FreeNilpotent K d t))
    (I : LieIdeal K (FreeNilpotent K d t))
    (hI : I = LieAlgebra.InvariantForm.orthogonal B hinv ⊤)
    (hder : I ≤ LieAlgebra.derivedSeries K (FreeNilpotent K d t) 1)
    (htop : ¬LieModule.lowerCentralSeries K (FreeNilpotent K d t) (FreeNilpotent K d t) (t - 1) ≤
      I) :
    (∃ Q : InvariantScalarProduct K (FreeNilpotent K d t ⧸ I),
        ∀ x y, Q.form (LieSubmodule.Quotient.mk x) (LieSubmodule.Quotient.mk y) = B x y) ∧
      Module.finrank K ((FreeNilpotent K d t ⧸ I) ⧸
        LieAlgebra.derivedSeries K (FreeNilpotent K d t ⧸ I) 1) = d ∧
      LieModule.lowerCentralSeries K (FreeNilpotent K d t ⧸ I) (FreeNilpotent K d t ⧸ I) t = ⊥ ∧
      LieModule.lowerCentralSeries K (FreeNilpotent K d t ⧸ I) (FreeNilpotent K d t ⧸ I)
        (t - 1) ≠ ⊥ := by
  sorry

/-- §3.1: every nilpotent quadratic Lie algebra of type `d` and index `t` arises in this way: it is
the quotient of the free nilpotent algebra by the radical of the pulled-back form. -/
theorem exists_surjective_freeNilpotent [CharZero K] (L : Type*) [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] (Q : InvariantScalarProduct K L) (d t : ℕ) (ht : 1 ≤ t)
    (hzero : LieModule.lowerCentralSeries K L L t = ⊥)
    (hindex : LieModule.lowerCentralSeries K L L (t - 1) ≠ ⊥)
    (hd : Module.finrank K (L ⧸ LieAlgebra.derivedSeries K L 1) = d) :
    ∃ f : FreeNilpotent K d t →ₗ⁅K⁆ L, Function.Surjective f ∧
      f.ker = LieAlgebra.InvariantForm.orthogonal (Q.form.compl₁₂ f.toLinearMap f.toLinearMap)
        (Q.lieInvariant.compl₁₂ f) ⊤ ∧
      f.ker ≤ LieAlgebra.derivedSeries K (FreeNilpotent K d t) 1 ∧
      ¬LieModule.lowerCentralSeries K (FreeNilpotent K d t) (FreeNilpotent K d t) (t - 1) ≤
        f.ker := by
  sorry

/-- §4.2: the metric in exponential coordinates, `B(u, ∑ 2 (ad x)^{2n} v / (2n+2)!)`. -/
def expMetric (L : Type*) [LieRing L] [LieAlgebra ℝ L] (B : BilinForm ℝ L)
    (x u v : L) : ℝ :=
  ∑' n : ℕ, (2 / (Nat.factorial (2 * n + 2) : ℝ)) * B u (((LieAlgebra.ad ℝ L x) ^ (2 * n)) v)

/-- §4.2: `θ_x u = ∑ (-ad x)^n u / (n+1)!`, that is, `(1 - exp (-ad x)) / ad x` applied to `u`. -/
def leftTrivialization (L : Type*) [LieRing L] [LieAlgebra ℝ L] [TopologicalSpace L] (x u : L) :
    L :=
  ∑' n : ℕ, ((-1) ^ n / (Nat.factorial (n + 1) : ℝ)) • ((LieAlgebra.ad ℝ L x) ^ n) u

/-- §4.2: `B (θ_x u) (θ_x v)` is the cosh series. -/
theorem form_leftTrivialization (L : Type*) [LieRing L] [LieAlgebra ℝ L] [TopologicalSpace L]
    [IsTopologicalAddGroup L] [ContinuousSMul ℝ L] [T2Space L] [FiniteDimensional ℝ L]
    (B : BilinForm ℝ L) (hB : B.lieInvariant L) (x u v : L) :
    B (leftTrivialization L x u) (leftTrivialization L x v) = expMetric L B x u v := by
  sorry

section Group

open TauCeti.Manifold
open scoped Manifold ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [CompleteSpace E] {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  [LieGroup I (minSmoothness ℝ 3) G]

/-- §4.1: on a connected Lie group, the left translates of a quadratic structure on the Lie algebra
form a metric which is also invariant under right translations. -/
theorem exists_biInvariant_metric [ConnectedSpace G]
    (Q : InvariantScalarProduct ℝ (GroupLieAlgebra I G)) :
    ∃ g : ContMDiffNondegenerateMetric (I := I) (M := G),
      (∀ (x : G) (u v : TangentSpace I x),
        g x u v = Q.form (mfderiv I I (x⁻¹ * ·) x u) (mfderiv I I (x⁻¹ * ·) x v)) ∧
      ∀ (h x : G) (u v : TangentSpace I x),
        g (x * h) (mfderiv I I (· * h) x u) (mfderiv I I (· * h) x v) = g x u v := by
  sorry

/-- §4.2: the metric in exponential coordinates is the pullback along `exp` of the left translate of
the quadratic structure. -/
theorem expMetric_eq_pullback [T2Space G]
    (Q : InvariantScalarProduct ℝ (GroupLieAlgebra I G)) (x u v : E) :
    Q.form
        (mfderiv I I ((mulInvariantExp (I := I) (G := G) x)⁻¹ * ·) (mulInvariantExp (I := I) x)
          (mfderiv 𝓘(ℝ, E) I (fun y : E ↦ mulInvariantExp (I := I) (G := G) y) x u))
        (mfderiv I I ((mulInvariantExp (I := I) (G := G) x)⁻¹ * ·) (mulInvariantExp (I := I) x)
          (mfderiv 𝓘(ℝ, E) I (fun y : E ↦ mulInvariantExp (I := I) (G := G) y) x v)) =
      expMetric (GroupLieAlgebra I G) Q.form x u v := by
  sorry

end Group

end TauCetiRoadmap.QuadraticLieAlgebras
