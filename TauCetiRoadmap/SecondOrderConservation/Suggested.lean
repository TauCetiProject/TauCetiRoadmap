module

public import Mathlib
public import TauCeti.SecondOrderArithmetic.Subsystems.Basic

/-!
# Nonstandard models and conservation in second-order arithmetic: target signatures

`README.md` is the definitive specification. All declarations here are scoped inside
`namespace TauCetiRoadmap.SecondOrderConservation` so future `TauCeti` pin bumps cannot introduce
duplicate-declaration collisions. The intended implementation namespaces are:

* `FirstOrder.Language.arith` (for `arith`, moving the primary definition of `{0, 1, +, ·, <}` to
  `TauCeti/ModelTheory/Arithmetic/Language.lean` with `L2` re-exported as an `abbrev`);
* `FirstOrder.Arithmetic` (for `Arithmetic.*`: first-order arithmetic fragments—with primary
  `BasicAxiom` / `basicAxioms` in `TauCeti/ModelTheory/Arithmetic/BasicAxioms.lean` and
  `TauCeti.SecondOrderArithmetic.basicAxioms` defined via `toSecondOrder`—cuts, Kirby–Paris
  strictness, and `PRA` with semiregular cuts);
* `TauCeti.SecondOrder` / `TauCeti.SecondOrderArithmetic` (for `IsPi11`, `IsSigma11`,
  `models_sigma0kInd_of_models_sigma0kBound_succ`, overspill/underspill, ω-submodels,
  conservativity, `modelExtension`, first-order parts of `RCA₀`/`ACA₀`/`WKL₀`, Harrington, Hájek,
  and Friedman's `Π⁰₂`-conservation theorem).

## Pin note

At the pinned `TauCeti` revision `cfcbe3fbcc2f79cbc65825f61a23f7f969c61212`:

* `arith` aliases `TauCeti.SecondOrderArithmetic.L2`.
* `Arithmetic.basicAxioms` is written out directly here rather than moving
  `TauCeti.SecondOrderArithmetic.basicAxioms` into `BasicAxioms.lean`.
* `WKL0` (`SecondOrderArithmetic §2.6`) is not present at this pin, so Harrington's, Hájek's, and
  Friedman's theorems are stated here using the equivalent theory `RCA0 ∪ sigma01Sep`
  (`SecondOrderArithmetic §3.4`). `README.md` specifies `WKL0`.
* `ForcingNotion` (`README.md §2.1`) is omitted here because `L2.IsBinarySeqCode` and
  `L2.IsSeqPrefix` (`SecondOrderArithmetic §2.3`) are not present at this pin; `README.md §2.1`
  gives its full `[Preorder P]` specification without unconstrained `Prop`-typed fields.

All definitions have real bodies; `sorry` appears only in target theorems.
-/

public section

universe w

namespace TauCetiRoadmap.SecondOrderConservation

open FirstOrder.Language TauCeti.SecondOrder TauCeti.SecondOrderArithmetic
open scoped FirstOrder TauCeti.SecondOrder

/-- The first-order language of arithmetic `{0, 1, +, ·, <}` (intended implementation:
`FirstOrder.Language.arith` in `TauCeti/ModelTheory/Arithmetic/Language.lean`, with `L2`
re-exported as an `abbrev`). -/
abbrev arith : FirstOrder.Language.{0, 0} :=
  TauCeti.SecondOrderArithmetic.L2

section AnalyticalHierarchy

variable {α : Type*} {β : Type*}

/-- `Π¹₁` formulas of `L₂`: a block of universal set quantifiers over an arithmetical matrix
[DM, Def. 5.2.5]. -/
inductive IsPi11 : {n s : ℕ} → TauCeti.SecondOrder.BoundedFormula L2 α β n s → Prop
  | arith {n s : ℕ} {φ : TauCeti.SecondOrder.BoundedFormula L2 α β n s} :
      φ.IsArithmetical → IsPi11 φ
  | allS {n s : ℕ} {φ : TauCeti.SecondOrder.BoundedFormula L2 α β n (s + 1)} :
      IsPi11 φ → IsPi11 (∀ˢ φ)

/-- `Σ¹₁` formulas of `L₂`: a block of existential set quantifiers over an arithmetical matrix
[DM, Def. 5.2.5]. -/
inductive IsSigma11 : {n s : ℕ} → TauCeti.SecondOrder.BoundedFormula L2 α β n s → Prop
  | arith {n s : ℕ} {φ : TauCeti.SecondOrder.BoundedFormula L2 α β n s} :
      φ.IsArithmetical → IsSigma11 φ
  | exS {n s : ℕ} {φ : TauCeti.SecondOrder.BoundedFormula L2 α β n (s + 1)} :
      IsSigma11 φ → IsSigma11 (∃ˢ φ)

end AnalyticalHierarchy

/-! ## Layer 0 & Layer 3: First-order arithmetic and `PRA` -/

namespace Arithmetic

/-- Atomic strict inequality `t₁ < t₂` as a first-order `arith` bounded formula. -/
private def ltBF {α : Type*} {n : ℕ} (t₁ t₂ : arith.Term (α ⊕ Fin n)) :
    arith.BoundedFormula α n :=
  .rel L2.ltRel ![t₁, t₂]

/-- Bounded universal quantifier `(∀ x < t) φ` as a first-order `arith` bounded formula. -/
private def allLtBF {α : Type*} {n : ℕ} (t : arith.Term (α ⊕ Fin n))
    (φ : arith.BoundedFormula α (n + 1)) : arith.BoundedFormula α n :=
  .all (ltBF (&(Fin.last n)) (t.liftAt 1 n) ⟹ φ)

/-- Bounded existential quantifier `(∃ x < t) φ` as a first-order `arith` bounded formula. -/
private def exLtBF {α : Type*} {n : ℕ} (t : arith.Term (α ⊕ Fin n))
    (φ : arith.BoundedFormula α (n + 1)) : arith.BoundedFormula α n :=
  ∼(allLtBF t (∼φ))

/-- The eight basic axioms of arithmetic [S, I.2.4(i)] as a first-order `arith`-theory. -/
def basicAxioms : arith.Theory :=
  { (∼((&0 + 1 : arith.Term (Empty ⊕ Fin 1)) =' 0) :
      arith.BoundedFormula Empty 1).alls,
    ((((&0 + 1 : arith.Term (Empty ⊕ Fin 2)) =' (&1 + 1)) ⟹ (&0 =' &1)) :
      arith.BoundedFormula Empty 2).alls,
    (((&0 + 0 : arith.Term (Empty ⊕ Fin 1)) =' &0) :
      arith.BoundedFormula Empty 1).alls,
    (((&0 + (&1 + 1) : arith.Term (Empty ⊕ Fin 2)) =' ((&0 + &1) + 1)) :
      arith.BoundedFormula Empty 2).alls,
    (((&0 * 0 : arith.Term (Empty ⊕ Fin 1)) =' 0) :
      arith.BoundedFormula Empty 1).alls,
    (((&0 * (&1 + 1) : arith.Term (Empty ⊕ Fin 2)) =' ((&0 * &1) + &0)) :
      arith.BoundedFormula Empty 2).alls,
    (∼(ltBF (&0) 0) : arith.BoundedFormula Empty 1).alls,
    ((ltBF (&0) (&1 + 1) ⇔ (ltBF (&0) (&1) ⊔ (&0 =' &1))) :
      arith.BoundedFormula Empty 2).alls }

/-- First-order induction instance `(φ(p̄, 0) ∧ ∀ x, φ(p̄, x) → φ(p̄, x + 1)) → ∀ x, φ(p̄, x)`,
universally closed over the `n` parameters `p̄`. -/
def indInstance {n : ℕ} (φ : arith.Formula (Fin (n + 1))) : arith.Sentence :=
  let φ0 : arith.Formula (Fin n) :=
    φ.subst (Fin.snoc (fun i : Fin n => Term.var i) (0 : arith.Term (Fin n)))
  let φSucc : arith.Formula (Fin (n + 1)) :=
    φ.subst (Fin.snoc (fun i : Fin n => Term.var i.castSucc)
      ((Term.var (Fin.last n) + 1 : arith.Term (Fin (n + 1)))))
  let bindLast : Fin (n + 1) → Fin n ⊕ Fin 1 :=
    Fin.snoc (fun i : Fin n => Sum.inl i) (Sum.inr 0)
  let φ1 : arith.BoundedFormula (Fin n) 1 :=
    FirstOrder.Language.BoundedFormula.relabel bindLast φ
  let φSucc1 : arith.BoundedFormula (Fin n) 1 :=
    FirstOrder.Language.BoundedFormula.relabel bindLast φSucc
  (FirstOrder.Language.BoundedFormula.relabel (Sum.inr : Fin n → Empty ⊕ Fin n)
    ((φ0 ⊓ .all (φ1 ⟹ φSucc1)) ⟹ .all φ1)).alls

/-- First-order `Σ⁰ₖ` induction scheme over `arith` [S, Def. IX.1.9]. -/
def sigma0kInd (k : ℕ) : arith.Theory :=
  {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 1))),
    (φ.toSecondOrder (β := Empty) (s := 0)).IsSigma0 k ∧ σ = indInstance φ}

/-- First-order `Π⁰ₖ` induction scheme over `arith`. -/
def pi0kInd (k : ℕ) : arith.Theory :=
  {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 1))),
    (φ.toSecondOrder (β := Empty) (s := 0)).IsPi0 k ∧ σ = indInstance φ}

/-- First-order bounding instance
`∀ z, (∀ x < z, ∃ y, φ(p̄, x, y)) → ∃ w, ∀ x < z, ∃ y < w, φ(p̄, x, y)` [DM, Def. 6.1.1]. -/
def boundInstance {n : ℕ} (φ : arith.Formula (Fin (n + 2))) : arith.Sentence :=
  let φAnt : arith.BoundedFormula (Fin n) 3 :=
    FirstOrder.Language.BoundedFormula.relabel
      (Fin.snoc (Fin.snoc (fun i : Fin n => Sum.inl i) (Sum.inr 1)) (Sum.inr 2)) φ
  let φCons : arith.BoundedFormula (Fin n) 4 :=
    FirstOrder.Language.BoundedFormula.relabel
      (Fin.snoc (Fin.snoc (fun i : Fin n => Sum.inl i) (Sum.inr 2)) (Sum.inr 3)) φ
  let body : arith.Formula (Fin n) :=
    .all (allLtBF (&(0 : Fin 1)) (.ex φAnt) ⟹
      .ex (allLtBF (&(0 : Fin 2)) (exLtBF (&(1 : Fin 3)) φCons)))
  (FirstOrder.Language.BoundedFormula.relabel (Sum.inr : Fin n → Empty ⊕ Fin n) body).alls

/-- First-order `Σ⁰ₖ` bounding scheme over `arith` [DM, Def. 6.1.1]. -/
def sigma0kBound (k : ℕ) : arith.Theory :=
  {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 2))),
    (φ.toSecondOrder (β := Empty) (s := 0)).IsSigma0 k ∧ σ = boundInstance φ}

/-- First-order `Π⁰ₖ` bounding scheme over `arith`. -/
def pi0kBound (k : ℕ) : arith.Theory :=
  {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 2))),
    (φ.toSecondOrder (β := Empty) (s := 0)).IsPi0 k ∧ σ = boundInstance φ}

/-- First-order least-number instance `(∃ x, φ(p̄, x)) → ∃ x, φ(p̄, x) ∧ ∀ y < x, ¬φ(p̄, y)`
[DM, Def. 6.1.4]. -/
def leastInstance {n : ℕ} (φ : arith.Formula (Fin (n + 1))) : arith.Sentence :=
  let φ1 : arith.BoundedFormula (Fin n) 1 :=
    FirstOrder.Language.BoundedFormula.relabel
      (Fin.snoc (fun i : Fin n => Sum.inl i) (Sum.inr 0)) φ
  let φy : arith.BoundedFormula (Fin n) 2 :=
    FirstOrder.Language.BoundedFormula.relabel
      (Fin.snoc (fun i : Fin n => Sum.inl i) (Sum.inr 1)) φ
  let body : arith.Formula (Fin n) :=
    .ex φ1 ⟹ .ex (φ1 ⊓ allLtBF (&(0 : Fin 1)) (∼φy))
  (FirstOrder.Language.BoundedFormula.relabel (Sum.inr : Fin n → Empty ⊕ Fin n) body).alls

/-- First-order `Σ⁰ₖ` least-number scheme `LΣ⁰ₖ` [DM, Def. 6.1.4]. -/
def sigma0kLeast (k : ℕ) : arith.Theory :=
  {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 1))),
    (φ.toSecondOrder (β := Empty) (s := 0)).IsSigma0 k ∧ σ = leastInstance φ}

/-- First-order `Π⁰ₖ` least-number scheme `LΠ⁰ₖ` [DM, Def. 6.1.4]. -/
def pi0kLeast (k : ℕ) : arith.Theory :=
  {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 1))),
    (φ.toSecondOrder (β := Empty) (s := 0)).IsPi0 k ∧ σ = leastInstance φ}

/-- First-order Peano arithmetic `PA` over `arith`: the basic axioms plus full
first-order induction [S, Def. IX.1.4]. -/
def PA : arith.Theory :=
  basicAxioms ∪ {σ | ∃ (n : ℕ) (φ : arith.Formula (Fin (n + 1))), σ = indInstance φ}

/-- A cut in an `arith`-structure: contains `0`, downward closed under `<`, and closed under
successor [DM, Def. 6.2.1]. -/
def IsCut {N : Type w} [arith.Structure N] (I : Set N) : Prop :=
  L2.zero ∈ I ∧
    (∀ x y : N, x ∈ I → L2.lt y x → y ∈ I) ∧
    (∀ x : N, x ∈ I → L2.add x L2.one ∈ I)

/-- A proper cut in an `arith`-structure: a cut strictly contained in the carrier
[DM, Def. 6.2.1]. -/
def IsProperCut {N : Type w} [arith.Structure N] (I : Set N) : Prop :=
  IsCut I ∧ I ≠ Set.univ

/-- Kirby–Paris separation `IΣ⁰ₙ ⊬ BΣ⁰ₙ₊₁` in first-order arithmetic for all `n : ℕ`
[DM, Thm. 6.3.4]. -/
theorem exists_model_fo_sigma0kInd_not_sigma0kBound_succ (n : ℕ) :
    ∃ (N : Type) (_ : arith.Structure N),
      N ⊨ (basicAxioms ∪ sigma0kInd n) ∧ ¬ (N ⊨ sigma0kBound (n + 1)) := by
  sorry

/-- Kirby–Paris separation `BΣ⁰ₙ ⊬ IΣ⁰ₙ` in first-order arithmetic for all `n ≥ 1`
(proved for `n ≥ 2` via `Kₙ₋₁(M, ·)` [DM, Thm. 6.3.5] and for `n = 1` via a polynomial-closure
cut; strengthened to `PRA` at `n = 1` in `exists_model_PRA_sigma01Bound_not_sigma01Ind`). -/
theorem exists_model_fo_sigma0kBound_not_sigma0kInd {n : ℕ} (hn : 1 ≤ n) :
    ∃ (N : Type) (_ : arith.Structure N),
      N ⊨ (basicAxioms ∪ sigma0kInd 0 ∪ sigma0kBound n) ∧ ¬ (N ⊨ sigma0kInd n) := by
  sorry

/-! ### Layer 3: Primitive recursive arithmetic (`PRA`) and semiregular cuts -/

/-- Primitive recursive function symbols indexed by arity [S, Def. IX.3.1]. -/
inductive PRAFunc : ℕ → Type
  /-- The constant `0` symbol of arity `0`. -/
  | zero : PRAFunc 0
  /-- The unary successor symbol `S`. -/
  | succ : PRAFunc 1
  /-- The `i`-th projection symbol of arity `k`. -/
  | proj (k : ℕ) (i : Fin k) : PRAFunc k
  /-- Composition `g(h₀(x̄), …, h_{m-1}(x̄))`. -/
  | comp {m k : ℕ} (g : PRAFunc m) (hs : Fin m → PRAFunc k) : PRAFunc k
  /-- Primitive recursion with base `f(x̄)` and step `g(x̄, y, h(x̄, y))`. -/
  | primrec {k : ℕ} (f : PRAFunc k) (g : PRAFunc (k + 2)) : PRAFunc (k + 1)

namespace PRAFunc

/-- The constant-zero function symbol of arity `k`. -/
def constZero (k : ℕ) : PRAFunc k :=
  .comp .zero Fin.elim0

/-- The constant `1 = S(0)` symbol of arity `0`. -/
def one : PRAFunc 0 :=
  .comp .succ ![.zero]

/-- Binary addition defined by primitive recursion on its second argument. -/
def add : PRAFunc 2 :=
  .primrec (.proj 1 0) (.comp .succ ![.proj 3 2])

/-- Binary multiplication defined by primitive recursion on its second argument. -/
def mul : PRAFunc 2 :=
  .primrec (constZero 1) (.comp add ![.proj 3 2, .proj 3 0])

/-- Unary predecessor (`pred 0 = 0`, `pred (y + 1) = y`). -/
def pred : PRAFunc 1 :=
  .primrec .zero (.proj 2 0)

/-- Truncated subtraction (`x ∸ y`). -/
def monus : PRAFunc 2 :=
  .primrec (.proj 1 0) (.comp pred ![.proj 3 2])

/-- Unary base-2 exponentiation (`x ↦ 2^x`). -/
def powTwo : PRAFunc 1 :=
  .primrec one (.comp add ![.proj 2 1, .proj 2 1])

/-- Cardinality counter for a `(k + 1)`-ary PR predicate `R(a, c̄)` over `a < b` (arguments
`(c̄, b)`): exact cardinality when `R` is `{0, 1}`-valued, and an upper bound otherwise. -/
def mCard {k : ℕ} (R : PRAFunc (k + 1)) : PRAFunc (k + 1) :=
  .primrec (constZero k) <|
    .comp add ![.proj (k + 2) (Fin.last (k + 1)),
      .comp R (Fin.cons (.proj (k + 2) (Fin.last k).castSucc)
        (fun i => .proj (k + 2) i.castSucc.castSucc))]

end PRAFunc

/-- The first-order language of primitive recursive arithmetic (equality only) [S, Def. IX.3.1]. -/
@[expose] def PRALang : FirstOrder.Language.{0, 0} where
  Functions := PRAFunc
  Relations := fun _ => PEmpty

/-- Helper lifting a `PRAFunc k` applied to term arguments into a `PRALang.Term`. -/
private def praApp {α : Type*} {k : ℕ} (f : PRAFunc k) (ts : Fin k → PRALang.Term α) :
    PRALang.Term α :=
  .func f ts

/-- Quantifier-free induction instance `(φ(p̄, 0) ∧ ∀ x, φ(p̄, x) → φ(p̄, S x)) → ∀ x, φ(p̄, x)`
in `PRALang`, built directly from Mathlib's `Formula.subst` and `BoundedFormula.relabel`. -/
def PRA.indInstance {n : ℕ} (φ : PRALang.Formula (Fin (n + 1))) : PRALang.Sentence :=
  let zeroT : PRALang.Term (Fin n) := praApp .zero Fin.elim0
  let φ0 : PRALang.Formula (Fin n) :=
    φ.subst (Fin.snoc (fun i : Fin n => Term.var i) zeroT)
  let φSucc : PRALang.Formula (Fin (n + 1)) :=
    φ.subst (Fin.snoc (fun i : Fin n => Term.var i.castSucc)
      (praApp .succ ![Term.var (Fin.last n)]))
  let bindLast : Fin (n + 1) → Fin n ⊕ Fin 1 :=
    Fin.snoc (fun i : Fin n => Sum.inl i) (Sum.inr 0)
  let φ1 : PRALang.BoundedFormula (Fin n) 1 :=
    FirstOrder.Language.BoundedFormula.relabel bindLast φ
  let φSucc1 : PRALang.BoundedFormula (Fin n) 1 :=
    FirstOrder.Language.BoundedFormula.relabel bindLast φSucc
  (FirstOrder.Language.BoundedFormula.relabel (Sum.inr : Fin n → Empty ⊕ Fin n)
    ((φ0 ⊓ .all (φ1 ⟹ φSucc1)) ⟹ .all φ1)).alls

/-- The first-order theory `PRA` of primitive recursive arithmetic [S, Def. IX.3.2]:
successor axioms, defining equations for projections, composition, and primitive recursion, and
quantifier-free induction (using Mathlib's `FirstOrder.Language.BoundedFormula.IsQF`). -/
def PRA : PRALang.Theory :=
  let zero0 : PRALang.Term (Empty ⊕ Fin 1) := praApp .zero Fin.elim0
  let succAxioms : PRALang.Theory :=
    { (∼(praApp .succ ![&0] =' zero0) : PRALang.BoundedFormula Empty 1).alls,
      ((praApp .succ ![&0] =' praApp .succ ![&1]) ⟹ (&0 =' &1) :
        PRALang.BoundedFormula Empty 2).alls,
      ((∼(&0 =' zero0)) ⟹ .ex (praApp .succ ![&1] =' &0) :
        PRALang.BoundedFormula Empty 1).alls }
  let projAxioms : PRALang.Theory :=
    {σ | ∃ (k : ℕ) (i : Fin k),
      σ = (praApp (.proj k i) (fun j => &j) =' &i : PRALang.BoundedFormula Empty k).alls}
  let compAxioms : PRALang.Theory :=
    {σ | ∃ (m k : ℕ) (g : PRAFunc m) (hs : Fin m → PRAFunc k),
      σ = (praApp (.comp g hs) (fun j => &j) ='
        praApp g (fun i => praApp (hs i) (fun j => &j)) :
        PRALang.BoundedFormula Empty k).alls}
  let primrecBaseAxioms : PRALang.Theory :=
    {σ | ∃ (k : ℕ) (f : PRAFunc k) (g : PRAFunc (k + 2)),
      let z : PRALang.Term (Empty ⊕ Fin k) := praApp .zero Fin.elim0
      σ = (praApp (.primrec f g) (Fin.snoc (fun i => &i) z) ='
        praApp f (fun i => &i) : PRALang.BoundedFormula Empty k).alls}
  let primrecStepAxioms : PRALang.Theory :=
    {σ | ∃ (k : ℕ) (f : PRAFunc k) (g : PRAFunc (k + 2)),
      let args : Fin (k + 1) → PRALang.Term (Empty ⊕ Fin (k + 1)) := fun i => &i
      let recCall : PRALang.Term (Empty ⊕ Fin (k + 1)) := praApp (.primrec f g) args
      let succArgs : Fin (k + 1) → PRALang.Term (Empty ⊕ Fin (k + 1)) :=
        Fin.snoc (fun i : Fin k => &i.castSucc) (praApp .succ ![&(Fin.last k)])
      σ = (praApp (.primrec f g) succArgs =' praApp g (Fin.snoc args recCall) :
        PRALang.BoundedFormula Empty (k + 1)).alls}
  let qfInd : PRALang.Theory :=
    {σ | ∃ (n : ℕ) (φ : PRALang.Formula (Fin (n + 1))), φ.IsQF ∧ σ = PRA.indInstance φ}
  succAxioms ∪ projAxioms ∪ compAxioms ∪ primrecBaseAxioms ∪ primrecStepAxioms ∪ qfInd

/-- Canonical translation of an `arith`-term into `PRALang` [S, Def. IX.3.4]. -/
def toPRATerm {α : Type*} : arith.Term α → PRALang.Term α
  | .var a => .var a
  | .func .zero _ => .func .zero Fin.elim0
  | .func .one _ => .func .one Fin.elim0
  | .func .add ts => .func .add (fun i => toPRATerm (ts i))
  | .func .mul ts => .func .mul (fun i => toPRATerm (ts i))

/-- Canonical translation of a first-order `arith` bounded formula into `PRALang`, sending
`t₁ < t₂` to `monus(S t₁, t₂) = 0` (equivalent in `PRA` to `t₂ ∸ t₁ ≠ 0`) [cf. S, Def. IX.3.4]. -/
def toPRABoundedFormula {α : Type*} :
    {n : ℕ} → arith.BoundedFormula α n → PRALang.BoundedFormula α n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal (toPRATerm t₁) (toPRATerm t₂)
  | _, .rel .lt ts =>
    .equal (.func .monus ![.func .succ ![toPRATerm (ts 0)], toPRATerm (ts 1)])
      (.func .zero Fin.elim0)
  | _, .imp φ ψ => .imp (toPRABoundedFormula φ) (toPRABoundedFormula ψ)
  | _, .all φ => .all (toPRABoundedFormula φ)

/-- Canonical translation of a first-order `arith`-sentence into `PRALang` [S, Def. IX.3.4]. -/
abbrev toPRASentence (φ : arith.Sentence) : PRALang.Sentence :=
  toPRABoundedFormula φ

namespace PRALang

/-- Strict order `a < b` interpreted in a `PRALang`-structure via `monus(S a, b) = 0`. -/
def lt {M : Type w} [PRALang.Structure M] (a b : M) : Prop :=
  Structure.funMap (L := PRALang) .monus ![Structure.funMap (L := PRALang) .succ ![a], b] =
    Structure.funMap (L := PRALang) .zero Fin.elim0

/-- An `M`-finite subset of a `PRALang`-structure: bounded below `b` and cut out by a
primitive recursive predicate `R(a, c̄) = 1` [S, Def. IX.3.8]. (Over `M ⊨ PRA`, restricting `R`
to be `{0, 1}`-valued yields an equivalent definition via the PR test `eq(R, 1)`.) -/
def IsMFinite {M : Type w} [PRALang.Structure M] (X : Set M) : Prop :=
  ∃ (k : ℕ) (R : PRAFunc (k + 1)) (b : M) (c : Fin k → M),
    ∀ a : M, a ∈ X ↔
      PRALang.lt a b ∧
      Structure.funMap (L := PRALang) R (Fin.cons a c) =
        Structure.funMap (L := PRALang) .one Fin.elim0

/-- A semiregular cut `I` in a `PRALang`-structure `M`: contains `1`, omits some element, is
downward closed under `<`, and for every `M`-finite `X` with `card_M(X) ∈ I`, `X ∩ I` is strictly
bounded in `I` [S, Def. IX.3.10]. (Over `M ⊨ PRA`, restricting `R` to be `{0, 1}`-valued is
equivalent since `mCard R` only overcounts non-`{0, 1}` values, weakening the antecedent.) -/
def IsSemiregularCut {M : Type w} [PRALang.Structure M] (I : Set M) : Prop :=
  Structure.funMap (L := PRALang) .one Fin.elim0 ∈ I ∧
  I ≠ Set.univ ∧
  (∀ x y : M, x ∈ I → PRALang.lt y x → y ∈ I) ∧
  (∀ (k : ℕ) (R : PRAFunc (k + 1)) (b : M) (c : Fin k → M),
    Structure.funMap (L := PRALang) (PRAFunc.mCard R) (Fin.snoc c b) ∈ I →
    ∃ d ∈ I, ∀ a ∈ I,
      PRALang.lt a b →
      Structure.funMap (L := PRALang) R (Fin.cons a c) =
        Structure.funMap (L := PRALang) .one Fin.elim0 →
      PRALang.lt a d)

/-- Dominance `b ≪_M c`: every unary primitive recursive function maps `b` strictly below `c`
[S, Def. IX.3.12]. -/
def MuchLess {M : Type w} [PRALang.Structure M] (b c : M) : Prop :=
  ∀ f : PRAFunc 1, PRALang.lt (Structure.funMap (L := PRALang) f ![b]) c

/-- Canonical `arith`-reduct of a `PRALang`-structure, interpreting `0, 1, +, ·` by the
corresponding `PRAFunc` symbols and `<` by `PRALang.lt` [S, Def. IX.3.4]. -/
@[instance_reducible] def toArithStructure {M : Type w} [PRALang.Structure M] :
    arith.Structure M where
  funMap
    | .zero, _ => Structure.funMap (L := PRALang) .zero Fin.elim0
    | .one, _ => Structure.funMap (L := PRALang) .one Fin.elim0
    | .add, ts => Structure.funMap (L := PRALang) .add ts
    | .mul, ts => Structure.funMap (L := PRALang) .mul ts
  RelMap
    | .lt, ts => PRALang.lt (ts 0) (ts 1)

end PRALang

/-- Existence of semiregular cuts in countable models of `PRA`: if `b ≪_M c`, there is a
semiregular cut `I` with `b ∈ I` and `c ∉ I` [S, Lemma IX.3.13]. -/
theorem exists_semiregularCut {M : Type} [Countable M] [PRALang.Structure M] (hM : M ⊨ PRA)
    {b c : M} (hbc : PRALang.MuchLess b c) :
    ∃ I : Set M, PRALang.IsSemiregularCut I ∧ b ∈ I ∧ c ∉ I := by
  sorry

section PRAReduct

/-- Local instance equipping a `PRALang`-structure with its canonical `arith`-reduct. -/
local instance instArithStructureOfPRALang {M : Type*} [PRALang.Structure M] :
    arith.Structure M :=
  PRALang.toArithStructure

/-- Kirby–Paris separation at `n = 1`: there exists a model of `PRA` whose `arith`-reduct
satisfies `basicAxioms`, `IΣ⁰₀`, and `BΣ⁰₁`, yet fails `IΣ⁰₁`. -/
theorem exists_model_PRA_sigma01Bound_not_sigma01Ind :
    ∃ (M : Type) (_ : PRALang.Structure M),
      M ⊨ PRA ∧
      M ⊨ (basicAxioms ∪ sigma0kInd 0 ∪ sigma0kBound 1) ∧
      ¬ (M ⊨ sigma0kInd 1) := by
  sorry

end PRAReduct

end Arithmetic

/-! ## Layer 0–3: Second-order conservation theorems -/

/-- Over `basicAxioms` and `IΣ⁰₀`, `BΣ⁰ₖ₊₁` implies `IΣ⁰ₖ` [DM, Thm. 6.1.3(3)]. -/
theorem models_sigma0kInd_of_models_sigma0kBound_succ {N : Type w} [L2.Structure N]
    {M : TauCeti.SecondOrder.Model N} (hB : M ⊨ basicAxioms) (hI0 : M ⊨ sigma0kInd 0) {k : ℕ}
    (hBound : M ⊨ sigma0kBound (k + 1)) : M ⊨ sigma0kInd k := by
  sorry

/-- Over `basicAxioms` and `IΣ⁰₀`, `IΣ⁰ₖ` implies `BΣ⁰ₖ` for all `k ≥ 1` [DM, Thm. 6.1.3(2)]. -/
theorem models_sigma0kBound_of_models_sigma0kInd {N : Type w} [L2.Structure N]
    {M : TauCeti.SecondOrder.Model N} (hB : M ⊨ basicAxioms) (hI0 : M ⊨ sigma0kInd 0)
    {k : ℕ} (hk : 1 ≤ k) (hInd : M ⊨ sigma0kInd k) : M ⊨ sigma0kBound k := by
  sorry

/-- Over `basicAxioms` and `IΣ⁰₀`, `Σ⁰ₖ` induction and `Π⁰ₖ` induction are equivalent
[DM, Prop. 6.1.5]. -/
theorem models_sigma0kInd_iff_models_pi0kInd {N : Type w} [L2.Structure N]
    {M : TauCeti.SecondOrder.Model N} (hB : M ⊨ basicAxioms) (hI0 : M ⊨ sigma0kInd 0)
    {k : ℕ} : M ⊨ sigma0kInd k ↔ M ⊨ pi0kInd k := by
  sorry

/-- `Σ⁰ₖ` overspill across a proper cut in a model of `basicAxioms ∪ IΣ⁰ₖ` [DM, Prop. 6.2.2(1)]. -/
theorem overspill_sigma0k {N : Type w} [L2.Structure N] {M : TauCeti.SecondOrder.Model N}
    {k n s : ℕ}
    (hB : M ⊨ basicAxioms) (hI : M ⊨ sigma0kInd k) {I : Set N} (hcut : Arithmetic.IsProperCut I)
    (φ : BareFormula L2 (n + 1) s) (hφ : φ.IsSigma0 k) (ρ : Fin n → N)
    (σ : Fin s → CodedSet M) (h : ∀ a ∈ I, φ.Realize M (Fin.snoc ρ a) σ) :
    ∃ b ∉ I, φ.Realize M (Fin.snoc ρ b) σ := by
  sorry

/-- `Σ⁰ₖ` underspill across a proper cut in a model of `basicAxioms ∪ IΣ⁰ₖ` [DM, Prop. 6.2.2(2)]. -/
theorem underspill_sigma0k {N : Type w} [L2.Structure N] {M : TauCeti.SecondOrder.Model N}
    {k n s : ℕ}
    (hB : M ⊨ basicAxioms) (hI : M ⊨ sigma0kInd k) {I : Set N} (hcut : Arithmetic.IsProperCut I)
    (φ : BareFormula L2 (n + 1) s) (hφ : φ.IsSigma0 k) (ρ : Fin n → N)
    (σ : Fin s → CodedSet M) (h : ∀ b ∉ I, φ.Realize M (Fin.snoc ρ b) σ) :
    ∃ a ∈ I, φ.Realize M (Fin.snoc ρ a) σ := by
  sorry

/-- `M` is an ω-submodel of `M'` when both share the same carrier and `L₂`-structure and
`M.sets ⊆ M'.sets` [S, Def. VII.1.11; DM, Def. 5.1.6(2)]. -/
def IsOmegaSubmodel {N : Type w} (M M' : TauCeti.SecondOrder.Model N) : Prop :=
  M.sets ⊆ M'.sets

/-- Theory `T₂` is `Γ`-conservative over `T₁` for semantic entailment [DM, Def. 5.9.1]. -/
def IsConservative (Γ : Set (TauCeti.SecondOrder.Sentence L2))
    (T₂ T₁ : TauCeti.SecondOrder.Theory L2) : Prop :=
  ∀ φ ∈ Γ, T₂.Entails φ → T₁.Entails φ

/-- Theory `T₂` is `Π¹₁`-conservative over `T₁` [DM, Def. 5.9.1]. -/
def IsPi11Conservative (T₂ T₁ : TauCeti.SecondOrder.Theory L2) : Prop :=
  IsConservative {φ | IsPi11 φ} T₂ T₁

/-- Conservativity is antitone in the sentence class `Γ`. -/
theorem IsConservative.anti {Γ₁ Γ₂ : Set (TauCeti.SecondOrder.Sentence L2)}
    {T₂ T₁ : TauCeti.SecondOrder.Theory L2} (hΓ : Γ₁ ⊆ Γ₂) (h : IsConservative Γ₂ T₂ T₁) :
    IsConservative Γ₁ T₂ T₁ :=
  fun φ hφ => h φ (hΓ hφ)

/-- Conservativity for a fixed sentence class `Γ` is transitive. -/
theorem IsConservative.trans {Γ : Set (TauCeti.SecondOrder.Sentence L2)}
    {T₃ T₂ T₁ : TauCeti.SecondOrder.Theory L2} (h₃₂ : IsConservative Γ T₃ T₂)
    (h₂₁ : IsConservative Γ T₂ T₁) : IsConservative Γ T₃ T₁ :=
  fun φ hφ hT₃ => h₂₁ φ hφ (h₃₂ φ hφ hT₃)

/-- `Π⁰_{k+1}`-conservativity implies `Σ⁰ₖ`-conservativity. -/
theorem IsConservative.sigma0k_of_pi0k_succ {k : ℕ} {T₂ T₁ : TauCeti.SecondOrder.Theory L2}
    (h : IsConservative {φ | φ.IsPi0 (k + 1)} T₂ T₁) :
    IsConservative {φ | φ.IsSigma0 k} T₂ T₁ :=
  fun φ hφ => h φ (TauCeti.SecondOrder.BoundedFormula.IsArithLevel.lift (b := false) hφ)

/-- `Π⁰_{k+1}`-conservativity implies `Π⁰ₖ`-conservativity. -/
theorem IsConservative.pi0k_of_pi0k_succ {k : ℕ} {T₂ T₁ : TauCeti.SecondOrder.Theory L2}
    (h : IsConservative {φ | φ.IsPi0 (k + 1)} T₂ T₁) :
    IsConservative {φ | φ.IsPi0 k} T₂ T₁ :=
  fun φ hφ => h φ hφ.lift_same

/-- `Σ⁰_{k+1}`-conservativity implies `Σ⁰ₖ`-conservativity. -/
theorem IsConservative.sigma0k_of_sigma0k_succ {k : ℕ} {T₂ T₁ : TauCeti.SecondOrder.Theory L2}
    (h : IsConservative {φ | φ.IsSigma0 (k + 1)} T₂ T₁) :
    IsConservative {φ | φ.IsSigma0 k} T₂ T₁ :=
  fun φ hφ => h φ hφ.lift_same

/-- `Σ⁰_{k+1}`-conservativity implies `Π⁰ₖ`-conservativity. -/
theorem IsConservative.pi0k_of_sigma0k_succ {k : ℕ} {T₂ T₁ : TauCeti.SecondOrder.Theory L2}
    (h : IsConservative {φ | φ.IsSigma0 (k + 1)} T₂ T₁) :
    IsConservative {φ | φ.IsPi0 k} T₂ T₁ :=
  fun φ hφ => h φ (TauCeti.SecondOrder.BoundedFormula.IsArithLevel.lift (b := true) hφ)

section StandardModel

open scoped L2

/-- Every theory satisfied by the standard model `(ℕ, {∅})` is automatically `Σ⁰₁`-conservative
over any `T₁ ⊇ basicAxioms ∪ sigma0kInd 0`, by `Σ⁰₁`-completeness of `basicAxioms ∪ IΣ⁰₀`. -/
theorem isSigma01Conservative_of_standardModel
    {T₂ T₁ : TauCeti.SecondOrder.Theory L2} (hB : basicAxioms ∪ sigma0kInd 0 ⊆ T₁)
    (hStd :
      ({ nonempty_carrier := ⟨0⟩
         sets := {∅}
         nonempty_sets := ⟨∅, Set.mem_singleton _⟩ } : TauCeti.SecondOrder.Model ℕ) ⊨ T₂) :
    IsConservative {φ | φ.IsSigma0 1} T₂ T₁ := by
  sorry

/-- `RCA₀` is not `Σ¹₁`-conservative over `basicAxioms ∪ sigma0kInd 1`, witnessed by `(ℕ, {∅})`
falsifying `∃ X, ∀ n, n ∈ X ↔ n = 0`. -/
theorem not_RCA0_isSigma11Conservative_over_sigma01Ind :
    ¬ IsConservative {φ | IsSigma11 φ} RCA0 (basicAxioms ∪ sigma0kInd 1) := by
  sorry

/-- For every `k ≥ 1`, `Σ⁰ₖ`-conservativity does not imply `Π⁰ₖ`-conservativity, even among
consistent extensions of `basicAxioms` satisfied by the standard model `(ℕ, {∅})`. -/
theorem exists_sigma0kConservative_not_pi0kConservative {k : ℕ} (hk : 1 ≤ k) :
    ∃ T₁ T₂ : TauCeti.SecondOrder.Theory L2,
      basicAxioms ⊆ T₁ ∧ T₁ ⊆ T₂ ∧
      ({ nonempty_carrier := ⟨0⟩
         sets := {∅}
         nonempty_sets := ⟨∅, Set.mem_singleton _⟩ } : TauCeti.SecondOrder.Model ℕ) ⊨ T₂ ∧
      IsConservative {φ | φ.IsSigma0 k} T₂ T₁ ∧
      ¬ IsConservative {φ | φ.IsPi0 k} T₂ T₁ := by
  sorry

end StandardModel

/-- One-step model extension `M[G]`: same first-order carrier, with all subsets `Δ⁰₁`-definable
over `M` from number parameters and set parameters in `M.sets ∪ {G}` [DM, Def. 5.9.5]. -/
def modelExtension {N : Type w} [L2.Structure N] (M : TauCeti.SecondOrder.Model N) (G : Set N) :
    TauCeti.SecondOrder.Model N where
  nonempty_carrier := M.nonempty_carrier
  sets :=
    {A : Set N |
      ∃ (n s : ℕ) (φ ψ : BareFormula L2 (n + 1) (s + 1)) (ρ : Fin n → N)
        (σ : Fin s → CodedSet M),
        φ.IsSigma0 1 ∧ ψ.IsPi0 1 ∧
        let M' : TauCeti.SecondOrder.Model N :=
          { nonempty_carrier := M.nonempty_carrier
            sets := insert G M.sets
            nonempty_sets := ⟨G, Set.mem_insert G _⟩ }
        let σ' : Fin (s + 1) → CodedSet M' :=
          Fin.snoc (fun i => ⟨(σ i).carrier, Set.mem_insert_of_mem G (σ i).mem_sets⟩)
            ⟨G, Set.mem_insert G _⟩
        (∀ x : N, φ.Realize M' (Fin.snoc ρ x) σ' ↔ ψ.Realize M' (Fin.snoc ρ x) σ') ∧
        (∀ x : N, x ∈ A ↔ φ.Realize M' (Fin.snoc ρ x) σ')}
  nonempty_sets := by
    refine ⟨∅, 0, 0, ⊥, ⊥, Fin.elim0, Fin.elim0, ?_, ?_, ?_, ?_⟩
    · exact .of_isSigma00 .falsum
    · exact .of_isSigma00 .falsum
    · intro x; simp
    · intro x; simp

/-- Every `L₂`-structure satisfying `basicAxioms ∪ sigma0kInd 1` ω-extends to a model of `RCA₀`
[S, Lemma IX.1.8; DM, Thm. 5.10.1]. -/
theorem exists_omegaExtension_RCA0 {N : Type w} [L2.Structure N] (M : TauCeti.SecondOrder.Model N)
    (hB : M ⊨ basicAxioms) (hI : M ⊨ sigma0kInd 1) :
    ∃ M' : TauCeti.SecondOrder.Model N, IsOmegaSubmodel M M' ∧ M' ⊨ RCA0 := by
  sorry

/-- `RCA₀` is `Π¹₁`-conservative over the second-order theory `basicAxioms ∪ sigma0kInd 1`
(with set parameters) [S, Lemma IX.1.8; DM, Cor. 5.10.2]. -/
theorem RCA0_isPi11Conservative_over_sigma01Ind :
    IsPi11Conservative RCA0 (basicAxioms ∪ sigma0kInd 1) := by
  sorry

/-- The first-order part of `RCA₀` is `Arithmetic.basicAxioms ∪ Arithmetic.sigma0kInd 1`
[S, Cor. IX.1.11]. -/
theorem RCA0_firstOrderPart (φ : arith.Sentence) :
    RCA0.Entails φ.toSecondOrder ↔ (Arithmetic.basicAxioms ∪ Arithmetic.sigma0kInd 1) ⊨ᵇ φ := by
  sorry

/-- Second-order Kirby–Paris separation `RCA₀ + IΣ⁰ₙ ⊬ BΣ⁰ₙ₊₁` for all `n ≥ 1`
[DM, Cor. 6.3.6(1)]. -/
theorem exists_RCA0_model_sigma0kInd_not_sigma0kBound_succ {n : ℕ} (hn : 1 ≤ n) :
    ∃ (N : Type) (_ : L2.Structure N) (M : TauCeti.SecondOrder.Model N),
      M ⊨ RCA0 ∧ M ⊨ sigma0kInd n ∧ ¬ (M ⊨ sigma0kBound (n + 1)) := by
  sorry

/-- Second-order Kirby–Paris separation `RCA₀ + BΣ⁰ₙ ⊬ IΣ⁰ₙ` for all `n ≥ 2`
[DM, Cor. 6.3.6(2)]. -/
theorem exists_RCA0_model_sigma0kBound_not_sigma0kInd {n : ℕ} (hn : 2 ≤ n) :
    ∃ (N : Type) (_ : L2.Structure N) (M : TauCeti.SecondOrder.Model N),
      M ⊨ RCA0 ∧ M ⊨ sigma0kBound n ∧ ¬ (M ⊨ sigma0kInd n) := by
  sorry

/-- Every `L₂`-structure satisfying `basicAxioms` and full arithmetical induction ω-extends to a
model of `ACA₀` [S, Lemma IX.1.3]. -/
theorem exists_omegaExtension_ACA0 {N : Type w} [L2.Structure N] (M : TauCeti.SecondOrder.Model N)
    (hB : M ⊨ basicAxioms) (hI : ∀ k : ℕ, M ⊨ sigma0kInd k) :
    ∃ M' : TauCeti.SecondOrder.Model N, IsOmegaSubmodel M M' ∧ M' ⊨ ACA0 := by
  sorry

/-- The first-order part of `ACA₀` is `Arithmetic.PA` [S, Cor. IX.1.6]. -/
theorem ACA0_firstOrderPart (φ : arith.Sentence) :
    ACA0.Entails φ.toSecondOrder ↔ Arithmetic.PA ⊨ᵇ φ := by
  sorry

/-- `ACA₀` is `Π¹₁`-conservative over `basicAxioms` plus full arithmetical induction
(expressed via prenex `Σ⁰ₖ` induction schemes) [S, Lemma IX.1.3; DM, Thm. 5.10.5]. -/
theorem ACA0_isPi11Conservative_over_arithInd :
    IsPi11Conservative ACA0 (basicAxioms ∪ ⋃ k, sigma0kInd k) := by
  sorry

/-- Every countable model of `RCA₀` ω-extends to a countable model of `WKL₀` (stated here via
the equivalent theory `RCA0 ∪ sigma01Sep`) [S, Thm. IX.2.1]. -/
theorem exists_omegaExtension_WKL0 {N : Type} [Countable N] [L2.Structure N]
    (M : TauCeti.SecondOrder.Model N) (hM : M ⊨ RCA0) (hS : Countable M.sets) :
    ∃ M' : TauCeti.SecondOrder.Model N,
      IsOmegaSubmodel M M' ∧ Countable M'.sets ∧ M' ⊨ (RCA0 ∪ sigma01Sep) := by
  sorry

/-- Harrington's theorem: `WKL₀` (stated via `RCA0 ∪ sigma01Sep`) is `Π¹₁`-conservative over `RCA₀`
[S, Cor. IX.2.6; DM, Thm. 7.7.3]. -/
theorem WKL0_isPi11Conservative_over_RCA0 :
    IsPi11Conservative (RCA0 ∪ sigma01Sep) RCA0 := by
  sorry

/-- `WKL₀` (stated via `RCA0 ∪ sigma01Sep`) is not `Σ¹₁`-conservative over `RCA₀`, witnessed by
a parameter-free `Σ⁰₁`-separation instance for the computably inseparable diagonal fibers
(`ComputabilityTheory §5.1`, via `SecondOrderArithmetic §3.1`'s empty-oracle halting-domain bridge
and `§3.4`) refuted in `REC`. -/
theorem not_WKL0_isSigma11Conservative_over_RCA0 :
    ¬ IsConservative {φ | IsSigma11 φ} (RCA0 ∪ sigma01Sep) RCA0 := by
  sorry

/-- The first-order part of `WKL₀` (stated via `RCA0 ∪ sigma01Sep`) is `IΣ⁰₁` [S, Cor. IX.2.7]. -/
theorem WKL0_firstOrderPart (φ : arith.Sentence) :
    (RCA0 ∪ sigma01Sep).Entails φ.toSecondOrder ↔
      (Arithmetic.basicAxioms ∪ Arithmetic.sigma0kInd 1) ⊨ᵇ φ := by
  sorry

/-- Hájek's theorem: for every `n ≥ 2`, `WKL₀ + BΣ⁰ₙ` (stated via `RCA0 ∪ sigma01Sep`) is
`Π¹₁`-conservative over `RCA₀ + BΣ⁰ₙ` [H, 1993]. -/
theorem WKL0_sigma0kBound_isPi11Conservative {n : ℕ} (hn : 2 ≤ n) :
    IsPi11Conservative (RCA0 ∪ sigma01Sep ∪ sigma0kBound n) (RCA0 ∪ sigma0kBound n) := by
  sorry

/-- Special case of Hájek's theorem: `WKL₀ + BΣ⁰₂` (stated via `RCA0 ∪ sigma01Sep`) is
`Π¹₁`-conservative over `RCA₀ + BΣ⁰₂` [H, 1993]. -/
theorem WKL0_sigma02Bound_isPi11Conservative :
    IsPi11Conservative (RCA0 ∪ sigma01Sep ∪ sigma0kBound 2) (RCA0 ∪ sigma0kBound 2) :=
  WKL0_sigma0kBound_isPi11Conservative (n := 2) (by decide)

/-- Hájek's theorem: for every `n ≥ 1`, `WKL₀ + IΣ⁰ₙ` (stated via `RCA0 ∪ sigma01Sep`) is
`Π¹₁`-conservative over `RCA₀ + IΣ⁰ₙ` [H, 1993; DM, Thms. 7.7.5–7.7.6]. -/
theorem WKL0_sigma0kInd_isPi11Conservative {n : ℕ} (hn : 1 ≤ n) :
    IsPi11Conservative (RCA0 ∪ sigma01Sep ∪ sigma0kInd n) (RCA0 ∪ sigma0kInd n) := by
  sorry

section SemiregularCutModel

/-- Local instance equipping a `PRALang`-structure with its canonical `arith`-reduct. -/
local instance instArithStructureOfPRALang' {M : Type*} [Arithmetic.PRALang.Structure M] :
    arith.Structure M :=
  Arithmetic.PRALang.toArithStructure

/-- If `I` is a semiregular cut in `M ⊨ PRA`, then `(I, Coded_M(I))` (with the restricted
`arith`-reduct of `M`) is a model of `WKL₀` (stated via `RCA0 ∪ sigma01Sep`)
[S, Lemma IX.3.11]. -/
theorem exists_WKL0_model_of_isSemiregularCut {M : Type} [Arithmetic.PRALang.Structure M]
    (hM : M ⊨ Arithmetic.PRA) {I : Set M} (hI : Arithmetic.PRALang.IsSemiregularCut I) :
    ∃ S : arith.Substructure M, (S : Set M) = I ∧
      ∃ A : TauCeti.SecondOrder.Model S,
        (∀ X : Set S, X ∈ A.sets ↔ ∃ Y : Set M, Arithmetic.PRALang.IsMFinite Y ∧
          X = Subtype.val ⁻¹' Y) ∧ A ⊨ (RCA0 ∪ sigma01Sep) := by
  sorry

end SemiregularCutModel

/-- Friedman's (Parsons–Friedman) conservation theorem: every `Π⁰₂` sentence of `arith` entailed
by `WKL₀` (stated via `RCA0 ∪ sigma01Sep`) is entailed by `PRA` under the canonical interpretation
[S, Thm. IX.3.16]. -/
theorem WKL0_isPi02Conservative_over_PRA (φ : arith.Sentence)
    (hφ : (φ.toSecondOrder (β := Empty) (s := 0)).IsPi0 2)
    (h : (RCA0 ∪ sigma01Sep).Entails φ.toSecondOrder) :
    Arithmetic.PRA ⊨ᵇ Arithmetic.toPRASentence φ := by
  sorry

/-- Sharpness of Friedman's theorem: `WKL₀` (stated via `RCA0 ∪ sigma01Sep`) is not
`(Π⁰₂ ∨ Σ⁰₂)`-conservative over `PRA` (and hence neither `Σ⁰₃`-, `Π⁰₃`-, nor `Δ⁰₃`-conservative
over `PRA`). -/
theorem not_WKL0_isPi02OrSigma02Conservative_over_PRA :
    ∃ φ ψ : arith.Sentence,
      (φ.toSecondOrder (β := Empty) (s := 0)).IsPi0 2 ∧
      (ψ.toSecondOrder (β := Empty) (s := 0)).IsSigma0 2 ∧
      (RCA0 ∪ sigma01Sep).Entails (φ ⊔ ψ).toSecondOrder ∧
      ¬ (Arithmetic.PRA ⊨ᵇ Arithmetic.toPRASentence (φ ⊔ ψ)) := by
  sorry

end TauCetiRoadmap.SecondOrderConservation
