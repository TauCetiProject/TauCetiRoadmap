module

import Mathlib

/-!
# Quantum circuits, compilation and fault tolerance: suggested signatures

The roadmap is README.md; this file is not the roadmap. These suggested
signatures are aids, not an exhaustive checklist, and README.md is definitive.

The operator norm below is the norm of continuous linear maps on Euclidean
space (`Matrix.toEuclideanCLM`), not an entrywise matrix norm.

Headlines of README.md that are not stated here, with the carrier each lacks
in the pinned libraries:

* the diamond-norm properties of §0.3 and the telescoping bound of §1.2: no
  diamond norm on superoperators between finite registers;
* the qudit CSS theorem of §0.4 and the polynomial computation codes of §3.1:
  no quantum code, recovery map or fault-tolerant procedure carrier;
* the threshold theorems of §3.2–§3.4: no circuit, location or local-noise
  model carrier;
* error reduction for BQP in §1.3: no quantum circuit family or circuit
  encoding carrier.
-/

namespace TauCetiRoadmap.QuantumCircuitsAndFaultTolerance

open Matrix in
/-- README §2.2: the Solovay–Kitaev length bound for a finite inverse-closed
instruction set generating a dense subgroup of `SU(d)`. -/
theorem solovay_kitaev (d : ℕ) (G : Finset (Matrix (Fin d) (Fin d) ℂ))
    (hG : ∀ g ∈ G, g ∈ specialUnitaryGroup (Fin d) ℂ) (hinv : ∀ g ∈ G, star g ∈ G)
    (hdense : specialUnitaryGroup (Fin d) ℂ ≤
      (Submonoid.closure (G : Set (Matrix (Fin d) (Fin d) ℂ))).topologicalClosure) :
    ∃ C : ℝ, ∀ U ∈ specialUnitaryGroup (Fin d) ℂ, ∀ ε : ℝ, 0 < ε → ε < 1 →
      ∃ w : List (Matrix (Fin d) (Fin d) ℂ), (∀ g ∈ w, g ∈ G) ∧
        (w.length : ℝ) ≤ C * (1 + Real.log (1 / ε)) ^ (Real.log 5 / Real.log (3 / 2)) ∧
        ‖Matrix.toEuclideanCLM (n := Fin d) (𝕜 := ℂ) (w.prod - U)‖ ≤ ε := by
  sorry

end TauCetiRoadmap.QuantumCircuitsAndFaultTolerance
