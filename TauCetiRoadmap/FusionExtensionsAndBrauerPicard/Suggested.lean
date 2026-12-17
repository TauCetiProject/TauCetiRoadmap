import Mathlib

/-!
# FusionExtensionsAndBrauerPicard: target signatures

The BrPic-centre isomorphism (1.1) needs invertible bimodule categories, their balanced
category products, coherent 2-group transport and marked braided autoequivalences. The
O3/O4 headlines (2.2/3.1/3.2) additionally need the product/associator-system carriers
constructed here. General group cohomology alone does not supply these data, and no
placeholder Prop fields stand in for their pentagon laws. The crossed classification
(4.1) needs Pic(B) and the braided G-crossed carrier from
TensorGroupActionsAndEquivariantization. None of these complete categorical carriers is
in the pinned libraries. TY construction is consumed from ConcreteFusionCategories 3.1
without a reverse dependency.

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. The native formulas below are the character-coordinate group
law and triangular map in 1.8, before imposing the actual quadratic/automorphism
conditions stated there. They do not stand in for a Picard carrier. Admitted
goals record basic algebra and the arithmetic control of 1.10, not completed
categorical proofs.
-/

namespace TauCetiRoadmap.FusionExtensionsAndBrauerPicard

universe u v

variable {A : Type u} {D : Type v} [AddCommGroup A] [AddCommGroup D]

/-- DN `diamond`, roadmap 1.8. Composition order matters. -/
def pointedDiamond (σ : A →+ D) (f g : D →+ A) : D →+ A :=
  f + g - f.comp (σ.comp g)

/-- DN `our alpha`, roadmap 1.8, on the actual product of abelian groups. -/
def pointedTriangular (σ : A →+ D) (f : D →+ A) : A × D → A × D :=
  fun p => (p.1 + f p.2, p.2 - σ (f p.2))

/-- Associativity is valid before imposing the quadratic conditions. -/
theorem pointedDiamond_assoc (σ : A →+ D) (f g h : D →+ A) :
    pointedDiamond σ (pointedDiamond σ f g) h =
      pointedDiamond σ f (pointedDiamond σ g h) := by
  sorry

/-- The identity in P is the zero homomorphism. -/
theorem pointedDiamond_zero (σ : A →+ D) (f : D →+ A) :
    pointedDiamond σ f 0 = f ∧ pointedDiamond σ 0 f = f := by
  sorry

/-- This identity fixes the multiplication order in the centre comparison. -/
theorem pointedTriangular_comp (σ : A →+ D) (f g : D →+ A) :
    pointedTriangular σ (pointedDiamond σ f g) =
      pointedTriangular σ f ∘ pointedTriangular σ g := by
  sorry

/-- Arithmetic of roadmap 1.10's C4 control: every orthogonal unit is in
the boundary image of the actual idempotent parameter set. The categorical
and character-coordinate identifications are separate targets in README. -/
theorem zmod_four_boundary_surjective :
    ∀ u : (ZMod 4)ˣ, ∃ p : ZMod 4,
      p * p = p ∧ (1 - 2 * p : ZMod 4) = (u : ZMod 4) := by
  sorry

end TauCetiRoadmap.FusionExtensionsAndBrauerPicard
