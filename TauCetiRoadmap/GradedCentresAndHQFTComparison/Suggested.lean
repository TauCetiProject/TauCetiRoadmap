import Mathlib.CategoryTheory.Monoidal.Category

/-!
# Graded centres and graph-HQFT comparison: target signatures

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 0.2 uses `CategoryTheory.Functor.RelativeCenter` for the neutral
monoidal inclusion. The native `RelativeHalfBraiding` supplies naturality
and the unit and tensor laws. OcneanuRigidity §§1.1–1.2 supply the monoidal
relative centre and the comparison for the identity functor. Its §1.9
supplies objectwise left and right dual pairings for a monoidal functor
with rigid source. The neutral inclusion uses the rigid-inclusion
specialization, with underlying duals supplied by the ambient category.
The graded components, pivotal and neutral-component comparisons, crossing
and graded coend comparisons are targets on this native carrier.

Section 2.1 targets G-modularity of the relative centre of a spherical
G-fusion category over an algebraically closed field with nonzero neutral
dimension. Its signature needs a G-graded monoidal category with crossing
and the corresponding structure on the native relative centre
(Sections 0.1–1.2). Section 4.2 targets a monoidal natural isomorphism of
state-sum and surgery graph HQFTs. Its signature additionally needs the
G-surface and graph-cobordism category and both functors from
Sections 3.1–3.3.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

universe u v w

namespace TauCetiRoadmap.GradedCentresAndHQFTComparison

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Sanity check for Section 0.2. This records closure of the native relative-centre
morphism square under composition, expressed for object-indexed families. -/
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
