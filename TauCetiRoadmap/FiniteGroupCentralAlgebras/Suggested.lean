import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.RepresentationTheory.Basic
import Mathlib.Tactic.Group

/-!
# Finite-group central algebras: character targets

**This file is not the roadmap and is not exhaustive.** `README.md` is definitive.
These are suggested acceptance signatures, not proofs; `sorry` marks theorem
goals. Discharging them does not finish a layer or the roadmap.

The character targets use actual submodules, representations, linear maps and
traces. The induced graded piece is the equivariant function space of README
0.2, including zero fibres outside H. No character or induced object is supplied
as an arbitrary function with its desired identity assumed.

The centre/double dictionary and simple-character orthogonality are consumed
from QuasiHopfAlgebrasAndTwists 4.2–4.3 at trivial associator; this file does not
construct another centre category. The native commutative algebra carrier on
that graded centre, its separability and connectedness comparisons, and the
classification of 1.1–1.2 are not stated here. `TauCeti.TwistedGradedObject`
at the pin gives graded objects with twisted monoidal structure; it does not
by itself specify the finite-support, finite-dimensional graded subcategory,
its centre/double realization, or the separability/connectedness coordinate
comparisons needed here. These require that supplier's finite graded-centre
realization and this roadmap's algebra-coordinate construction.
The local-module equivalences and trivializing criterion also require the
local right-module category and braided relative tensor product constructed in
TensorGroupActionsAndEquivariantization 0.3. Those are not provided by merely
having `CategoryTheory.Center` or a twisted graded-object type.

The product-group algebra and S₃ classification targets require the preceding
classification and the Deligne product. No placeholder property stands in for
any of these missing carriers or equations.
-/

namespace TauCetiRoadmap.FiniteGroupCentralAlgebras

noncomputable section

open scoped BigOperators

attribute [local instance] Classical.propDecidable

variable {G V W : Type*} [Group G] [Fintype G]
  [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
  [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]

/-- Compatibility of an existing representation with an existing grading. -/
def PreservesConjugateGrades (d : G → Submodule ℂ V)
    (ρ : Representation ℂ G V) : Prop :=
  ∀ g x v, v ∈ d x → ρ g v ∈ d (g * x * g⁻¹)

/-- The action on a homogeneous piece for a commuting pair. -/
def homogeneousAction (d : G → Submodule ℂ V) (ρ : Representation ℂ G V)
    (hρ : PreservesConjugateGrades d ρ) (x y : G)
    (h : y * x * y⁻¹ = x) : Module.End ℂ (d x) where
  toFun v := ⟨ρ y v, by simpa only [h] using hρ y x v v.property⟩
  map_add' u v := Subtype.ext (map_add (ρ y) (u : V) (v : V))
  map_smul' c v := Subtype.ext (map_smul (ρ y) c (v : V))

/-- Trace on a homogeneous piece, extended by zero off commuting pairs. -/
def character (d : G → Submodule ℂ V) (ρ : Representation ℂ G V)
    (hρ : PreservesConjugateGrades d ρ) (x y : G) : ℂ :=
  if h : y * x * y⁻¹ = x then
    LinearMap.trace ℂ (d x) (homogeneousAction d ρ hρ x y h)
  else 0

/-- The actual space of linear maps preserving grades and intertwining actions. -/
def gradedIntertwiners (d : G → Submodule ℂ V) (e : G → Submodule ℂ W)
    (ρ : Representation ℂ G V) (σ : Representation ℂ G W) :
    Submodule ℂ (V →ₗ[ℂ] W) where
  carrier := {f | (∀ x v, v ∈ d x → f v ∈ e x) ∧
    ∀ g v, f (ρ g v) = σ g (f v)}
  zero_mem' := by simp
  add_mem' := by
    intro f k hf hk
    exact ⟨fun x v hv => (e x).add_mem (hf.1 x v hv) (hk.1 x v hv),
      fun g v => by simp only [LinearMap.add_apply, hf.2, hk.2, map_add]⟩
  smul_mem' := by
    intro c f hf
    exact ⟨fun x v hv => (e x).smul_mem c (hf.1 x v hv),
      fun g v => by simp only [LinearMap.smul_apply, hf.2, map_smul]⟩

/-- README 0.1: Hom dimension is the commuting-pair character inner product.
The two internal direct sums are essential: arbitrary overlapping submodules
are not a grading. Zero extension makes the sum over all pairs legitimate. -/
theorem character_inner_product (d : G → Submodule ℂ V)
    (e : G → Submodule ℂ W) (hd : DirectSum.IsInternal d)
    (he : DirectSum.IsInternal e) (ρ : Representation ℂ G V)
    (σ : Representation ℂ G W) (hρ : PreservesConjugateGrades d ρ)
    (hσ : PreservesConjugateGrades e σ) :
    (Module.finrank ℂ (gradedIntertwiners d e ρ σ) : ℂ) =
      (Fintype.card G : ℂ)⁻¹ *
        ∑ x : G, ∑ y : G,
          star (character d ρ hρ x y) * character e σ hσ x y := by
  sorry

/-- Extend subgroup homogeneous pieces by zero, not by an arbitrary carrier. -/
def extendedGrade (H : Subgroup G) (d : H → Submodule ℂ V) (x : G) :
    Submodule ℂ V :=
  if h : x ∈ H then d ⟨x, h⟩ else ⊥

/-- The x-graded part of the induced object, as actual functions on G. -/
def inducedPiece (H : Subgroup G) (d : H → Submodule ℂ V)
    (ρ : Representation ℂ H V) (x : G) : Submodule ℂ (G → V) where
  carrier := {a | (∀ g (h : H), a (g * h) = ρ h⁻¹ (a g)) ∧
    ∀ g, a g ∈ extendedGrade H d (g⁻¹ * x * g)}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    exact ⟨fun g h => by simp only [Pi.add_apply, ha.1 g h, hb.1 g h, map_add],
      fun g => (extendedGrade H d _).add_mem (ha.2 g) (hb.2 g)⟩
  smul_mem' := by
    intro c a ha
    exact ⟨fun g h => by simp only [Pi.smul_apply, ha.1 g h, map_smul],
      fun g => (extendedGrade H d _).smul_mem c (ha.2 g)⟩

/-- Left translation on the actual induced homogeneous function space. -/
def inducedHomogeneousAction (H : Subgroup G) (d : H → Submodule ℂ V)
    (ρ : Representation ℂ H V) (x y : G) (h : y * x * y⁻¹ = x) :
    Module.End ℂ (inducedPiece H d ρ x) where
  toFun a := ⟨fun g => a.val (y⁻¹ * g), by
    constructor
    · intro g k
      simpa only [mul_assoc] using a.property.1 (y⁻¹ * g) k
    · intro g
      have hg : (y⁻¹ * g)⁻¹ * x * (y⁻¹ * g) = g⁻¹ * x * g := by
        calc
          (y⁻¹ * g)⁻¹ * x * (y⁻¹ * g) = g⁻¹ * (y * x * y⁻¹) * g := by group
          _ = g⁻¹ * x * g := by rw [h]
      simpa only [hg] using a.property.2 (y⁻¹ * g)⟩
  map_add' a b := Subtype.ext (by funext g; rfl)
  map_smul' c a := Subtype.ext (by funext g; rfl)

/-- The induced character is a trace, not the proposed summation formula. -/
def inducedCharacter (H : Subgroup G) (d : H → Submodule ℂ V)
    (ρ : Representation ℂ H V) (x y : G) : ℂ :=
  if h : y * x * y⁻¹ = x then
    LinearMap.trace ℂ (inducedPiece H d ρ x)
      (inducedHomogeneousAction H d ρ x y h)
  else 0

/-- README 2.1: trace on the induced function space is the subgroup average.
The reciprocal is |H|, and t conjugates both arguments in the same direction. -/
theorem induced_character (H : Subgroup G) [Fintype H] (d : H → Submodule ℂ V)
    (hd : DirectSum.IsInternal d) (ρ : Representation ℂ H V)
    (hρ : PreservesConjugateGrades d ρ) (x y : G) (hxy : Commute x y) :
    inducedCharacter H d ρ x y = (Fintype.card H : ℂ)⁻¹ *
      ∑ t : G,
        if hx : t * x * t⁻¹ ∈ H then
          if hy : t * y * t⁻¹ ∈ H then
            character d ρ hρ ⟨t * x * t⁻¹, hx⟩ ⟨t * y * t⁻¹, hy⟩
          else 0
        else 0 := by
  sorry

end

end TauCetiRoadmap.FiniteGroupCentralAlgebras
