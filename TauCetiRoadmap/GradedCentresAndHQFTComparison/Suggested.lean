import Mathlib.CategoryTheory.Monoidal.Category

/-!
# Graded centres and graph-HQFT comparison: target signatures

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 0.2 uses the native tensor morphisms for the relative-centre square.
The displayed families below are only the data needed for this composition
identity; they do not define a half-braiding without its naturality,
unit and tensor laws. The relative-centre carrier and those laws, graded
components, crossing/coends and graph-HQFT comparisons are explicit
construction targets in the README, not bare Prop assumptions here.

Section 2.1 targets G-modularity of the relative centre of a spherical
G-fusion category over an algebraically closed field with nonzero neutral
dimension. Its signature needs the graded-category, crossing and relative-
centre carriers constructed in Sections 0.1–1.2. Section 4.2 targets a
monoidal natural isomorphism of state-sum and surgery graph HQFTs; its
signature additionally needs the G-surface and graph-cobordism category
and both functors constructed in Sections 3.1–3.3. These headline carriers
are construction targets, so neither theorem is replaced by an empty Prop.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

universe u v w

namespace TauCetiRoadmap.GradedCentresAndHQFTComparison

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Section 0.2: sanity check on the direction of the relative-centre square.
This is tensor-morphism algebra on the displayed hypotheses, not a
construction of the relative centre or a substitute for its basic theory. -/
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

end TauCetiRoadmap.GradedCentresAndHQFTComparison
