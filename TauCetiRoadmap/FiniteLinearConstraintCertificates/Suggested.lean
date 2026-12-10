import TauCeti.Geometry.Convex.Cone.Farkas
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Analysis.Complex.Basic

/-!
# Finite rational witnesses, integer boxes and actual-key coverage

Acceptance statements with `sorry` proof obligations. Generic witness soundness/Farkas and
rational-real feasibility transfer are existing Matrix declarations in the imported native file.
The targets here are concrete validator equivalences and finite/actual-key transport, not new
Farkas proofs. Principal conclusions are conditional on every stated bound and coverage input.
-/

open Matrix
open scoped BigOperators Matrix

namespace TauCetiRoadmap.FiniteLinearConstraintCertificates

variable {ι ρ σ : Type*} [Fintype ι] [Fintype ρ] [Fintype σ]
variable [DecidableEq ι] [DecidableEq ρ] [DecidableEq σ]

abbrev Feasible (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (x : ι → ℚ) : Prop := A *ᵥ x ≤ b ∧ E *ᵥ x = f

def checkFeasible (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (x : ι → ℚ) : Bool := decide (Feasible A b E f x)

abbrev UpperWitness (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ) : Prop :=
  0 ≤ lam ∧ lam ᵥ* A + mu ᵥ* E = c ∧ lam ⬝ᵥ b + mu ⬝ᵥ f ≤ u

def checkUpper (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ) : Bool :=
  decide (UpperWitness A b E f c u lam mu)

/-- Layer 1.1: exact validator equivalence on actual finite rational data. -/
theorem checkFeasible_iff (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (x : ι → ℚ) :
    checkFeasible A b E f x = true ↔ Feasible A b E f x := by sorry

/-- Layer 1.2: mu is unrestricted. Soundness below consumes the native Matrix theorem. -/
theorem checkUpper_iff (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ) :
    checkUpper A b E f c u lam mu = true ↔ UpperWitness A b E f c u lam mu := by
  sorry

/-- Concrete validator transport, using Matrix.vecMul_add_vecMul_dotProduct_le. -/
theorem checkUpper_sound (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ)
    (h : checkUpper A b E f c u lam mu = true) (x : ι → ℚ)
    (hx : Feasible A b E f x) : c ⬝ᵥ x ≤ u := by sorry

def integerCast (z : ι → ℤ) : ι → ℚ := fun j => (z j : ℚ)

def integerBox (L U : ι → ℤ) : Finset (ι → ℤ) :=
  Fintype.piFinset (fun j => Finset.Icc (L j) (U j))

/-- Complete upper/lower rational witnesses for every coordinate, already compared with
outward INTEGER endpoints; no rounding convention is hidden in this predicate. -/
def CompleteBounds (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (L U : ι → ℤ) (lamU lamL : ι → ρ → ℚ)
    (muU muL : ι → σ → ℚ) : Prop :=
  ∀ j, UpperWitness A b E f (Pi.single j 1) (U j : ℚ) (lamU j) (muU j) ∧
    UpperWitness A b E f (-(Pi.single j 1)) (-(L j : ℚ)) (lamL j) (muL j)

/-- Layers 2.1-2.2: complete witnesses put EVERY integer solution in the actual product box,
including empty coordinate types and inconsistent intervals. -/
theorem integer_solution_mem_box (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (z : ι → ℤ) (hz : Feasible A b E f (integerCast z)) :
    z ∈ integerBox L U := by sorry

/-- The Q=True instance is exhaustive enumeration of P; necessary Q gives a candidate
superset for actual objects. This is a real finite box/filter, not a supplied abstract set. -/
def checkedCandidates (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (L U : ι → ℤ) (Q : (ι → ℤ) → Prop) [DecidablePred Q] :
    Finset (ι → ℤ) := (integerBox L U).filter (fun z => Feasible A b E f (integerCast z) ∧ Q z)

theorem mem_checkedCandidates_iff (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (z : ι → ℤ) :
    z ∈ checkedCandidates A b E f L U Q ↔ Feasible A b E f (integerCast z) ∧ Q z := by
  sorry

/-- Layer 4.6: arbitrary admissible objects, ACTUAL integer key, rational outer inclusion,
complete witness family and exhaustive finite equality. No realization/injectivity is assumed. -/
theorem actual_key_mem_checked_candidates {X : Type*} (Adm : X → Prop)
    (key : X → ι → ℤ) (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (houter : ∀ F, Adm F → Feasible A b E f (integerCast (key F)))
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (hQ : ∀ F, Adm F → Q (key F))
    (C : Finset (ι → ℤ)) (hC : C = checkedCandidates A b E f L U Q) :
    ∀ F, Adm F → key F ∈ C := by sorry

/-- Explicit inverse-precomposition, matching arrowAction without an undeclared local instance. -/
def permute (g : Equiv.Perm ι) (z : ι → ℤ) : ι → ℤ := fun j => z (g⁻¹ j)

/-- Forward orbit coverage needs only the actual checked cover, not stability. The specified
subgroup has the actual finite group carrier, not an advertised generator list. -/
theorem actual_key_orbit_covered {X : Type*} (Adm : X → Prop)
    (key : X → ι → ℤ) (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (houter : ∀ F, Adm F → Feasible A b E f (integerCast (key F)))
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (hQ : ∀ F, Adm F → Q (key F))
    (C : Finset (ι → ℤ)) (hC : C = checkedCandidates A b E f L U Q)
    (G : Subgroup (Equiv.Perm ι)) [Fintype G] (R : Finset (ι → ℤ))
    (hR : R ⊆ C) (hcover : ∀ z ∈ C, ∃ r ∈ R, ∃ g : G, permute g r = z) :
    ∀ F, Adm F → ∃ r ∈ R, ∃ g : G, permute g r = key F := by sorry

/-- Stable quotient branch: preservation must apply to the FULL P-and-Q predicate on B.
Forward coverage above remains valid if this independent hypothesis is unavailable. -/
theorem checkedCandidates_stable (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (G : Subgroup (Equiv.Perm ι))
    (hB : ∀ g : G, ∀ z ∈ integerBox L U, permute g z ∈ integerBox L U)
    (hPQ : ∀ g : G, ∀ z ∈ integerBox L U,
      (Feasible A b E f (integerCast z) ∧ Q z) ↔
        (Feasible A b E f (integerCast (permute g z)) ∧ Q (permute g z))) :
    ∀ g : G, ∀ z ∈ checkedCandidates A b E f L U Q,
      permute g z ∈ checkedCandidates A b E f L U Q := by sorry

/-- Actual-relative affine rows: the quantities z_j(F) may differ for two objects sharing a key.
No coefficient function at unrealizable parameters, prior box, or key injectivity is assumed. -/
theorem actual_relative_affine_outer {X : Type*} (Adm : X → Prop)
    (key : X → ι → ℤ) (z : ρ → X → ℂ) (q e : Matrix ρ ι ℚ)
    (v delta : ρ → ℚ) (hdelta : ∀ r, 0 ≤ delta r) (he : ∀ r j, 0 ≤ e r j)
    (hkey : ∀ F, Adm F → ∀ j, 0 ≤ key F j)
    (hreal : ∀ F, Adm F → ∀ r, 0 ≤ (z r F).re)
    (herr : ∀ F, Adm F → ∀ r,
      ‖z r F - (((∑ j, (q r j : ℝ) * (key F j : ℝ)) + (v r : ℝ) : ℝ) : ℂ)‖ ≤
        (delta r : ℝ) + ∑ j, (e r j : ℝ) * (key F j : ℝ)) :
    ∀ F, Adm F → ∀ r,
      ∑ j, (-(q r j + e r j)) * (key F j : ℚ) ≤ v r + delta r := by sorry

/-- A base point is necessary for unboundedness of the outer system. These rational witnesses
produce a feasible rational ray and arbitrarily large coordinate values, not actual objects. -/
theorem recession_ray_unbounded (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (x0 dir : ι → ℚ) (t : ι)
    (hx : Feasible A b E f x0) (hA : A *ᵥ dir ≤ 0) (hE : E *ᵥ dir = 0)
    (ht : 0 < dir t) :
    (∀ s : ℚ, 0 ≤ s → Feasible A b E f (x0 + s • dir)) ∧
      ∀ M : ℚ, ∃ s : ℚ, 0 ≤ s ∧ M < (x0 + s • dir) t := by sorry

end TauCetiRoadmap.FiniteLinearConstraintCertificates
