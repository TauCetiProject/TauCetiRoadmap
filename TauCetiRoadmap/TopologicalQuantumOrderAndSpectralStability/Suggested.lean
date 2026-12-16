module

import Mathlib
import TauCeti.Analysis.CStarAlgebra.QuantumSpin.LocalAlgebra

/-!
# Topological quantum order and stability: suggested signatures

The roadmap is README.md; this file is not the roadmap. These suggested
signatures are aids, not an exhaustive checklist, and README.md is definitive.
The native support/partial-trace interfaces below are meaningful TQO targets
with admitted proofs; they do not implement Hamiltonian flow or prove the
spectral-stability theorem. The actual lattice-scale quantifiers, commuting
Hamiltonian construction and spectral-flow filter are specified in README.md.
No missing condition is replaced by a Prop-valued placeholder.
-/

open Matrix TauCeti.QuantumSpin

-- Native complex positivity: the quadratic value is real and nonnegative.
open scoped ComplexOrder

namespace TauCetiRoadmap.TopologicalQuantumOrderAndSpectralStability

noncomputable section

section LocalConditions

variable {L S : Type*} [DecidableEq L] [Fintype S] [DecidableEq S]
  [Nonempty S] {A Λ : Finset L}

/-- README 1.1: scalar action of each actual supported observable on P. -/
def IsLocallyIndistinguishable (hA : A ⊆ Λ)
    (P : Matrix (Λ → S) (Λ → S) ℂ) : Prop :=
  ∀ O : Matrix (A → S) (A → S) ℂ,
    ∃ c : ℂ, P * inclusion hA O * P = c • P

/-- README 1.1: TQO-2 means equality of the reduced-projector kernels.
Q is the actual local ground projector included in the full volume. -/
def ReducedKernelsAgree (hA : A ⊆ Λ)
    (P Q : Matrix (Λ → S) (Λ → S) ℂ) : Prop :=
  LinearMap.ker (partialTrace hA P).mulVecLin =
    LinearMap.ker (partialTrace hA Q).mulVecLin

/-- The source TQO-2 annihilation consequence, on the native support maps. -/
theorem annihilates_local_of_reducedKernelsAgree (hA : A ⊆ Λ)
    (P Q : Matrix (Λ → S) (Λ → S) ℂ)
    (hP : P.PosSemidef) (hQ : Q.PosSemidef)
    (hker : ReducedKernelsAgree hA P Q)
    (O : Matrix (A → S) (A → S) ℂ)
    (hzero : inclusion hA O * P = 0) :
    inclusion hA O * Q = 0 := by
  sorry

end LocalConditions

section Dressed

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- README 4.3: an actual dressed operator, before any locality approximation. -/
def dressed (U : unitary (Matrix ι ι ℂ)) (O : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  (U : Matrix ι ι ℂ) * O * (U : Matrix ι ι ℂ).conjTranspose

/-- The same unitary transports products, without an approximation error. -/
theorem dressed_mul (U : unitary (Matrix ι ι ℂ)) (O R : Matrix ι ι ℂ) :
    dressed U (O * R) = dressed U O * dressed U R := by
  sorry

/-- Exact commutation is preserved by spectral-flow conjugation. -/
theorem dressed_commute (U : unitary (Matrix ι ι ℂ))
    (O R : Matrix ι ι ℂ) (h : Commute O R) :
    Commute (dressed U O) (dressed U R) := by
  sorry

end Dressed

end

end TauCetiRoadmap.TopologicalQuantumOrderAndSpectralStability
