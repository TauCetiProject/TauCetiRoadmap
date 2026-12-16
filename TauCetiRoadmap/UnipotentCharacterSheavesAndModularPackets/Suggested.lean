import Mathlib.CategoryTheory.Monoidal.Skeleton

/-!
# Suggested forms for unipotent character sheaves and modular packets

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 0.2 starts on native monoidal categories. The idempotent arrow
retains both invertibility conditions and the native left and right unitors.
Section 0.1's equivariant constructible complexes and compact-support
convolution, section 1.1's Serre dual and admissible pairs, section 1.2's
geometric induction, and section 2.2's shifted perverse packet are explicit
construction targets. Their existence is not hidden in a bare Prop input.
Generic finite tensor, braided and ribbon APIs retain supplier ownership.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

open CategoryTheory MonoidalCategory

universe u v

namespace UnipotentCharacterSheavesAndModularPackets

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Section 0.2, BD Definition 2.8: both tensorings must be invertible. -/
structure ClosedIdempotentArrow (e : C) where
  arrow : 𝟙_ C ⟶ e
  left_isIso : IsIso (arrow ⊗ₘ 𝟙 e)
  right_isIso : IsIso (𝟙 e ⊗ₘ arrow)

/-- Section 0.2, BD Lemma 2.10: the two expansions agree after unitors. -/
theorem expansion_eq {e : C} (p : ClosedIdempotentArrow e) :
    (λ_ e).inv ≫ (p.arrow ⊗ₘ 𝟙 e) =
      (ρ_ e).inv ≫ (𝟙 e ⊗ₘ p.arrow) := by
  sorry

/-- Section 0.2: the specified expansion is an isomorphism, not a chosen map. -/
def comultiplication {e : C} (p : ClosedIdempotentArrow e) : e ≅ e ⊗ e := by
  sorry

/-- Section 0.2: expose the actual map used to construct the Hecke unit. -/
theorem comultiplication_hom {e : C} (p : ClosedIdempotentArrow e) :
    (comultiplication p).hom = (λ_ e).inv ≫ (p.arrow ⊗ₘ 𝟙 e) := by
  sorry

end UnipotentCharacterSheavesAndModularPackets
