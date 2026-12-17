import Mathlib.RingTheory.Coalgebra.Primitive
import Mathlib.RingTheory.HopfAlgebra.Basic

/-!
# CoalgebraFiltrationsAndChevalley: native skew-primitive controls

These are suggested forms, never an exhaustive checklist; README.md is
definitive for the filtrations, quotient and Hopf comparisons. The native
predicate includes counit zero; its existing comultiplication-only
equivalence under grouplike counit hypotheses is reused, not redefined.
The three theorem signatures below remain admitted targets.
-/

open scoped TensorProduct

namespace TauCetiRoadmap.CoalgebraFiltrationsAndChevalley

universe u v

theorem skewPrimitive_antipode {k : Type u} [Field k] {H : Type v}
    [Ring H] [HopfAlgebra k H] (g h : Hˣ) (x : H)
    (hg : Coalgebra.comul (R := k) (g : H) = (g : H) ⊗ₜ[k] (g : H))
    (hh : Coalgebra.comul (R := k) (h : H) = (h : H) ⊗ₜ[k] (h : H))
    (hx : Coalgebra.IsSkewPrimitiveElem k (g : H) (h : H) x) :
    HopfAlgebra.antipode k x = -(↑(g⁻¹) * x * ↑(h⁻¹)) := by
  sorry

theorem skewPrimitive_translate {k : Type u} [Field k] {H : Type v}
    [Ring H] [Bialgebra k H] (a b : Hˣ) (g h x : H)
    (ha : Coalgebra.comul (R := k) (a : H) = (a : H) ⊗ₜ[k] (a : H))
    (hb : Coalgebra.comul (R := k) (b : H) = (b : H) ⊗ₜ[k] (b : H))
    (hx : Coalgebra.IsSkewPrimitiveElem k g h x) :
    Coalgebra.IsSkewPrimitiveElem k ((a : H) * g * (b : H))
      ((a : H) * h * (b : H)) ((a : H) * x * (b : H)) := by
  sorry

theorem skewPrimitive_difference {k : Type u} [Field k] {H : Type v}
    [Ring H] [Bialgebra k H] (g h : Hˣ)
    (hg : Coalgebra.comul (R := k) (g : H) = (g : H) ⊗ₜ[k] (g : H))
    (hh : Coalgebra.comul (R := k) (h : H) = (h : H) ⊗ₜ[k] (h : H)) :
    Coalgebra.IsSkewPrimitiveElem k (g : H) (h : H) ((g : H) - (h : H)) := by
  sorry

end TauCetiRoadmap.CoalgebraFiltrationsAndChevalley
