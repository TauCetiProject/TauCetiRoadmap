import Mathlib

/-!
# Coalgebra projections: native preliminary interfaces

README is definitive. These three definitions prototype §§1.1 and 2.1;
they do not claim the generalized biproduct or a cocycle theorem has been
proved. Later signatures require the YD and twisting constructions owned
by NonsymmetricTannakaReconstruction §§5.4 and 4.2.
-/

namespace TauCetiRoadmap.CoalgebraProjectionCocycleDeformations

universe u v w

variable (k : Type u) [Field k]
variable (H : Type v) [Ring H] [HopfAlgebra k H]
variable (A : Type w) [Ring A] [Bialgebra k A]

/-- README §1.1; source §2's unlabelled splitting-datum definition.
The projection is a coalgebra map, with no multiplicativity field. -/
structure SplittingDatum (k : Type u) [Field k]
    (H : Type v) [Ring H] [HopfAlgebra k H]
    (A : Type w) [Ring A] [Bialgebra k A] where
  inclusion : H →ₐc[k] A
  projection : A →ₗc[k] H
  retract : ∀ h, projection (inclusion h) = h
  bilinear : ∀ h a h',
    projection (inclusion h * a * inclusion h') = h * projection a * h'

/-- README §2.1; H-bilinearity of a scalar map on A ⊗ A.
Curried linear maps encode the same bilinear map by tensor universality. -/
def IsHBilinear (d : SplittingDatum k H A) (γ : A →ₗ[k] A →ₗ[k] k) : Prop :=
  ∀ h a b h', γ (d.inclusion h * a) (b * d.inclusion h') =
    Coalgebra.counit h * γ a b * Coalgebra.counit h'

/-- README §2.1; balancedness is a separate condition on arbitrary maps.
README §2.2 proves it follows for normalized H-bilinear 2-cocycles. -/
def IsHBalanced (d : SplittingDatum k H A) (γ : A →ₗ[k] A →ₗ[k] k) : Prop :=
  ∀ a h b, γ (a * d.inclusion h) b = γ a (d.inclusion h * b)

end TauCetiRoadmap.CoalgebraProjectionCocycleDeformations
