import Mathlib.RepresentationTheory.Semisimple
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.RingTheory.HopfAlgebra.Primitive
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.Lie.Semisimple.Defs
import TauCeti.Algebra.Coalgebra.Subcoalgebra.Lattice

/-!
# Coalgebra filtrations and Chevalley: native signatures

The roadmap is `README.md`; this file gives target signatures on actual
coalgebras, group/Lie representations and bialgebras. The general Loewy bound needs the finite tensor-category and
Chevalley interface of README 2.1. Nichols and bosonization need the general
Yetter–Drinfeld and diagram interfaces of README 3.1–3.2. The
Cartier–Gabriel–Kostant isomorphism additionally needs its smash-product carrier.
The enveloping-map injectivity of README 4.1 additionally needs the primitive
Lie-subalgebra carrier and the canonical Hopf map U(Prim(H)) → H; these are
not constructed in these target signatures.
None is replaced by an unconstrained proposition.
-/

namespace TauCetiRoadmap.CoalgebraFiltrationsAndChevalley

open Representation
open scoped TensorProduct

/-- README Conventions and 0.2: the sum of simple subcoalgebras. -/
noncomputable def coradical (k C : Type*) [Field k] [AddCommGroup C] [Module k C]
    [Coalgebra k C] : TauCeti.Subcoalgebra k C := sSup {S | IsAtom S}

/-- README Conventions and 0.2: C₁ = Δ⁻¹(C₀ ⊗ C + C ⊗ C₀), using tensor images. -/
noncomputable def coradicalOne (k C : Type*) [Field k] [AddCommGroup C] [Module k C]
    [Coalgebra k C] : Submodule k C :=
  (LinearMap.range (TensorProduct.map (coradical k C).carrier.subtype LinearMap.id) ⊔
    LinearMap.range (TensorProduct.map LinearMap.id (coradical k C).carrier.subtype)).comap
      (Coalgebra.comul : C →ₗ[k] C ⊗[k] C)

/-- README 1.2; EGNO Proposition 1.13.8, with no finite-dimensionality assumption. -/
theorem injective_of_injOn_coradicalOne {k C D : Type*} [Field k]
    [AddCommGroup C] [Module k C] [Coalgebra k C]
    [AddCommGroup D] [Module k D] [Coalgebra k D]
    (f : C →ₗc[k] D) (h : Set.InjOn f (coradicalOne k C)) : Function.Injective f := by
  sorry

/-- README 2.3; EGNO Theorem 4.12.1, without a finite-image hypothesis. -/
theorem chevalley {k G V W : Type*} [Field k] [CharZero k] [Group G]
    [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (ρ : Representation k G V) (σ : Representation k G W)
    [ρ.IsIrreducible] [σ.IsIrreducible] :
    IsSemisimpleRepresentation (ρ.tprod σ) := by
  sorry

/-- The Lie-algebra instance of README 2.3 and EGNO Theorem 4.12.1. -/
theorem chevalley_lie {k L V W : Type*} [Field k] [CharZero k]
    [LieRing L] [LieAlgebra k L]
    [AddCommGroup V] [Module k V] [LieRingModule L V] [LieModule k L V]
    [FiniteDimensional k V] [LieModule.IsIrreducible k L V]
    [AddCommGroup W] [Module k W] [LieRingModule L W] [LieModule k L W]
    [FiniteDimensional k W] [LieModule.IsIrreducible k L W] :
    ComplementedLattice (LieSubmodule k L (V ⊗[k] W)) := by
  sorry

/-- README 3.3: finite-dimensional characteristic-zero bialgebras have no nonzero primitives. -/
theorem primitive_eq_zero {k H : Type*} [Field k] [CharZero k] [Ring H]
    [Bialgebra k H] [Module.Finite k H] {x : H}
    (hx : Bialgebra.IsPrimitiveElem k x) : x = 0 := by
  sorry

/-! ## Native skew-primitive calculus, README 1.0

These are suggested forms, never an exhaustive checklist; README.md is
definitive. These signatures reuse the native predicate and record the
antipode, translation-index and trivial-skew-primitive checks of README 1.0.
-/

universe u v

/-- README 1.0; EGNO Exercise 5.5.7(i): the antipode reverses the skew-primitive
indices and conjugates by the inverse grouplikes. -/
theorem skewPrimitive_antipode {k : Type u} [Field k] {H : Type v}
    [Ring H] [HopfAlgebra k H] (g h : Hˣ) (x : H)
    (hg : Coalgebra.comul (R := k) (g : H) = (g : H) ⊗ₜ[k] (g : H))
    (hh : Coalgebra.comul (R := k) (h : H) = (h : H) ⊗ₜ[k] (h : H))
    (hx : Coalgebra.IsSkewPrimitiveElem k (g : H) (h : H) x) :
    HopfAlgebra.antipode k x = -(↑(g⁻¹) * x * ↑(h⁻¹)) := by
  sorry

/-- README 1.0; EGNO Exercise 5.5.7(ii): translation fixes the intended index order
`(agb, ahb)`. The roadmap separately asks for the induced linear equivalence. -/
theorem skewPrimitive_translate {k : Type u} [Field k] {H : Type v}
    [Ring H] [Bialgebra k H] (a b : Hˣ) (g h x : H)
    (ha : Coalgebra.comul (R := k) (a : H) = (a : H) ⊗ₜ[k] (a : H))
    (hb : Coalgebra.comul (R := k) (b : H) = (b : H) ⊗ₜ[k] (b : H))
    (hx : Coalgebra.IsSkewPrimitiveElem k g h x) :
    Coalgebra.IsSkewPrimitiveElem k ((a : H) * g * (b : H))
      ((a : H) * h * (b : H)) ((a : H) * x * (b : H)) := by
  sorry

/-- README 1.0; the difference of two grouplikes is the corresponding trivial
skew-primitive element. -/
theorem skewPrimitive_difference {k : Type u} [Field k] {H : Type v}
    [Ring H] [Bialgebra k H] (g h : Hˣ)
    (hg : Coalgebra.comul (R := k) (g : H) = (g : H) ⊗ₜ[k] (g : H))
    (hh : Coalgebra.comul (R := k) (h : H) = (h : H) ⊗ₜ[k] (h : H)) :
    Coalgebra.IsSkewPrimitiveElem k (g : H) (h : H) ((g : H) - (h : H)) := by
  sorry

end TauCetiRoadmap.CoalgebraFiltrationsAndChevalley
