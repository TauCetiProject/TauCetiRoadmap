import Mathlib

/-! Suggested scalar interfaces only. README.md specifies the full categorical targets. -/

namespace TauCetiRoadmap.FiniteGroupDoubleSubcategories

/-- An ordinary bicharacter. The twisted laws of the README are different. -/
structure OrdinaryBicharacter (A B k : Type*) [Group A] [Group B] [Field k] where
  toFun : A → B → kˣ
  map_mul_left : ∀ a a' b, toFun (a * a') b = toFun a b * toFun a' b
  map_mul_right : ∀ a b b', toFun a (b * b') = toFun a b * toFun a b'

/-- Centralization and generation make the intersection central in the whole group. -/
theorem intersection_central_of_join_top {G : Type*} [Group G]
    (K H : Subgroup G)
    (hcomm : ∀ a ∈ K, ∀ b ∈ H, a * b = b * a)
    (hjoin : K ⊔ H = ⊤) :
    ∀ a ∈ K ⊓ H, ∀ g : G, a * g = g * a := by
  sorry

/-- Inverting the transposed pairing gives the complementary centralizer pairing. -/
theorem inverse_transpose_involutive {A B k : Type*} [Field k]
    (b : A → B → kˣ) :
    (fun a c ↦ ((b a c)⁻¹)⁻¹) = b := by
  sorry

end TauCetiRoadmap.FiniteGroupDoubleSubcategories
