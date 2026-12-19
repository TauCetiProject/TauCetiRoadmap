import Mathlib
import TauCeti.RingTheory.Jacobson.MulOpposite

/-!
# Geometric braided functors and semisimplicity: suggested native interface

These are suggested forms, not an exhaustive checklist. `README.md` is the specification.
The geometric functor and twisted-curve/flat-bundle carriers must be constructed as described
there; they are not replaced by empty Prop fields here. This file states only the native
finite-dimensional image-algebra adapter of §0.1, with an admitted proof. It does not assert
that an arbitrary subalgebra of an endomorphism ring is semisimple or that braid images are
finite. The geometric theorem is a construction target, not a completed formalization.
-/

namespace TauCetiRoadmap.GeometricBraidedFunctorsAndSemisimplicity

/-- README §0.1: a faithful semisimple module detects the zero radical of a finite-dimensional
algebra. The zero algebra/module case is permitted; no pivotal or unitary data is involved. -/
theorem isSemisimpleRing_of_faithful_semisimple_module
    (A V : Type*) [Ring A] [Algebra ℂ A] [FiniteDimensional ℂ A]
    [AddCommGroup V] [Module ℂ V] [Module A V] [IsScalarTower ℂ A V]
    [FiniteDimensional ℂ V] [FaithfulSMul A V] [IsSemisimpleModule A V] :
    IsSemisimpleRing A := by
  sorry

end TauCetiRoadmap.GeometricBraidedFunctorsAndSemisimplicity
