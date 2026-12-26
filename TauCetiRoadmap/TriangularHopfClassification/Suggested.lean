import Mathlib.RepresentationTheory.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Tactic
import TauCeti.Algebra.Category.HopfModuleCat.Monoidal

/-!
# TriangularHopfClassification: target signatures

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. `TriangularStructure` records the supplier's actual R-matrix
equations on native Hopf and tensor-algebra carriers, together with triangularity.
`chevalley` (README 4.1) and `drinfeld_sq`, `antipode_pow_four` and
`semisimple_of_odd` (README 4.3) are headline targets, not completed proofs.
`ParityData` and `supergroupDimension` (README 1.3, 4.3) support the two
elementary statements at the end, which are sanity checks.

The septuple bijection of README 3.4 and 4.2 lacks the constructed carrier
H(G,W,A,Y,B,V,u). The finite symmetric-category realization lacks that category
carrier and its Hopf-model comparison. Those remain explicit README targets.
The nilpotent exponential is Mathlib's `IsNilpotent.exp`, not a second definition.
-/

open scoped TensorProduct

namespace TauCetiRoadmap.TriangularHopfClassification

noncomputable section

universe u v w

/-- Native parity data for the modified supergroup model, roadmap 1.3. -/
structure ParityData (k : Type u) [Field k] (G : Type v) [Group G]
    (W : Type w) [AddCommGroup W] [Module k W] where
  action : Representation k G W
  parityElement : G
  central : ∀ g, parityElement * g = g * parityElement
  involutive : parityElement * parityElement = 1
  oddAction : ∀ w, action parityElement w = -w

/-- Dimension of the existing-parity-element model, roadmap 1.3. -/
def supergroupDimension (G : Type v) [Fintype G] (m : ℕ) : ℕ :=
  Fintype.card G * 2 ^ m

open Algebra.TensorProduct in
/-- The native R-matrix equations supplied by HopfBraidingAndDoubles 1.1,
with triangularity added; roadmap 4.3. -/
structure TriangularStructure (k : Type u) (H : Type v)
    [Field k] [Ring H] [HopfAlgebra k H] where
  R : (H ⊗[k] H)ˣ
  twist : ∀ h : H,
    Algebra.TensorProduct.comm k H H (Bialgebra.comulAlgHom k H h) * R =
      R * Bialgebra.comulAlgHom k H h
  comul_left :
    map (Bialgebra.comulAlgHom k H) (AlgHom.id k H) (R : H ⊗[k] H) =
      map (includeLeft : H →ₐ[k] H ⊗[k] H) (AlgHom.id k H) (R : H ⊗[k] H) *
      map (includeRight : H →ₐ[k] H ⊗[k] H) (AlgHom.id k H) (R : H ⊗[k] H)
  comul_right :
    map (AlgHom.id k H) (Bialgebra.comulAlgHom k H) (R : H ⊗[k] H) =
      map (AlgHom.id k H) (includeRight : H →ₐ[k] H ⊗[k] H) (R : H ⊗[k] H) *
      map (AlgHom.id k H) (includeLeft : H →ₐ[k] H ⊗[k] H) (R : H ⊗[k] H)
  triangular : Algebra.TensorProduct.comm k H H (R : H ⊗[k] H) * R = 1

/-- The Drinfeld element Σ S(b_i)a_i on the native tensor carrier; roadmap 4.3. -/
def TriangularStructure.drinfeld {k : Type u} {H : Type v}
    [Field k] [Ring H] [HopfAlgebra k H] (r : TriangularStructure k H) : H :=
  LinearMap.mul' k H (TensorProduct.map (HopfAlgebra.antipode k) LinearMap.id
    (TensorProduct.comm k H H (r.R : H ⊗[k] H)))

open CategoryTheory MonoidalCategory in
/-- Every finite-dimensional triangular Hopf algebra has the Chevalley property:
the tensor product of two simple modules is semisimple;
[EG-U] Theorem 4.3, roadmap 4.1. -/
theorem chevalley {k : Type u} {H : Type v} [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H] (_r : TriangularStructure k H)
    (M N : TauCeti.HopfModuleCat k H) [IsSimpleModule H M] [IsSimpleModule H N] :
    IsSemisimpleModule H (M ⊗ N : TauCeti.HopfModuleCat k H) := by
  sorry

/-- The Drinfeld element of a finite triangular Hopf algebra squares to one;
[EG-U] Theorem 4.6, roadmap 4.3. -/
theorem drinfeld_sq {k : Type u} {H : Type v} [Field k] [IsAlgClosed k] [CharZero k]
    [Ring H] [HopfAlgebra k H] [FiniteDimensional k H] (r : TriangularStructure k H) :
    r.drinfeld * r.drinfeld = 1 := by
  sorry

/-- The antipode has fourth power identity, without requiring second power identity;
[EG-U] Theorem 4.6, roadmap 4.3. -/
theorem antipode_pow_four {k : Type u} {H : Type v}
    [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H] (_r : TriangularStructure k H) (h : H) :
    HopfAlgebra.antipode k (HopfAlgebra.antipode k (HopfAlgebra.antipode k
      (HopfAlgebra.antipode k h))) = h := by
  sorry

/-- Odd-dimensional finite triangular Hopf algebras are semisimple;
[EG-U] Theorem 4.6, roadmap 4.3. -/
theorem semisimple_of_odd {k : Type u} {H : Type v}
    [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H] (_r : TriangularStructure k H)
    (hodd : Odd (Module.finrank k H)) : IsSemisimpleRing H := by
  sorry

/-- Sanity check: parity equal to one forces the odd space to vanish; roadmap 1.3. -/
theorem parity_one_forces_subsingleton {k : Type u} [Field k] [CharZero k]
    {G : Type v} [Group G] {W : Type w} [AddCommGroup W] [Module k W]
    (d : ParityData k G W) (h : d.parityElement = 1) : Subsingleton W := by
  apply subsingleton_of_forall_eq 0
  intro x
  have hx : x = -x := by simpa [h] using d.oddAction x
  have h2 : (2 : k) • x = 0 := by simpa [two_smul] using eq_neg_iff_add_eq_zero.mp hx
  exact (smul_eq_zero.mp h2).resolve_left (by norm_num)

/-- Sanity check: an odd dimension |G|·2^m has no odd part; roadmap 4.3. -/
theorem odd_dimension_forces_no_odd_part (G : Type v) [Fintype G]
    (m : ℕ) (h : Odd (supergroupDimension G m)) : m = 0 := by
  by_contra hm
  have he : Even (2 ^ m) := Nat.even_pow.mpr ⟨by decide, hm⟩
  have hd : Even (supergroupDimension G m) := he.mul_left (Fintype.card G)
  rcases h with ⟨a, ha⟩
  rcases hd with ⟨b, hb⟩
  omega

end

end TauCetiRoadmap.TriangularHopfClassification
