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
public import TauCeti.ModelTheory.Scott.Sentence

/-!
# Admissible sets: definitions and target statements

**This file is not the roadmap and is not exhaustive.** It states the definitions and
theorems on whose form the rest of the roadmap depends: the set-theoretic substrate and
Kripke–Platek set theory, the `Δ₀` and `Σ` formula classes, the constructible hierarchy, the bridge
to higher recursion theory, admissible languages and set-coded syntax, the external and internal
infinitary calculi, Barwise completeness and compactness, solid models of prescribed height with
Sacks's theorem, and Nadel's bound.

Substrate: Mathlib's `ZFSet.{u}` (Layers 0–2 for every universe `u`, Layers 3–7 at `u = 0`),
with Tau Ceti's language of set theory `Language.set`, the structure on a set `A` given by the
inherited membership (`ZFSet.instStructureCoe`), Tau Ceti's `Δ₀` formulas
`BoundedFormula.IsDeltaZero` and their absoluteness for transitive sets
(`BoundedFormula.IsDeltaZero.realize_val_comp`).

Definitions:
* `KP.collection`, `KP.foundationSchema`, `KP.theory`: Kripke–Platek set theory as sentences of
  `Language.set`; `IsAdmissible A`: a nonempty transitive set satisfying `KP`; `ordinalOf A`
  (§§0.1–0.3);
* `IsSigma`: Barwise's `Σ` formulas; `IsSigmaDefinable`, `IsDeltaOneDefinable` on a set (§1.1);
* `restrictGraph`: the graph of a function on the elements of an element (§1.4);
* `definableSubsets`, `constructible`, `IsAdmissibleOrdinal` (§§2.1–2.2);
* `omega1CKRel`, `omega1CK`, `IsSigma11`, `IsDelta11`, `natSet`: stand-ins for the
  HigherRecursionTheory vocabulary used by the bridge theorems (§3);
* `SymbolCoding`, `IsAdmissibleLanguage`: symbols coded by elements of `A`, with the symbol and
  arity relations `Δ₁` on `A` (§4.1);
* `codeTerm`, `code`, `impCode`, `allCode`, `iSupCode`, `iInfCode`, `IsFormulaCode`: set codes of
  `L_{ω₁ω}` formulas, with conjunctions and disjunctions coded by the set of their members;
  `admissibleFragment κ A`: Tau Ceti's `Fragment` of formulas whose codes lie in `A` (§§4.1–4.2);
* `SymbolCoding.withConstants`: the retagged coding of `L[[ℕ]]`; `AllConstants`,
  `exhaustiveCoding`: a coding that uses every element of `A` (§4.2);
* `IsLogicalAxiom`, `Derives T n φ`: the external infinitary Hilbert calculus (§4.3);
  `DerivesFin T n φ`: its finitary subcalculus (§4.4);
* `InternalDerives κ A S n x`: the internal calculus on codes in `A`, with infinitary rules indexed
  by sets `u ∈ A` (§4.5);
* `IsSigmaOnSet`: `Σ₁` subsets of a set (§5.1);
* `EpsLang`, `epsCoding`, `nameTerm`, `memω`, `membershipDiagram`, `epsTheory`, `zfMinus`: Jensen's
  `∈`-theories on `A` (§6.2); `epsMem`, `collapse`, `wfcCollapse`: the well-founded core of a model
  and its transitive collapse (§6.1);
* `indicatorConj`: distinct sentences with one code (§5.4); `badA`, `unitSetStructure`,
  `unitConstantsStructure`: a nontransitive set and a one-point model of its membership diagram
  (§6.2);
* `tupleCode`, `structCode`: set codes of a countable relational structure (§7.1).

Not stated: the predicate language `set⁺` and relative admissibility (§0.4; the Layer 0–2
statements here are the case of the empty predicate), relativization (§§3.1,
3.5), the `Δ₁` presentation of syntax and proof objects (§4.5), constant substitution in internal
derivations (§4.5), the bridge between HigherRecursionTheory indices and set codes (§5.4), the
neutrality of padding and Nadel's theorem as stated by Marker (§7.4). Truncation is stated for
structures of `EpsLang A` (§6.1), not in the `set⁺` form of §1.6. `Σ` collection and `Δ₁`
separation are stated for every model of `KP` and for admissible sets; `Σ` reflection and recursion
are stated for admissible sets, the transitive case of the roadmap's statement for every model of
`KP`. The Mostowski collapse and the sets `H(κ)` are TransitiveModelsAndAbsoluteness's (§§4.1 and
0.4 there), which this file cannot import.

Proved: `KP.realize_collection` and `KP.realize_foundationSchema` (the sentences say what they
should), `mem_of_pair_mem_left`, `mem_of_pair_mem_right`, the closure fields of
`admissibleFragment`, `InternalDerives.mem` (internally derivable codes lie in `A`), the
countability of the symbols of an admissible language on a countable set, the sentence form of
`realize_iff_of_code_eq`, and `exists_countable_representative` (a theory with countably many
codes has a countable subtheory with the same codes and models) from `realize_iff_of_code_eq`,
and the Checks: the exhaustive coding is admissible and uses every element of `A`
(`isAdmissibleLanguage_exhaustiveCoding`, `exhaustiveCoding_surjective`); codes are many-to-one
(`indicatorConj_injective`, `code_indicatorConj`); the names need a transitive `A`
(`membershipDiagram_badA_model`, `collapse_name_badA`); Tau Ceti's padding changes codes
(`code_top_ne_code_bot`, `code_iInfAlong_unit_ne`).

Admitted, with `sorry`: every other theorem below.
-/

@[expose] public section

open FirstOrder FirstOrder.Language ZFSet

universe u v w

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
`Δ₀`-collection, and the foundation schema for every formula (Jensen, Chapter 1, p. 12).
Parameters are indexed by `Fin n`. Infinity is not part of `KP`; admissible sets above `ω` add
`ω ∈ A`. -/
def theory : Language.set.Theory :=
  {set.extensionality, set.pairing, set.union} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 1)),
      φ.IsDeltaZero ∧ σ = set.separation φ} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 2)),
      φ.IsDeltaZero ∧ σ = collection φ} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 1)), σ = foundationSchema φ}

/-- §0.1: a structure satisfies a collection instance when every element `u` on which `φ` has
witnesses has an element `v` containing a witness for each element of `u`. -/
theorem realize_collection {M : Type w} [Language.set.Structure M] [Finite α]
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
theorem realize_foundationSchema {M : Type w} [Language.set.Structure M] [Finite α]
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
def IsAdmissible (A : ZFSet.{u}) : Prop :=
  A.IsTransitive ∧ A ⊨ KP.theory ∧ ∅ ∈ A

/-- §0.3: the ordinal of a set, the least ordinal whose von Neumann set is not an element. For a
transitive set this is the order type of its ordinals (Barwise's `o(A)`). -/
noncomputable def ordinalOf (A : ZFSet.{u}) : Ordinal.{u} :=
  sInf {α | α.toZFSet ∉ A}

/-- §0.3: for a transitive set the ordinals in `A` are exactly the von Neumann sets below
`ordinalOf A`. -/
theorem toZFSet_mem_iff_lt {A : ZFSet.{u}} (hA : A.IsTransitive) (α : Ordinal.{u}) :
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
def IsSigmaDefinable (A : ZFSet.{u}) {k : ℕ} (R : (Fin k → A) → Prop) : Prop :=
  ∃ (p : ℕ) (φ : Language.set.Formula (Fin k ⊕ Fin p)) (w : Fin p → A),
    IsSigma φ ∧ ∀ v, R v ↔ φ.Realize (Sum.elim v w)

/-- §1.1: a relation is `Δ₁` on `A` when it and its complement are `Σ` on `A`. -/
def IsDeltaOneDefinable (A : ZFSet.{u}) {k : ℕ} (R : (Fin k → A) → Prop) : Prop :=
  IsSigmaDefinable A R ∧ IsSigmaDefinable A fun v => ¬ R v

/-- §1.2: **upward persistence**. A `Σ` formula true in a transitive set `A` at some elements is
true at the same elements in every transitive set `B ⊇ A` (Barwise §I.8). -/
theorem IsSigma.realize_of_subset {A B : ZFSet.{u}} (hA : A.IsTransitive)
    (hB : B.IsTransitive) (hAB : A ⊆ B) {α : Type} {φ : Language.set.Formula α}
    (hφ : IsSigma φ) {v : α → A} (h : φ.Realize v) :
    φ.Realize (fun i => (⟨(v i).1, hAB (v i).2⟩ : B)) := by
  sorry

/-- §1.3: **`Σ` collection** in an admissible set: if a `Σ` relation has a witness for every element
of `u ∈ A`, some `v ∈ A` contains a witness for each of them (Barwise §I.4). This is the transitive
case of `exists_sigma_collection_of_model`. -/
theorem exists_sigma_collection {A : ZFSet.{u}} (hA : IsAdmissible A) {R : (Fin 2 → A) → Prop}
    (hR : IsSigmaDefinable A R) (u : A) (h : ∀ x : A, x.1 ∈ u.1 → ∃ y, R ![x, y]) :
    ∃ v : A, ∀ x : A, x.1 ∈ u.1 → ∃ y : A, y.1 ∈ v.1 ∧ R ![x, y] := by
  sorry

/-- §1.3: **`Δ₁` separation** in an admissible set (Barwise §I.4). -/
theorem exists_deltaOne_separation {A : ZFSet.{u}} (hA : IsAdmissible A)
    {P : (Fin 1 → A) → Prop} (hP : IsDeltaOneDefinable A P) (u : A) :
    ∃ s ∈ A, ∀ x : A, x.1 ∈ s ↔ x.1 ∈ u.1 ∧ P ![x] := by
  sorry

/-- §1.3: **`Σ` collection in every model of `KP`**, which truncation (§1.6) needs: the models
need not be well-founded, and membership is the interpretation of `∈`. -/
theorem exists_sigma_collection_of_model {N : Type w} [Language.set.Structure N] [Nonempty N]
    (hN : N ⊨ KP.theory) {p : ℕ} {φ : Language.set.Formula (Fin 2 ⊕ Fin p)} (hφ : IsSigma φ)
    (w : Fin p → N) (u : N)
    (h : ∀ x : N, Structure.RelMap mem ![x, u] → ∃ y, φ.Realize (Sum.elim ![x, y] w)) :
    ∃ v : N, ∀ x : N, Structure.RelMap mem ![x, u] →
      ∃ y : N, Structure.RelMap mem ![y, v] ∧ φ.Realize (Sum.elim ![x, y] w) := by
  sorry

/-- §1.3: **`Δ₁` separation in every model of `KP`**: a subclass defined in `N` both by a `Σ`
formula and by the negation of one meets every element of `N` in an element of `N`. -/
theorem exists_deltaOne_separation_of_model {N : Type w} [Language.set.Structure N] [Nonempty N]
    (hN : N ⊨ KP.theory) {p : ℕ} {φ ψ : Language.set.Formula (Fin 1 ⊕ Fin p)} (hφ : IsSigma φ)
    (hψ : IsSigma ψ) (w : Fin p → N)
    (hc : ∀ x : N, φ.Realize (Sum.elim ![x] w) ↔ ¬ ψ.Realize (Sum.elim ![x] w)) (u : N) :
    ∃ s : N, ∀ x : N, Structure.RelMap mem ![x, s] ↔
      Structure.RelMap mem ![x, u] ∧ φ.Realize (Sum.elim ![x] w) := by
  sorry

/-- §1.4: the graph `{(y, F y) | y ∈ x}` of a function on `A` over the elements of `x ∈ A`. -/
noncomputable def restrictGraph {A : ZFSet.{u}} (hA : A.IsTransitive) (F : A → A) (x : A) :
    ZFSet.{u} :=
  ZFSet.range fun y : {y // y ∈ x.1} =>
    pair y.1 (F ⟨y.1, hA.subset_of_mem x.2 y.2⟩).1

/-- §1.4: **definition by `Σ` recursion** on membership (Barwise §I.6). If `G` is a
`Σ`-definable operation on an admissible set, there is exactly one `F` with
`F x = G {(y, F y) | y ∈ x}` for every `x`, the graphs it uses are elements of `A`, and `F` is
`Σ`-definable. -/
theorem existsUnique_sigma_recursion {A : ZFSet.{u}} (hA : IsAdmissible A) (G : A → A)
    (hG : IsSigmaDefinable A fun v : Fin 2 → A => G (v 0) = v 1) :
    ∃! F : A → A, ∀ x : A, ∃ h : restrictGraph hA.1 F x ∈ A,
        F x = G ⟨restrictGraph hA.1 F x, h⟩ := by
  sorry

/-- §1.4: the function given by `Σ` recursion is `Σ`-definable on `A`. -/
theorem isSigmaDefinable_sigma_recursion {A : ZFSet.{u}} (hA : IsAdmissible A) (G : A → A)
    (hG : IsSigmaDefinable A fun v : Fin 2 → A => G (v 0) = v 1) (F : A → A)
    (hF : ∀ x : A, ∃ h : restrictGraph hA.1 F x ∈ A, F x = G ⟨restrictGraph hA.1 F x, h⟩) :
    IsSigmaDefinable A fun v : Fin 2 → A => F (v 0) = v 1 := by
  sorry

/-- §1.5: **`Σ` reflection**, transitive form. If a `Σ` formula holds in an admissible set, it
holds in some transitive element containing the parameters. This combines Barwise's reflection
`φ → ∃ a, φ^(a)` (§1.3; Barwise §I.4) with transitive closures, which are given by `Σ` recursion
(§1.4; Barwise §I.6). -/
theorem IsSigma.exists_reflect {A : ZFSet.{u}} (hA : IsAdmissible A) {α : Type} [Finite α]
    {φ : Language.set.Formula α} (hφ : IsSigma φ) {v : α → A} (h : φ.Realize v) :
    ∃ a ∈ A, a.IsTransitive ∧ ∃ hv : ∀ i, (v i).1 ∈ a,
      φ.Realize (fun i => (⟨(v i).1, hv i⟩ : a)) := by
  sorry

/-! ### Layer 2: the constructible hierarchy -/

/-- §2.1: `Def(X)`, the subsets of `X` definable over `(X, ∈)` by a first-order formula of set
theory with parameters from `X`. This is the external (meta-level) definability operator; its
internal `Δ₁` presentation in `KP` is through Gödel operations (Barwise §II.6). -/
noncomputable def definableSubsets (X : ZFSet.{u}) : ZFSet.{u} :=
  X.powerset.sep fun y => ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    ∀ (z : ZFSet.{u}) (hz : z ∈ X), z ∈ y ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- §2.1: the constructible hierarchy: `L 0 = ∅`, `L (α + 1) = Def (L α)`, and unions at limits. -/
noncomputable def constructible (α : Ordinal.{u}) : ZFSet.{u} :=
  Ordinal.limitRecOn α ∅ (fun _ X => definableSubsets X)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-- §2.1: each `L α` is transitive. -/
theorem isTransitive_constructible (α : Ordinal.{u}) : (constructible α).IsTransitive := by
  sorry

/-- §2.1: the ordinals of `L α` are exactly the ordinals below `α`. -/
theorem ordinalOf_constructible (α : Ordinal.{u}) : ordinalOf (constructible α) = α := by
  sorry

/-- §2.2: an ordinal `α` is **admissible** when `L α` is an admissible set (Barwise §II.1, for
pure sets). -/
def IsAdmissibleOrdinal (α : Ordinal.{u}) : Prop :=
  IsAdmissible (constructible α)

/-- §2.3: the constructible hierarchy is absolute: the constructible sets of an admissible set `A`
are `L (ordinalOf A)`, which is admissible (Barwise §II.6; Marks, Exercise 5.4). -/
theorem constructible_inner_model {A : ZFSet.{u}} (hA : IsAdmissible A) :
    IsAdmissibleOrdinal (ordinalOf A) ∧ constructible (ordinalOf A) ⊆ A := by
  sorry

/-- §2.4: **condensation**. For a limit ordinal `α > ω`, a set `X ⊆ L α` that is Lévy
`Σ₁`-elementary in `L α` (for formulas `∃ y₁ ⋯ ∃ yₘ, φ` with `φ` in `Δ₀` and parameters from `X`)
is isomorphic to `L β` for some `β ≤ α`. As `L β` is transitive, it is the Mostowski collapse of
`X`. -/
theorem exists_equiv_constructible_of_sigmaOne_elementary {α : Ordinal.{u}}
    (hα : Order.IsSuccLimit α) (hω : Ordinal.omega0 < α) {X : ZFSet.{u}} (hX : X ⊆ constructible α)
    (helem : ∀ (n m : ℕ) (φ : Language.set.BoundedFormula (Fin n) m), φ.IsDeltaZero →
      ∀ v : Fin n → X, φ.exs.Realize v ↔
        φ.exs.Realize fun i => (⟨(v i).1, hX (v i).2⟩ : constructible α)) :
    ∃ β ≤ α, ∃ e : X ≃ constructible β, ∀ x y : X, x.1 ∈ y.1 ↔ (e x).1 ∈ (e y).1 := by
  sorry

/-! ### Layer 3: bridges to higher recursion theory

The bridge theorems consume the HigherRecursionTheory vocabulary. The stand-ins below have the
same meaning, since this file cannot import HigherRecursionTheory: `ω₁^Y` in the form of the
supremum of the order types of the well-orders of `ℕ` computable from the oracle `Y` (§3.1 proves
it equal to the notation definition), and lightface `Σ¹₁` in Kleene normal form with witnesses in
Baire space. -/

open TauCeti.Oracle.Single

/-- Stand-in for HigherRecursionTheory's `ω₁^Y` (§2.4 there, defined by notations relative to
`Y`), in the supremum form that §3.1 proves equal to it: the supremum of the order types of the
well-orders of `ℕ` decided by an oracle program against `Y`. -/
noncomputable def omega1CKRel (Y : Set ℕ) : Ordinal.{0} :=
  ⨆ r : {r : ℕ → ℕ → Prop // IsWellOrder ℕ r ∧ ∃ c : Code, ∀ m n,
      (r m n → Code.eval Y.oracle c (Nat.pair m n) = Part.some 1) ∧
        (¬ r m n → Code.eval Y.oracle c (Nat.pair m n) = Part.some 0)},
    @Ordinal.type ℕ r.1 r.2.1

/-- Stand-in for HigherRecursionTheory's `ω₁ᶜᵏ`: the unrelativized `ω₁^∅`. -/
noncomputable def omega1CK : Ordinal.{0} :=
  omega1CKRel ∅

/-- Stand-in for HigherRecursionTheory's lightface `Σ¹₁` (§1.2 there). -/
def IsSigma11 (p : ℕ → Prop) : Prop :=
  ∃ c : Code, ∀ n, p n ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c n).Dom

/-- Stand-in for HigherRecursionTheory's lightface `Δ¹₁`. -/
def IsDelta11 (p : ℕ → Prop) : Prop :=
  IsSigma11 p ∧ IsSigma11 fun n => ¬ p n

/-- §3.3: a set of natural numbers as a pure set of finite von Neumann ordinals. -/
noncomputable def natSet (X : Set ℕ) : ZFSet.{0} :=
  ZFSet.range fun n : X => ((n : ℕ) : Ordinal.{0}).toZFSet

/-- §3.2: **`ω₁ᶜᵏ` is the least admissible ordinal above `ω`**. The roadmap's height argument is a
derived variant of Marks, Theorem 5.9: Marks proves minimality by omitting `O` from an `ω`-model of
`KP + Infinity` (his Exercise 5.8); the roadmap reads `ω₁ᶜᵏ ≤ o(A)` off the ranks of computable
well-orders (Marks, Lemma 5.2) and `L ω₁ᶜᵏ ⊨ KP` off the Gandy basis theorem and truncation. -/
theorem isLeast_admissibleOrdinal :
    IsLeast {α | Ordinal.omega0 < α ∧ IsAdmissibleOrdinal α} omega1CK := by
  sorry

/-- §3.3: **the hyperarithmetic sets are the subsets of `ω` in `L ω₁ᶜᵏ`**, through Kleene's
theorem `HYP = Δ¹₁` (HigherRecursionTheory §5.2). -/
theorem natSet_mem_constructible_omega1CK_iff (X : Set ℕ) :
    natSet X ∈ constructible omega1CK ↔ IsDelta11 (· ∈ X) := by
  sorry

/-- §3.4: **Spector–Gandy in `L` form**: a set of natural numbers is `Π¹₁` exactly when it is
defined over `L ω₁ᶜᵏ` by a `Σ` formula without parameters (Marks, Theorem 5.11). -/
theorem isSigma11_compl_iff_isSigmaDefinable (X : Set ℕ) :
    IsSigma11 (· ∉ X) ↔
      ∃ φ : Language.set.Formula (Fin 1),
        IsSigma φ ∧ ∀ (n : ℕ) (hn : ((n : Ordinal.{0}).toZFSet) ∈ constructible omega1CK),
          n ∈ X ↔ φ.Realize ![(⟨_, hn⟩ : constructible omega1CK)] := by
  sorry

/-! ### Layer 4: admissible languages, admissible fragments and the infinitary calculus -/

/-- §4.1: the natural number `n` as a finite von Neumann ordinal. -/
noncomputable def natCode (n : ℕ) : ZFSet.{0} :=
  ((n : ℕ) : Ordinal.{0}).toZFSet

/-- §4.1: `0` is coded by the empty set. -/
theorem natCode_zero : natCode 0 = ∅ := by
  simp [natCode, Ordinal.toZFSet_zero]

/-- §4.1: distinct natural numbers have distinct codes. -/
theorem natCode_injective : Function.Injective natCode := by
  intro m n h
  exact_mod_cast Ordinal.toZFSet_injective h

/-- §4.1: a **coding of the symbols** of a language by sets. The coding is data; what an admissible
set requires of it is `IsAdmissibleLanguage`. -/
structure SymbolCoding (L : FirstOrder.Language.{u, v}) where
  /-- The code of a function symbol, with its arity. -/
  funCode : (Σ n, L.Functions n) → ZFSet.{0}
  /-- The code of a relation symbol, with its arity. -/
  relCode : (Σ n, L.Relations n) → ZFSet.{0}

namespace SymbolCoding

variable {L : FirstOrder.Language.{u, v}}

/-- §4.1: a coding is **injective** when distinct symbols get distinct codes. -/
def Injective (κ : SymbolCoding L) : Prop :=
  Function.Injective κ.funCode ∧ Function.Injective κ.relCode

end SymbolCoding

/-- §4.1: an **admissible language** on `A` (Barwise §III.1; Jensen, Chapter 2, p.22 and
Corollary 8): an injective coding whose symbol codes are elements of `A`, such that the relations
"`x` codes a function symbol of arity `n`" and "`x` codes a relation symbol of arity `n`" are `Δ₁`
on `A`, with parameters. Symbols may be coded by arbitrary elements of `A`; in particular a
constant can name an element of `A` (§6.2).

The `Δ₁` clauses cannot be dropped from Barwise completeness: take nullary predicates `P_n`
(`n ∈ S`) for a set `S ⊆ ω` that is not `Σ` on `A`, coded by the numbers in `S`. For the empty
theory the code of `P_n → P_n` is the code of a valid sentence exactly when `n ∈ S`, so the valid
sentences would make `S` `Σ` on `A`. -/
def IsAdmissibleLanguage (A : ZFSet.{0}) {L : FirstOrder.Language.{u, v}}
    (κ : SymbolCoding L) : Prop :=
  κ.Injective ∧ (∀ f, κ.funCode f ∈ A) ∧ (∀ R, κ.relCode R ∈ A) ∧
    IsDeltaOneDefinable A (fun v : Fin 2 → A =>
      ∃ f : Σ n, L.Functions n, κ.funCode f = (v 0).1 ∧ natCode f.1 = (v 1).1) ∧
    IsDeltaOneDefinable A (fun v : Fin 2 → A =>
      ∃ R : Σ n, L.Relations n, κ.relCode R = (v 0).1 ∧ natCode R.1 = (v 1).1)

/-- §4.1: an admissible language on a countable set has countably many function symbols. -/
theorem IsAdmissibleLanguage.countable_functions {A : ZFSet.{0}} [Countable A]
    {L : FirstOrder.Language.{u, v}} {κ : SymbolCoding L} (h : IsAdmissibleLanguage A κ) :
    Countable (Σ n, L.Functions n) :=
  Function.Injective.countable (f := fun s => (⟨κ.funCode s, h.2.1 s⟩ : A))
    fun _ _ hst => h.1.1 (congrArg Subtype.val hst)

/-- §4.1: an admissible language on a countable set has countably many relation symbols. -/
theorem IsAdmissibleLanguage.countable_relations {A : ZFSet.{0}} [Countable A]
    {L : FirstOrder.Language.{u, v}} {κ : SymbolCoding L} (h : IsAdmissibleLanguage A κ) :
    Countable (Σ n, L.Relations n) :=
  Function.Injective.countable (f := fun s => (⟨κ.relCode s, h.2.2.1 s⟩ : A))
    fun _ _ hst => h.1.2 (congrArg Subtype.val hst)

section Coding

variable {L : FirstOrder.Language.{u, v}} (κ : SymbolCoding L)

/-- §4.1: the set code of a term, given codes `cv` of its variables: a variable is tagged `0`, an
application is tagged `1` and records the code of the symbol and the graph of the argument
codes. -/
noncomputable def codeTerm {β : Type} (cv : β → ZFSet.{0}) : L.Term β → ZFSet.{0}
  | .var b => pair (natCode 0) (cv b)
  | .func (l := l) f ts =>
      pair (natCode 1) (pair (κ.funCode ⟨l, f⟩)
        (ZFSet.range fun i : Fin l => pair (natCode i) (codeTerm cv (ts i))))

/-- §4.1: the codes of the variables of a formula with `n` bound slots and no free variables: slot
`i` is coded by `i`. -/
noncomputable def slotCode (n : ℕ) : Empty ⊕ Fin n → ZFSet.{0} :=
  Sum.elim Empty.elim fun i => natCode i

/-- §4.1: the code of an implication between the formulas coded by `x` and `y`. -/
noncomputable def impCode (x y : ZFSet.{0}) : ZFSet.{0} := pair (natCode 3) (pair x y)

/-- §4.1: the code of a universal quantification of the formula coded by `x`. -/
noncomputable def allCode (x : ZFSet.{0}) : ZFSet.{0} := pair (natCode 4) x

/-- §4.1: the code of the disjunction of the set `u` of codes (Barwise's `⋁ u`). -/
noncomputable def iSupCode (u : ZFSet.{0}) : ZFSet.{0} := pair (natCode 5) u

/-- §4.1: the code of the conjunction of the set `u` of codes (Barwise's `⋀ u`). -/
noncomputable def iInfCode (u : ZFSet.{0}) : ZFSet.{0} := pair (natCode 6) u

/-- §4.1: the set code of an `L_{ω₁ω}` formula. Countable conjunctions and disjunctions are coded
by the **set** of the codes of their members, as in Barwise's `⋀Φ` for a set `Φ`; the code
forgets the enumeration, so it is injective only up to reordering and repetition of the members
of conjunctions and disjunctions, which does not change the meaning
(`realize_iff_of_code_eq`). -/
noncomputable def code : ∀ {n : ℕ}, L.BoundedFormulaω Empty n → ZFSet.{0}
  | _, .falsum => pair (natCode 0) ∅
  | n, .equal t₁ t₂ =>
      pair (natCode 1) (pair (codeTerm κ (slotCode n) t₁) (codeTerm κ (slotCode n) t₂))
  | n, .rel (l := l) R ts =>
      pair (natCode 2) (pair (κ.relCode ⟨l, R⟩)
        (ZFSet.range fun i : Fin l => pair (natCode i) (codeTerm κ (slotCode n) (ts i))))
  | _, .imp φ ψ => impCode (code φ) (code ψ)
  | _, .all φ => allCode (code φ)
  | _, .iSup φs => iSupCode (ZFSet.range fun k => code (φs k))
  | _, .iInf φs => iInfCode (ZFSet.range fun k => code (φs k))

/-- §4.1: `x` is the code of a formula with `n` free slots. Its `Δ₁` definition on `A` is §4.5. -/
def IsFormulaCode (n : ℕ) (x : ZFSet.{0}) : Prop :=
  ∃ φ : L.BoundedFormulaω Empty n, code κ φ = x

/-- §4.1: **equal codes give equivalent realizations**. Under an injective coding, two formulas
with the same code differ only in the enumeration of their conjunctions and disjunctions, and so
are satisfied by the same structures and assignments. Induction on the first formula, generalizing
the second. -/
theorem realize_iff_of_code_eq {κ : SymbolCoding L} (hκ : κ.Injective) {n : ℕ}
    {φ ψ : L.BoundedFormulaω Empty n} (h : code κ φ = code κ ψ) {M : Type w} [L.Structure M]
    (v : Empty → M) (xs : Fin n → M) :
    φ.Realize v xs ↔ ψ.Realize v xs := by
  sorry

/-- §4.1: the sentence form of `realize_iff_of_code_eq`. -/
theorem realize_sentence_iff_of_code_eq {κ : SymbolCoding L} (hκ : κ.Injective)
    {σ τ : L.Sentenceω} (h : code κ σ = code κ τ) (M : Type w) [L.Structure M] :
    SentenceInf.Realize σ M ↔ SentenceInf.Realize τ M := by
  simp only [SentenceInf.realize_def, FormulaInf.realize_def]
  exact realize_iff_of_code_eq hκ h _ _

/-- §4.1: **countable representatives**. A theory with countably many codes has a countable
subtheory with the same codes and the same models: choose one sentence for each code. This is what
lets the model existence theorem, which needs a countable theory, apply to a theory in `L_A`,
whose sentences can have continuum many representatives for a single code. -/
theorem exists_countable_representative {κ : SymbolCoding L} (hκ : κ.Injective)
    {T : L.Theoryω} (hT : (code κ '' T).Countable) :
    ∃ T' ⊆ T, T'.Countable ∧ code κ '' T' = code κ '' T ∧
      ∀ (M : Type w) [L.Structure M], T'.Model M ↔ T.Model M := by
  classical
  let r : code κ '' T → L.Sentenceω := fun x => x.2.choose
  have hr : ∀ x, r x ∈ T ∧ code κ (r x) = x.1 := fun x => x.2.choose_spec
  refine ⟨Set.range r, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (hr x).1
  · have := hT.to_subtype
    exact Set.countable_range r
  · ext y
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      rw [(hr x).2]
      exact x.2
    · intro hy
      exact ⟨r ⟨y, hy⟩, ⟨_, rfl⟩, (hr ⟨y, hy⟩).2⟩
  · intro M _
    constructor
    · intro h
      refine Theoryω.model_iff.2 fun σ hσ => ?_
      have hx : code κ σ ∈ code κ '' T := ⟨σ, hσ, rfl⟩
      exact (realize_sentence_iff_of_code_eq hκ (hr ⟨_, hx⟩).2 M).1
        (Theoryω.model_iff.1 h _ ⟨_, rfl⟩)
    · intro h
      exact h.mono (by rintro _ ⟨x, rfl⟩; exact (hr x).1)

end Coding

/-- §4.2: a transitive set containing the Kuratowski pair `(x, y)` contains `x`. -/
theorem mem_of_pair_mem_left {A x y : ZFSet.{0}} (hA : A.IsTransitive) (h : pair x y ∈ A) :
    x ∈ A := by
  have h₁ : ({x} : ZFSet.{0}) ∈ pair x y := by simp [pair]
  exact hA.subset_of_mem (hA.subset_of_mem h h₁) (by simp)

/-- §4.2: a transitive set containing the Kuratowski pair `(x, y)` contains `y`. -/
theorem mem_of_pair_mem_right {A x y : ZFSet.{0}} (hA : A.IsTransitive) (h : pair x y ∈ A) :
    y ∈ A := by
  have h₁ : ({x, y} : ZFSet.{0}) ∈ pair x y := by simp [pair]
  exact hA.subset_of_mem (hA.subset_of_mem h h₁) (by simp)

section Fragment

variable {L : FirstOrder.Language.{u, v}} (κ : SymbolCoding L)

/-- §4.2: the **admissible fragment** `L_A`: the formulas whose codes lie in a transitive set `A`,
as a Tau Ceti fragment. Closure under components is transitivity of `A`. -/
noncomputable def admissibleFragment (A : ZFSet.{0}) (hA : A.IsTransitive) : L.Fragment where
  toSet := {p | code κ p.2 ∈ A}
  imp_left_mem' h := by
    simp only [Set.mem_ofPred_eq, code, impCode] at h ⊢
    exact mem_of_pair_mem_left hA (mem_of_pair_mem_right hA h)
  imp_right_mem' h := by
    simp only [Set.mem_ofPred_eq, code, impCode] at h ⊢
    exact mem_of_pair_mem_right hA (mem_of_pair_mem_right hA h)
  all_mem' h := by
    simp only [Set.mem_ofPred_eq, code, allCode] at h ⊢
    exact mem_of_pair_mem_right hA h
  iInf_mem' h k := by
    simp only [Set.mem_ofPred_eq, code, iInfCode] at h ⊢
    exact hA.subset_of_mem (mem_of_pair_mem_right hA h) (mem_range_self k)
  iSup_mem' h k := by
    simp only [Set.mem_ofPred_eq, code, iSupCode] at h ⊢
    exact hA.subset_of_mem (mem_of_pair_mem_right hA h) (mem_range_self k)

/-- §4.2, Check: an admissible set contains the code of every first-order formula of an admissible
language. The codes are finite combinations of symbol codes and natural numbers by pairing and
finite unions, so `ω ∈ A` is not needed. -/
theorem code_toOmega_mem {A : ZFSet.{0}} (hA : IsAdmissible A) {κ : SymbolCoding L}
    (hL : IsAdmissibleLanguage A κ) {n : ℕ} (φ : L.BoundedFormula Empty n) :
    code κ φ.toOmega ∈ A := by
  sorry

/-- §4.2, Check: the language with one constant for each element of `A`. -/
abbrev AllConstants (A : ZFSet.{0}) : FirstOrder.Language.{1, 0} := constantsOn ↥A

/-- §4.2, Check: the **exhaustive coding**, each constant coded by the element it names. -/
noncomputable def exhaustiveCoding (A : ZFSet.{0}) : SymbolCoding (AllConstants A) where
  funCode
    | ⟨0, c⟩ => (c : ↥A).1
    | ⟨_ + 1, c⟩ => PEmpty.elim c
  relCode R := Empty.elim R.2

/-- §4.2, Check: the exhaustive coding is admissible (§4.1): "`x` codes a constant of arity `n`"
is "`n` has no members", which is `Δ₀`. -/
theorem isAdmissibleLanguage_exhaustiveCoding {A : ZFSet.{0}} (hA : IsAdmissible A) :
    IsAdmissibleLanguage A (exhaustiveCoding A) := by
  have hT : A.IsTransitive := hA.1
  refine ⟨⟨?_, fun R => Empty.elim R.2⟩, ?_, fun R => Empty.elim R.2, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨_ | m, c⟩ ⟨_ | m', c'⟩ h
    · simp only [exhaustiveCoding] at h
      exact congrArg _ (Subtype.ext h)
    · exact PEmpty.elim c'
    · exact PEmpty.elim c
    · exact PEmpty.elim c
  · rintro ⟨_ | m, c⟩
    · exact (c : ↥A).2
    · exact PEmpty.elim c
  · -- "`v 0` codes a constant of arity `v 1`" is "`v 1` has no members".
    refine ⟨0, (⊥ : Language.set.BoundedFormula (Fin 2 ⊕ Fin 0) 1).allMem
      (Term.var (Sum.inl (Sum.inl 1))), Fin.elim0, .of_isDeltaZero (.allMem _ .falsum), ?_⟩
    intro v
    have key : (∃ f : Σ n, (AllConstants A).Functions n,
        (exhaustiveCoding A).funCode f = (v 0).1 ∧ natCode f.1 = (v 1).1) ↔ (v 1).1 = ∅ := by
      constructor
      · rintro ⟨⟨_ | m, c⟩, -, h⟩
        · rw [← h, natCode_zero]
        · exact PEmpty.elim c
      · intro h
        exact ⟨⟨0, v 0⟩, rfl, by rw [natCode_zero, h]⟩
    beta_reduce
    rw [key, ZFSet.eq_empty]
    simp only [Formula.Realize, BoundedFormula.realize_allMem]
    constructor
    · intro h y _
      exact (h y.1 (by simpa [relMap_mem_coe] using ‹_›)).elim
    · intro h y hy
      have := h ⟨y, hT.mem_trans hy (v 1).2⟩
      simp [relMap_mem_coe] at this
      exact this hy
  · -- The complement: "`v 1` has a member".
    refine ⟨0, (⊤ : Language.set.BoundedFormula (Fin 2 ⊕ Fin 0) 1).exMem
      (Term.var (Sum.inl (Sum.inl 1))), Fin.elim0, ?_, ?_⟩
    · exact .of_isDeltaZero (BoundedFormula.isDeltaZero_top.exMem _)
    intro v
    have key : (∃ f : Σ n, (AllConstants A).Functions n,
        (exhaustiveCoding A).funCode f = (v 0).1 ∧ natCode f.1 = (v 1).1) ↔ (v 1).1 = ∅ := by
      constructor
      · rintro ⟨⟨_ | m, c⟩, -, h⟩
        · rw [← h, natCode_zero]
        · exact PEmpty.elim c
      · intro h
        exact ⟨⟨0, v 0⟩, rfl, by rw [natCode_zero, h]⟩
    beta_reduce
    rw [key, ZFSet.eq_empty]
    simp only [Formula.Realize, BoundedFormula.realize_exMem]
    constructor
    · intro h
      by_contra hne
      apply h
      intro y hy
      exact hne ⟨⟨y, hT.mem_trans hy (v 1).2⟩, by simpa [relMap_mem_coe] using hy, by simp⟩
    · rintro ⟨y, hy, -⟩ h
      exact h y.1 (by simpa [relMap_mem_coe] using hy)
  · exact ⟨0, ⊥, Fin.elim0, .of_isDeltaZero .falsum, fun v => by
      simp only [Formula.realize_bot, iff_false]
      rintro ⟨R, -⟩
      exact Empty.elim R.2⟩
  · exact ⟨0, ⊤, Fin.elim0,
      .of_isDeltaZero BoundedFormula.isDeltaZero_top, fun v => by
      simp only [Formula.realize_top, iff_true]
      rintro ⟨R, -⟩
      exact Empty.elim R.2⟩

/-- §4.2, Check: every element of `A` is the code of a constant, so no element of `A` is left for
a fresh symbol, and an extension agreeing with the exhaustive coding cannot code a Henkin
constant in `A`. -/
theorem exhaustiveCoding_surjective (A : ZFSet.{0}) (x : A) :
    ∃ c : Σ n, (AllConstants A).Functions n, (exhaustiveCoding A).funCode c = x.1 :=
  ⟨⟨0, x⟩, rfl⟩

/-- §4.2: the **retagged coding** of `L[[ℕ]]`. The symbols of `L` are retagged `(0, κ s)` and the
`k`-th Henkin constant is coded `(1, k)`. An extension agreeing with `κ` on the symbols of `L`
need not exist: `exhaustiveCoding` uses every element of `A` as a code. -/
noncomputable def SymbolCoding.withConstants (κ : SymbolCoding L) : SymbolCoding (L[[ℕ]]) where
  funCode
    | ⟨n, Sum.inl f⟩ => pair (natCode 0) (κ.funCode ⟨n, f⟩)
    | ⟨0, Sum.inr c⟩ => pair (natCode 1) (natCode c)
    | ⟨_ + 1, Sum.inr c⟩ => PEmpty.elim c
  relCode
    | ⟨n, Sum.inl R⟩ => pair (natCode 0) (κ.relCode ⟨n, R⟩)
    | ⟨_, Sum.inr R⟩ => Empty.elim R

/-- §4.2: the retagged coding is admissible when `κ` is: the tags are `Δ₀`, and every finite
ordinal lies in an admissible set, so `ω ∈ A` is not needed. -/
theorem IsAdmissibleLanguage.withConstants {A : ZFSet.{0}} (hA : IsAdmissible A)
    {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ) :
    IsAdmissibleLanguage A κ.withConstants := by
  sorry

/-- §4.2: the translation of codes along `L →ᴸ L[[ℕ]]` preserves membership in the fragment: the
code of the image of `φ` lies in `A` iff the code of `φ` does. The translation and its inverse on
codes are `Σ`-recursive in `A`, by recursion on the tags of codes, so the `Δ₁` clauses of
`IsAdmissibleLanguage` are not needed: the hypotheses are those `internalDerives_of_entails`
supplies. -/
theorem code_onBoundedFormulaInf_mem_iff {A : ZFSet.{0}} (hA : IsAdmissible A)
    {κ : SymbolCoding L} (hκ : κ.Injective) (hsym : ∀ f, κ.funCode f ∈ A)
    (hrel : ∀ R, κ.relCode R ∈ A) {n : ℕ} (φ : L.BoundedFormulaω Empty n) :
    code κ.withConstants ((L.lhomWithConstants ℕ).onBoundedFormulaInf φ) ∈ A ↔ code κ φ ∈ A := by
  sorry

/-- §4.3: the finitary **logical axioms** of the calculus: the propositional axioms of implication
and falsum, instantiation at a term, the vacuous-quantifier axiom that encodes nonempty domains,
and the equality axioms. -/
inductive IsLogicalAxiom : (n : ℕ) → L.BoundedFormulaω Empty n → Prop
  | k {n : ℕ} (φ ψ : L.BoundedFormulaω Empty n) : IsLogicalAxiom n (φ.imp (ψ.imp φ))
  | s {n : ℕ} (φ ψ χ : L.BoundedFormulaω Empty n) :
      IsLogicalAxiom n ((φ.imp (ψ.imp χ)).imp ((φ.imp ψ).imp (φ.imp χ)))
  | dne {n : ℕ} (φ : L.BoundedFormulaω Empty n) :
      IsLogicalAxiom n (((φ.imp .falsum).imp .falsum).imp φ)
  | all_elim {n : ℕ} (φ : L.BoundedFormulaω Empty (n + 1)) (t : L.Term (Empty ⊕ Fin n)) :
      IsLogicalAxiom n (φ.all.imp
        (BoundedFormulaInf.substBounds (Fin.snoc (fun i => Term.var (Sum.inr i)) t) φ))
  | all_vacuous {n : ℕ} (χ : L.BoundedFormulaω Empty n) :
      IsLogicalAxiom n ((χ.castLE (Nat.le_succ n)).all.imp χ)
  | eq_refl {n : ℕ} (t : L.Term (Empty ⊕ Fin n)) : IsLogicalAxiom n (.equal t t)
  | eq_subst {n : ℕ} (φ : L.BoundedFormulaω Empty (n + 1)) (hφ : φ.IsAtomic)
      (t₁ t₂ : L.Term (Empty ⊕ Fin n)) :
      IsLogicalAxiom n ((BoundedFormulaInf.equal t₁ t₂).imp
        ((BoundedFormulaInf.substBounds (Fin.snoc (fun i => Term.var (Sum.inr i)) t₁) φ).imp
          (BoundedFormulaInf.substBounds (Fin.snoc (fun i => Term.var (Sum.inr i)) t₂) φ)))

/-- §4.3: the **external** infinitary Hilbert calculus on Lean formulas. `Derives T n φ` says that
`φ`, a formula with `n` free slots read under its universal closure, is derivable from the
sentences of `T`. The infinitary rules are `⋀`-introduction and `⋁`-elimination with one premise
for every index of an enumeration (Barwise §III.4; Keisler, *Model Theory for Infinitary
Logic*). -/
inductive Derives (T : L.Theoryω) : (n : ℕ) → L.BoundedFormulaω Empty n → Prop
  | ax {σ : L.Sentenceω} (h : σ ∈ T) (n : ℕ) : Derives T n (σ.castLE (Nat.zero_le n))
  | logical {n : ℕ} {φ : L.BoundedFormulaω Empty n} (h : IsLogicalAxiom n φ) : Derives T n φ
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
  | all_intro {n : ℕ} (χ : L.BoundedFormulaω Empty n) (φ : L.BoundedFormulaω Empty (n + 1)) :
      Derives T (n + 1) ((χ.castLE (Nat.le_succ n)).imp φ) → Derives T n (χ.imp φ.all)

/-- §4.3: **soundness** of the calculus for nonempty structures. -/
theorem Derives.entails {T : L.Theoryω} {φ : L.Sentenceω} (h : Derives T 0 φ) :
    T.Entails φ := by
  sorry

/-- §4.4: **Karp's completeness theorem** for countable theories (Barwise §III.4). -/
theorem derives_of_entails {T : L.Theoryω} (hT : T.Countable) {φ : L.Sentenceω}
    (h : T.Entails φ) : Derives T 0 φ := by
  sorry

/-- §4.4: the **finitary subcalculus**: `Derives` without the `⋀` and `⋁` rules. -/
inductive DerivesFin (T : L.Theoryω) : (n : ℕ) → L.BoundedFormulaω Empty n → Prop
  | ax {σ : L.Sentenceω} (h : σ ∈ T) (n : ℕ) : DerivesFin T n (σ.castLE (Nat.zero_le n))
  | logical {n : ℕ} {φ : L.BoundedFormulaω Empty n} (h : IsLogicalAxiom n φ) : DerivesFin T n φ
  | mp {n : ℕ} {φ ψ : L.BoundedFormulaω Empty n} :
      DerivesFin T n (φ.imp ψ) → DerivesFin T n φ → DerivesFin T n ψ
  | all_intro {n : ℕ} (χ : L.BoundedFormulaω Empty n) (φ : L.BoundedFormulaω Empty (n + 1)) :
      DerivesFin T (n + 1) ((χ.castLE (Nat.le_succ n)).imp φ) → DerivesFin T n (χ.imp φ.all)

/-- §4.4: every finitary derivation is a derivation of the infinitary calculus. -/
theorem DerivesFin.derives {T : L.Theoryω} {n : ℕ} {φ : L.BoundedFormulaω Empty n}
    (h : DerivesFin T n φ) : Derives T n φ := by
  induction h with
  | ax h n => exact .ax h n
  | logical h => exact .logical h
  | mp _ _ ih₁ ih₂ => exact .mp ih₁ ih₂
  | all_intro χ φ _ ih => exact .all_intro χ φ ih

/-- §4.4: **Gödel's completeness theorem** as the first-order case of Karp's: for a countable
first-order theory, first-order consequences have finitary derivations. -/
theorem derivesFin_of_entails_toOmega {T : L.Theory} (hT : T.Countable) {φ : L.Sentence}
    (h : Theoryω.Entails (BoundedFormula.toOmega '' T) φ.toOmega) :
    DerivesFin (BoundedFormula.toOmega '' T) 0 φ.toOmega := by
  sorry

/-- §4.5: the **internal** calculus on codes, relative to an admissible set `A` and a set `S` of
codes of axioms: Jensen's `A`-finite predicate logic (Chapter 2, pp. 19–20), with set-coded
connectives. Every code in a derivation lies in `A`; the finitary axioms are the codes of logical
axioms; the infinitary rules are indexed by sets `u ∈ A` of codes, not by enumerations.

Codes number variables by their slot, so a code does not determine its level: the code of a
formula at level `n` can also be the code of a different formula at level `n + 1`. The
generalization rule therefore takes its premise at level `n + 1` with the antecedent lifted, the
code of `χ.castLE`, exactly as the external rule does. With the unlifted antecedent the rule is
unsound: for `χ := ¬∀ z, ¬ R z` at level `0`, the same code at level `1` is the code of
`¬∀ z, ¬ R x₀`, which implies `R x₀`, and generalizing would derive `(∃ z, R z) → ∀ x, R x`. -/
inductive InternalDerives (A : ZFSet.{0}) (S : Set ZFSet.{0}) : ℕ → ZFSet.{0} → Prop
  | ax {σ : L.Sentenceω} (h : code κ σ ∈ S) (n : ℕ) (hA : code κ (σ.castLE (Nat.zero_le n)) ∈ A) :
      InternalDerives A S n (code κ (σ.castLE (Nat.zero_le n)))
  | logical {n : ℕ} {φ : L.BoundedFormulaω Empty n} (h : IsLogicalAxiom n φ)
      (hA : code κ φ ∈ A) : InternalDerives A S n (code κ φ)
  | mp {n : ℕ} {x y : ZFSet.{0}} :
      InternalDerives A S n (impCode x y) → InternalDerives A S n x → InternalDerives A S n y
  | iInf_elim {n : ℕ} {u y : ZFSet.{0}} (hu : u ∈ A) (hcode : ∀ z ∈ u, IsFormulaCode κ n z)
      (hy : y ∈ u) (hA : impCode (iInfCode u) y ∈ A) :
      InternalDerives A S n (impCode (iInfCode u) y)
  | iInf_intro {n : ℕ} {x u : ZFSet.{0}} (hu : u ∈ A) (hne : u.Nonempty)
      (hA : impCode x (iInfCode u) ∈ A) :
      (∀ y ∈ u, InternalDerives A S n (impCode x y)) →
        InternalDerives A S n (impCode x (iInfCode u))
  | iSup_intro {n : ℕ} {u y : ZFSet.{0}} (hu : u ∈ A) (hcode : ∀ z ∈ u, IsFormulaCode κ n z)
      (hy : y ∈ u) (hA : impCode y (iSupCode u) ∈ A) :
      InternalDerives A S n (impCode y (iSupCode u))
  | iSup_elim {n : ℕ} {x u : ZFSet.{0}} (hu : u ∈ A) (hne : u.Nonempty)
      (hA : impCode (iSupCode u) x ∈ A) :
      (∀ y ∈ u, InternalDerives A S n (impCode y x)) →
        InternalDerives A S n (impCode (iSupCode u) x)
  | all_intro {n : ℕ} (χ : L.BoundedFormulaω Empty n) {y : ZFSet.{0}}
      (hA : impCode (code κ χ) (allCode y) ∈ A) :
      InternalDerives A S (n + 1) (impCode (code κ (χ.castLE (Nat.le_succ n))) y) →
        InternalDerives A S n (impCode (code κ χ) (allCode y))

/-- §4.5: every internally derivable code lies in `A`. Each rule other than modus ponens asks for
its conclusion in `A`, and modus ponens concludes a component of a code in `A`. -/
theorem InternalDerives.mem {A : ZFSet.{0}} (hA : A.IsTransitive) {S : Set ZFSet.{0}} {n : ℕ}
    {x : ZFSet.{0}} (h : InternalDerives κ A S n x) : x ∈ A := by
  induction h with
  | ax _ _ hA' => exact hA'
  | logical _ hA' => exact hA'
  | mp _ _ ih _ => exact mem_of_pair_mem_right hA (mem_of_pair_mem_right hA ih)
  | iInf_elim _ _ _ hA' => exact hA'
  | iInf_intro _ _ hA' _ _ => exact hA'
  | iSup_intro _ _ _ hA' => exact hA'
  | iSup_elim _ _ hA' _ _ => exact hA'
  | all_intro _ hA' _ _ => exact hA'

/-- §4.5: the **internal deduction theorem**. For an admissible `A` and a sentence `σ` with code in
`A`, a derivation from `S` together with the code of `σ` gives a derivation of `σ → x` from `S`
(Jensen, Chapter 2, p. 20, for his calculus). -/
theorem InternalDerives.deduction {A : ZFSet.{0}} (hA : IsAdmissible A) {S : Set ZFSet.{0}}
    {σ : L.Sentenceω} (hσ : code κ σ ∈ A) {n : ℕ} {x : ZFSet.{0}}
    (h : InternalDerives κ A (insert (code κ σ) S) n x) :
    InternalDerives κ A S n (impCode (code κ (σ.castLE (Nat.zero_le n))) x) := by
  sorry

/-- §4.5, Check: inserting the new slot at the last position is the lift `castLE`. -/
theorem mapBound_last_succAbove {n : ℕ} (φ : L.BoundedFormulaω Empty n) :
    φ.mapBound (Fin.last n).succAbove = φ.castLE (Nat.le_succ n) := by
  rw [BoundedFormulaInf.castLE_def, Fin.succAbove_last]
  rfl

/-- §4.5: **replacing all Henkin constants by one variable**, at an insertion position. For each
level `n` and position `j : Fin (n + 1)` there is a map `r n j` on codes, `Σ`-recursive in `A`,
taking a code for `κ.withConstants` at level `n` to a code for `κ` at level `n + 1`: every Henkin
constant becomes the new free variable of slot `j`, the slots at and above `j` move up by one, and
the retagging of the symbols of `L` is undone. On the image of an `L`-formula it is
`mapBound j.succAbove`; for `j = Fin.last n` that is the lift `castLE`
(`mapBound_last_succAbove`).

Under a quantifier the position stays fixed: the premise of a generalization at level `n` is
mapped at level `n + 1` with `j.castSucc`, so the generalized variable, the last slot of level
`n + 1`, goes to the last slot of level `n + 2`, the slot the image rule generalizes. Always
inserting at the last slot would put the Henkin variable there instead. Hence the transfer is
stated for every `j`: it carries an internal derivation from the image of `T` to one from `T`
itself, each rule to the same rule, and an axiom used at level `m` to the same axiom used at
level `m + 1`. The map is defined by recursion on the tags of codes, so it needs only an
injective coding with symbol codes in `A`, not the `Δ₁` clauses of `IsAdmissibleLanguage`. -/
theorem internalDerives_replaceConstants {A : ZFSet.{0}} (hA : IsAdmissible A)
    {κ : SymbolCoding L} (hκ : κ.Injective) (hsym : ∀ f, κ.funCode f ∈ A)
    (hrel : ∀ R, κ.relCode R ∈ A) :
    ∃ r : (n : ℕ) → Fin (n + 1) → ZFSet.{0} → ZFSet.{0},
      (∀ {T : L.Theoryω} {n : ℕ} {x : ZFSet.{0}} (j : Fin (n + 1)),
        InternalDerives κ.withConstants A
            (code κ.withConstants '' (L.lhomWithConstants ℕ).onTheoryω T) n x →
          InternalDerives κ A (code κ '' T) (n + 1) (r n j x)) ∧
      ∀ {n : ℕ} (j : Fin (n + 1)) (φ : L.BoundedFormulaω Empty n),
        r n j (code κ.withConstants ((L.lhomWithConstants ℕ).onBoundedFormulaInf φ)) =
          code κ (φ.mapBound j.succAbove) := by
  sorry

/-- §4.5: internal derivability transfers along the retagging of §4.2: the image of `φ` is
internally derivable from the image of `T` for `κ.withConstants` iff `φ` is from `T` for `κ`.
Forward, the translation on codes carries each rule to the same rule. Backward
(conservativity), the derivation may mention any Henkin constants, infinitely many across the
premises of one rule, so they cannot go to distinct slots: replace all of them at once by one new
free variable (`internalDerives_replaceConstants` at the position `Fin.last n`, where
`mapBound (Fin.last n).succAbove` is the lift `castLE`).
`T` and `φ` contain no Henkin constants, so this derives the lift of `φ` at level `n + 1`;
generalize the new variable and discharge the vacuous quantifier by the vacuous-quantifier axiom.
The hypotheses on `κ` are those `internalDerives_of_entails` supplies. -/
theorem internalDerives_withConstants_iff {A : ZFSet.{0}} (hA : IsAdmissible A)
    {κ : SymbolCoding L} (hκ : κ.Injective) (hsym : ∀ f, κ.funCode f ∈ A)
    (hrel : ∀ R, κ.relCode R ∈ A) {T : L.Theoryω} {n : ℕ}
    {φ : L.BoundedFormulaω Empty n} :
    InternalDerives κ.withConstants A
        (code κ.withConstants '' (L.lhomWithConstants ℕ).onTheoryω T) n
        (code κ.withConstants ((L.lhomWithConstants ℕ).onBoundedFormulaInf φ)) ↔
      InternalDerives κ A (code κ '' T) n (code κ φ) := by
  sorry

/-- §4.5: **internal derivations translate to external ones**. Over a countable transitive `A`
and an injective coding, every internally derivable code is the code of a formula derivable in the
external calculus from any theory with the given axiom codes. A set-indexed rule over `u ∈ A`
becomes an enumerated rule over an enumeration of `u`, which is countable because `A` is; the
premises have the right codes only up to representatives, which `realize_iff_of_code_eq`'s
syntactic companion (equal codes at one level are interderivable, §4.3) absorbs. The
generalization case uses that the lifted antecedent is the code of `χ.castLE`, matching the
external rule. This is the step of §5.3 showing that the subtheory used by a derivation of `⊥` has
no model. -/
theorem exists_derives_of_internalDerives {A : ZFSet.{0}} (hA : A.IsTransitive) [Countable A]
    {κ : SymbolCoding L} (hκ : κ.Injective) {T : L.Theoryω} {n : ℕ} {x : ZFSet.{0}}
    (h : InternalDerives κ A (code κ '' T) n x) :
    ∃ φ : L.BoundedFormulaω Empty n, code κ φ = x ∧ Derives T n φ := by
  sorry

/-! ### Layer 5: Barwise completeness and compactness -/

/-- §5.1: a set `S` of sets is `Σ` on `A` when a `Σ` formula with parameters from `A` defines
`S ∩ A` in `A`. -/
def IsSigmaOnSet (A : ZFSet.{0}) (S : Set ZFSet.{0}) : Prop :=
  IsSigmaDefinable A fun v : Fin 1 → A => (v 0).1 ∈ S

/-- §5.2: **Barwise completeness**, internal form (Barwise §III.5; Jensen, Chapter 2,
Theorem 7). For a countable admissible set `A` and a theory `T ⊆ L_A`, a sentence of `L_A`
entailed by `T` has an internal derivation from the codes of `T`. No definability of `T` or of
the language is needed. The model of an internally consistent theory comes from Tau Ceti's model
existence theorem applied to a countable representative subtheory
(`exists_countable_representative`). -/
theorem internalDerives_of_entails {A : ZFSet.{0}} (hA : IsAdmissible A) [Countable A]
    {κ : SymbolCoding L} (hκ : κ.Injective) (hsym : ∀ f, κ.funCode f ∈ A)
    (hrel : ∀ R, κ.relCode R ∈ A) {T : L.Theoryω} (hTA : ∀ σ ∈ T, code κ σ ∈ A)
    {φ : L.Sentenceω} (hφ : code κ φ ∈ A) (h : T.Entails φ) :
    InternalDerives κ A (code κ '' T) 0 (code κ φ) := by
  sorry

/-- §5.2: **`A`-finite derivations** (Jensen, Chapter 2, Lemmas 1–3). For an admissible `A`, an
admissible language and a set `S` of codes that is `Σ` on `A`, the codes internally derivable from
`S` are `Σ` on `A`. Every internal derivation has a proof object in `A`, a sequence
`⟨p_i | i < α⟩ ∈ A` of sets of level-tagged codes each obtained from earlier ones by one rule
(Jensen, p. 20). The proof objects of the premises of an infinitary rule are collected by
`Σ`-collection and combined by Jensen's stagewise union up to a common ordinal bound, with one
final stage for the conclusion (Lemma 1). "Formula code" and the rule relations are `Δ₁` on `A`
by the `Δ₁` symbol relations of `IsAdmissibleLanguage` and countability of `A`: `IsFormulaCode`
asks for an `ℕ`-indexed formula, and a set of member codes in an uncountable `A` need not have an
enumeration. Verifying a proof object relative to the `Σ` set `S` is `Σ` (§4.5). -/
theorem isSigmaOnSet_internalDerives {A : ZFSet.{0}} (hA : IsAdmissible A) [Countable A]
    {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ) {S : Set ZFSet.{0}}
    (hSA : S ⊆ A) (hS : IsSigmaOnSet A S) :
    IsSigmaOnSet A {x | InternalDerives κ A S 0 x} := by
  sorry

/-- §5.3: **Barwise completeness**, `Σ` form (Barwise §III.5). For a countable admissible set `A`,
an admissible language and a theory `T ⊆ L_A` that is `Σ` on `A`, the codes of the sentences of
`L_A` entailed by `T` form a `Σ` set on `A`. Derived from §5.2 and soundness. -/
theorem isSigmaOnSet_entails {A : ZFSet.{0}} (hA : IsAdmissible A) [Countable A]
    {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ) {T : L.Theoryω}
    (hTA : ∀ σ ∈ T, code κ σ ∈ A) (hT : IsSigmaOnSet A (code κ '' T)) :
    IsSigmaOnSet A {x | ∃ φ : L.Sentenceω, code κ φ = x ∧ T.Entails φ} := by
  sorry

/-- §5.3: **Barwise compactness** (Barwise §III.5; Jensen, Chapter 2, Corollary 8). For a
countable admissible set `A`, an admissible language and a theory `T ⊆ L_A` that is `Σ` on `A`, if
every subset of `T` that is an element of `A` has a model, then `T` has a model. A subset in `A` is
given by a set `s ∈ A` of codes of sentences of `T`. -/
theorem isSatisfiable_of_forall_mem {A : ZFSet.{0}} (hA : IsAdmissible A) [Countable A]
    {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ) {T : L.Theoryω}
    (hTA : ∀ σ ∈ T, code κ σ ∈ A) (hT : IsSigmaOnSet A (code κ '' T))
    (hfin : ∀ s ∈ A, (∀ x ∈ s, x ∈ code κ '' T) →
      Theoryω.IsSatisfiable {σ : L.Sentenceω | σ ∈ T ∧ code κ σ ∈ s}) :
    T.IsSatisfiable := by
  sorry

/-- §5.4, Check: the conjunction of `⊤` at index `n` and `⊥` at every other index. -/
def indicatorConj (n : ℕ) : L.Sentenceω :=
  .iInf fun k => if k = n then ⊤ else ⊥

/-- §5.4, Check: the sentences `indicatorConj n` are pairwise distinct. -/
theorem indicatorConj_injective : Function.Injective (indicatorConj (L := L)) := by
  intro n m h
  by_contra hnm
  have := congrFun (BoundedFormulaInf.iInf.inj h) n
  have h' : (⊤ : L.Sentenceω) = ⊥ := by simpa [hnm] using this
  rw [BoundedFormulaInf.top_def, BoundedFormulaInf.bot_def] at h'
  cases h'

/-- §5.4, Check: every `indicatorConj n` has the code of `⋀ {⊤, ⊥}`. Infinitely many distinct
sentences share one code, so a subset of them of any complexity has a single code as its image,
and complexity of a set of sentences is not determined by its set of codes. -/
theorem code_indicatorConj (n : ℕ) :
    code κ (indicatorConj (L := L) n) = code κ (indicatorConj (L := L) 0) := by
  simp only [indicatorConj, code]
  congr 1
  ext z
  simp only [ZFSet.mem_range]
  constructor
  · rintro ⟨k, rfl⟩
    by_cases hk : k = n
    · exact ⟨0, by simp [hk]⟩
    · exact ⟨1, by simp [hk]⟩
  · rintro ⟨k, rfl⟩
    by_cases hk : k = 0
    · exact ⟨n, by simp [hk]⟩
    · exact ⟨n + 1, by simp [hk]⟩

end Fragment

/-! ### Layer 6: solid models, prescribed height and Sacks's theorem

The `∈`-theories of Jensen, Chapter 2, pp.24–25: the language of set theory with a constant `x̲`
for each `x ∈ A` and countably many further constants, and the membership diagram of `A`. A model
need not be well-founded; its well-founded core is collapsed to a transitive set, which plays the
role of Jensen's solid models (§1.2, p.16: a model is solid when its well-founded core is
transitive and carries the true membership). -/

/-- §6.2: the language of an `∈`-theory on `A`: membership, a constant for each element of `A`, and
countably many further constants. -/
abbrev EpsLang (A : ZFSet.{0}) : FirstOrder.Language.{1, 0} :=
  Language.set.sum (constantsOn (↥A ⊕ ℕ))

/-- §6.2: the coding of `EpsLang A`: membership is `(0, 2)`, the constant naming `x ∈ A` is
`(1, x)`, and the `k`-th further constant is `(2, k)`. This coding is the roadmap's own, in the
style of Jensen's arithmetization (Chapter 2, pp. 19 and 24), which codes membership as
`⟨0, ⟨2, 1⟩⟩` and the name of `x` as `⟨1, ⟨0, x⟩⟩`. -/
noncomputable def epsCoding (A : ZFSet.{0}) : SymbolCoding (EpsLang A) where
  funCode
    | ⟨_, Sum.inl f⟩ => Empty.elim f
    | ⟨0, Sum.inr c⟩ =>
        Sum.elim (fun x : A => pair (natCode 1) x.1) (fun k => pair (natCode 2) (natCode k)) c
    | ⟨_ + 1, Sum.inr c⟩ => PEmpty.elim c
  relCode _ := pair (natCode 0) (natCode 2)

/-- §6.2: `EpsLang A` is an admissible language on every admissible set `A`: "`x` codes a constant"
is `Δ₀`, since the natural numbers form a `Δ₀` class. -/
theorem isAdmissibleLanguage_epsCoding {A : ZFSet.{0}} (hA : IsAdmissible A) :
    IsAdmissibleLanguage A (epsCoding A) := by
  sorry

/-- §6.2: the constant naming `x ∈ A`, as a term. -/
noncomputable def nameTerm {A : ZFSet.{0}} {β : Type} (x : A) : (EpsLang A).Term β :=
  Constants.term (Sum.inr (Sum.inl x) : (EpsLang A).Constants)

/-- §6.2: the atomic formula `t₁ ∈ t₂` of `EpsLang A`. -/
def memω {A : ZFSet.{0}} {n : ℕ} (t₁ t₂ : (EpsLang A).Term (Empty ⊕ Fin n)) :
    (EpsLang A).BoundedFormulaω Empty n :=
  .rel (Sum.inl Language.mem : (EpsLang A).Relations 2) ![t₁, t₂]

/-- §6.2: the **membership diagram** of `A` (Jensen, Chapter 2, p.24, the basic axioms): `z̲ ∈ x̲`
for `z ∈ x ∈ A`, and `∀ v, v ∈ x̲ → ⋁_{z ∈ x} v = z̲` for each `x ∈ A`, the disjunction taken
along any enumeration of `x`. All enumerations of one `x` give one code. -/
def membershipDiagram (A : ZFSet.{0}) : (EpsLang A).Theoryω :=
  {σ | ∃ x z : A, z.1 ∈ x.1 ∧ σ = memω (nameTerm z) (nameTerm x)} ∪
  {σ | ∃ x : A, x.1 = ∅ ∧ σ = (BoundedFormulaInf.imp (memω (&0) (nameTerm x)) .falsum).all} ∪
  {σ | ∃ (x : A) (f : ℕ → A), (∀ z, z ∈ x.1 ↔ ∃ k, (f k).1 = z) ∧
    σ = (BoundedFormulaInf.imp (memω (&0) (nameTerm x))
      (BoundedFormulaInf.iSup fun k => .equal (&0) (nameTerm (f k)))).all}

/-- §6.2: a first-order theory of set theory, read in `EpsLang A`. -/
def epsTheory (A : ZFSet.{0}) (T₀ : Language.set.Theory) : (EpsLang A).Theoryω :=
  (fun σ => (LHom.sumInl.onSentence σ).toOmega) '' T₀

/-- §6.2: `ZF⁻`, Jensen's "ZF without power set" (Chapter 0, p. 1): Extensionality, Foundation,
Empty Set, Pairing, Union, Infinity, Separation, and the **Collection** schema. This is not
`Theory.zf` without power set: that keeps Replacement, which without the power set axiom does not
prove Collection. -/
noncomputable def zfMinus : Language.set.Theory :=
  {set.extensionality, set.foundation, set.emptySet, set.pairing, set.union, set.infinity} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 1)), σ = set.separation φ} ∪
    {σ | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n ⊕ Fin 2)), σ = KP.collection φ}

/-- §6.2: every model of `ZF⁻` is a model of `KP`. Separation and collection contain their `Δ₀`
instances; the foundation schema follows from the foundation axiom applied to
`{y ∈ TC({x}) | φ(y)}`, with the transitive closure built by recursion on `ω` from Collection and
Infinity. -/
theorem model_kp_of_model_zfMinus {M : Type} [Language.set.Structure M] (h : M ⊨ zfMinus) :
    M ⊨ KP.theory := by
  sorry

/-- §6.1: the membership relation of a model of an `∈`-theory. -/
def epsMem {A : ZFSet.{0}} (N : Type) [(EpsLang A).Structure N] (y x : N) : Prop :=
  Structure.RelMap (L := EpsLang A) (Sum.inl Language.mem : (EpsLang A).Relations 2) ![y, x]

/-- §6.1: the **collapse** of an element of the well-founded core: `x` is in the core when its
membership predecessors are accessible, and it collapses to the set of the collapses of its
predecessors. -/
noncomputable def collapse {A : ZFSet.{0}} {N : Type} [(EpsLang A).Structure N] (x : N)
    (h : Acc (epsMem (A := A) N) x) : ZFSet.{0} :=
  Acc.rec (motive := fun _ _ => ZFSet.{0})
    (fun x _ ih => ZFSet.range fun y : {y // epsMem (A := A) N y x} => ih y.1 y.2) h

/-- §6.1: the transitive set onto which the well-founded core of a model collapses (Jensen,
§1.2, p.16, `wfc`). -/
noncomputable def wfcCollapse (A : ZFSet.{0}) (N : Type) [(EpsLang A).Structure N] :
    ZFSet.{0} :=
  ZFSet.range fun x : {x : N // Acc (epsMem (A := A) N) x} => collapse x.1 x.2

/-- §6.1: **truncation** (Barwise §II.8; Jensen, Chapter 1, Lemma 21 and the note after it,
which states it for `KP` as Ville's lemma). The well-founded core of a model of `KP` is
admissible. -/
theorem isAdmissible_wfcCollapse {A : ZFSet.{0}} {N : Type} [(EpsLang A).Structure N]
    [Nonempty N] (hN : (epsTheory A KP.theory).Model N) :
    IsAdmissible (wfcCollapse A N) := by
  sorry

section CollapseName

/-- §6.2, Check: `A = {{∅}}`, which is not transitive. -/
noncomputable def badA : ZFSet.{0} := {{∅}}

/-- §6.2, Check: `{∅} ≠ ∅`. -/
theorem singleton_empty_ne_empty : ({∅} : ZFSet.{0}) ≠ ∅ := by
  intro h
  have : (∅ : ZFSet.{0}) ∈ ({∅} : ZFSet.{0}) := ZFSet.mem_singleton.2 rfl
  rw [h] at this
  exact ZFSet.notMem_empty _ this

/-- §6.2, Check: `{∅} ∈ {{∅}}`. -/
theorem singleton_empty_mem_badA : ({∅} : ZFSet.{0}) ∈ badA := ZFSet.mem_singleton.2 rfl

/-- §6.2, Check: the one-point structure in which nothing is a member. -/
@[instance_reducible]
noncomputable def unitSetStructure : Language.set.Structure Unit where
  funMap f := Empty.elim f
  RelMap _ _ := False

/-- §6.2, Check: every constant names the point. -/
@[instance_reducible]
noncomputable def unitConstantsStructure :
    (constantsOn (↥badA ⊕ ℕ)).Structure Unit :=
  constantsOn.structure fun _ => ()

attribute [local instance] unitSetStructure unitConstantsStructure

/-- §6.2, Check: the one-point structure is a model of the membership diagram of `{{∅}}`, which
has no sentences: the only element `{∅}` has the member `∅ ∉ A`. -/
theorem membershipDiagram_badA_model : (membershipDiagram badA).Model Unit := by
  refine Theoryω.model_iff.2 fun σ hσ => ?_
  rcases hσ with (⟨x, z, hz, -⟩ | ⟨x, hx, -⟩) | ⟨x, f, hf, -⟩
  · -- `z ∈ x ∈ A` with `z ∈ A`: but the only element `{∅}` of `A` has the member `∅ ∉ A`.
    have hx : x.1 = {∅} := ZFSet.mem_singleton.1 x.2
    have hz' : z.1 = {∅} := ZFSet.mem_singleton.1 z.2
    rw [hx, hz'] at hz
    exact (singleton_empty_ne_empty (ZFSet.mem_singleton.1 hz)).elim
  · have hx' : x.1 = {∅} := ZFSet.mem_singleton.1 x.2
    rw [hx'] at hx
    exact (singleton_empty_ne_empty hx).elim
  · obtain ⟨k, hk⟩ := (hf ∅).1 (by
      have hx' : x.1 = {∅} := ZFSet.mem_singleton.1 x.2
      rw [hx']; exact ZFSet.mem_singleton.2 rfl)
    have : (f k).1 = {∅} := ZFSet.mem_singleton.1 (f k).2
    rw [this] at hk
    exact (singleton_empty_ne_empty hk).elim

/-- §6.2, Check: in the one-point model the name of `{∅}` collapses to `∅`, so without
transitivity of `A` the names need not name their elements. -/
theorem collapse_name_badA (h : Acc (epsMem (A := badA) Unit)
    ((nameTerm (β := Empty) (⟨{∅}, singleton_empty_mem_badA⟩ : ↥badA)).realize
      (Empty.elim : Empty → Unit))) :
    collapse _ h ≠ ({∅} : ZFSet.{0}) := by
  intro hc
  have hmem : (∅ : ZFSet.{0}) ∈ collapse _ h := by rw [hc]; exact ZFSet.mem_singleton.2 rfl
  unfold collapse at hmem
  cases h with
  | intro _ _ =>
    simp only [ZFSet.mem_range] at hmem
    obtain ⟨⟨y, hy⟩, -⟩ := hmem
    exact hy

end CollapseName

/-- §6.2: **the constants name their elements** (Jensen, Chapter 2, Lemma 9). For a transitive
countable `A`, in a model of the membership diagram, the constant for `x ∈ A` lies in the
well-founded core and collapses to `x`; so `A ⊆ wfcCollapse A N`. By `∈`-induction on `x`.
Transitivity puts the members of `x` in `A`, so the diagram names them, and countability gives
each nonempty `x` the enumeration that its sentence `∀ v, v ∈ x̲ → ⋁_{z ∈ x} v = z̲` needs. For the
nontransitive `A = {{∅}}` the diagram is empty and the name of `{∅}` can collapse to `∅`
(`collapse_name_badA`). -/
theorem collapse_name {A : ZFSet.{0}} (hA : A.IsTransitive) [Countable A] {N : Type}
    [(EpsLang A).Structure N] (hN : (membershipDiagram A).Model N) (x : A) :
    ∃ h : Acc (epsMem (A := A) N) ((nameTerm (β := Empty) x).realize (Empty.elim : Empty → N)),
      collapse _ h = x.1 := by
  sorry

/-- §6.3: **solid models of prescribed height** (Jensen, Chapter 2, Lemma 11). Let `A` be a
countable admissible set and `T` a satisfiable `∈`-theory on `A` that is `Σ` on `A` and contains
the membership diagram and the sentences of `ZF⁻` (Jensen asks only that `T` prove them). Then `T`
has a model whose well-founded core has exactly the ordinals of `A`. The proof extends the
language by new constants `e_x`, `x ∈ A`, a `Δ₁` class of codes that is not an element of `A`,
with axioms putting each above every ordinal of `A`, and omits one type in one free variable: an
ordinal above every ordinal of `A` and below every `e_x`. Its hypothesis is checked with
`A`-finiteness (§5.2) and constant substitution (§4.5). The extended theory can have uncountably
many sentences, since one code has continuum many representatives;
`exists_countable_representative` replaces it by a countable subtheory with the same codes and
models before Tau Ceti's `model_existence_omitting` applies, and the omitted type, indexed by
`A`, is countable. -/
theorem exists_model_ordinalOf_wfcCollapse {A : ZFSet.{0}} (hA : IsAdmissible A) [Countable A]
    {T : (EpsLang A).Theoryω} (hTA : ∀ σ ∈ T, code (epsCoding A) σ ∈ A)
    (hT : IsSigmaOnSet A (code (epsCoding A) '' T)) (hdiag : membershipDiagram A ⊆ T)
    (hzf : epsTheory A zfMinus ⊆ T) (hsat : T.IsSatisfiable) :
    ∃ (N : Type) (_ : (EpsLang A).Structure N), Nonempty N ∧ T.Model N ∧
      ordinalOf (wfcCollapse A N) = ordinalOf A := by
  sorry

/-- §6.4: **Sacks's theorem** (Sacks 1976, in Jensen's proof: Chapter 2, Lemma 10). Every countable
admissible ordinal `α > ω` is `ω₁^a` for some `a ⊆ ω`. Jensen applies §6.3 at `A = L α` to the
theory with a further constant `a̲ ⊆ ω` and the axioms "`β` is not admissible in `a̲`" for
`ω < β < α`; the collapsed core of a model of height `α` is admissible (§6.1), so `α` is the least
ordinal above `ω` admissible in `a`, which is `ω₁^a` by §3.5. -/
theorem exists_omega1CKRel_eq {α : Ordinal.{0}} (hω : Ordinal.omega0 < α)
    (hc : α.card ≤ Cardinal.aleph0) (hα : IsAdmissibleOrdinal α) :
    ∃ a : Set ℕ, omega1CKRel a = α := by
  sorry

/-- §6.5: **admissible boundedness** (Barwise §III.7). A theory that is `Σ` on a countable
admissible set `A`, in an admissible language, and has models in which the relation `R` is
well-founded of every rank below `o(A)`, has a model in which `R` is ill-founded. -/
theorem exists_model_not_wellFounded {L : FirstOrder.Language.{u, v}} {A : ZFSet.{0}}
    (hA : IsAdmissible A) [Countable A] {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ)
    (R : L.Relations 2) {T : L.Theoryω} (hTA : ∀ σ ∈ T, code κ σ ∈ A)
    (hT : IsSigmaOnSet A (code κ '' T))
    (h : ∀ β < ordinalOf A, ∃ (N : Type) (_ : L.Structure N)
        (hwf : WellFounded fun x y : N => Structure.RelMap R ![x, y]),
        T.Model N ∧ ∃ x, β ≤ (hwf.apply x).rank) :
    ∃ (N : Type) (_ : L.Structure N), Nonempty N ∧ T.Model N ∧
      ¬ WellFounded fun x y : N => Structure.RelMap R ![x, y] := by
  sorry

/-! ### Layer 7: Nadel's bound -/

section Padding

open TauCeti

variable {L : FirstOrder.Language.{u, v}} (κ : SymbolCoding L)

/-- §7.4, Check: the codes of `⊤` and `⊥` differ. -/
theorem code_top_ne_code_bot : code κ (⊤ : L.Sentenceω) ≠ code κ (⊥ : L.Sentenceω) := by
  intro h
  rw [BoundedFormulaInf.top_def, BoundedFormulaInf.bot_def] at h
  simp only [code, impCode] at h
  exact absurd (natCode_injective (ZFSet.pair_inj.1 h).1) (by decide)

/-- §7.4, Check: a conjunction padded along a coding that misses an index (Tau Ceti's
`iInfAlong`) has the code of `⊤` among its member codes, so its code differs from that of the
unpadded conjunction of the same family. Whether Tau Ceti's `Encodable.ofCountable` codings miss
an index is a choice nothing relates to `A`. -/
theorem code_iInfAlong_unit_ne :
    code κ (BoundedFormulaInf.iInfAlong (IndexCoding.ofEncodable Unit)
        (fun _ => (⊥ : L.Sentenceω))) ≠
      code κ (BoundedFormulaInf.iInf fun _ : ℕ => (⊥ : L.Sentenceω)) := by
  intro h
  rw [BoundedFormulaInf.iInfAlong_def] at h
  simp only [code, iInfCode] at h
  have h2 := (ZFSet.pair_inj.1 h).2
  have hmem : code κ (⊤ : L.Sentenceω) ∈
      ZFSet.range fun k => code κ ((IndexCoding.ofEncodable Unit).pad ⊤
        (fun _ => (⊥ : L.Sentenceω)) k) := by
    refine ZFSet.mem_range.2 ⟨1, ?_⟩
    rw [IndexCoding.pad_of_decode_none _ (by simp [Encodable.decode_unit_succ])]
  rw [h2, ZFSet.mem_range] at hmem
  obtain ⟨_, hk⟩ := hmem
  exact code_top_ne_code_bot κ hk.symm

end Padding


section Nadel

variable {L : FirstOrder.Language.{0, 0}} [L.IsRelational] (κ : SymbolCoding L)
  {M : Type} [L.Structure M]

/-- §7.1: the code of a finite tuple of sets: the graph `{(i, x i)}`. -/
noncomputable def tupleCode {l : ℕ} (x : Fin l → ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.range fun i : Fin l => pair (natCode i) (x i)

/-- §7.1: the code of a relational structure under an injective labelling `e` of its elements by
sets: the set of labels, and for each relation symbol its code with the set of codes of the tuples
in the relation. -/
noncomputable def structCode (e : M → ZFSet.{0}) : ZFSet.{0} :=
  pair (ZFSet.range e) (ZFSet.range fun p : Σ l, L.Relations l =>
    pair (κ.relCode p)
      (ZFSet.range fun x : {x : Fin p.1 → M // Structure.RelMap p.2 x} => tupleCode (e ∘ x.1)))

/-- §7.2: **Nadel's tuple form** (Barwise §VII.7; Nadel 1974). In a countable structure coded in
an admissible set `A`, tuples that are back-and-forth equivalent at every level below the ordinal
of `A` are automorphic. -/
theorem exists_equiv_of_bfEquiv {A : ZFSet.{0}} (hA : IsAdmissible A)
    [Countable M] (e : M → ZFSet.{0}) (he : Function.Injective e) (hM : structCode κ e ∈ A)
    {n : ℕ} {a b : Fin n → M}
    (h : ∀ β < ordinalOf A, TauCeti.BFEquiv (L := L) β n a b) :
    ∃ σ : M ≃[L] M, σ ∘ a = b := by
  sorry

/-- §7.3: **Nadel's bound** in Tau Ceti's rank convention: a countable structure coded in an
admissible set `A` has internal Scott rank at most `ordinalOf A + 1`. For `A = L ω₁ᶜᵏ` this is the
effective bound of HigherRecursionTheory §9.4. -/
theorem internalScottRank_le_ordinalOf {A : ZFSet.{0}} (hA : IsAdmissible A)
    [Countable M] (e : M → ZFSet.{0}) (he : Function.Injective e) (hM : structCode κ e ∈ A) :
    TauCeti.internalScottRank (L := L) M ≤ ordinalOf A + 1 := by
  sorry

/-- §7.4: **Scott sentences in `L_A`**. If `ω ∈ A`, the language is admissible on `A`, and the
internal Scott rank of a countable structure coded in `A` is below the ordinal of `A`, then the
structure has a Scott sentence whose code lies in `A`: the codes of the Scott formulas at levels
below `o(A)` are given by `Σ` recursion in `A`, with conjunctions over all tuples coded by sets
(Montalbán, Theorem VI.15, for `A = L ω₁ᶜᵏ`). The sentence is not Tau Ceti's `scottSentence`,
whose padded conjunctions record arbitrary enumerations (`code_iInfAlong_unit_ne`); it is
equivalent to it, by `realize_scottSentence_iff`. Without `IsAdmissibleLanguage` the code of the
structure does not determine the arities of empty relations, which the atomic diagrams record. -/
theorem exists_scottSentence_code_mem {A : ZFSet.{0}} (hA : IsAdmissible A)
    (hL : IsAdmissibleLanguage A κ) (hω : (Ordinal.omega0 : Ordinal.{0}).toZFSet ∈ A)
    [Countable M] [Countable (Σ k, L.Relations k)] (e : M → ZFSet.{0}) (he : Function.Injective e)
    (hM : structCode κ e ∈ A) (hr : TauCeti.internalScottRank (L := L) M < ordinalOf A) :
    ∃ σ : L.Sentenceω, code κ σ ∈ A ∧ ∀ (N : Type) [L.Structure N] [Countable N],
      SentenceInf.Realize σ N ↔ Nonempty (M ≃[L] N) := by
  sorry

end Nadel

end TauCetiRoadmap.AdmissibleSets
