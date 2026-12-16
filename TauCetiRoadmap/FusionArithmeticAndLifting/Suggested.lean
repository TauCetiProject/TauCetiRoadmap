import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Data.ZMod.Basic
import TauCeti.Algebra.HopfAlgebra.FiniteDual.Basic

/-!
# Fusion arithmetic and lifting: finite Hopf signatures

The README is the specification. These signatures cover ordinary Hopf
prime-dimension and semisimple/cosemisimple consequences. Categorical Burnside,
group-theoretical and strong Frobenius results need the finite fusion,
Morita and normalized module interfaces. Witt lifting needs finite-free
marked coordinates and the obstruction comparison of README 3.1–3.3.
None is encoded by a placeholder proposition.
-/

namespace TauCetiRoadmap.FusionArithmeticAndLifting

/-- README 2.4: prime-dimensional characteristic-zero Hopf algebras are cyclic group algebras. -/
theorem nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank
    (k H : Type*) [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] [Module.Finite k H] (p : ℕ) [Fact p.Prime]
    (hdim : Module.finrank k H = p) :
    Nonempty (H ≃ₐc[k] MonoidAlgebra k (Multiplicative (ZMod p))) := by
  sorry

/-- README 4.1; EGNO Theorem 9.16.2, with both semisimplicity hypotheses. -/
theorem etingofGelaki (k H : Type*) [Field k] [Ring H] [HopfAlgebra k H]
    [Module.Finite k H] [IsSemisimpleRing H]
    [IsSemisimpleRing (TauCeti.ConvolutionDual k H)] :
    (HopfAlgebra.antipode k : H →ₗ[k] H) ∘ₗ HopfAlgebra.antipode k = LinearMap.id ∧
      (Module.finrank k H : k) ≠ 0 := by
  sorry

end TauCetiRoadmap.FusionArithmeticAndLifting
