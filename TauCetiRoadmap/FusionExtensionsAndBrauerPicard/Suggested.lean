module

public import Mathlib.Algebra.Group.Hom.Instances
public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel

/-!
# FusionExtensionsAndBrauerPicard: target signatures

These signatures are suggested forms. The definitive targets and hypotheses are in README.md.

The BrPic-centre isomorphism (1.1) needs invertible bimodule categories, their balanced
category products, coherent 2-group transport and marked braided autoequivalences. The
O3/O4 headlines (2.2/3.1/3.2) additionally need the product/associator-system carriers
constructed here. General group cohomology alone does not supply these data, and no
placeholder Prop fields stand in for their pentagon laws. The crossed classification
(4.1) needs Pic(B) and the braided G-crossed carrier from
TensorGroupActionsAndEquivariantization. None of these complete categorical carriers is
in the pinned libraries. TY construction is consumed from ConcreteFusionCategories 3.1
without a reverse dependency.

The pointed comparison P(A,q) ≃ Pic(C(A,q)) (1.8) needs the braided
pointed category from ConcreteFusionCategories 2.1 and its invertible module
categories with balanced product. The checks below exercise composition
order and the cyclic arithmetic in 1.10.
-/

@[expose] public section

namespace TauCetiRoadmap.FusionExtensionsAndBrauerPicard

universe u v

variable {A : Type u} {D : Type v} [AddCommGroup A] [AddCommGroup D]

/-- DN (77), roadmap 1.8. Composition order matters. -/
def pointedDiamond (σ : A →+ D) (f g : D →+ A) : D →+ A :=
  f + g - f.comp (σ.comp g)

/-- DN (72), roadmap 1.8, on the actual product of abelian groups. -/
def pointedTriangular (σ : A →+ D) (f : D →+ A) : A × D → A × D :=
  fun p => (p.1 + f p.2, p.2 - σ (f p.2))

/-- Sanity check for the composition order in the diamond law. -/
theorem pointedDiamond_assoc (σ : A →+ D) (f g h : D →+ A) :
    pointedDiamond σ (pointedDiamond σ f g) h =
      pointedDiamond σ f (pointedDiamond σ g h) := by
  ext x
  simp [pointedDiamond, map_add]
  abel

/-- Sanity check for the identity in the diamond law. -/
theorem pointedDiamond_zero (σ : A →+ D) (f : D →+ A) :
    pointedDiamond σ f 0 = f ∧ pointedDiamond σ 0 f = f := by
  simp [pointedDiamond]

/-- Sanity check for the order of triangular-map composition. -/
theorem pointedTriangular_comp (σ : A →+ D) (f g : D →+ A) :
    pointedTriangular σ (pointedDiamond σ f g) =
      pointedTriangular σ f ∘ pointedTriangular σ g := by
  funext p
  apply Prod.ext <;> simp [pointedTriangular, pointedDiamond, map_add, map_sub] <;> abel

/-- Arithmetic of roadmap 1.10's C4 control: every orthogonal unit is in
the boundary image of the actual idempotent parameter set. The categorical
and character-coordinate identifications are separate targets in README. -/
theorem zmod_four_boundary_surjective :
    ∀ u : (ZMod 4)ˣ, ∃ p : ZMod 4,
      p * p = p ∧ (1 - 2 * p : ZMod 4) = (u : ZMod 4) := by
  decide

end TauCetiRoadmap.FusionExtensionsAndBrauerPicard
