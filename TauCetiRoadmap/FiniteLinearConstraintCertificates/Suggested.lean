import TauCeti.Geometry.Convex.Cone.Farkas
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Analysis.Complex.Basic

/-!
# Finite rational witnesses, integer boxes and actual-key coverage

The roadmap is README.md. This file gives acceptance signatures with `sorry` proof obligations. Generic witness soundness/Farkas and
rational-real feasibility transfer are existing Matrix declarations in the imported native file.
The targets here are concrete validator equivalences and finite/actual-key transport, not new
Farkas proofs. Principal conclusions are conditional on every stated bound and coverage input.
-/

open Matrix
open scoped BigOperators Matrix

namespace TauCetiRoadmap.FiniteLinearConstraintCertificates

variable {ι ρ σ : Type*} [Fintype ι] [Fintype ρ] [Fintype σ]
variable [DecidableEq ι] [DecidableEq ρ] [DecidableEq σ]

/-- Layer 1: actual finite rational inequality/equality predicate. -/
abbrev Feasible (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (x : ι → ℚ) : Prop := A *ᵥ x ≤ b ∧ E *ᵥ x = f

/-- Exact Bool form of the rational feasibility predicate. -/
def checkFeasible (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (x : ι → ℚ) : Bool := decide (Feasible A b E f x)

/-- Actual nonnegative inequality multipliers and unrestricted equality multipliers. -/
abbrev UpperWitness (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ) : Prop :=
  0 ≤ lam ∧ lam ᵥ* A + mu ᵥ* E = c ∧ lam ⬝ᵥ b + mu ⬝ᵥ f ≤ u

/-- Exact Bool form of the supplied rational upper-witness conditions. -/
def checkUpper (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ) : Bool :=
  decide (UpperWitness A b E f c u lam mu)

/-! ## Layer 1: validator sanity and native transport -/

/-- Layer 1.1: sanity check of exact Bool/Prop validator equivalence on actual finite rational data. -/
theorem checkFeasible_iff (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (x : ι → ℚ) :
    checkFeasible A b E f x = true ↔ Feasible A b E f x := by sorry

/-- Layer 1.2: Bool/Prop sanity check; mu is unrestricted. Soundness below consumes the native Matrix theorem. -/
theorem checkUpper_iff (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ) :
    checkUpper A b E f c u lam mu = true ↔ UpperWitness A b E f c u lam mu := by
  sorry

/-- Native witness transport composition, using Matrix.vecMul_add_vecMul_dotProduct_le. -/
theorem checkUpper_sound (A : Matrix ρ ι ℚ) (b : ρ → ℚ) (E : Matrix σ ι ℚ)
    (f : σ → ℚ) (c : ι → ℚ) (u : ℚ) (lam : ρ → ℚ) (mu : σ → ℚ)
    (h : checkUpper A b E f c u lam mu = true) (x : ι → ℚ)
    (hx : Feasible A b E f x) : c ⬝ᵥ x ≤ u := by sorry

/-- Coordinatewise integer-to-rational embedding. -/
def integerCast (z : ι → ℤ) : ι → ℚ := fun j => (z j : ℚ)

/-- Layer 2: the actual finite product of integer closed intervals. -/
def integerBox (L U : ι → ℤ) : Finset (ι → ℤ) :=
  Fintype.piFinset (fun j => Finset.Icc (L j) (U j))

/-! ## Layer 2: complete bounds and exact finite filtering -/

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

/-- Complete bounds turn the finite box filter into ALL integer solutions satisfying Q. -/
theorem mem_checkedCandidates_iff (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (z : ι → ℤ) :
    z ∈ checkedCandidates A b E f L U Q ↔ Feasible A b E f (integerCast z) ∧ Q z := by
  sorry

/-! ## Layer 3: supplied recession witnesses (Layer 3.4 part 3) -/

/-- A base point is necessary for unboundedness of the outer system. These rational witnesses
produce a feasible rational ray and arbitrarily large coordinate values, not actual objects. -/
theorem recession_ray_unbounded (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (x0 dir : ι → ℚ) (t : ι)
    (hx : Feasible A b E f x0) (hA : A *ᵥ dir ≤ 0) (hE : E *ᵥ dir = 0)
    (ht : 0 < dir t) :
    (∀ s : ℚ, 0 ≤ s → Feasible A b E f (x0 + s • dir)) ∧
      ∀ M : ℚ, ∃ s : ℚ, 0 ≤ s ∧ M < (x0 + s • dir) t := by sorry

/-! ## Layer 4: integer affine rows, actual-key composition and orbit interfaces -/

/-- Layers 4.1-4.2: integer-key affine-row specialization of Layer 3.4 part 1,
followed by rational-to-real cast reflection. The quantities z_j(F) may differ
for two objects sharing a key.
No coefficient function at unrealizable parameters, prior box, or key injectivity is assumed.
Only actual real-part nonnegativity and the stated error inequality are needed for this row;
parameter/radius signs belong to separately supplied nonnegativity rows and sup-norm transports. -/
theorem actual_relative_affine_outer {X : Type*} (Adm : X → Prop)
    (key : X → ι → ℤ) (z : ρ → X → ℂ) (q e : Matrix ρ ι ℚ)
    (v delta : ρ → ℚ)
    (hreal : ∀ F, Adm F → ∀ r, 0 ≤ (z r F).re)
    (herr : ∀ F, Adm F → ∀ r,
      ‖z r F - (((∑ j, (q r j : ℝ) * (key F j : ℝ)) + (v r : ℝ) : ℝ) : ℂ)‖ ≤
        (delta r : ℝ) + ∑ j, (e r j : ℝ) * (key F j : ℝ)) :
    ∀ F, Adm F → ∀ r,
      ∑ j, (-(q r j + e r j)) * (key F j : ℚ) ≤ v r + delta r := by sorry

/-- Layer 4.6 composition: arbitrary admissible objects, ACTUAL integer key, rational outer inclusion,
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

/-- Forward orbit composition needs only the actual checked cover, not stability. The specified
subgroup is finite from finite ι. R⊆C is only needed for the quotient reading,
not this forward cover conclusion. -/
theorem actual_key_orbit_covered {X : Type*} (Adm : X → Prop)
    (key : X → ι → ℤ) (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (houter : ∀ F, Adm F → Feasible A b E f (integerCast (key F)))
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (hQ : ∀ F, Adm F → Q (key F))
    (C : Finset (ι → ℤ)) (hC : C = checkedCandidates A b E f L U Q)
    (G : Subgroup (Equiv.Perm ι)) (R : Finset (ι → ℤ))
    (hcover : ∀ z ∈ C, ∃ r ∈ R, ∃ g : G, permute g r = z) :
    ∀ F, Adm F → ∃ r ∈ R, ∃ g : G, permute g r = key F := by sorry

/-- Uncertified-box finite-filter composition: without CompleteBounds, preservation must apply
to the FULL P-and-Q predicate on B.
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

/-- Certified-box stability composition: complete bounds already put every integer P-point
inside B, so forward preservation of FULL P-and-Q suffices without preserving all of B. -/
theorem checkedCandidates_stable_of_completeBounds (A : Matrix ρ ι ℚ) (b : ρ → ℚ)
    (E : Matrix σ ι ℚ) (f : σ → ℚ) (L U : ι → ℤ)
    (lamU lamL : ι → ρ → ℚ) (muU muL : ι → σ → ℚ)
    (hb : CompleteBounds A b E f L U lamU lamL muU muL)
    (Q : (ι → ℤ) → Prop) [DecidablePred Q] (G : Subgroup (Equiv.Perm ι))
    (hPQ : ∀ g : G, ∀ z ∈ integerBox L U,
      Feasible A b E f (integerCast z) ∧ Q z →
        Feasible A b E f (integerCast (permute g z)) ∧ Q (permute g z)) :
    ∀ g : G, ∀ z ∈ checkedCandidates A b E f L U Q,
      permute g z ∈ checkedCandidates A b E f L U Q := by sorry

/-- Layer 4.8 generic conditional composition of the supplied no-loss, cover, action,
restricted injectivity and actual-lift hypotheses. C and R are arbitrary finite sets
and the key action is an arbitrary MulAction: this target does not test the finite-box
construction or prove an actual-object provider. The dependent lift avoids requiring
an arbitrary object when R or X is empty. No injectivity outside Target,
key surjectivity, or finite G hypothesis is imposed. -/
theorem target_iff_orbit_of_verified_lift {X G : Type*}
    [Group G] [MulAction G X] [MulAction G (ι → ℤ)]
    (Target : X → Prop) (key : X → ι → ℤ) (C R : Finset (ι → ℤ))
    (lift : (r : ι → ℤ) → r ∈ R → X)
    (hNoLoss : ∀ x, Target x → key x ∈ C)
    (hCover : ∀ c ∈ C, ∃ (r : ι → ℤ) (hr : r ∈ R) (g : G), g • r = c)
    (hStable : ∀ (g : G) x, Target x → Target (g • x))
    (hEquivariant : ∀ (g : G) x, Target x → key (g • x) = g • key x)
    (hInjective : ∀ x y, Target x → Target y → key x = key y → x = y)
    (hLiftTarget : ∀ (r : ι → ℤ) (hr : r ∈ R), Target (lift r hr))
    (hLiftKey : ∀ (r : ι → ℤ) (hr : r ∈ R), key (lift r hr) = r)
    (x : X) :
    Target x ↔ ∃ (r : ι → ℤ) (hr : r ∈ R) (g : G), x = g • lift r hr := by
  sorry


end TauCetiRoadmap.FiniteLinearConstraintCertificates
