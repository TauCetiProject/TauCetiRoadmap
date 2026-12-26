import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Algebra.Basic

/-!
# SL_N reconstruction: suggested algebraic interfaces

These are suggested forms, not an exhaustive checklist. `README.md` is the specification.
These admitted signatures are scalar convention sanity checks, not the headline theorems.
The native Hecke carrier and algebra maps into End(X^n) already exist. To state
§1.2's action and §1.4's root exclusion, kernel and surjection, §0.1 must first supply
the SL_N marking of actual simples and tensor multiplicities against dominant weights;
`TauCeti.tensorMultiplicity` alone does not supply this category marking and its comparisons.
Its exact pinned definition takes `Module.Dual K H` weights of highest-weight Lie modules;
README §0.1 states its hypotheses and the missing comparison with C's simple classes.
The extraction is to use this marking and the semisimple complex-linear category,
not an assumed Hecke-surjectivity field. Sections 2.3 and 3.1–3.3 additionally need
the generic type-A module category graded by central degree, its actual determinant
arrows and mixed Hom comparison, to state the full equivalence, classification by
(κ,δ), and the ζ²=1 braiding criterion. These are the named construction targets in
GenericQuantumGroupTensorCategories §0.1 and this README §§0.1–0.2, 2.1–2.4.
No empty Prop carrier or private substitute is introduced for a missing object.
-/

namespace TauCetiRoadmap.SLTypeTensorReconstruction

/-- README §§1.2, 4.1: sanity check of the source inverse-generator quadratic sign.
This free-ring identity is not the extraction theorem on the native Hecke carrier. -/
theorem inverse_generator_quadratic
    {A : Type*} [Ring A] [Algebra ℂ A]
    (q : ℂˣ) (T : Aˣ)
    (hT : (T : A) ^ 2 =
      ((q : ℂ) - ((q⁻¹ : ℂˣ) : ℂ)) • (T : A) + 1) :
    ((q : ℂ) • ((T⁻¹ : Aˣ) : A)) ^ 2 =
      (1 - (q : ℂ) ^ 2) • ((q : ℂ) • ((T⁻¹ : Aˣ) : A)) +
      (q : ℂ) ^ 2 • (1 : A) := by
  sorry

/-- README §2.2: scalar sanity check retaining the determinant deformation factor.
The input phase relation is not a substitute for the determinant-arrow theorem. -/
theorem normalized_determinant_phase
    (N : ℕ) (q δ : ℂ) (hq : q ≠ 0)
    (hδ : δ ^ N = q ^ (N * (N - 1))) :
    (δ / q ^ (N - 1)) ^ N = 1 := by
  sorry

end TauCetiRoadmap.SLTypeTensorReconstruction
