module

public import Mathlib
public import TauCeti.SetTheory.Cardinal.Partition.Basic
public import TauCeti.ModelTheory.SetTheory.ZFC
public import TauCeti.ModelTheory.SetTheory.ZFSet

/-!
# Measurable cardinals and ultrapowers of the universe: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's principal
definitions and headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.
Every definition has a real body. Every other target, with its API and its Checks, is specified
in `README.md` only.

Transitive classes, the structure on a class, inner models and the transitive collapse are those
of the TransitiveModelsAndAbsoluteness roadmap (its README 0.1, 2.4 and 4.1); this file imports
no other roadmap's module, so the four definitions below repeat them with the same bodies.
-/

@[expose] public section

universe u v

namespace TauCetiRoadmap.MeasurableCardinalsAndUltrapowers

open FirstOrder FirstOrder.Language Cardinal Ordinal Filter

/-- A class is transitive when it contains every member of each of its members
(TransitiveModelsAndAbsoluteness, README 0.1). -/
def ZFClass.IsTransitive (C : ZFClass.{u}) : Prop :=
  ∀ ⦃x⦄, x ∈ C → ∀ ⦃y⦄, y ∈ x → y ∈ C

/-- The elements of a class form a structure for the language of set theory, with membership
inherited from `ZFSet` (TransitiveModelsAndAbsoluteness, README 0.1). -/
instance instStructureClass (C : Set ZFSet.{u}) : Language.set.Structure C where
  RelMap | .mem => fun x ↦ (x 0 : ZFSet.{u}) ∈ (x 1 : ZFSet.{u})

/-- An inner model: a transitive class containing all ordinals and satisfying ZF
(TransitiveModelsAndAbsoluteness, README 2.4). -/
structure IsInnerModel (C : Set ZFSet.{u}) : Prop where
  isTransitive : ZFClass.IsTransitive C
  toZFSet_mem : ∀ α : Ordinal.{u}, α.toZFSet ∈ C
  model_zf : C ⊨ Theory.zf

/-- The collapsing map of a well-founded relation whose predecessor sets are small
(TransitiveModelsAndAbsoluteness, README 4.1). -/
noncomputable def collapse {X : Type*} (r : X → X → Prop) (hwf : WellFounded r)
    (hsmall : ∀ x, Small.{u} {y // r y x}) : X → ZFSet.{u} :=
  hwf.fix fun x ih ↦
    haveI := hsmall x
    ZFSet.range fun y : {y // r y x} ↦ ih y.1 y.2

/-- The set of the ordinals of the elements of a subset of `o.ToType` (README, Conventions). -/
noncomputable def toZFSet {o : Ordinal.{u}} (X : Set o.ToType) : ZFSet.{u} :=
  ZFSet.range fun a : X ↦ (Ordinal.ToType.toOrd a.1).1.toZFSet

/-! ## Layer 1: complete and normal ultrafilters -/

/-- A measurable cardinal: an uncountable cardinal `κ` carrying a nonprincipal `κ`-complete
ultrafilter (README 1.2). -/
def IsMeasurable (κ : Cardinal.{u}) : Prop :=
  ℵ₀ < κ ∧ ∃ U : Ultrafilter κ.ord.ToType,
    CardinalInterFilter (U : Filter κ.ord.ToType) κ ∧ ∀ a, U ≠ pure a

/-- A measurable cardinal is inaccessible (README 1.2). -/
theorem IsMeasurable.isInaccessible {κ : Cardinal.{u}} (h : IsMeasurable κ) :
    κ.IsInaccessible := sorry

/-- A countably complete nonprincipal ultrafilter gives a measurable cardinal (README 1.2). -/
theorem exists_isMeasurable_of_countableInterFilter {I : Type u} (U : Ultrafilter I)
    [CountableInterFilter (U : Filter I)] (hU : ∀ a, U ≠ pure a) :
    ∃ κ : Cardinal.{u}, IsMeasurable κ ∧ κ ≤ #I := sorry

/-- A normal ultrafilter on `κ`: it contains the final segments and is closed under diagonal
intersections (README 1.3). -/
def IsNormal {κ : Cardinal.{u}} (U : Ultrafilter κ.ord.ToType) : Prop :=
  (∀ a, Set.Ioi a ∈ U) ∧
    ∀ f : κ.ord.ToType → Set κ.ord.ToType, (∀ b, f b ∈ U) → {a | ∀ b < a, a ∈ f b} ∈ U

/-- A normal ultrafilter on a regular uncountable cardinal is `κ`-complete (README 1.3). -/
theorem IsNormal.cardinalInterFilter {κ : Cardinal.{u}} (hκ : κ.IsRegular) (hκ' : ℵ₀ < κ)
    {U : Ultrafilter κ.ord.ToType} (hU : IsNormal U) :
    CardinalInterFilter (U : Filter κ.ord.ToType) κ := sorry

/-- A measure is normal exactly when regressive functions are constant on a set of it
(README 1.3). -/
theorem isNormal_iff_regressive {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) {U : Ultrafilter κ.ord.ToType}
    (hc : CardinalInterFilter (U : Filter κ.ord.ToType) κ) (hU : ∀ a, U ≠ pure a) :
    IsNormal U ↔ ∀ g : κ.ord.ToType → κ.ord.ToType, {a | g a < a} ∈ U →
      ∃ b, {a | g a = b} ∈ U := sorry

/-- A normal ultrafilter contains every closed unbounded set (README 1.3). -/
theorem IsNormal.mem_of_isClub {κ : Cardinal.{u}} (hκ : κ.IsRegular) (hκ' : ℵ₀ < κ)
    {U : Ultrafilter κ.ord.ToType} (hU : IsNormal U) {C : Set κ.ord.ToType} (hC : IsClub C) :
    C ∈ U := sorry

/-- A measurable cardinal carries a normal ultrafilter (README 1.3). -/
theorem IsMeasurable.exists_isNormal {κ : Cardinal.{u}} (h : IsMeasurable κ) :
    ∃ U : Ultrafilter κ.ord.ToType, IsNormal U := sorry

/-- A normal ultrafilter contains the set of inaccessible cardinals (README 1.3). -/
theorem IsNormal.setOf_isInaccessible_mem {κ : Cardinal.{u}} (hκ : κ.IsRegular) (hκ' : ℵ₀ < κ)
    {U : Ultrafilter κ.ord.ToType} (hU : IsNormal U) :
    {a : κ.ord.ToType | ∃ c : Cardinal.{u}, c.IsInaccessible ∧
      (Ordinal.ToType.toOrd a).1 = c.ord} ∈ U := sorry

/-- A Mahlo cardinal: an inaccessible cardinal below which the regular cardinals form a
stationary set (README 1.3). -/
def IsMahlo (κ : Cardinal.{u}) : Prop :=
  κ.IsInaccessible ∧ IsStationary {a : κ.ord.ToType | ∃ c : Cardinal.{u}, c.IsRegular ∧
    (Ordinal.ToType.toOrd a).1 = c.ord}

theorem IsMeasurable.isMahlo {κ : Cardinal.{u}} (h : IsMeasurable κ) : IsMahlo κ := sorry

/-- Rowbottom's theorem (README 1.4). -/
theorem IsNormal.exists_isHomogeneousOn {κ : Cardinal.{u}} (hκ : κ.IsRegular) (hκ' : ℵ₀ < κ)
    {U : Ultrafilter κ.ord.ToType} (hU : IsNormal U) {D : Type u} (hD : #D < κ)
    (c : ∀ n : ℕ, (Fin n ↪o κ.ord.ToType) → D) :
    ∃ H ∈ U, ∀ n, TauCeti.IsHomogeneousOn (c n) H := sorry

/-- A Ramsey cardinal: an infinite cardinal `κ` with `κ → (κ)^{<ω}_2` (README 1.4). -/
def IsRamsey (κ : Cardinal.{u}) : Prop :=
  ℵ₀ ≤ κ ∧ ∀ (J : Type u) [LinearOrder J], #J = κ → ∀ c : ∀ n : ℕ, (Fin n ↪o J) → Bool,
    ∃ H : Set J, #H = κ ∧ ∀ n, TauCeti.IsHomogeneousOn (c n) H

/-- A Ramsey cardinal is inaccessible; in particular `ℵ₀` is not Ramsey (README 1.4). -/
theorem IsRamsey.isInaccessible {κ : Cardinal.{u}} (h : IsRamsey κ) : κ.IsInaccessible := sorry

theorem IsMeasurable.isRamsey {κ : Cardinal.{u}} (h : IsMeasurable κ) : IsRamsey κ := sorry

theorem IsRamsey.partitionRel {κ : Cardinal.{u}} (h : IsRamsey κ) (n : ℕ) {μ : Cardinal.{u}}
    (hμ : μ < κ) : Cardinal.PartitionRel κ κ n μ := sorry

/-! ## Layer 2: the ultrapower of the universe -/

section Ultrapower

variable {I : Type v} [Small.{u} I]

/-- Membership in the ultrapower of the universe is well-founded exactly when the ultrafilter is
countably complete (README 2.1). -/
theorem wellFounded_eventually_mem_iff (U : Ultrafilter I) :
    WellFounded (fun f g : I → ZFSet.{u} ↦ ∀ᶠ i in U, f i ∈ g i) ↔
      CountableInterFilter (U : Filter I) := sorry

/-- Membership in the ultrapower of the universe (README 2.1). -/
def ultrapowerMem (U : Ultrafilter I) (x y : (U : Filter I).Product fun _ ↦ ZFSet.{u}) : Prop :=
  ∃ f g : I → ZFSet.{u}, x = Quotient.mk _ f ∧ y = Quotient.mk _ g ∧ ∀ᶠ i in U, f i ∈ g i

/-- Membership in the ultrapower is set-like (README 2.1). -/
theorem small_ultrapowerMem (U : Ultrafilter I)
    (x : (U : Filter I).Product fun _ ↦ ZFSet.{u}) :
    Small.{u} {y // ultrapowerMem U y x} := sorry

open Classical in
/-- The collapse of the class of `f` in the ultrapower of the universe by a countably complete
ultrafilter (README 2.2). When the ultrafilter is not countably complete, membership in the
ultrapower is not well-founded and the value is `∅`. -/
noncomputable def mk (U : Ultrafilter I) (f : I → ZFSet.{u}) : ZFSet.{u} :=
  if h : WellFounded (ultrapowerMem.{u} U) then
    collapse (ultrapowerMem.{u} U) h (small_ultrapowerMem U) (Quotient.mk _ f)
  else ∅

/-- The collapsed ultrapower `M_U` (README 2.2). -/
noncomputable def ultrapowerClass (U : Ultrafilter I) : Set ZFSet.{u} := Set.range (mk U)

variable (U : Ultrafilter I) [CountableInterFilter (U : Filter I)]

theorem mk_eq_mk_iff {f g : I → ZFSet.{u}} : mk U f = mk U g ↔ ∀ᶠ i in U, f i = g i := sorry

theorem mk_mem_mk_iff {f g : I → ZFSet.{u}} : mk U f ∈ mk U g ↔ ∀ᶠ i in U, f i ∈ g i := sorry

/-- The collapsed ultrapower is an inner model (README 2.2). -/
theorem isInnerModel_ultrapowerClass : IsInnerModel (ultrapowerClass.{u} U) := sorry

/-- Łoś's theorem for the collapsed ultrapower (README 2.2). -/
theorem realize_mk_iff {n : ℕ} (φ : Language.set.Formula (Fin n)) (f : Fin n → I → ZFSet.{u}) :
    φ.Realize (fun k ↦ (⟨mk U (f k), Set.mem_range_self _⟩ : ultrapowerClass.{u} U)) ↔
      ∀ᶠ i in U, φ.Realize fun k ↦ f k i := sorry

/-- The ultrapower embedding `j_U` (README 2.2): the map `x ↦ mk U fun _ ↦ x` is an elementary
embedding of the universe into the collapsed ultrapower. -/
theorem exists_embedding : ∃ e : ZFSet.{u} ↪ₑ[Language.set] ultrapowerClass.{u} U,
    ∀ x : ZFSet.{u}, (e x : ZFSet.{u}) = mk U fun _ ↦ x := sorry

/-- The ultrapower embedding moves a set exactly when the ultrafilter is nonprincipal
(README 2.2). -/
theorem exists_embedding_ne_iff :
    (∃ x : ZFSet.{u}, (mk U fun _ ↦ x) ≠ x) ↔ ∀ a, U ≠ pure a := sorry

end Ultrapower

section Measure

variable {κ : Cardinal.{u}} (U : Ultrafilter κ.ord.ToType)
  [CountableInterFilter (U : Filter κ.ord.ToType)]

/-- The ultrapower embedding of a measure on `κ` is the identity on `V_κ` and moves `κ`
(README 2.3). -/
theorem embedding_measure (hc : CardinalInterFilter (U : Filter κ.ord.ToType) κ)
    (hU : ∀ a, U ≠ pure a) :
    (mk.{u} U fun _ ↦ κ.ord.toZFSet) ≠ κ.ord.toZFSet ∧
      ∀ x ∈ ZFSet.vonNeumann κ.ord, (mk.{u} U fun _ ↦ x) = x := sorry

/-- A measure is normal exactly when the identity represents `κ` (README 2.3). -/
theorem isNormal_iff_mk_id (hc : CardinalInterFilter (U : Filter κ.ord.ToType) κ)
    (hU : ∀ a, U ≠ pure a) :
    IsNormal U ↔ mk.{u} U (fun a ↦ (Ordinal.ToType.toOrd a).1.toZFSet) = κ.ord.toZFSet := sorry

/-- The ultrapower by a measure on `κ` is closed under sequences of length `κ` (README 2.3). -/
theorem range_pair_mem_ultrapowerClass (hc : CardinalInterFilter (U : Filter κ.ord.ToType) κ)
    (g : κ.ord.ToType → ZFSet.{u}) (hg : ∀ a, g a ∈ ultrapowerClass.{u} U) :
    ZFSet.range (fun a ↦ ZFSet.pair (Ordinal.ToType.toOrd a).1.toZFSet (g a)) ∈
      ultrapowerClass.{u} U := sorry

/-- A measure does not belong to its ultrapower (README 2.3). -/
theorem range_toZFSet_notMem_ultrapowerClass
    (hc : CardinalInterFilter (U : Filter κ.ord.ToType) κ) (hU : ∀ a, U ≠ pure a) :
    ZFSet.range (fun X : {X : Set κ.ord.ToType // X ∈ U} ↦ toZFSet X.1) ∉
      ultrapowerClass.{u} U := sorry

end Measure

/-- A cardinal is measurable exactly when it is the least ordinal moved by an elementary
embedding of the universe into a transitive class (README 2.4). -/
theorem isMeasurable_iff_exists_elementaryEmbedding {κ : Cardinal.{u}} :
    IsMeasurable κ ↔ ∃ (M : Set ZFSet.{u}) (_ : ZFClass.IsTransitive M)
      (j : ZFSet.{u} ↪ₑ[Language.set] M), (j κ.ord.toZFSet : ZFSet.{u}) ≠ κ.ord.toZFSet ∧
        ∀ α < κ.ord, (j α.toZFSet : ZFSet.{u}) = α.toZFSet := sorry

/-! ## Layers 3 and 4: ultrafilters over a model and iterated ultrapowers -/

/-- An `M`-ultrafilter on `κ` (README 3.1). -/
structure IsModelUltrafilter (M : Set ZFSet.{u}) (κ : Ordinal.{u}) (U : Set ZFSet.{u}) :
    Prop where
  mem_and_subset : ∀ X ∈ U, X ∈ M ∧ X ⊆ κ.toZFSet
  top_mem : κ.toZFSet ∈ U
  inter_mem : ∀ X ∈ U, ∀ Y ∈ U, X ∩ Y ∈ U
  mem_of_superset : ∀ X ∈ U, ∀ Y ∈ M, X ⊆ Y → Y ⊆ κ.toZFSet → Y ∈ U
  mem_iff_sdiff_notMem : ∀ X ∈ M, X ⊆ κ.toZFSet → (X ∈ U ↔ κ.toZFSet \ X ∉ U)
  singleton_notMem : ∀ α : Ordinal.{u}, ({α.toZFSet} : ZFSet.{u}) ∉ U
  complete : ∀ γ < κ, ∀ s ∈ M, ZFSet.IsFunc γ.toZFSet (ZFSet.powerset κ.toZFSet) s →
    (∀ ξ X, ZFSet.pair ξ X ∈ s → X ∈ U) →
      ZFSet.sep (fun α ↦ ∀ ξ X, ZFSet.pair ξ X ∈ s → α ∈ X) κ.toZFSet ∈ U

/-- Weak amenability of an `M`-ultrafilter (README 3.1). -/
def IsWeaklyAmenable (M : Set ZFSet.{u}) (κ : Ordinal.{u}) (U : Set ZFSet.{u}) : Prop :=
  ∀ s ∈ M, ZFSet.IsFunc κ.toZFSet (ZFSet.powerset κ.toZFSet) s →
    ZFSet.sep (fun α ↦ ∃ X ∈ U, ZFSet.pair α X ∈ s) κ.toZFSet ∈ M

/-- An iteration of length `θ` of the measured model `(M₀, κ₀, U₀)` (README 3.2). The successor
step is stated through the seed `s`, the class of the identity, which characterizes the collapsed
ultrapower (README 3.1); the limit step is stated through the property that characterizes the
collapsed direct limit (TransitiveModelsAndAbsoluteness, README 5.5). Values of `j α β` outside
`M α` are irrelevant. -/
structure IsIteration (M₀ : Set ZFSet.{u}) (κ₀ : Ordinal.{u}) (U₀ : Set ZFSet.{u})
    (θ : Ordinal.{u}) (M : Ordinal.{u} → Set ZFSet.{u}) (κ : Ordinal.{u} → Ordinal.{u})
    (U : Ordinal.{u} → Set ZFSet.{u}) (j : Ordinal.{u} → Ordinal.{u} → ZFSet.{u} → ZFSet.{u}) :
    Prop where
  zero : 0 < θ → M 0 = M₀ ∧ κ 0 = κ₀ ∧ U 0 = U₀
  measured : ∀ α < θ, ZFClass.IsTransitive (M α) ∧ (M α) ⊨ Theory.zfc ∧
    IsModelUltrafilter (M α) (κ α) (U α) ∧ IsWeaklyAmenable (M α) (κ α) (U α)
  elementary : ∀ α β, α ≤ β → β < θ →
    ∃ e : M α ↪ₑ[Language.set] M β, ∀ x : M α, (e x : ZFSet.{u}) = j α β x
  refl : ∀ α < θ, ∀ x ∈ M α, j α α x = x
  comp : ∀ α β γ, α ≤ β → β ≤ γ → γ < θ → ∀ x ∈ M α, j β γ (j α β x) = j α γ x
  apply_kappa : ∀ α β, α ≤ β → β < θ → j α β (κ α).toZFSet = (κ β).toZFSet
  succ : ∀ α, α + 1 < θ → ∃ s ∈ (κ (α + 1)).toZFSet,
    (∀ X ∈ M α, X ⊆ (κ α).toZFSet → (X ∈ U α ↔ s ∈ j α (α + 1) X)) ∧
    (∀ y ∈ M (α + 1), ∃ f ∈ M α, (∃ B, ZFSet.IsFunc (κ α).toZFSet B f) ∧
      ZFSet.pair s y ∈ j α (α + 1) f) ∧
    U (α + 1) = {Y | ∃ f ∈ M α, (∃ B, ZFSet.IsFunc (κ α).toZFSet B f) ∧
      ZFSet.pair s Y ∈ j α (α + 1) f ∧
      ZFSet.sep (fun ξ ↦ ∃ X ∈ U α, ZFSet.pair ξ X ∈ f) (κ α).toZFSet ∈ U α}
  limit : ∀ lam < θ, Order.IsSuccLimit lam →
    (∀ y ∈ M lam, ∃ α < lam, ∃ x ∈ M α, j α lam x = y) ∧
    U lam = {Y | ∃ α < lam, ∃ X ∈ U α, j α lam X = Y}

/-- The measured model `(M, κ, U)` has an iteration of every length (README 3.2). -/
def IsIterable (M : Set ZFSet.{u}) (κ : Ordinal.{u}) (U : Set ZFSet.{u}) : Prop :=
  ∀ θ : Ordinal.{u}, ∃ M' κ' U' j, IsIteration M κ U θ M' κ' U' j

/-- A measured model is iterable as soon as it has iterations of all countable lengths
(README 4.3). -/
theorem isIterable_of_countable_lengths {M : Set ZFSet.{u}} {κ : Ordinal.{u}}
    {U : Set ZFSet.{u}}
    (h : ∀ θ : Ordinal.{u}, θ.card ≤ ℵ₀ → ∃ M' κ' U' j, IsIteration M κ U θ M' κ' U' j) :
    IsIterable M κ U := sorry

/-- Kunen's theorem: a measured model with a countably complete ultrafilter is iterable
(README 4.3). -/
theorem isIterable_of_countably_complete {M : Set ZFSet.{u}} (hM : ZFClass.IsTransitive M)
    [M ⊨ Theory.zfc] {κ : Ordinal.{u}} {U : Set ZFSet.{u}} (hU : IsModelUltrafilter M κ U)
    (ha : IsWeaklyAmenable M κ U)
    (hc : ∀ S ⊆ U, S.Countable → ∃ α : ZFSet.{u}, ∀ X ∈ S, α ∈ X) : IsIterable M κ U := sorry

/-- Gaifman's theorem: the universe with a measure is iterable (README 4.3). -/
theorem isIterable_univ {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) (U : Ultrafilter κ.ord.ToType)
    (hc : CardinalInterFilter (U : Filter κ.ord.ToType) κ) (hU : ∀ a, U ≠ pure a) :
    IsIterable Set.univ κ.ord {z | ∃ X ∈ U, z = toZFSet X} := sorry

/-! ## Layer 5: Kunen's inconsistency -/

/-- The Erdős–Hajnal theorem: every infinite type has an `ω`-Jónsson function (README 5.1). -/
theorem exists_omegaJonsson (A : Type u) [Infinite A] :
    ∃ F : {s : Set A // s.Countable ∧ s.Infinite} → A, ∀ B : Set A, #B = #A → ∀ a : A,
      ∃ s : {s : Set A // s.Countable ∧ s.Infinite}, s.1 ⊆ B ∧ F s = a := sorry

/-- Kunen's inconsistency: every elementary embedding of the universe into itself is the identity
(README 5.2). -/
theorem elementaryEmbedding_apply_eq (j : ZFSet.{u} ↪ₑ[Language.set] ZFSet.{u}) (x : ZFSet.{u}) :
    j x = x := sorry

/-- Every elementary embedding of `V_{δ+2}` into itself is the identity (README 5.2). -/
theorem vonNeumann_elementaryEmbedding_apply_eq (δ : Ordinal.{u})
    (j : (ZFSet.vonNeumann (δ + 2)) ↪ₑ[Language.set] (ZFSet.vonNeumann (δ + 2)))
    (x : ZFSet.vonNeumann (δ + 2)) : j x = x := sorry

/-! ## Layer 6: strongly compact and supercompact cardinals -/

section Fine

variable {κ : Cardinal.{u}} {A : Type u}

/-- A fine ultrafilter on `P_κ(A)` (README 6.1). -/
def IsFine (U : Ultrafilter {s : Set A // #s < κ}) : Prop :=
  ∀ a : A, {s : {s : Set A // #s < κ} | a ∈ s.1} ∈ U

/-- A normal ultrafilter on `P_κ(A)` (README 6.1). -/
def IsNormalFine (U : Ultrafilter {s : Set A // #s < κ}) : Prop :=
  IsFine U ∧ ∀ g : {s : Set A // #s < κ} → A, {s | g s ∈ s.1} ∈ U → ∃ a, {s | g s = a} ∈ U

end Fine

/-- `κ` is `μ`-strongly compact (README 6.1). -/
def IsStronglyCompactAt (κ μ : Cardinal.{u}) : Prop :=
  ℵ₀ < κ ∧ κ ≤ μ ∧ ∃ U : Ultrafilter {s : Set μ.ord.ToType // #s < κ},
    CardinalInterFilter (U : Filter {s : Set μ.ord.ToType // #s < κ}) κ ∧ IsFine U

/-- `κ` is `μ`-supercompact (README 6.1). -/
def IsSupercompactAt (κ μ : Cardinal.{u}) : Prop :=
  ℵ₀ < κ ∧ κ ≤ μ ∧ ∃ U : Ultrafilter {s : Set μ.ord.ToType // #s < κ},
    CardinalInterFilter (U : Filter {s : Set μ.ord.ToType // #s < κ}) κ ∧ IsNormalFine U

/-- A strongly compact cardinal (README 6.1). -/
def IsStronglyCompact (κ : Cardinal.{u}) : Prop := ∀ μ ≥ κ, IsStronglyCompactAt κ μ

/-- A supercompact cardinal (README 6.1). -/
def IsSupercompact (κ : Cardinal.{u}) : Prop := ∀ μ ≥ κ, IsSupercompactAt κ μ

theorem IsSupercompactAt.isStronglyCompactAt {κ μ : Cardinal.{u}} (h : IsSupercompactAt κ μ) :
    IsStronglyCompactAt κ μ := sorry

theorem isSupercompactAt_self_iff {κ : Cardinal.{u}} : IsSupercompactAt κ κ ↔ IsMeasurable κ :=
  sorry

theorem isStronglyCompactAt_self_iff {κ : Cardinal.{u}} :
    IsStronglyCompactAt κ κ ↔ IsMeasurable κ := sorry

/-- The embedding characterization of `μ`-supercompactness (README 6.2). -/
theorem isSupercompactAt_iff_exists_elementaryEmbedding {κ μ : Cardinal.{u}} (hκ : ℵ₀ < κ)
    (hμ : κ ≤ μ) :
    IsSupercompactAt κ μ ↔ ∃ (M : Set ZFSet.{u}) (_ : ZFClass.IsTransitive M)
      (j : ZFSet.{u} ↪ₑ[Language.set] M), (∀ α < κ.ord, (j α.toZFSet : ZFSet.{u}) = α.toZFSet) ∧
        (∃ β > μ.ord, (j κ.ord.toZFSet : ZFSet.{u}) = β.toZFSet) ∧
        ∀ g : μ.ord.ToType → ZFSet.{u}, (∀ a, g a ∈ M) →
          ZFSet.range (fun a ↦ ZFSet.pair (Ordinal.ToType.toOrd a).1.toZFSet (g a)) ∈ M := sorry

/-- A strongly compact cardinal is the cardinal for which every `κ`-complete filter extends to a
`κ`-complete ultrafilter (README 6.3). -/
theorem isStronglyCompact_iff_exists_ultrafilter {κ : Cardinal.{u}} (hκ : κ.IsRegular)
    (hκ' : ℵ₀ < κ) :
    IsStronglyCompact κ ↔ ∀ (I : Type u) (F : Filter I) [F.NeBot] [CardinalInterFilter F κ],
      ∃ U : Ultrafilter I, (U : Filter I) ≤ F ∧ CardinalInterFilter (U : Filter I) κ := sorry

end TauCetiRoadmap.MeasurableCardinalsAndUltrapowers
