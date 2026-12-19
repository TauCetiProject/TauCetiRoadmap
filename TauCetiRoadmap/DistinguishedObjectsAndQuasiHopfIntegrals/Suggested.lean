import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.RingTheory.Coalgebra.Convolution
import TauCeti.Algebra.HopfAlgebra.Integral.Basic

/-!
# Distinguished objects and quasi-Hopf integrals: ordinary Hopf signatures

The README is the specification. Left-integral handedness is fixed here.
The general quasi-Hopf integral/Frobenius results need the quasi-Hopf carrier
of the supplier. The categorical Radford isomorphism, canonical algebra and
Cartan theorem need the finite tensor-category, Hopf-bimodule and projective
multiplicity interfaces in the README. They are not arbitrary proposition fields.
-/

namespace TauCetiRoadmap.DistinguishedObjectsAndQuasiHopfIntegrals

/-- README 2.3; EGNO Proposition 6.5.6 in the ordinary Hopf case. -/
theorem isSemisimpleRing_iff_counit_ne_zero {k H : Type*} [Field k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H] {Λ : H}
    (hΛ : Λ ∈ TauCeti.leftIntegral k H) (h0 : Λ ≠ 0) :
    IsSemisimpleRing H ↔ Coalgebra.counit (R := k) Λ ≠ 0 := by
  sorry

/-- README 4.2; EGNO Corollary 7.18.10, without adding characteristic zero.
Cosemisimplicity is expressed by semisimplicity of the finite-dimensional
convolution dual algebra. -/
theorem isSemisimpleRing_of_trace_antipode_sq_ne_zero {k H : Type*}
    [Field k] [Ring H] [HopfAlgebra k H] [FiniteDimensional k H]
    (h : LinearMap.trace k H
      ((HopfAlgebra.antipode k : H →ₗ[k] H) ∘ₗ HopfAlgebra.antipode k) ≠ 0) :
    IsSemisimpleRing H ∧ IsSemisimpleRing (WithConv (H →ₗ[k] k)) := by
  sorry

end TauCetiRoadmap.DistinguishedObjectsAndQuasiHopfIntegrals
