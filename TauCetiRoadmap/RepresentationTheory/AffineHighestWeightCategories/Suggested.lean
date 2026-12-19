module

public import Mathlib.CategoryTheory.Filtration.Basic
public import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
public import Mathlib.RingTheory.FiniteType
public import TauCeti.Algebra.Category.GradedModuleCat.Abelian
public import TauCeti.Algebra.Category.GradedModuleCat.SimpleFamily

@[expose] public section

/-!
# Affine highest weight categories and affine quasihereditary algebras

**This file is not the roadmap and is not exhaustive.** `README.md` is definitive.

The trace here is an underlying submodule. Its induced grading and the comparison
with Serre truncation are still needed. The following targets require more data.

* §§2.1–2.4 need multiplication on total graded endomorphisms, right actions of
  weight algebras and transport to successive graded quotient algebras.
* §§2.5–2.7 need the right pushout action on total Ext and relative projective
  presentations. The factorization test takes the projective family as input.
* §3.3 needs the graded weight algebras, flatness of standards over them and the
  graded homological dimensions for these algebras and for H-gmod.
* §4.2 needs proper costandards inside graded injective hulls and graded
  composition and flag multiplicities. §4.4 also needs graded coinduction.
* §6.2 needs the polynomial weight algebras, graded freeness of standards over them,
  the finite central extension and the actual labelled proper costandards.
* §6.4 needs these structures on both sides and exact functors with coherent
  shift isomorphisms identifying the two prescribed families.
-/

namespace TauCetiRoadmap.RepresentationTheory.AffineHighestWeightCategories

open CategoryTheory CategoryTheory.Limits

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

variable {k H : Type u} [Field k] [Ring H] [Algebra k H]

/-- §0.1. Applied to a given grading, which may have a finite negative tail. -/
def LaurentianPieces (𝒜 : ℤ → Submodule k H) : Prop :=
  (∀ d, Module.Finite k (𝒜 d)) ∧ ∃ b : ℤ, ∀ d < b, 𝒜 d = ⊥

/-- §1.4. The extra conditions on an already graded commutative weight algebra. -/
def AffineWeightPieces {B : Type u} [CommRing B] [Nontrivial B] [Algebra k B]
    (ℬ : ℤ → Submodule k B) : Prop :=
  Algebra.FiniteType k B ∧ (∀ d < 0, ℬ d = ⊥) ∧
    ∀ x : B, x ∈ ℬ 0 ↔ ∃ c : k, algebraMap k B c = x

variable {𝒜 : ℤ → Submodule k H} {ι : Type v} {Ξ : Type w}

/-- §0.2. Fix the simple representatives and remove shift ambiguity. -/
def SimpleLabels (L : ι → (TauCeti.gradedFiniteModules 𝒜).FullSubcategory) : Prop :=
  TauCeti.IsExhaustiveGradedSimpleFamily L ∧ (∀ i, Simple (L i).obj) ∧
    ∀ i j (d : ℤ), Nonempty ((L i).obj ≅ (L j).obj.shiftObj d) → i = j ∧ d = 0

variable (P : ι → TauCeti.GradedModuleCat.{u} 𝒜)

/-- §0.3. Support detected by the chosen projective covers in all degrees. -/
def OnSupport (M : TauCeti.GradedModuleCat.{u} 𝒜) (i : ι) : Prop :=
  ∃ d : ℤ, ∃ f : (P i).shiftObj d ⟶ M, f ≠ 0

/-- §1.1. The trace from the excluded orbits, as an underlying submodule. -/
def excludedTrace (allowed : Set ι) (M : TauCeti.GradedModuleCat.{u} 𝒜) : Submodule H M :=
  ⨆ i ∉ allowed, ⨆ d : ℤ, ⨆ f : (P i).shiftObj d ⟶ M, LinearMap.range f.hom

/-- §1.1. A check that the trace accounts for every excluded shifted image. -/
theorem excludedTrace_le_iff (allowed : Set ι) (M : TauCeti.GradedModuleCat.{u} 𝒜)
    (N : Submodule H M) :
    excludedTrace P allowed M ≤ N ↔
      ∀ i ∉ allowed, ∀ d : ℤ, ∀ f : (P i).shiftObj d ⟶ M, LinearMap.range f.hom ≤ N := by
  simp only [excludedTrace, iSup_le_iff]

/-- §1.2. A higher section must have strictly larger stratum. -/
def HigherShiftedStandard [PartialOrder Ξ] (ρ : ι → Ξ)
    (Δ : ι → TauCeti.GradedModuleCat.{u} 𝒜) (i : ι) :
    ObjectProperty (TauCeti.GradedModuleCat.{u} 𝒜) :=
  fun X => ∃ j, ρ i < ρ j ∧ ∃ d : ℤ, Nonempty (X ≅ (Δ j).shiftObj d)

/-- The trace presentations and the finite flag axiom in §§1.1–1.3, for given covers. -/
def StandardPresentations [PartialOrder Ξ] (ρ : ι → Ξ)
    (Δ : ι → TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  ∀ i, ∃ f : P i ⟶ Δ i, Epi f ∧
    LinearMap.ker f.hom = excludedTrace P {j | ρ j ≤ ρ i} (P i) ∧
    hasFiniteFlag (HigherShiftedStandard ρ Δ i) (kernel f)

/-- §2.1. The support and left decomposition tests for an actual ideal J in
a step algebra with quotient Y. Each orbit of the removed stratum occurs. -/
def StratifyingLeftTests (s : Set ι) (J Y : TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  (∀ d : ℤ, ∀ f : J.shiftObj d ⟶ Y, f = 0) ∧
    ∃ n : ℕ, 0 < n ∧ ∃ lab : Fin n → ι, Set.range lab = s ∧ ∃ a : Fin n → ℤ,
      Nonempty (J ≅ TauCeti.GradedModuleCat.directSumObj
        (fun j => (P (lab j)).shiftObj (a j)))

/-- §2.2. The singleton version uses one projective cover Q up to shifts. -/
def HeredityLeftTests (J Y Q : TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  (∀ d : ℤ, ∀ f : J.shiftObj d ⟶ Y, f = 0) ∧
    ∃ n : ℕ, 0 < n ∧ ∃ a : Fin n → ℤ,
      Nonempty (J ≅ TauCeti.GradedModuleCat.directSumObj (fun j => Q.shiftObj (a j)))

variable (Δ properNabla : ι → TauCeti.GradedModuleCat.{u} 𝒜)

/-- §5.1. Project support pairs to strata before closing under transitivity.
Consecutive steps may use distinct representatives of the intermediate stratum. -/
def affineEssentialLE (ρ : ι → Ξ) : Ξ → Ξ → Prop :=
  Relation.ReflTransGen fun ξ η => ∃ i j, ρ i = ξ ∧ ρ j = η ∧
    (OnSupport P (Δ j) i ∨ OnSupport P (properNabla j) i)

/-- §5.1. Check that the support bounds on strata control the entire closure. -/
theorem affineEssentialLE_le [PartialOrder Ξ] (ρ : ι → Ξ)
    (hΔ : ∀ i j, OnSupport P (Δ j) i → ρ i ≤ ρ j)
    (hN : ∀ i j, OnSupport P (properNabla j) i → ρ i ≤ ρ j)
    {ξ η : Ξ} (h : affineEssentialLE P Δ properNabla ρ ξ η) : ξ ≤ η := by
  induction h with
  | refl => exact le_rfl
  | tail _ step ih =>
    obtain ⟨i, j, hi, hj, hij⟩ := step
    apply ih.trans
    rw [← hi, ← hj]
    exact hij.elim (hΔ i j) (hN i j)

/-- §6.1. Permit a stationary tail, so a finite filtration is included. -/
structure SeparatedFlag (F : ι → TauCeti.GradedModuleCat.{u} 𝒜)
    (M : TauCeti.GradedModuleCat.{u} 𝒜) where
  stages : Filtration M ℕᵒᵈ
  initial : IsIso (stages.ι.app (OrderDual.toDual 0))
  separated (X : TauCeti.GradedModuleCat.{u} 𝒜) (f : X ⟶ M)
    (h : ∀ n : ℕ, ∃ g : X ⟶ stages.obj (OrderDual.toDual n),
      g ≫ stages.ι.app (OrderDual.toDual n) = f) : f = 0
  factor (n : ℕ) :
    let X := cokernel (stages.diagram.map
      (homOfLE (show OrderDual.toDual (n + 1) ≤ OrderDual.toDual n from Nat.le_succ n)))
    IsZero X ∨ ∃ i, ∃ d : ℤ, Nonempty (X ≅ (F i).shiftObj d)

/-- §6.2. Apply to the actual standard and proper-costandard families in H-gmod. -/
def AffineTilting (M : TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  Module.Finite H M ∧
    hasFiniteFlag (fun X => ∃ i, ∃ d : ℤ, Nonempty (X ≅ (Δ i).shiftObj d)) M ∧
    Nonempty (SeparatedFlag properNabla M)

section Standardization

variable {D : Type u} [Category.{v} D]

/-- §2.5. The two directedness conditions test every internal shift. -/
def DirectedFamily [Abelian D] [HasExt.{v} D] [PartialOrder ι]
    (q : ℤ → D ⥤ D) (Θ : ι → D) : Prop :=
  ∀ (i j : ι) (a : ℤ),
    ((∃ f : (q a).obj (Θ i) ⟶ Θ j, f ≠ 0) → i ≤ j) ∧
    (¬ Subsingleton (Abelian.Ext ((q a).obj (Θ i)) (Θ j) 1) → i < j)

variable [HasZeroMorphisms D] [HasFiniteBiproducts D]

/-- §2.5. The family P contains the relative projectives before taking shifts. -/
def IsShiftedProjectiveSum (q : ℤ → D ⥤ D) (P : ι → D) (Q : D) : Prop :=
  ∃ (n : ℕ) (a : Fin n → ι) (d : Fin n → ℤ),
    Nonempty (Q ≅ ⨁ fun t => (q (d t)).obj (P (a t)))

/-- §2.6. Chains of maps to a single factor, ordered by factorization.
The arrows need not be monomorphisms. Stabilization is mutual factorization. -/
def FactorizationACC (q : ℤ → D ⥤ D) (P : ι → D) (X : D) : Prop :=
  ∀ (Q : ℕ → D), (∀ n, IsShiftedProjectiveSum q P (Q n)) →
    ∀ (u : ∀ n, Q n ⟶ X),
      (∀ n, ∃ f : Q n ⟶ Q (n + 1), f ≫ u (n + 1) = u n) →
        ∃ N, ∀ n ≥ N, ∃ f : Q n ⟶ Q N, f ≫ u N = u n

end Standardization

section BalancedDuality

variable {D : Type u} [Category.{v} D] (q : ℤ → D ⥤ D) (dual : Dᵒᵖ ⥤ D)

/-- §4.4. Require the dual of each representative to be an even shift of itself. -/
def BalancedOn (L : ι → D) : Prop :=
  ∀ i, ∃ r : ℤ, Nonempty (dual.obj (Opposite.op (L i)) ≅ (q (2 * r)).obj (L i))

/-- §4.4. A sign check for the normalizing shift, given reversal and composition. -/
def normalizeDual (rev : ∀ (a : ℤ) (X : D),
      dual.obj (Opposite.op ((q a).obj X)) ≅ (q (-a)).obj (dual.obj (Opposite.op X)))
    (mul : ∀ (a b : ℤ) (X : D), (q a).obj ((q b).obj X) ≅ (q (a + b)).obj X)
    (L : D) (r : ℤ) (h : dual.obj (Opposite.op L) ≅ (q (2 * r)).obj L) :
    dual.obj (Opposite.op ((q r).obj L)) ≅ (q r).obj L :=
  rev r L ≪≫ (q (-r)).mapIso h ≪≫ mul (-r) (2 * r) L ≪≫
    eqToIso (by rw [show -r + 2 * r = r by omega])

end BalancedDuality

end TauCetiRoadmap.RepresentationTheory.AffineHighestWeightCategories
