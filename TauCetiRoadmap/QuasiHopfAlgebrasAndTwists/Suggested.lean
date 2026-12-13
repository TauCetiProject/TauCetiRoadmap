import Mathlib

/-!
# Quasi-bialgebras: explicit native tensor carriers

All triple tensors use H ⊗ (H ⊗ H). The pentagon uses
H ⊗ (H ⊗ (H ⊗ H)); every reassociation is an algebra equivalence.
Normalized unitors are part of these axioms. Twist means Δᴶ=J⁻¹ΔJ,
matching README 2.1. The admitted statements below are roadmap goals.
The headline Rep(Hᴶ) ≃ Rep(H) needs the quasi-bialgebra module-category
carrier; Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω) needs VecTwisted and D^ω(G).
Those carriers are subsequent constructions; these signatures do not
state either headline equivalence. README 4.3 additionally targets the
modular S/T pair on the complete projective simples of the twisted double;
4.4 targets finiteness of pairs (G, [α]) with a bounded number of these
simples. Both require the double and its simple modules constructed later;
the signatures below do not state these two results either.
-/

open scoped TensorProduct
open Algebra.TensorProduct

namespace TauCetiRoadmap.QuasiHopfAlgebrasAndTwists

noncomputable section

variable {k H : Type*} [Field k] [Ring H] [Algebra k H]

/-- Associator data, without hiding the quasi-bialgebra equations. -/
structure QuasiData (k H : Type*) [Field k] [Ring H] [Algebra k H] where
  comul : H →ₐ[k] H ⊗[k] H
  counit : H →ₐ[k] k
  Φ : (H ⊗[k] (H ⊗[k] H))ˣ

/-- Full normalized quasi-bialgebra laws, including the actual pentagon. -/
def IsQuasiBialgebra (q : QuasiData k H) : Prop :=
  (∀ h : H, map (AlgHom.id k H) q.comul (q.comul h) =
    (q.Φ : H ⊗[k] (H ⊗[k] H)) *
    (Algebra.TensorProduct.assoc k k k H H H) (map q.comul (AlgHom.id k H) (q.comul h)) *
    ↑q.Φ⁻¹) ∧
  (∀ h : H, map q.counit (AlgHom.id k H) (q.comul h) =
    (includeRight : H →ₐ[k] k ⊗[k] H) h) ∧
  (∀ h : H, map (AlgHom.id k H) q.counit (q.comul h) =
    (includeLeft : H →ₐ[k] H ⊗[k] k) h) ∧
  (map (AlgHom.id k H) (map q.counit (AlgHom.id k H))
    (q.Φ : H ⊗[k] (H ⊗[k] H)) = 1) ∧
  (map (AlgHom.id k H) (map (AlgHom.id k H) q.comul)
      (q.Φ : H ⊗[k] (H ⊗[k] H)) *
    (Algebra.TensorProduct.assoc k k k H H (H ⊗[k] H))
      (map q.comul (AlgHom.id k (H ⊗[k] H))
        (q.Φ : H ⊗[k] (H ⊗[k] H))) =
    (includeRight : (H ⊗[k] (H ⊗[k] H)) →ₐ[k]
      H ⊗[k] (H ⊗[k] (H ⊗[k] H))) (q.Φ : H ⊗[k] (H ⊗[k] H)) *
    map (AlgHom.id k H) (Algebra.TensorProduct.assoc k k k H H H).toAlgHom
      (map (AlgHom.id k H) (map q.comul (AlgHom.id k H))
        (q.Φ : H ⊗[k] (H ⊗[k] H))) *
    map (AlgHom.id k H) (Algebra.TensorProduct.assoc k k k H H H).toAlgHom
      ((Algebra.TensorProduct.assoc k k k H (H ⊗[k] H) H)
        ((includeLeft : (H ⊗[k] (H ⊗[k] H)) →ₐ[k]
          (H ⊗[k] (H ⊗[k] H)) ⊗[k] H) (q.Φ : H ⊗[k] (H ⊗[k] H)))))

/-- Counit-normalized tensor twists are units, without a cocycle requirement. -/
def IsNormalizedTwist (q : QuasiData k H) (J : (H ⊗[k] H)ˣ) : Prop :=
  map q.counit (AlgHom.id k H) (J : H ⊗[k] H) = 1 ∧
  map (AlgHom.id k H) q.counit (J : H ⊗[k] H) = 1

/-- The value of Φᴶ with all factors in H ⊗ (H ⊗ H). -/
def twistedAssociator (q : QuasiData k H) (J : (H ⊗[k] H)ˣ) :
    H ⊗[k] (H ⊗[k] H) :=
  (includeRight : (H ⊗[k] H) →ₐ[k] H ⊗[k] (H ⊗[k] H)) (↑J⁻¹) *
  map (AlgHom.id k H) q.comul (↑J⁻¹) * ↑q.Φ *
  (Algebra.TensorProduct.assoc k k k H H H) (map q.comul (AlgHom.id k H) (J : H ⊗[k] H)) *
  (Algebra.TensorProduct.assoc k k k H H H)
    ((includeLeft : (H ⊗[k] H) →ₐ[k] (H ⊗[k] H) ⊗[k] H) (J : H ⊗[k] H))

/-- Normalized twisting gives quasi-bialgebra data (EGNO Definition 5.12.6). -/
theorem normalized_twist (q : QuasiData k H) (hq : IsQuasiBialgebra q)
    (J : (H ⊗[k] H)ˣ) (hJ : IsNormalizedTwist q J) :
    ∃ q' : QuasiData k H, IsQuasiBialgebra q' ∧ q'.counit = q.counit ∧
      (∀ h : H, q'.comul h = ↑J⁻¹ * q.comul h * J) ∧
      (q'.Φ : H ⊗[k] (H ⊗[k] H)) = twistedAssociator q J := by
  sorry

/-- Cancellation of units pins the order of the Drinfeld twist equation
in README 2.2. This statement uses no quasi-bialgebra laws. -/
theorem twistedAssociator_eq_one_iff (q : QuasiData k H)
    (hΦ : (q.Φ : H ⊗[k] (H ⊗[k] H)) = 1) (J : (H ⊗[k] H)ˣ) :
    twistedAssociator q J = 1 ↔
      map (AlgHom.id k H) q.comul (J : H ⊗[k] H) *
        (includeRight : (H ⊗[k] H) →ₐ[k] H ⊗[k] (H ⊗[k] H)) (J : H ⊗[k] H) =
      (Algebra.TensorProduct.assoc k k k H H H) (map q.comul (AlgHom.id k H) (J : H ⊗[k] H)) *
        (Algebra.TensorProduct.assoc k k k H H H)
          ((includeLeft : (H ⊗[k] H) →ₐ[k] (H ⊗[k] H) ⊗[k] H) (J : H ⊗[k] H)) := by
  sorry

end

end TauCetiRoadmap.QuasiHopfAlgebrasAndTwists
