import Mathlib.CategoryTheory.Monoidal.Category

/-!
# Suggested form for relative-centre morphism composition

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 0.2 uses the native tensor morphisms for the relative-centre square.
The displayed families below are only the data needed for this composition
identity; they do not define a half-braiding without its naturality,
unit and tensor laws. The relative-centre carrier and those laws, graded
components, crossing/coends and graph-HQFT comparisons are explicit
construction targets in the README, not bare Prop assumptions here.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

universe u v w

namespace GradedCentresAndHQFTComparison

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Section 0.2: composition preserves the actual relative-centre square. -/
theorem relativeCentreHom_comp {D : Type w} (F : D → C) {A B E : C}
    (σ : ∀ Y, A ⊗ F Y ≅ F Y ⊗ A)
    (ρ : ∀ Y, B ⊗ F Y ≅ F Y ⊗ B)
    (τ : ∀ Y, E ⊗ F Y ≅ F Y ⊗ E)
    (f : A ⟶ B) (g : B ⟶ E)
    (hf : ∀ Y, (f ▷ F Y) ≫ (ρ Y).hom = (σ Y).hom ≫ (F Y ◁ f))
    (hg : ∀ Y, (g ▷ F Y) ≫ (τ Y).hom = (ρ Y).hom ≫ (F Y ◁ g)) :
    ∀ Y, ((f ≫ g) ▷ F Y) ≫ (τ Y).hom =
      (σ Y).hom ≫ (F Y ◁ (f ≫ g)) := by
  sorry

end GradedCentresAndHQFTComparison
