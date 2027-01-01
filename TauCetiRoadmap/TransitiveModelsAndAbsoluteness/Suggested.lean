module

public import Mathlib
public import TauCeti.ModelTheory.SetTheory.DeltaZero
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFC
public import TauCeti.ModelTheory.SetTheory.ZFSet

/-!
# Transitive models, absoluteness and elementary embeddings: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's principal
definitions and headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.
Every definition has a real body. Every other target, with its API and its Checks,
is specified in `README.md` only.

The language of set theory, the ZFC sentences, the structure on `ZFSet` and on a set, and the
`Δ₀` formulas are those of the Tau Ceti library and are imported, not restated.
-/

@[expose] public section

universe u v

namespace TauCetiRoadmap.TransitiveModelsAndAbsoluteness

open FirstOrder FirstOrder.Language Cardinal Ordinal

/-! ## Layer 0: transitive classes and the cumulative hierarchy -/

/-- A class is transitive when it contains every member of each of its members (README 0.1). -/
def ZFClass.IsTransitive (C : ZFClass.{u}) : Prop :=
  ∀ ⦃x⦄, x ∈ C → ∀ ⦃y⦄, y ∈ x → y ∈ C

/-- The elements of a class form a structure for the language of set theory, with membership
inherited from `ZFSet` (README 0.1). -/
instance instStructureClass (C : Set ZFSet.{u}) : Language.set.Structure C where
  RelMap | .mem => fun x ↦ (x 0 : ZFSet.{u}) ∈ (x 1 : ZFSet.{u})

/-- Absoluteness of bounded formulas for transitive classes (README 0.1). -/
theorem IsDeltaZero.realize_val_comp_class {C : Set ZFSet.{u}} (hC : ZFClass.IsTransitive C)
    {α : Type*} {n : ℕ} {φ : Language.set.BoundedFormula α n} (hφ : φ.IsDeltaZero)
    {v : α → C} {xs : Fin n → C} :
    φ.Realize (Subtype.val ∘ v) (Subtype.val ∘ xs) ↔ φ.Realize v xs := sorry

/-- `α` is a cardinal in the class `C`: `C` contains no injection of `α` into a smaller ordinal
(README 0.2). -/
def IsCardinalIn (C : Set ZFSet.{u}) (α : Ordinal.{u}) : Prop :=
  ∀ β < α, ∀ f ∈ C, ¬ ZFSet.IsInjFunc α.toZFSet β.toZFSet f

/-- `α` is a regular cardinal in the class `C` (README 0.2). -/
def IsRegularIn (C : Set ZFSet.{u}) (α : Ordinal.{u}) : Prop :=
  ω ≤ α ∧ IsCardinalIn C α ∧
    ∀ β < α, ∀ f ∈ C, ZFSet.IsFunc β.toZFSet α.toZFSet f →
      ∃ γ < α, ∀ ξ δ : Ordinal.{u}, ZFSet.pair ξ.toZFSet δ.toZFSet ∈ f → δ ≤ γ

/-- `α` is a strong limit in the class `C` (README 0.2). -/
def IsStrongLimitIn (C : Set ZFSet.{u}) (α : Ordinal.{u}) : Prop :=
  ∀ β < α, ∀ f ∈ C, ¬ ZFSet.IsInjFunc α.toZFSet (ZFSet.powerset β.toZFSet) f

/-- `α` is inaccessible in the class `C` (README 0.2). -/
def IsInaccessibleIn (C : Set ZFSet.{u}) (α : Ordinal.{u}) : Prop :=
  ω < α ∧ IsRegularIn C α ∧ IsStrongLimitIn C α

/-- In the universe the relative notion is the absolute one (README 0.2). -/
theorem isInaccessibleIn_univ_iff {α : Ordinal.{u}} :
    IsInaccessibleIn Set.univ α ↔ α.card.IsInaccessible ∧ α = α.card.ord := sorry

/-- The transitive closure of a set: the least transitive set that includes it (README 0.4). -/
noncomputable def transitiveClosure : ZFSet.{u} → ZFSet.{u} :=
  ZFSet.mem_wf.fix fun x ih ↦ x ∪ ZFSet.sUnion (ZFSet.range fun y : x ↦ ih y.1 y.2)

theorem isTransitive_transitiveClosure (x : ZFSet.{u}) : (transitiveClosure x).IsTransitive :=
  sorry

theorem subset_transitiveClosure (x : ZFSet.{u}) : x ⊆ transitiveClosure x := sorry

theorem transitiveClosure_subset {x y : ZFSet.{u}} (hy : y.IsTransitive) (h : x ⊆ y) :
    transitiveClosure x ⊆ y := sorry

/-- The set `H_κ` of the sets whose transitive closure has cardinality below `κ` (README 0.4). -/
noncomputable def hereditarilyLT (κ : Cardinal.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ (transitiveClosure x).card < κ) (ZFSet.vonNeumann κ.ord)

theorem mem_hereditarilyLT {κ : Cardinal.{u}} {x : ZFSet.{u}} :
    x ∈ hereditarilyLT κ ↔ (transitiveClosure x).card < κ := sorry

/-- For regular `κ`, membership in `H_κ` is decided one level down (README 0.4). -/
theorem mem_hereditarilyLT_iff_of_isRegular {κ : Cardinal.{u}} (hκ : κ.IsRegular)
    {x : ZFSet.{u}} : x ∈ hereditarilyLT κ ↔ x ⊆ hereditarilyLT κ ∧ x.card < κ := sorry

theorem hereditarilyLT_eq_vonNeumann {κ : Cardinal.{u}} (hκ : κ.IsInaccessible) :
    hereditarilyLT κ = ZFSet.vonNeumann κ.ord := sorry

/-! ## Layer 1: the Lévy hierarchy -/

mutual
  /-- The `Σ_n` formulas of the Lévy hierarchy (README 1.1). -/
  inductive IsLevySigma {α : Type v} : ℕ → ∀ {k : ℕ}, Language.set.BoundedFormula α k → Prop
    | zero {k : ℕ} {φ : Language.set.BoundedFormula α k} (h : φ.IsDeltaZero) : IsLevySigma 0 φ
    | of_pi {n k : ℕ} {φ : Language.set.BoundedFormula α k} (h : IsLevyPi n φ) :
        IsLevySigma (n + 1) φ
    | ex {n k : ℕ} {φ : Language.set.BoundedFormula α (k + 1)} (h : IsLevySigma (n + 1) φ) :
        IsLevySigma (n + 1) φ.ex
  /-- The `Π_n` formulas of the Lévy hierarchy (README 1.1). -/
  inductive IsLevyPi {α : Type v} : ℕ → ∀ {k : ℕ}, Language.set.BoundedFormula α k → Prop
    | zero {k : ℕ} {φ : Language.set.BoundedFormula α k} (h : φ.IsDeltaZero) : IsLevyPi 0 φ
    | of_sigma {n k : ℕ} {φ : Language.set.BoundedFormula α k} (h : IsLevySigma n φ) :
        IsLevyPi (n + 1) φ
    | all {n k : ℕ} {φ : Language.set.BoundedFormula α (k + 1)} (h : IsLevyPi (n + 1) φ) :
        IsLevyPi (n + 1) φ.all
end

/-- A map of structures of the language of set theory is `Σ_n`-elementary when it preserves and
reflects every `Σ_n` formula (README 1.2). -/
def IsSigmaElementary (n : ℕ) {M N : Type*} [Language.set.Structure M] [Language.set.Structure N]
    (f : M → N) : Prop :=
  ∀ (k : ℕ) (φ : Language.set.Formula (Fin k)), IsLevySigma n φ →
    ∀ v : Fin k → M, φ.Realize (f ∘ v) ↔ φ.Realize v

/-- A `Σ_n`-elementary map preserves `Σ_{n+1}` formulas upward (README 1.2). -/
theorem IsSigmaElementary.realize_of_isLevySigma_succ {n : ℕ} {M N : Type*}
    [Language.set.Structure M] [Language.set.Structure N] {f : M → N}
    (hf : IsSigmaElementary n f) {k : ℕ} {φ : Language.set.Formula (Fin k)}
    (hφ : IsLevySigma (n + 1) φ) {v : Fin k → M} (h : φ.Realize v) : φ.Realize (f ∘ v) := sorry

/-- An elementary embedding is `Σ_n`-elementary for every `n` (README 1.2). -/
theorem isSigmaElementary_of_elementaryEmbedding {M N : Type*} [Language.set.Structure M]
    [Language.set.Structure N] (f : M ↪ₑ[Language.set] N) (n : ℕ) : IsSigmaElementary n f := sorry

/-- The inclusion of a transitive class in the universe is `Σ₀`-elementary (README 1.2). -/
theorem isSigmaElementary_zero_val {C : Set ZFSet.{u}} (hC : ZFClass.IsTransitive C) :
    IsSigmaElementary 0 (Subtype.val : C → ZFSet.{u}) := sorry

/-- In a transitive class satisfying ZF the rank is computed correctly (README 1.4). -/
theorem toZFSet_rank_mem {M : Set ZFSet.{u}} (hM : ZFClass.IsTransitive M) [M ⊨ Theory.zf]
    {x : ZFSet.{u}} (hx : x ∈ M) : (ZFSet.rank x).toZFSet ∈ M := sorry

/-- In a transitive class `M` satisfying ZF, the elements of `M` of rank below `α` form a member
of `M` (README 1.4). -/
theorem exists_mem_eq_vonNeumann_inter {M : Set ZFSet.{u}} (hM : ZFClass.IsTransitive M)
    [M ⊨ Theory.zf] {α : Ordinal.{u}} (hα : α.toZFSet ∈ M) :
    ∃ y ∈ M, (y : Set ZFSet.{u}) = (ZFSet.vonNeumann α : Set ZFSet.{u}) ∩ M := sorry

/-! ## Layer 2: the axioms in transitive classes -/

/-- `V_κ` is a model of ZFC for inaccessible `κ` (README 2.2). -/
theorem vonNeumann_model_zfc {κ : Cardinal.{u}} (hκ : κ.IsInaccessible) :
    (ZFSet.vonNeumann κ.ord) ⊨ Theory.zfc := sorry

/-- Above `ω`, closure of `V_λ` under images of arbitrary functions characterizes the
inaccessible cardinals (README 2.2). -/
theorem range_mem_vonNeumann_iff {o : Ordinal.{u}} (ho : ω < o) :
    (∀ x ∈ ZFSet.vonNeumann o, ∀ f : x → ZFSet.{u}, (∀ a, f a ∈ ZFSet.vonNeumann o) →
        ZFSet.range f ∈ ZFSet.vonNeumann o) ↔
      ∃ κ : Cardinal.{u}, κ.IsInaccessible ∧ o = κ.ord := sorry

/-- For regular uncountable `κ`, `H_κ` satisfies Power Set exactly when `κ` is a strong limit
(README 2.3). -/
theorem hereditarilyLT_realize_powerSet_iff {κ : Cardinal.{u}} (hκ : κ.IsRegular)
    (hκ' : ℵ₀ < κ) : (hereditarilyLT κ) ⊨ set.powerSet ↔ κ.IsStrongLimit := sorry

/-- An inner model: a transitive class containing all ordinals and satisfying ZF (README 2.4). -/
structure IsInnerModel (C : Set ZFSet.{u}) : Prop where
  isTransitive : ZFClass.IsTransitive C
  toZFSet_mem : ∀ α : Ordinal.{u}, α.toZFSet ∈ C
  model_zf : C ⊨ Theory.zf

/-- A transitive class satisfying ZF is an inner model exactly when it is not small
(README 2.4). -/
theorem isInnerModel_iff_not_small {C : Set ZFSet.{u}} (hC : ZFClass.IsTransitive C)
    [C ⊨ Theory.zf] : IsInnerModel C ↔ ¬ Small.{u} C := sorry

/-! ## Layer 3: reflection -/

/-- The reflection theorem for a continuous increasing hierarchy of sets (README 3.1). -/
theorem isClub_setOf_elementary (W : Ordinal.{u} → ZFSet.{u}) (hmono : Monotone W)
    (hcont : ∀ o : Ordinal.{u}, Order.IsSuccLimit o →
      (W o : Set ZFSet.{u}) = ⋃ a < o, (W a : Set ZFSet.{u})) :
    IsClub {β : Ordinal.{u} | ∃ f : (W β) ↪ₑ[Language.set] (⋃ a, (W a : Set ZFSet.{u}) : Set _),
      ∀ x, (f x : ZFSet.{u}) = x} := sorry

/-- The levels `V_β` that are elementary substructures of the universe form a closed unbounded
class (README 3.2). -/
theorem isClub_setOf_vonNeumann_elementary :
    IsClub {β : Ordinal.{u} | ∃ f : (ZFSet.vonNeumann β) ↪ₑ[Language.set] ZFSet.{u},
      ∀ x, f x = x} := sorry

/-! ## Layer 4: the transitive collapse -/

section Collapse

variable {X : Type v} (r : X → X → Prop)

/-- The collapsing map of a well-founded relation whose predecessor sets are small
(README 4.1). -/
noncomputable def collapse (hwf : WellFounded r) (hsmall : ∀ x, Small.{u} {y // r y x}) :
    X → ZFSet.{u} :=
  hwf.fix fun x ih ↦
    haveI := hsmall x
    ZFSet.range fun y : {y // r y x} ↦ ih y.1 y.2

variable {r}

theorem mem_collapse (hwf : WellFounded r) (hsmall : ∀ x, Small.{u} {y // r y x}) {x : X}
    {z : ZFSet.{u}} : z ∈ collapse r hwf hsmall x ↔ ∃ y, r y x ∧ collapse r hwf hsmall y = z :=
  sorry

/-- The range of the collapsing map is a transitive class (README 4.1). -/
theorem isTransitiveClass_range_collapse (hwf : WellFounded r)
    (hsmall : ∀ x, Small.{u} {y // r y x}) :
    ZFClass.IsTransitive (Set.range (collapse r hwf hsmall)) := sorry

/-- For an extensional relation the collapsing map is injective (README 4.1). -/
theorem collapse_injective (hwf : WellFounded r) (hsmall : ∀ x, Small.{u} {y // r y x})
    (hext : ∀ x y, (∀ z, r z x ↔ r z y) → x = y) :
    Function.Injective (collapse r hwf hsmall) := sorry

/-- For an extensional relation the collapsing map carries the relation to membership
(README 4.1). -/
theorem collapse_mem_collapse_iff (hwf : WellFounded r) (hsmall : ∀ x, Small.{u} {y // r y x})
    (hext : ∀ x y, (∀ z, r z x ↔ r z y) → x = y) {x y : X} :
    collapse r hwf hsmall y ∈ collapse r hwf hsmall x ↔ r y x := sorry

/-- Uniqueness of the collapsing map (README 4.1). -/
theorem eq_collapse (hwf : WellFounded r) (hsmall : ∀ x, Small.{u} {y // r y x})
    (g : X → ZFSet.{u}) (hg : ∀ x z, z ∈ g x ↔ ∃ y, r y x ∧ g y = z) :
    g = collapse r hwf hsmall := sorry

end Collapse

/-- Rigidity: an isomorphism between transitive classes is the identity (README 4.1). -/
theorem eq_of_equiv {C D : Set ZFSet.{u}} (hC : ZFClass.IsTransitive C) (hD : ZFClass.IsTransitive D)
    (e : C ≃[Language.set] D) : C = D ∧ ∀ x, (e x : ZFSet.{u}) = x := sorry

/-- Some countable transitive set is elementarily embedded in the universe (README 4.2). -/
theorem exists_countable_transitive_elementaryEmbedding (t : ZFSet.{u}) (ht : t.IsTransitive)
    (htc : (t : Set ZFSet.{u}).Countable) :
    ∃ N : ZFSet.{u}, N.IsTransitive ∧ (N : Set ZFSet.{u}).Countable ∧ t ∈ N ∧
      ∃ σ : N ↪ₑ[Language.set] ZFSet.{u}, ∀ y : N, (y : ZFSet.{u}) ∈ insert t t → σ y = y :=
  sorry

/-- The cardinality of `H_κ` (README 4.2). -/
theorem card_hereditarilyLT {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    (hereditarilyLT κ).card = 2 ^< κ := sorry

/-! ## Layer 5: elementary embeddings of transitive classes -/

section Embedding

variable {M N : Set ZFSet.{u}}

/-- `κ` is the critical point of `j`: the least ordinal moved (README 5.2). -/
def IsCriticalPoint (j : M → N) (κ : Ordinal.{u}) : Prop :=
  ∃ hκ : κ.toZFSet ∈ M, (j ⟨κ.toZFSet, hκ⟩ : ZFSet.{u}) ≠ κ.toZFSet ∧
    ∀ α < κ, ∀ hα : α.toZFSet ∈ M, (j ⟨α.toZFSet, hα⟩ : ZFSet.{u}) = α.toZFSet

/-- A nontrivial elementary embedding of a transitive model of ZF into a subclass has a critical
point (README 5.2). -/
theorem exists_isCriticalPoint_of_subset (hM : ZFClass.IsTransitive M) (hN : ZFClass.IsTransitive N)
    [M ⊨ Theory.zf] (hNM : N ⊆ M) (j : M ↪ₑ[Language.set] N) (hj : ∃ x, (j x : ZFSet.{u}) ≠ x) :
    ∃ κ, IsCriticalPoint j κ := sorry

/-- A nontrivial elementary embedding of a transitive model of ZFC has a critical point
(README 5.2). -/
theorem exists_isCriticalPoint_of_model_zfc (hM : ZFClass.IsTransitive M)
    (hN : ZFClass.IsTransitive N) [M ⊨ Theory.zfc] (j : M ↪ₑ[Language.set] N)
    (hj : ∃ x, (j x : ZFSet.{u}) ≠ x) : ∃ κ, IsCriticalPoint j κ := sorry

/-- The critical point is regular in the domain (README 5.3). -/
theorem IsCriticalPoint.isRegularIn (hM : ZFClass.IsTransitive M) (hN : ZFClass.IsTransitive N)
    [M ⊨ Theory.zf] (j : M ↪ₑ[Language.set] N) {κ : Ordinal.{u}} (hκ : IsCriticalPoint j κ) :
    IsRegularIn M κ := sorry

/-- Below the critical point an embedding into a subclass is the identity (README 5.3). -/
theorem IsCriticalPoint.apply_eq_of_rank_lt (hM : ZFClass.IsTransitive M)
    (hN : ZFClass.IsTransitive N) [M ⊨ Theory.zf] (hNM : N ⊆ M) (j : M ↪ₑ[Language.set] N)
    {κ : Ordinal.{u}} (hκ : IsCriticalPoint j κ) (x : M) (hx : ZFSet.rank (x : ZFSet.{u}) < κ) :
    (j x : ZFSet.{u}) = x := sorry

/-- The critical point of an embedding into a subclass is inaccessible in the domain
(README 5.3). -/
theorem IsCriticalPoint.isInaccessibleIn (hM : ZFClass.IsTransitive M) (hN : ZFClass.IsTransitive N)
    [M ⊨ Theory.zf] (hNM : N ⊆ M) (j : M ↪ₑ[Language.set] N) {κ : Ordinal.{u}}
    (hκ : IsCriticalPoint j κ) : IsInaccessibleIn M κ := sorry

end Embedding

/-- The target of an elementary embedding of the universe into a transitive class is an inner
model (README 5.4). -/
theorem isInnerModel_of_elementaryEmbedding {M : Set ZFSet.{u}} (hM : ZFClass.IsTransitive M)
    (j : ZFSet.{u} ↪ₑ[Language.set] M) : IsInnerModel M := sorry

/-- A nontrivial elementary embedding of the universe into a transitive class moves an ordinal,
and the least ordinal moved is an inaccessible cardinal (README 5.4). -/
theorem exists_isInaccessible_of_elementaryEmbedding {M : Set ZFSet.{u}}
    (hM : ZFClass.IsTransitive M) (j : ZFSet.{u} ↪ₑ[Language.set] M)
    (hj : ∃ x, (j x : ZFSet.{u}) ≠ x) :
    ∃ κ : Cardinal.{u}, κ.IsInaccessible ∧ (j κ.ord.toZFSet : ZFSet.{u}) ≠ κ.ord.toZFSet ∧
      ∀ x ∈ ZFSet.vonNeumann κ.ord, (j x : ZFSet.{u}) = x := sorry

end TauCetiRoadmap.TransitiveModelsAndAbsoluteness
