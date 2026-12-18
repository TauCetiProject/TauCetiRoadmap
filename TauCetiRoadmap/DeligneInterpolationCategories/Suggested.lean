import Mathlib.CategoryTheory.Monoidal.Comon_
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# Deligne interpolation categories: target signatures

The README is the specification. The pins have fixed-size Brauer diagrams
and algebras, but not the varying-size interpolation categories of 0.1–0.2
and their symmetric additive/Karoubi completions of 1.1. Missing interfaces
for each headline are:

* 2.1, symmetric-group universal property: the completed partition category
  `Rep(S_t)` and its specified special commutative Frobenius generator.
* 2.2, linear/form universal properties: the completed oriented, symmetric
  self-dual and signed skew-pairing categories `Rep(GL_t)`, `Rep(O_t)`,
  `Rep(Sp_t)` and their generators, dualities and forms.
* 3.1, symmetric-group labels: partition-algebra cell data, the interpolation
  simple family in `Rep(S_t)` and its primitive-idempotent dimension comparison.
* 3.2, general linear/form labels: walled-Brauer/interpolation cell data and
  the labelled simple families in `Rep(GL_t)`, `Rep(O_t)`, `Rep(Sp_t)`.
* 4.1, integer/super specialization: the interpolation source categories,
  defining supergroup representations and the diagram comparison functors.
* 4.2, restriction and growth: the interpolation categories and restriction
  functors, Bell-number simple-multiplicity comparison, and exact super fiber
  functor with its residue-field base change for the exponential length bound.

No headline can yet be stated on an existing interpolation carrier. The
native monoid/comonoid equations below specify the target side of 2.1;
they are target-side sanity checks, not headline theorems, and do not replace
the missing source category or its universal functor.
These are suggested forms, never an exhaustive checklist; README.md is
definitive, and admitted signatures are not completed proofs.
-/

namespace TauCetiRoadmap.DeligneInterpolationCategories

open CategoryTheory MonoidalCategory
open scoped MonObj ComonObj

universe u v w
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [SymmetricCategory C]

/-- README 2.1: native algebra/coalgebra data with the actual compatibility equations. -/
class SpecialFrobeniusObj (A : C) [MonObj A] [IsCommMonObj A] [ComonObj A] : Prop where
  frobenius_left : μ[A] ≫ Δ[A] =
    (Δ[A] ▷ A) ≫ (α_ A A A).hom ≫ (A ◁ μ[A])
  frobenius_right : μ[A] ≫ Δ[A] =
    (A ◁ Δ[A]) ≫ (α_ A A A).inv ≫ (μ[A] ▷ A)
  special : Δ[A] ≫ μ[A] = 𝟙 A

variable (A : C) [MonObj A] [IsCommMonObj A] [ComonObj A] [sf : SpecialFrobeniusObj A]

/-- The Frobenius evaluation, multiplication followed by the counit. -/
def pairing : A ⊗ A ⟶ 𝟙_ C := μ[A] ≫ ε[A]
/-- The Frobenius coevaluation, the unit followed by comultiplication. -/
def copairing : 𝟙_ C ⟶ A ⊗ A := η[A] ≫ Δ[A]

include sf

/-- Cocommutativity is derived, rather than added as unspecified data. -/
theorem cocommutative : IsCommComonObj A := by
  sorry

/-- The first self-duality triangle has its unitors and associator explicit. -/
theorem triangle_left :
    (λ_ A).inv ≫ (copairing A ▷ A) ≫ (α_ A A A).hom ≫
      (A ◁ pairing A) ≫ (ρ_ A).hom = 𝟙 A := by
  sorry

/-- The second self-duality triangle, README 2.1. -/
theorem triangle_right :
    (ρ_ A).inv ≫ (A ◁ copairing A) ≫ (α_ A A A).inv ≫
      (pairing A ▷ A) ≫ (λ_ A).hom = 𝟙 A := by
  sorry

/-- Every morphism preserving the four maps is an isomorphism. -/
theorem isIso_of_structure_maps
    {B : C} [MonObj B] [IsCommMonObj B] [ComonObj B] [SpecialFrobeniusObj B]
    (f : A ⟶ B) [IsMonHom f] [IsComonHom f] : IsIso f := by
  sorry

/-- The scalar condition is in End(unit); End(unit) is not assumed equal to R. -/
theorem dimension_loop
    {R : Type w} [CommRing R] [Preadditive C] [Linear R C]
    (t : R) (ht : η[A] ≫ ε[A] = t • 𝟙 (𝟙_ C)) :
    copairing A ≫ (β_ A A).hom ≫ pairing A = t • 𝟙 (𝟙_ C) := by
  sorry

end TauCetiRoadmap.DeligneInterpolationCategories
