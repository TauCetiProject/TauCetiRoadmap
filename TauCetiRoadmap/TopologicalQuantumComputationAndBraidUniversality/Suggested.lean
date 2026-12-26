module

import Mathlib
import TauCeti.KnotTheory.TemperleyLieb
import TauCeti.Algebra.TemperleyLieb.Quotient.Positivity

/-!
# Topological quantum computation and braid universality: suggested signatures

The roadmap is README.md; this file is not the roadmap. These suggested
signatures are aids, not an exhaustive checklist, and README.md is definitive.

`jonesBlock a ha u b` is the block at endpoint `u` of the image of the braid
`b` under Tau Ceti's Jones homomorphism followed by the path representation
on `pathGraph 4` at `δ = 2 cos (π / 5)`. The sectors `u = 0` and `u = 2` are
`H₆⁰` and `H₆²` of README §0.2, of dimensions 5 and 8. The library's crossing
is `a + a⁻¹ e` with `e² = δ e`; its eigenvalues are `a` and `-a⁻³`, so it is
`a⁻³` times the Jones generator of README §0.3 with `q = a⁴`. The scalar does
not affect the closure statement below, whose `SU(5) × SU(8)` conclusion is
README §1.3.

Headlines of README.md that are not stated here, with the carrier each lacks
in the pinned libraries:

* the unitary ribbon fusion category and planar disk spaces of §0.1:
  no ribbon-category or planar-sewing carrier;
* noiseless universality of §4.1: no carrier for the encoded register,
  the charge and readout instruments or quantum circuit families;
* the fault-tolerant simulation of §4.2: no circuit, location or noise-model
  carrier.
-/

namespace TauCetiRoadmap.TopologicalQuantumComputationAndBraidUniversality

open TauCeti TauCeti.TemperleyLieb SimpleGraph

/-- The walks of length 6 from `0` to `u` on `A₄`: the path basis of `H₆ᵘ`. -/
abbrev Sector (u : Fin (5 - 1)) := (pathGraph (5 - 1)).EndpointWalk (0 : Fin (5 - 1)) 6 u

/-- README §0.3: the `u`-block of the Jones image of a six-strand braid. -/
noncomputable def jonesBlock (a : ℂˣ)
    (ha : jonesDelta a = ((2 * Real.cos (Real.pi / (5 : ℕ)) : ℝ) : ℂ))
    (u : Fin (5 - 1)) (b : BraidGroup 6) : Matrix (Sector u) (Sector u) ℂ :=
  PathAlgebra.blockAt u (pathAlgebraRep (pathGraph (5 - 1)) (0 : Fin (5 - 1))
    (r := discretePathWeight 5) discretePathWeight_ne_zero
    (fun v ↦ by rw [ha]; exact sum_neighborFinset_discretePathWeight_sq v)
    ((jones 6 a b : (TemperleyLieb ℂ (jonesDelta a) 6)ˣ) : TemperleyLieb ℂ (jonesDelta a) 6))

/-- README §1.3: the closure of the joint image of the six-strand braid group in the
sectors `H₆⁰ ⊕ H₆²` contains `SU(5) × SU(8)`. -/
theorem jones_joint_density (a : ℂˣ)
    (ha : jonesDelta a = ((2 * Real.cos (Real.pi / (5 : ℕ)) : ℝ) : ℂ))
    (U : Matrix.specialUnitaryGroup (Sector 0) ℂ) (W : Matrix.specialUnitaryGroup (Sector 2) ℂ) :
    ((U : Matrix _ _ ℂ), (W : Matrix _ _ ℂ)) ∈ closure (Set.range fun b : BraidGroup 6 =>
      (jonesBlock a ha 0 b, jonesBlock a ha 2 b)) := by
  sorry

end TauCetiRoadmap.TopologicalQuantumComputationAndBraidUniversality
