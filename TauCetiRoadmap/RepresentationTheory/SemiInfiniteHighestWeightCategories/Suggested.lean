module

public import Mathlib.CategoryTheory.Filtration.Basic
public import Mathlib.CategoryTheory.Abelian.Projective.Basic
public import Mathlib.Algebra.Homology.ShortComplex.ShortExact
public import TauCeti.Algebra.Coalgebra.Comodule.Basic
public import TauCeti.Algebra.Coalgebra.Subcoalgebra.Basic

@[expose] public section

/-!
# Semi-infinite highest weight categories: selected foundation interfaces

**This file is not the roadmap and is not exhaustive.** `README.md` is definitive.
The prototypes record coaction support, signed choices, flags and order refinement.
The following targets still need a stratified category with Serre quotients, their
adjoints and the resulting standard and costandard objects.

* §3.4 needs a lower finite highest weight structure and a Donkin structure on a
  coalgebra, including the heredity data on its finite saturated subcoalgebras.
* §4.3 needs the three signed settings, their exact categories of filtered objects
  and the Ringel functors of a tilting generator. These use a finite-support
  endomorphism algebra or a coend coalgebra with the induced action.
* §5.3 needs the common tilting generator, the lifts of the stratum basis maps
  and the multiplication of the resulting locally unital based algebra.
* §6.6 needs the essential order and the highest weight structures inherited by
  successive Serre quotients, with the surviving simples identified at each step.
-/

namespace TauCetiRoadmap.RepresentationTheory.SemiInfiniteHighestWeightCategories

universe u v w

section FiniteFlags

open CategoryTheory CategoryTheory.Limits

variable {C : Type u} [Category.{v} C] [Abelian C]

/-- The finite flags used below, with one prescribed factor per step and length zero allowed. -/
def hasFiniteFlag (Q : ObjectProperty C) : ObjectProperty C :=
  fun M => ∃ (n : ℕ) (F : Filtration M (Fin (n + 1))),
    IsZero (F.obj 0) ∧ IsIso (F.ι.app (Fin.last n)) ∧
      ∀ i : Fin n, Q (cokernel (F.diagram.map
        (homOfLE (show i.castSucc ≤ i.succ from Nat.le_succ i.val))))

end FiniteFlags

section Support

open scoped TensorProduct

variable {k : Type u} [Field k]
variable {C : Type v} [AddCommGroup C] [Module k C] [Coalgebra k C]
variable {M : Type w} [AddCommGroup M] [Module k M] [TauCeti.Comodule k C M]

/-- The linear factorization condition underlying corestriction to a subcoalgebra.
Layer 0 uses the native corestriction/comodule APIs to equip the factorization with its axioms. -/
def CoactionFactorsThrough (D : TauCeti.Subcoalgebra k C) : Prop :=
  LinearMap.range (TauCeti.Comodule.coact (R := k) (C := C) (M := M)) ≤
    LinearMap.range (D.carrier.subtype.lTensor M)

end Support

section SignedFlags

open CategoryTheory CategoryTheory.Limits

variable {B Λ : Type u} [PartialOrder Λ]
variable {D : Type v} [Category.{w} D] [Abelian D]

/-- The two local choices for a signed stratification in §1.2. -/
inductive Sign where
  | positive
  | negative

/-- Use the full standard at a positive stratum. -/
def signedStandard (ε : Λ → Sign) (ρ : B → Λ) (Δ properΔ : B → D) (b : B) : D :=
  match ε (ρ b) with
  | .positive => Δ b
  | .negative => properΔ b

/-- Use the proper costandard at a positive stratum. -/
def signedCostandard (ε : Λ → Sign) (ρ : B → Λ) (nabla properNabla : B → D) (b : B) : D :=
  match ε (ρ b) with
  | .positive => properNabla b
  | .negative => nabla b

/-- §1.2's projective axiom, on the distinguished objects already constructed in §1.1.
Equal strata are allowed and the projective need not be the simple's cover. -/
def SignedProjectiveAxiom (ρ : B → Λ) (Δε : B → D) : Prop :=
  ∀ b, ∃ S : ShortComplex D, S.ShortExact ∧ Projective S.X₂ ∧
    Nonempty (S.X₃ ≅ Δε b) ∧
    hasFiniteFlag (fun X => ∃ c, ρ b ≤ ρ c ∧ Nonempty (X ≅ Δε c)) S.X₁

variable (Ω : Type u) [PartialOrder Ω] [OrderBot Ω]

/-- §2.2(1), the upper finite ascending standard flag. -/
structure UpperAscendingFlag [IsDirected Ω (· ≤ ·)] (Δε : B → D) (M : D) where
  filtration : Filtration M Ω
  bottom : IsZero (filtration.obj ⊥)
  exhaustive : IsColimit (Cocone.mk M filtration.ι)
  increments (a b : Ω) (h : a < b) :
    hasFiniteFlag (fun X => ∃ c, Nonempty (X ≅ Δε c))
      (cokernel (filtration.diagram.map (homOfLE h.le)))

/-- §2.2(2), the upper finite descending costandard flag.
The universal condition says that the intersection of all levels is zero. -/
structure UpperDescendingFlag [IsDirected Ω (· ≤ ·)] (nablaε : B → D) (M : D) where
  filtration : Filtration M Ωᵒᵈ
  initial : IsIso (filtration.ι.app (⊥ : Ω))
  separated (X : D) (f : X ⟶ M)
    (h : ∀ a : Ω, ∃ g : X ⟶ filtration.obj a, g ≫ filtration.ι.app a = f) : f = 0
  increments (a b : Ω) (h : a < b) :
    hasFiniteFlag (fun X => ∃ c, Nonempty (X ≅ nablaε c))
      (cokernel (filtration.diagram.map
        (homOfLE (show OrderDual.toDual b ≤ OrderDual.toDual a from h.le))))

variable {k : Type u} [Field k] [Linear k D]

/-- §2.2(3), in the lower finite ind-category. Finite Hom dimensions encode the
finite-flag multiplicities, with a bound separately for every simple label. -/
structure LowerAscendingCostandardFlag [IsDirected Ω (· ≤ ·)]
    (Δε nablaε : B → D) (M : D) where
  filtration : Filtration M Ω
  bottom : IsZero (filtration.obj ⊥)
  exhaustive : IsColimit (Cocone.mk M filtration.ι)
  finite_flags (a : Ω) : hasFiniteFlag (fun X => ∃ c, Nonempty (X ≅ nablaε c))
    (filtration.obj a)
  finite_hom (b : B) (a : Ω) : Module.Finite k (Δε b ⟶ filtration.obj a)
  multiplicity_bound (b : B) : ∃ n : ℕ, ∀ a : Ω,
    Module.finrank k (Δε b ⟶ filtration.obj a) ≤ n

/-- §4.1: finite support of every row and every column, not just finite Hom spaces. -/
def IsTiltingBounded (T : B → D) : Prop := ∀ b,
  {a | ∃ f : T a ⟶ T b, f ≠ 0}.Finite ∧
  {a | ∃ f : T b ⟶ T a, f ≠ 0}.Finite

end SignedFlags

section Refinement

variable {B Λ : Type u} [PartialOrder Λ]

/-- §2.7. The second comparison is only used inside a common stratum. -/
def refinedLE (ρ : B → Λ) (inside : B → B → Prop) (b c : B) : Prop :=
  ρ b < ρ c ∨ (ρ b = ρ c ∧ inside b c)

/-- §2.7. Transitivity inside each fibre suffices for transitivity after refinement. -/
theorem refinedLE_trans {ρ : B → Λ} {inside : B → B → Prop}
    (h : ∀ a b c, ρ a = ρ b → ρ b = ρ c → inside a b → inside b c → inside a c)
    {a b c : B} (hab : refinedLE ρ inside a b) (hbc : refinedLE ρ inside b c) :
    refinedLE ρ inside a c := by
  rcases hab with ab | ⟨e, ab⟩ <;> rcases hbc with bc | ⟨f, bc⟩
  · exact .inl (ab.trans bc)
  · exact .inl (ab.trans_eq f)
  · exact .inl (e.trans_lt bc)
  · exact .inr ⟨e.trans f, h a b c e f ab bc⟩

end Refinement

end TauCetiRoadmap.RepresentationTheory.SemiInfiniteHighestWeightCategories
