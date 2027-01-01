/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import TauCeti.Topology.ComplexProjectiveSpace.HermitianProjector
import TauCeti.Topology.ComplexProjectiveSpace.Homogeneous
import TauCeti.Topology.ComplexProjectiveSpace.ProjectiveUnitary
import TauCeti.Probability.Distributions.Dirichlet.Basic
import TauCeti.Probability.Distributions.Gaussian.ProperComplex.Product
import TauCeti.Probability.Distributions.Uniform.Sphere.Basic
import TauCeti.RepresentationTheory.Compact.Haar
import TauCeti.MeasureTheory.Group.Action

/-!
# The Fubini–Study measure and random pure states: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the roadmap's headline targets against the pinned Mathlib and Tau Ceti, each with
`sorry`, together with the definitions they need; every definition is complete.
-/

open MeasureTheory TauCeti TauCeti.Probability TauCeti.ComplexProjectiveSpace

namespace TauCetiRoadmap.FubiniStudyMeasure

variable (n : ℕ)

/-- §0.1: the Borel σ-algebra of `CPⁿ`. -/
instance instMeasurableSpace : MeasurableSpace (ComplexProjectiveSpace n) := borel _

instance instBorelSpace : BorelSpace (ComplexProjectiveSpace n) := ⟨rfl⟩

/-- §0.1: the ray map, `v ↦ [v / ‖v‖]` for `v ≠ 0` and `0 ↦ [e₀]`. -/
noncomputable def ofVector (v : EuclideanSpace ℂ (Fin (n + 1))) : ComplexProjectiveSpace n :=
  mk n (sphereDirection ⟨EuclideanSpace.single 0 1, by simp⟩ v)

/-- §1.1: the Fubini–Study measure, the image of the uniform measure on the unit sphere. -/
noncomputable def fubiniStudyMeasure : Measure (ComplexProjectiveSpace n) :=
  (uniformSphereMeasure (EuclideanSpace ℂ (Fin (n + 1)))).map (mk n)

/-- §1.1: unitary invariance. -/
theorem smulInvariantMeasure_fubiniStudyMeasure :
    SMulInvariantMeasure (Matrix.unitaryGroup (Fin (n + 1)) ℂ) (ComplexProjectiveSpace n)
      (fubiniStudyMeasure n) := sorry

/-- §1.2: every invariant s-finite measure is its mass times the Fubini–Study measure. -/
theorem eq_measure_univ_smul_fubiniStudyMeasure (ν : Measure (ComplexProjectiveSpace n))
    [SFinite ν]
    [SMulInvariantMeasure (Matrix.unitaryGroup (Fin (n + 1)) ℂ) (ComplexProjectiveSpace n) ν] :
    ν = ν Set.univ • fubiniStudyMeasure n := sorry

/-- §1.2: the Haar orbit description, for every base point. -/
theorem map_haarProb_smul_eq_fubiniStudyMeasure (p : ComplexProjectiveSpace n) :
    (haarProb (Matrix.unitaryGroup (Fin (n + 1)) ℂ)).map (· • p) = fubiniStudyMeasure n := sorry

/-- §1.3: the line of a vector of independent standard complex Gaussian coordinates has law the
Fubini–Study measure. -/
theorem map_ofVector_properComplexGaussianMeasure :
    ((properComplexGaussianMeasure (0 : Fin (n + 1) → ℂ) 1).map (WithLp.toLp 2)).map (ofVector n) =
      fubiniStudyMeasure n := sorry

/-- §1.3: the same for the standard Gaussian of the underlying real inner product space. -/
theorem map_ofVector_stdGaussian :
    (ProbabilityTheory.stdGaussian (EuclideanSpace ℂ (Fin (n + 1)))).map (ofVector n) =
      fubiniStudyMeasure n := sorry

/-- §2.1: the squared moduli `[x] ↦ (‖x i‖ ^ 2)ᵢ` of a unit representative `x`. -/
noncomputable def momentMap : ComplexProjectiveSpace n → EuclideanSpace ℝ (Fin (n + 1)) :=
  ComplexProjectiveSpace.lift n
    (fun x ↦ WithLp.toLp 2 fun i ↦ ‖(x : EuclideanSpace ℂ (Fin (n + 1))) i‖ ^ 2)
    fun c x ↦ by ext i; simp

/-- §2.2: the squared moduli have the Dirichlet(1, …, 1) law. -/
theorem map_momentMap_fubiniStudyMeasure :
    (fubiniStudyMeasure n).map (momentMap n) = dirichletMeasure (fun _ ↦ (1 : ℝ)) := sorry

/-- §2.3: the cell of the simplex opposite vertex `i`, coned from `b`. -/
noncomputable def simplexCell {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : EuclideanSpace ℝ ι) (i : ι) : Set (EuclideanSpace ℝ ι) :=
  convexHull ℝ (insert b ((fun j ↦ EuclideanSpace.single j (1 : ℝ)) '' {j | j ≠ i}))

/-- §2.3: the cell opposite vertex `i` has measure `‖ψ i‖ ^ 2`. -/
theorem fubiniStudyMeasure_preimage_simplexCell (ψ : EuclideanSpace ℂ (Fin (n + 1)))
    (hψ : ψ ∈ Metric.sphere (0 : EuclideanSpace ℂ (Fin (n + 1))) 1) (i : Fin (n + 1)) :
    fubiniStudyMeasure n (momentMap n ⁻¹' simplexCell (momentMap n (mk n ⟨ψ, hψ⟩)) i) =
      ENNReal.ofReal (‖ψ i‖ ^ 2) := sorry

/-- §3.1: the fidelity `[x] ↦ ‖⟪ψ, x⟫‖ ^ 2` with a fixed vector `ψ`. -/
noncomputable def fidelity (ψ : EuclideanSpace ℂ (Fin (n + 1))) :
    ComplexProjectiveSpace n → ℝ :=
  ComplexProjectiveSpace.lift n
    (fun x ↦ ‖inner ℂ ψ (x : EuclideanSpace ℂ (Fin (n + 1)))‖ ^ 2)
    fun c x ↦ by simp [inner_smul_right]

/-- §3.1: for `n ≥ 1` the fidelity with a unit vector has the Beta(1, n) law. -/
theorem map_fidelity_fubiniStudyMeasure (hn : 1 ≤ n) (ψ : EuclideanSpace ℂ (Fin (n + 1)))
    (hψ : ‖ψ‖ = 1) :
    (fubiniStudyMeasure n).map (fidelity n ψ) = ProbabilityTheory.betaMeasure 1 n := sorry

open scoped Matrix.Norms.Frobenius in
/-- §3.2: the mean of the rank-one projector of a random pure state. -/
theorem integral_hermitianProjector_fubiniStudyMeasure :
    ∫ p, (hermitianProjector n p : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) ∂fubiniStudyMeasure n =
      ((n : ℝ) + 1)⁻¹ • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) := sorry

/-- §3.2: the second moments, for arbitrary vectors `φ` and `ψ`. -/
theorem integral_fidelity_mul_fidelity_fubiniStudyMeasure (φ ψ : EuclideanSpace ℂ (Fin (n + 1))) :
    ∫ p, fidelity n φ p * fidelity n ψ p ∂fubiniStudyMeasure n =
      (‖φ‖ ^ 2 * ‖ψ‖ ^ 2 + ‖inner ℂ φ ψ‖ ^ 2) / (((n : ℝ) + 1) * (n + 2)) := sorry

end TauCetiRoadmap.FubiniStudyMeasure
