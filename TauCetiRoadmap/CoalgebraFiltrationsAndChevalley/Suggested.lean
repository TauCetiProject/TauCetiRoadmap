import Mathlib.RepresentationTheory.Semisimple
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.RingTheory.HopfAlgebra.Primitive
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Coalgebra filtrations and Chevalley: native signatures

The README is the specification. These signatures use actual representations
and bialgebras. The general Loewy bound needs the finite tensor-category and
Chevalley interface of README 2.1. Nichols and bosonization need the general
Yetter–Drinfeld and diagram interfaces of README 3.1–3.2. The
Cartier–Gabriel–Kostant isomorphism additionally needs its smash-product carrier.
None is replaced by an unconstrained proposition.
-/

namespace TauCetiRoadmap.CoalgebraFiltrationsAndChevalley

open Representation

/-- README 2.3; EGNO Theorem 4.12.1, without a finite-image hypothesis. -/
theorem chevalley {k G V W : Type*} [Field k] [CharZero k] [Group G]
    [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (ρ : Representation k G V) (σ : Representation k G W)
    [ρ.IsIrreducible] [σ.IsIrreducible] :
    IsSemisimpleRepresentation (ρ.tprod σ) := by
  sorry

/-- README 3.3: finite-dimensional characteristic-zero bialgebras have no nonzero primitives. -/
theorem primitive_eq_zero {k H : Type*} [Field k] [CharZero k] [Ring H]
    [Bialgebra k H] [Module.Finite k H] {x : H}
    (hx : Bialgebra.IsPrimitiveElem k x) : x = 0 := by
  sorry

end TauCetiRoadmap.CoalgebraFiltrationsAndChevalley
