module

public import Mathlib
public import TauCeti.Computability.Jump.Basic
public import TauCeti.ModelTheory.SetTheory.ZFSet
public import TauCeti.ModelTheory.SetTheory.Ordinal
public import TauCeti.ModelTheory.Infinitary.Fragment
public import TauCeti.ModelTheory.Infinitary.Satisfiability
public import TauCeti.ModelTheory.Infinitary.Subst.Bounds
public import TauCeti.ModelTheory.Infinitary.Reindex
public import TauCeti.ModelTheory.Scott.Rank

/-!
# Admissible sets: target signatures for the most delicate interfaces

**This file is not the roadmap and is not exhaustive.** It prototypes the interfaces whose shape
decides the rest of the roadmap: the set-theoretic substrate and Kripke–Platek set theory, the
`Δ₀` and `Σ` formula classes, the constructible hierarchy, the bridge to higher recursion theory,
admissible fragments as set-coded syntax, the infinitary calculus, Barwise completeness and
compactness, and Nadel's bound.

Substrate: Mathlib's `ZFSet.{0}`, with Tau Ceti's language of set theory `Language.set`, the
structure on a set `A` given by the inherited membership (`ZFSet.instStructureCoe`), Tau Ceti's
`Δ₀` formulas `BoundedFormula.IsDeltaZero` and their absoluteness for transitive sets
(`BoundedFormula.IsDeltaZero.realize_val_comp`).

Definitions:
* `KP.collection`, `KP.foundationSchema`, `KP.theory`: Kripke–Platek set theory as sentences of
  `Language.set`; `IsAdmissible A`: a transitive set satisfying `KP`; `ordinalOf A` (§§0.1–0.3);
* `IsSigma`: Barwise's `Σ` formulas; `IsSigmaDefinable`, `IsDeltaOneDefinable` on a set (§1.1);
* `restrictGraph`: the graph of a function on the elements of an element (§1.4);
* `definableSubsets`, `constructible`, `IsAdmissibleOrdinal` (§§2.1–2.2);
* `omega1CK`, `IsSigma11`, `IsDelta11`, `natSet`: stand-ins for the HigherRecursionTheory
  vocabulary used by the bridge theorems (§3.1);
* `natCode`, `codeTerm`, `code`: set codes of `L_{ω₁ω}` formulas, with conjunctions and
  disjunctions coded by the set of their members; `admissibleFragment A`: Tau Ceti's `Fragment`
  of formulas whose codes lie in a transitive set `A` (§4.1);
* `Derives T n φ`: an infinitary Hilbert calculus on formulas with `n` free slots (§4.3);
* `IsSigmaOnSet`: `Σ₁` subsets of a set (§5.1);
* `tupleCode`, `structCode`: set codes of a countable relational structure (§7.1).

Proved: `KP.realize_collection` and `KP.realize_foundationSchema` (the sentences say what they
should), `mem_of_pair_mem_left`, `mem_of_pair_mem_right`, and the closure fields of
`admissibleFragment`.

Admitted, with `sorry`: every other theorem below.
-/

@[expose] public section

open FirstOrder FirstOrder.Language ZFSet

namespace TauCetiRoadmap.AdmissibleSets

/-! ### Layer 0: Kripke–Platek set theory -/

namespace KP

open BoundedFormula

variable {α : Type}

/-- §0.1: the instance of `Δ₀`-collection, or of the collection schema, for a formula `φ` with
parameters `α` and two distinguished variables `x` and `y`:
`∀ u, (∀ x, x ∈ u → ∃ y, φ(x, y)) → ∃ v, ∀ x, x ∈ u → ∃ y, y ∈ v ∧ φ(x, y)`. -/
noncomputable def collection [Finite α] (φ : Language.set.Formula (α ⊕ Fin 2)) :
    Language.set.Sentence :=
  Formula.iAlls α <| Formula.relabel Sum.inr <|
    ∀' ((∀' (mem.boundedFormula₂ &1 &0 ⟹
        ∃' BoundedFormula.relabel (k := 0) (Sum.map id ![1, 2]) φ)) ⟹
      ∃' ∀' (mem.boundedFormula₂ &2 &0 ⟹
        ∃' (mem.boundedFormula₂ &3 &1 ⊓ BoundedFormula.relabel (k := 0) (Sum.map id ![2, 3]) φ)))

/-- §0.1: the instance of the foundation schema for `φ` with parameters `α` and one distinguished
variable: `(∃ x, φ(x)) → ∃ x, φ(x) ∧ ∀ y, y ∈ x → ¬ φ(y)`. -/
noncomputable def foundationSchema [Finite α] (φ : Language.set.Formula (α ⊕ Fin 1)) :
    Language.set.Sentence :=
  Formula.iAlls α <| Formula.relabel Sum.inr <|
    (∃' BoundedFormula.relabel (k := 0) (Sum.map id ![0]) φ) ⟹
      ∃' (BoundedFormula.relabel (k := 0) (Sum.map id ![0]) φ ⊓
        ∀' (mem.boundedFormula₂ &1 &0 ⟹ ∼(BoundedFormula.relabel (k := 0) (Sum.map id ![1]) φ)))

/-- §0.1: Kripke–Platek set theory: Extensionality, Pairing, Union, `Δ₀`-separation,
`Δ₀`-collection, and the foundation schema for every formula. Parameters are indexed by `Fin n`.
Infinity is not part of `KP`; admissible sets above `ω` add `ω ∈ A`. -/
def theory : Language.set.Theory :=
  {set.extensionality, set.pairing, set.union} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 1)),
      φ.IsDeltaZero ∧ σ = set.separation φ} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 2)),
      φ.IsDeltaZero ∧ σ = collection φ} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 1)), σ = foundationSchema φ}

/-- §0.1: a structure satisfies a collection instance when every element `u` on which `φ` has
witnesses has an element `v` containing a witness for each element of `u`. -/
theorem realize_collection {M : Type} [Language.set.Structure M] [Finite α]
    (φ : Language.set.Formula (α ⊕ Fin 2)) :
    M ⊨ collection φ ↔ ∀ (w : α → M) (u : M),
      (∀ x, Structure.RelMap mem ![x, u] → ∃ y, φ.Realize (Sum.elim w ![x, y])) →
      ∃ v : M, ∀ x, Structure.RelMap mem ![x, u] →
        ∃ y, Structure.RelMap mem ![y, v] ∧ φ.Realize (Sum.elim w ![x, y]) := by
  simp only [collection, Sentence.Realize, Formula.realize_iAlls, Formula.realize_relabel]
  simp [Formula.Realize, Matrix.empty_eq (default : Fin 0 → M), Sum.elim_comp_map,
    ← FinVec.map_eq, FinVec.map, FinVec.seq, Matrix.vecTail]

/-- §0.1: a structure satisfies a foundation-schema instance when every nonempty class defined by
`φ` has a member none of whose elements is in the class. -/
theorem realize_foundationSchema {M : Type} [Language.set.Structure M] [Finite α]
    (φ : Language.set.Formula (α ⊕ Fin 1)) :
    M ⊨ foundationSchema φ ↔ ∀ w : α → M,
      (∃ x, φ.Realize (Sum.elim w ![x])) →
      ∃ x, φ.Realize (Sum.elim w ![x]) ∧
        ∀ y, Structure.RelMap mem ![y, x] → ¬ φ.Realize (Sum.elim w ![y]) := by
  simp only [foundationSchema, Sentence.Realize, Formula.realize_iAlls, Formula.realize_relabel]
  simp [Formula.Realize, Matrix.empty_eq (default : Fin 0 → M), Sum.elim_comp_map,
    ← FinVec.map_eq, FinVec.map, FinVec.seq]

end KP

/-- §0.2: an **admissible set** is a nonempty transitive set satisfying `KP` with its inherited
membership (Barwise §II.1). Nonemptiness is explicit because the empty structure satisfies every
axiom of `KP`; for a transitive set it is equivalent to `∅ ∈ A`. -/
def IsAdmissible (A : ZFSet.{0}) : Prop :=
  A.IsTransitive ∧ A ⊨ KP.theory ∧ ∅ ∈ A

/-- §0.3: the ordinal of a set, the least ordinal whose von Neumann set is not an element. For a
transitive set this is the order type of its ordinals (Barwise's `o(A)`). -/
noncomputable def ordinalOf (A : ZFSet.{0}) : Ordinal.{0} :=
  sInf {α | α.toZFSet ∉ A}

/-- §0.3: for a transitive set the ordinals in `A` are exactly the von Neumann sets below
`ordinalOf A`. -/
theorem toZFSet_mem_iff_lt {A : ZFSet.{0}} (hA : A.IsTransitive) (α : Ordinal.{0}) :
    α.toZFSet ∈ A ↔ α < ordinalOf A := by
  sorry

/-- §0.2, Check: the hereditarily finite sets `V_ω` form an admissible set of ordinal `ω`
(Barwise §II.2). -/
theorem isAdmissible_vonNeumann_omega :
    IsAdmissible (vonNeumann Ordinal.omega0) ∧ ordinalOf (vonNeumann Ordinal.omega0) =
      Ordinal.omega0 := by
  sorry

/-! ### Layer 1: `Σ` formulas, reflection and recursion -/

namespace BoundedFormula

variable {α : Type} {n : ℕ}

/-- §1.1: Barwise's `Σ` formulas: the closure of the `Δ₀` formulas under `⊓`, `⊔`, bounded
quantifiers and the unbounded existential quantifier (Barwise §I.4). -/
inductive IsSigma : ∀ {n : ℕ}, Language.set.BoundedFormula α n → Prop
  | of_isDeltaZero {n : ℕ} {φ : Language.set.BoundedFormula α n} (h : φ.IsDeltaZero) : IsSigma φ
  | inf {n : ℕ} {φ ψ : Language.set.BoundedFormula α n} (hφ : IsSigma φ) (hψ : IsSigma ψ) :
      IsSigma (φ ⊓ ψ)
  | sup {n : ℕ} {φ ψ : Language.set.BoundedFormula α n} (hφ : IsSigma φ) (hψ : IsSigma ψ) :
      IsSigma (φ ⊔ ψ)
  | allMem {n : ℕ} {φ : Language.set.BoundedFormula α (n + 1)}
      (t : Language.set.Term (α ⊕ Fin n)) (hφ : IsSigma φ) : IsSigma (φ.allMem t)
  | exMem {n : ℕ} {φ : Language.set.BoundedFormula α (n + 1)}
      (t : Language.set.Term (α ⊕ Fin n)) (hφ : IsSigma φ) : IsSigma (φ.exMem t)
  | ex {n : ℕ} {φ : Language.set.BoundedFormula α (n + 1)} (hφ : IsSigma φ) : IsSigma φ.ex

end BoundedFormula

open BoundedFormula

/-- §1.1: a relation on a set `A` is `Σ` on `A` when a `Σ` formula with parameters from `A`
defines it in the structure `A`. -/
def IsSigmaDefinable (A : ZFSet.{0}) {k : ℕ} (R : (Fin k → A) → Prop) : Prop :=
  ∃ (p : ℕ) (φ : Language.set.Formula (Fin k ⊕ Fin p)) (w : Fin p → A),
    IsSigma φ ∧ ∀ v, R v ↔ φ.Realize (Sum.elim v w)

/-- §1.1: a relation is `Δ₁` on `A` when it and its complement are `Σ` on `A`. -/
def IsDeltaOneDefinable (A : ZFSet.{0}) {k : ℕ} (R : (Fin k → A) → Prop) : Prop :=
  IsSigmaDefinable A R ∧ IsSigmaDefinable A fun v => ¬ R v

/-- §1.2: **upward persistence**. A `Σ` formula true in a transitive set `A` at some elements is
true at the same elements in every transitive set `B ⊇ A` (Barwise §I.8). -/
theorem IsSigma.realize_of_subset {A B : ZFSet.{0}} (hA : A.IsTransitive)
    (hB : B.IsTransitive) (hAB : A ⊆ B) {α : Type} {φ : Language.set.Formula α}
    (hφ : IsSigma φ) {v : α → A} (h : φ.Realize v) :
    φ.Realize (fun i => (⟨(v i).1, hAB (v i).2⟩ : B)) := by
  sorry

/-- §1.3: **`Σ` collection** in an admissible set: if a `Σ` relation has a witness for every element
of `u ∈ A`, some `v ∈ A` contains a witness for each of them (Barwise §I.4). -/
theorem exists_sigma_collection {A : ZFSet.{0}} (hA : IsAdmissible A) {R : (Fin 2 → A) → Prop}
    (hR : IsSigmaDefinable A R) (u : A) (h : ∀ x : A, x.1 ∈ u.1 → ∃ y, R ![x, y]) :
    ∃ v : A, ∀ x : A, x.1 ∈ u.1 → ∃ y : A, y.1 ∈ v.1 ∧ R ![x, y] := by
  sorry

/-- §1.3: **`Δ₁` separation** in an admissible set (Barwise §I.4). -/
theorem exists_deltaOne_separation {A : ZFSet.{0}} (hA : IsAdmissible A)
    {P : (Fin 1 → A) → Prop} (hP : IsDeltaOneDefinable A P) (u : A) :
    ∃ s ∈ A, ∀ x : A, x.1 ∈ s ↔ x.1 ∈ u.1 ∧ P ![x] := by
  sorry

/-- §1.4: the graph `{(y, F y) | y ∈ x}` of a function on `A` over the elements of `x ∈ A`. -/
noncomputable def restrictGraph {A : ZFSet.{0}} (hA : A.IsTransitive) (F : A → A) (x : A) :
    ZFSet.{0} :=
  ZFSet.range fun y : {y // y ∈ x.1} =>
    pair y.1 (F ⟨y.1, hA.subset_of_mem x.2 y.2⟩).1

/-- §1.4: **definition by `Σ` recursion** on membership (Barwise §I.6). If `G` is a
`Σ`-definable operation on an admissible set, there is exactly one `F` with
`F x = G {(y, F y) | y ∈ x}` for every `x`, the graphs it uses are elements of `A`, and `F` is
`Σ`-definable. -/
theorem existsUnique_sigma_recursion {A : ZFSet.{0}} (hA : IsAdmissible A) (G : A → A)
    (hG : IsSigmaDefinable A fun v : Fin 2 → A => G (v 0) = v 1) :
    ∃! F : A → A, ∀ x : A, ∃ h : restrictGraph hA.1 F x ∈ A,
        F x = G ⟨restrictGraph hA.1 F x, h⟩ := by
  sorry

/-- §1.4: the function given by `Σ` recursion is `Σ`-definable on `A`. -/
theorem isSigmaDefinable_sigma_recursion {A : ZFSet.{0}} (hA : IsAdmissible A) (G : A → A)
    (hG : IsSigmaDefinable A fun v : Fin 2 → A => G (v 0) = v 1) (F : A → A)
    (hF : ∀ x : A, ∃ h : restrictGraph hA.1 F x ∈ A, F x = G ⟨restrictGraph hA.1 F x, h⟩) :
    IsSigmaDefinable A fun v : Fin 2 → A => F (v 0) = v 1 := by
  sorry

/-- §1.5: **`Σ` reflection**, transitive form. If a `Σ` formula holds in an admissible set, it
holds in some transitive element containing the parameters. This combines Barwise's reflection
`φ → ∃ a, φ^(a)` (§1.3; Barwise §I.4) with transitive closures, which are given by `Σ` recursion
(§1.4; Barwise §I.6). -/
theorem IsSigma.exists_reflect {A : ZFSet.{0}} (hA : IsAdmissible A) {α : Type} [Finite α]
    {φ : Language.set.Formula α} (hφ : IsSigma φ) {v : α → A} (h : φ.Realize v) :
    ∃ a ∈ A, a.IsTransitive ∧ ∃ hv : ∀ i, (v i).1 ∈ a,
      φ.Realize (fun i => (⟨(v i).1, hv i⟩ : a)) := by
  sorry

/-! ### Layer 2: the constructible hierarchy -/

/-- §2.1: `Def(X)`, the subsets of `X` definable over `(X, ∈)` by a first-order formula of set
theory with parameters from `X`. This is the external (meta-level) definability operator; its
internal `Δ₁` presentation in `KP` is through Gödel operations (Barwise §II.6). -/
noncomputable def definableSubsets (X : ZFSet.{0}) : ZFSet.{0} :=
  X.powerset.sep fun y => ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    ∀ (z : ZFSet.{0}) (hz : z ∈ X), z ∈ y ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- §2.1: the constructible hierarchy: `L 0 = ∅`, `L (α + 1) = Def (L α)`, and unions at limits. -/
noncomputable def constructible (α : Ordinal.{0}) : ZFSet.{0} :=
  Ordinal.limitRecOn α ∅ (fun _ X => definableSubsets X)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-- §2.1: each `L α` is transitive. -/
theorem isTransitive_constructible (α : Ordinal.{0}) : (constructible α).IsTransitive := by
  sorry

/-- §2.1: the ordinals of `L α` are exactly the ordinals below `α`. -/
theorem ordinalOf_constructible (α : Ordinal.{0}) : ordinalOf (constructible α) = α := by
  sorry

/-- §2.2: an ordinal `α` is **admissible** when `L α` is an admissible set (Barwise §II.1, for
pure sets). -/
def IsAdmissibleOrdinal (α : Ordinal.{0}) : Prop :=
  IsAdmissible (constructible α)

/-- §2.3: the constructible hierarchy is absolute: the constructible sets of an admissible set `A`
are `L (ordinalOf A)`, which is admissible (Barwise §§II.5–II.6; Marks, Exercise 5.4). -/
theorem constructible_inner_model {A : ZFSet.{0}} (hA : IsAdmissible A) :
    IsAdmissibleOrdinal (ordinalOf A) ∧ constructible (ordinalOf A) ⊆ A := by
  sorry

/-! ### Layer 3: bridges to higher recursion theory

The bridge theorems consume the HigherRecursionTheory vocabulary. Until that roadmap's `Suggested`
module is importable, the three stand-ins below have the same meaning: `ω₁ᶜᵏ` as the supremum of
the order types of computable well-orders of `ℕ`, and lightface `Σ¹₁` in Kleene normal form with
witnesses in Baire space. -/

open TauCeti.Oracle.Single

/-- Stand-in for HigherRecursionTheory's `ω₁ᶜᵏ` (§2.4 there): the supremum of the order types of
computable well-orders of `ℕ`. -/
noncomputable def omega1CK : Ordinal.{0} :=
  ⨆ r : {r : ℕ → ℕ → Prop // IsWellOrder ℕ r ∧ ComputablePred fun p : ℕ × ℕ => r p.1 p.2},
    @Ordinal.type ℕ r.1 r.2.1

/-- Stand-in for HigherRecursionTheory's lightface `Σ¹₁` (§1.2 there). -/
def IsSigma11 (p : ℕ → Prop) : Prop :=
  ∃ c : Code, ∀ n, p n ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c n).Dom

/-- Stand-in for HigherRecursionTheory's lightface `Δ¹₁`. -/
def IsDelta11 (p : ℕ → Prop) : Prop :=
  IsSigma11 p ∧ IsSigma11 fun n => ¬ p n

/-- §3.2: a set of natural numbers as a pure set of finite von Neumann ordinals. -/
noncomputable def natSet (X : Set ℕ) : ZFSet.{0} :=
  ZFSet.range fun n : X => ((n : ℕ) : Ordinal.{0}).toZFSet

/-- §3.1: **`ω₁ᶜᵏ` is the least admissible ordinal above `ω`** (Marks, Theorem 5.9). -/
theorem isLeast_admissibleOrdinal :
    IsLeast {α | Ordinal.omega0 < α ∧ IsAdmissibleOrdinal α} omega1CK := by
  sorry

/-- §3.2: **the hyperarithmetic sets are the subsets of `ω` in `L ω₁ᶜᵏ`**, through Kleene's
theorem `HYP = Δ¹₁` (Barwise, §II.5 and Chapter IV; Marks, §5). -/
theorem natSet_mem_constructible_omega1CK_iff (X : Set ℕ) :
    natSet X ∈ constructible omega1CK ↔ IsDelta11 (· ∈ X) := by
  sorry

/-- §3.3: **Spector–Gandy in `L` form**: a set of natural numbers is `Π¹₁` exactly when it is
`Σ` over `L ω₁ᶜᵏ` (Marks, Theorem 5.11). -/
theorem isSigma11_compl_iff_isSigmaDefinable (X : Set ℕ) :
    IsSigma11 (· ∉ X) ↔
      ∃ (p : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin p)) (w : Fin p → constructible omega1CK),
        IsSigma φ ∧ ∀ (n : ℕ) (hn : ((n : Ordinal.{0}).toZFSet) ∈ constructible omega1CK),
          n ∈ X ↔ φ.Realize (Sum.elim ![⟨_, hn⟩] w) := by
  sorry

/-! ### Layer 4: admissible fragments and the infinitary calculus -/

section Coding

variable {L : FirstOrder.Language.{0, 0}} [Encodable (Σ n, L.Functions n)]
  [Encodable (Σ n, L.Relations n)]

/-- §4.1: the natural number `n` as a finite von Neumann ordinal. -/
noncomputable def natCode (n : ℕ) : ZFSet.{0} :=
  ((n : ℕ) : Ordinal.{0}).toZFSet

/-- §4.1: the set code of a term, given codes `cv` of its variables: a variable is tagged `0`, an
application is tagged `1` and records the code of the symbol and the graph of the argument
codes. -/
noncomputable def codeTerm {β : Type} (cv : β → ZFSet.{0}) : L.Term β → ZFSet.{0}
  | .var b => pair (natCode 0) (cv b)
  | .func (l := l) f ts =>
      pair (natCode 1) (pair (natCode (Encodable.encode (⟨l, f⟩ : Σ n, L.Functions n)))
        (ZFSet.range fun i : Fin l => pair (natCode i) (codeTerm cv (ts i))))

/-- §4.1: the codes of the variables of a formula with `n` bound slots and no free variables: slot
`i` is coded by `i`. -/
noncomputable def slotCode (n : ℕ) : Empty ⊕ Fin n → ZFSet.{0} :=
  Sum.elim Empty.elim fun i => natCode i

/-- §4.1: the set code of an `L_{ω₁ω}` formula. Countable conjunctions and disjunctions are coded
by the **set** of the codes of their members, as in Barwise's `⋀Φ` for a set `Φ`; the code
forgets the enumeration, so it is injective only up to reordering and repetition of the members
of conjunctions and disjunctions, which does not change the meaning. -/
noncomputable def code : ∀ {n : ℕ}, L.BoundedFormulaω Empty n → ZFSet.{0}
  | _, .falsum => pair (natCode 0) ∅
  | n, .equal t₁ t₂ =>
      pair (natCode 1) (pair (codeTerm (slotCode n) t₁) (codeTerm (slotCode n) t₂))
  | n, .rel (l := l) R ts =>
      pair (natCode 2) (pair (natCode (Encodable.encode (⟨l, R⟩ : Σ n, L.Relations n)))
        (ZFSet.range fun i : Fin l => pair (natCode i) (codeTerm (slotCode n) (ts i))))
  | _, .imp φ ψ => pair (natCode 3) (pair (code φ) (code ψ))
  | _, .all φ => pair (natCode 4) (code φ)
  | _, .iSup φs => pair (natCode 5) (ZFSet.range fun k => code (φs k))
  | _, .iInf φs => pair (natCode 6) (ZFSet.range fun k => code (φs k))

end Coding

theorem mem_of_pair_mem_left {A x y : ZFSet.{0}} (hA : A.IsTransitive) (h : pair x y ∈ A) :
    x ∈ A := by
  have h₁ : ({x} : ZFSet.{0}) ∈ pair x y := by simp [pair]
  exact hA.subset_of_mem (hA.subset_of_mem h h₁) (by simp)

theorem mem_of_pair_mem_right {A x y : ZFSet.{0}} (hA : A.IsTransitive) (h : pair x y ∈ A) :
    y ∈ A := by
  have h₁ : ({x, y} : ZFSet.{0}) ∈ pair x y := by simp [pair]
  exact hA.subset_of_mem (hA.subset_of_mem h h₁) (by simp)

section Fragment

variable {L : FirstOrder.Language.{0, 0}} [Encodable (Σ n, L.Functions n)]
  [Encodable (Σ n, L.Relations n)]

/-- §4.2: the **admissible fragment** `L_A`: the formulas whose codes lie in a transitive set `A`,
as a Tau Ceti fragment. Closure under components is transitivity of `A`. -/
noncomputable def admissibleFragment (A : ZFSet.{0}) (hA : A.IsTransitive) : L.Fragment where
  toSet := {p | code p.2 ∈ A}
  imp_left_mem' h := by
    simp only [Set.mem_ofPred_eq, code] at h ⊢
    exact mem_of_pair_mem_left hA (mem_of_pair_mem_right hA h)
  imp_right_mem' h := by
    simp only [Set.mem_ofPred_eq, code] at h ⊢
    exact mem_of_pair_mem_right hA (mem_of_pair_mem_right hA h)
  all_mem' h := by
    simp only [Set.mem_ofPred_eq, code] at h ⊢
    exact mem_of_pair_mem_right hA h
  iInf_mem' h k := by
    simp only [Set.mem_ofPred_eq, code] at h ⊢
    exact hA.subset_of_mem (mem_of_pair_mem_right hA h) (mem_range_self k)
  iSup_mem' h k := by
    simp only [Set.mem_ofPred_eq, code] at h ⊢
    exact hA.subset_of_mem (mem_of_pair_mem_right hA h) (mem_range_self k)

/-- §4.2, Check: an admissible set above `ω` contains the code of every first-order formula of a
language with symbols coded by natural numbers. -/
theorem code_toOmega_mem {A : ZFSet.{0}} (hA : IsAdmissible A) (hω : omega ∈ A) {n : ℕ}
    (φ : L.BoundedFormula Empty n) : code φ.toOmega ∈ A := by
  sorry

/-- §4.3: an infinitary Hilbert calculus. `Derives T n φ` says that `φ`, a formula with `n` free
slots read under its universal closure, is derivable from the sentences of `T`. The
propositional axioms are those of implication and falsum; the infinitary rules are
`⋀`-introduction and `⋁`-elimination, each with one premise for every index; the quantifier rules
are instantiation at a term, generalization over the last slot, and the vacuous-quantifier axiom
that encodes nonempty domains (Barwise §III.4; Keisler, *Model Theory for Infinitary Logic*). -/
inductive Derives (T : L.Theoryω) : (n : ℕ) → L.BoundedFormulaω Empty n → Prop
  | ax {σ : L.Sentenceω} (h : σ ∈ T) (n : ℕ) : Derives T n (σ.castLE (Nat.zero_le n))
  | k {n : ℕ} (φ ψ : L.BoundedFormulaω Empty n) : Derives T n (φ.imp (ψ.imp φ))
  | s {n : ℕ} (φ ψ χ : L.BoundedFormulaω Empty n) :
      Derives T n ((φ.imp (ψ.imp χ)).imp ((φ.imp ψ).imp (φ.imp χ)))
  | dne {n : ℕ} (φ : L.BoundedFormulaω Empty n) :
      Derives T n (((φ.imp .falsum).imp .falsum).imp φ)
  | mp {n : ℕ} {φ ψ : L.BoundedFormulaω Empty n} :
      Derives T n (φ.imp ψ) → Derives T n φ → Derives T n ψ
  | iInf_elim {n : ℕ} (φs : ℕ → L.BoundedFormulaω Empty n) (i : ℕ) :
      Derives T n ((BoundedFormulaInf.iInf φs).imp (φs i))
  | iInf_intro {n : ℕ} (χ : L.BoundedFormulaω Empty n) (φs : ℕ → L.BoundedFormulaω Empty n) :
      (∀ i, Derives T n (χ.imp (φs i))) → Derives T n (χ.imp (BoundedFormulaInf.iInf φs))
  | iSup_intro {n : ℕ} (φs : ℕ → L.BoundedFormulaω Empty n) (i : ℕ) :
      Derives T n ((φs i).imp (BoundedFormulaInf.iSup φs))
  | iSup_elim {n : ℕ} (χ : L.BoundedFormulaω Empty n) (φs : ℕ → L.BoundedFormulaω Empty n) :
      (∀ i, Derives T n ((φs i).imp χ)) → Derives T n ((BoundedFormulaInf.iSup φs).imp χ)
  | all_elim {n : ℕ} (φ : L.BoundedFormulaω Empty (n + 1)) (t : L.Term (Empty ⊕ Fin n)) :
      Derives T n (φ.all.imp
        (BoundedFormulaInf.substBounds (Fin.snoc (fun i => Term.var (Sum.inr i)) t) φ))
  | all_intro {n : ℕ} (χ : L.BoundedFormulaω Empty n) (φ : L.BoundedFormulaω Empty (n + 1)) :
      Derives T (n + 1) ((χ.castLE (Nat.le_succ n)).imp φ) → Derives T n (χ.imp φ.all)
  | all_vacuous {n : ℕ} (χ : L.BoundedFormulaω Empty n) :
      Derives T n ((χ.castLE (Nat.le_succ n)).all.imp χ)
  | eq_refl {n : ℕ} (t : L.Term (Empty ⊕ Fin n)) : Derives T n (.equal t t)
  | eq_subst {n : ℕ} (φ : L.BoundedFormulaω Empty (n + 1)) (hφ : φ.IsAtomic)
      (t₁ t₂ : L.Term (Empty ⊕ Fin n)) :
      Derives T n ((BoundedFormulaInf.equal t₁ t₂).imp
        ((BoundedFormulaInf.substBounds (Fin.snoc (fun i => Term.var (Sum.inr i)) t₁) φ).imp
          (BoundedFormulaInf.substBounds (Fin.snoc (fun i => Term.var (Sum.inr i)) t₂) φ)))

/-- §4.3: **soundness** of the calculus for nonempty structures. -/
theorem Derives.entails {T : L.Theoryω} {φ : L.Sentenceω} (h : Derives T 0 φ) :
    T.Entails φ := by
  sorry

/-- §4.4: **Karp's completeness theorem** for countable theories (Barwise §III.4). -/
theorem derives_of_entails {T : L.Theoryω} (hT : T.Countable) {φ : L.Sentenceω}
    (h : T.Entails φ) : Derives T 0 φ := by
  sorry

/-! ### Layer 5: Barwise completeness and compactness -/

/-- §5.1: a set `S` of sets is `Σ` on `A` when a `Σ` formula with parameters from `A` defines
`S ∩ A` in `A`. -/
def IsSigmaOnSet (A : ZFSet.{0}) (S : Set ZFSet.{0}) : Prop :=
  IsSigmaDefinable A fun v : Fin 1 → A => (v 0).1 ∈ S

/-- §5.2: **Barwise completeness** (Barwise §III.5). For a countable admissible set `A`
above `ω` and a theory `T ⊆ L_A` that is `Σ` on `A`, the codes of the sentences of `L_A` entailed
by `T` form a `Σ` set on `A`. -/
theorem isSigmaOnSet_entails {A : ZFSet.{0}} (hA : IsAdmissible A) (hω : omega ∈ A)
    (hc : Countable A) {T : L.Theoryω} (hTA : ∀ σ ∈ T, code σ ∈ A)
    (hT : IsSigmaOnSet A (code '' T)) :
    IsSigmaOnSet A {x | ∃ φ : L.Sentenceω, code φ = x ∧ T.Entails φ} := by
  sorry

/-- §5.3: **Barwise compactness** (Barwise §III.5). For a countable admissible set `A`
above `ω` and a theory `T ⊆ L_A` that is `Σ` on `A`, if every subset of `T` that is an element of
`A` has a model, then `T` has a model. A subset in `A` is given by a set `s ∈ A` of codes of
sentences of `T`. -/
theorem isSatisfiable_of_forall_mem {A : ZFSet.{0}} (hA : IsAdmissible A) (hω : omega ∈ A)
    (hc : Countable A) {T : L.Theoryω} (hTA : ∀ σ ∈ T, code σ ∈ A)
    (hT : IsSigmaOnSet A (code '' T))
    (hfin : ∀ s ∈ A, (∀ x ∈ s, x ∈ code '' T) →
      Theoryω.IsSatisfiable {σ : L.Sentenceω | code σ ∈ s}) :
    T.IsSatisfiable := by
  sorry

end Fragment

/-! ### Layer 7: Nadel's bound -/

section Nadel

variable {L : FirstOrder.Language.{0, 0}} [L.IsRelational] [Encodable (Σ n, L.Relations n)]
  {M : Type} [L.Structure M]

/-- §7.1: the code of a finite tuple of sets: the graph `{(i, x i)}`. -/
noncomputable def tupleCode {l : ℕ} (x : Fin l → ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.range fun i : Fin l => pair (natCode i) (x i)

/-- §7.1: the code of a relational structure under an injective labelling `e` of its elements by
sets: the set of labels, and for each relation symbol its code with the set of codes of the tuples
in the relation. -/
noncomputable def structCode (e : M → ZFSet.{0}) : ZFSet.{0} :=
  pair (ZFSet.range e) (ZFSet.range fun p : Σ l, L.Relations l =>
    pair (natCode (Encodable.encode p))
      (ZFSet.range fun x : {x : Fin p.1 → M // Structure.RelMap p.2 x} => tupleCode (e ∘ x.1)))

/-- §7.2: **Nadel's tuple form** (Barwise §VII.7; Nadel 1974). In a countable structure coded in
an admissible set `A`, tuples that are back-and-forth equivalent at every level below the ordinal
of `A` are automorphic. -/
theorem exists_equiv_of_bfEquiv {A : ZFSet.{0}} (hA : IsAdmissible A)
    [Countable M] (e : M → ZFSet.{0}) (he : Function.Injective e) (hM : structCode (L := L) e ∈ A)
    {n : ℕ} {a b : Fin n → M}
    (h : ∀ β < ordinalOf A, TauCeti.BFEquiv (L := L) β n a b) :
    ∃ σ : M ≃[L] M, σ ∘ a = b := by
  sorry

/-- §7.3: **Nadel's bound** in Tau Ceti's rank convention: a countable structure coded in an
admissible set `A` has internal Scott rank at most `ordinalOf A + 1`. For `A = L ω₁ᶜᵏ` this is the
effective bound of HigherRecursionTheory §9.4. -/
theorem internalScottRank_le_ordinalOf {A : ZFSet.{0}} (hA : IsAdmissible A)
    [Countable M] (e : M → ZFSet.{0}) (he : Function.Injective e) (hM : structCode (L := L) e ∈ A) :
    TauCeti.internalScottRank (L := L) M ≤ ordinalOf A + 1 := by
  sorry

end Nadel

end TauCetiRoadmap.AdmissibleSets
