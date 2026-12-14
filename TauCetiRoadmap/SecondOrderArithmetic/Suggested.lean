module

public import Mathlib
public import TauCeti.Computability.TuringDegree
public import TauCeti.Computability.Join
public import TauCeti.Computability.Jump.Basic
public import TauCeti.Computability.Jump.Low
public import TauCeti.Computability.SingleOracle.Code

/-!
# Second-order arithmetic and its basic subsystems: target signatures

`README.md` is the definitive specification. This file states suggested signatures for some of its
headline definitions and theorems against the pinned Mathlib and Tau Ceti; it is not an exhaustive
checklist, and discharging every declaration here finishes neither a layer nor the roadmap. Every
definition below has a real body, and `sorry` marks target theorems only.

Monadic second-order syntax (`SecondOrder.BoundedFormula L`, `Formula L`, `BareFormula L`,
`Sentence L`, `Theory L`) and semantics (`SecondOrder.Model N` pairing `N : Type w` with
`sets : Set (Set N)`, with `BoundedFormula.Realize` taking `M : Model N`, `[L.Structure N]`,
and `CodedSet M` valuations directly, plus `BareFormula.Realize` / `Formula.Realize` /
`Sentence.Realize`) are universe-polymorphic over Mathlib's `FirstOrder.Language` (`Term`,
`Structure`), using Mathlib's `FirstOrder` binder prefix `&` (`open scoped FirstOrder`),
second-order scoped notations (`='`, `⟹`, `⇔`, `∼`, `∀ⁿ`, `∃ⁿ`, `∀ˢ`, `∃ˢ`, `⊨`), and `[M ⊨ T]`
(`Theory.Model`), then specialized to the language `L2` of arithmetic (`0, 1, +, ·, <`). Concrete
`ω`-models (`omegaModel`, `stdModel`, `recModel`) live directly in `SecondOrder.Model ℕ`. Internal
sets use `CodedSet M` (`SetLike`), coded reals use `CodedReal M` / `CodedRealSeq M`, and external
`ω`-model notions consume Tau Ceti's computability carriers (`Set.oracle`, `Set.join`, `Set.jump`,
`Set.Low`, `TuringReducible`). Note: Mathlib's `FirstOrder.Language` defines `⊨` unscoped
(disambiguated by LHS type) and `='`, `⟹`, `⇔`, `∼` in `FirstOrder` (disambiguated by formula
type), so `open scoped FirstOrder SecondOrder` works without ambiguity across first-order and
second-order formulas.

References:
- [S] S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Cambridge University Press,
  2009.
- [DM] D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*,
  Springer, 2022.
-/

@[expose] public section

set_option autoImplicit false

universe u v u' v' w u₁ v₁ u₂ v₂

namespace TauCetiRoadmap.SecondOrderArithmetic

section TermHelpers

open FirstOrder.Language

theorem _root_.FirstOrder.Language.Term.realize_liftAt_self {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n k : ℕ} {v : α → N} {xs : Fin (n + k) → N}
    (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt k n).realize (Sum.elim v xs) =
      t.realize (Sum.elim v fun i => xs (i.castAdd k)) := by
  rw [FirstOrder.Language.Term.realize_liftAt]
  congr 1
  ext (a | i)
  · rfl
  · simp

theorem _root_.FirstOrder.Language.Term.realize_liftAt_zero {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n : ℕ} {v : α → N} {xs : Fin n → N}
    (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt 0 n).realize (Sum.elim v xs) = t.realize (Sum.elim v xs) := by
  rw [Term.liftAt, Term.realize_relabel]
  congr 1
  ext (a | i)
  · rfl
  · simp

theorem _root_.FirstOrder.Language.Term.liftAt_add {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {n : ℕ} (k l : ℕ) (t : L.Term (α ⊕ Fin n)) :
    ((t.liftAt k n).liftAt l (n + k)).relabel (Sum.map id (Fin.cast (Nat.add_assoc n k l))) =
      t.liftAt (k + l) n := by
  simp only [Term.liftAt, Term.relabel_relabel]
  congr 1
  ext (a | i)
  · rfl
  · have h1 : (i : ℕ) < n := i.isLt
    have h2 : (i : ℕ) < n + k := Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)
    simp only [Function.comp_apply, Sum.map_inr, h1, ↓reduceIte, Fin.val_castAdd, h2]
    rfl

theorem _root_.FirstOrder.Language.Term.realize_liftAt_one_snoc {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n : ℕ} {v : α → N} {xs : Fin n → N} {x : N}
    (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt 1 n).realize (Sum.elim v (Fin.snoc xs x)) = t.realize (Sum.elim v xs) := by
  have h1 := Term.realize_liftAt_self (k := 1) (v := v) (xs := Fin.snoc xs x) t
  rw [h1]
  congr 1
  ext (a | i)
  · rfl
  · exact Fin.snoc_castSucc (α := fun _ => N) x xs i

theorem _root_.FirstOrder.Language.Term.realize_liftAt_snoc {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n k : ℕ} {v : α → N} {xs : Fin (n + k) → N}
    {x : N} (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt (k + 1) n).realize (Sum.elim v (Fin.snoc xs x)) =
      (t.liftAt k n).realize (Sum.elim v xs) := by
  have h1 := Term.realize_liftAt_self (k := k + 1) (v := v) (xs := Fin.snoc xs x) t
  have h2 := Term.realize_liftAt_self (k := k) (v := v) (xs := xs) t
  rw [h1, h2]
  congr 1
  ext (a | i)
  · rfl
  · exact Fin.snoc_castSucc (α := fun _ => N) x xs (i.castAdd k)

theorem _root_.FirstOrder.Language.Term.realize_liftAt_append {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n k : ℕ} {v : α → N} {xs : Fin n → N}
    {ys : Fin k → N} (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt k n).realize (Sum.elim v (Fin.append xs ys)) = t.realize (Sum.elim v xs) := by
  have h1 := Term.realize_liftAt_self (k := k) (v := v) (xs := Fin.append xs ys) t
  rw [h1]
  congr 1
  ext (a | i)
  · rfl
  · exact Fin.append_left xs ys i

namespace SecondOrder.Term

/-- Lift a term `t : L.Term (α ⊕ Fin n)` past one newly bound variable at the end of the context
(`Term.liftAt 1 n`). -/
def lift1 {L : FirstOrder.Language.{u, v}} {α : Type u'}
    {n : ℕ} (t : L.Term (α ⊕ Fin n)) : L.Term (α ⊕ Fin (n + 1)) :=
  t.liftAt 1 n

theorem lift1_eq_liftAt {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {n : ℕ} (t : L.Term (α ⊕ Fin n)) : lift1 t = t.liftAt 1 n :=
  rfl

/-- Lift a term `t : L.Term (α ⊕ Fin n)` past `k` newly bound variables at the end of the context
via `k` steps of `lift1`. Unlike `Term.liftAt k n`, unfolding `liftEnd` on any numeral reduces
directly to iterated `lift1`, so `realize_lift1_snoc` peels arbitrary quantifier depths in `simp`.
-/
def liftEnd {L : FirstOrder.Language.{u, v}} {α : Type u'}
    {n : ℕ} : (k : ℕ) → L.Term (α ⊕ Fin n) → L.Term (α ⊕ Fin (n + k))
  | 0, t => t
  | k + 1, t => lift1 (liftEnd k t)

theorem liftEnd_eq_liftAt {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {n : ℕ} (k : ℕ) (t : L.Term (α ⊕ Fin n)) :
    liftEnd k t = t.liftAt k n := by
  induction k with
  | zero =>
    dsimp [liftEnd, FirstOrder.Language.Term.liftAt]
    have hg : (Sum.map (id : α → α) fun i : Fin n =>
        if (i : ℕ) < n then i else i.addNat 0) = id := by
      ext (a | i)
      · rfl
      · simp
    rw [hg, FirstOrder.Language.Term.relabel_id]
  | succ k ih =>
    change (liftEnd k t).liftAt 1 (n + k) = t.liftAt (k + 1) n
    rw [ih]
    simp only [FirstOrder.Language.Term.liftAt, FirstOrder.Language.Term.relabel_relabel]
    congr 1
    ext (a | i)
    · rfl
    · have h1 : (i : ℕ) < n := i.isLt
      have h2 : (i : ℕ) < n + k := Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)
      simp only [Function.comp_apply, Sum.map_inr, h1, ↓reduceIte, Fin.val_castAdd, h2]
      rfl

@[simp] theorem realize_lift1_snoc
    {L : FirstOrder.Language.{u, v}} {α : Type u'} {N : Type w} [L.Structure N]
    {n : ℕ} {v : α → N} {xs : Fin n → N} {x : N} (t : L.Term (α ⊕ Fin n)) :
    (lift1 t).realize (Sum.elim v (Fin.snoc xs x)) = t.realize (Sum.elim v xs) :=
  FirstOrder.Language.Term.realize_liftAt_one_snoc t

end SecondOrder.Term

end TermHelpers

/-! ## Layer 0: Monadic second-order logic, L₂ formula hierarchy, RCA₀, and ACA₀ -/

namespace SecondOrder

open FirstOrder.Language
open scoped FirstOrder

/-- Monadic second-order bounded formulas over a first-order language `L`, with free number
variables in `α`, free set variables in `β`, `n` bound number variables (`Fin n`), and `s` bound
set variables (`Fin s`), paralleling `FirstOrder.Language.BoundedFormula` [S, I.2.1]. Quantifier
constructors append the newly bound variable at `Fin.last` (`Fin.snoc`). -/
inductive BoundedFormula (L : FirstOrder.Language.{u, v}) (α : Type u') (β : Type v') :
    ℕ → ℕ → Type max u v u' v'
  | falsum {n s : ℕ} : BoundedFormula L α β n s
  /-- Equality `t₁ =' t₂` between two number terms. -/
  | equal {n s : ℕ} (t₁ t₂ : L.Term (α ⊕ Fin n)) : BoundedFormula L α β n s
  | rel {n s l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
      BoundedFormula L α β n s
  | mem {n s : ℕ} (t : L.Term (α ⊕ Fin n)) (X : β ⊕ Fin s) : BoundedFormula L α β n s
  /-- Material implication `φ ⟹ ψ`. -/
  | imp {n s : ℕ} (φ ψ : BoundedFormula L α β n s) : BoundedFormula L α β n s
  /-- Universal quantification `∀ⁿ φ` over first-order number elements. -/
  | allN {n s : ℕ} (φ : BoundedFormula L α β (n + 1) s) : BoundedFormula L α β n s
  /-- Universal quantification `∀ˢ φ` over second-order set elements. -/
  | allS {n s : ℕ} (φ : BoundedFormula L α β n (s + 1)) : BoundedFormula L α β n s

/-- `Formula L α β` has free variables in `α` and `β` and no bound variables in scope. -/
abbrev Formula (L : FirstOrder.Language.{u, v}) (α : Type u') (β : Type v') :=
  BoundedFormula L α β 0 0

/-- Bare de Bruijn bounded formulas with no free variables, `n` bound number variables, and `s`
bound set variables. -/
abbrev BareFormula (L : FirstOrder.Language.{u, v}) (n s : ℕ) :=
  BoundedFormula L Empty Empty n s

/-- Closed second-order sentences over `L`. -/
abbrev Sentence (L : FirstOrder.Language.{u, v}) :=
  Formula L Empty Empty

/-- A second-order theory is a set of sentences. -/
abbrev Theory (L : FirstOrder.Language.{u, v}) :=
  Set (Sentence L)

/-- Negation `∼φ` as `φ ⟹ ⊥`. -/
@[match_pattern]
protected def BoundedFormula.not {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}
    {n s : ℕ} (φ : BoundedFormula L α β n s) : BoundedFormula L α β n s :=
  .imp φ .falsum

/-- Existential number quantifier `∃ⁿ φ` as `∼∀ⁿ ∼φ`. -/
@[match_pattern]
protected def BoundedFormula.exN {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}
    {n s : ℕ} (φ : BoundedFormula L α β (n + 1) s) : BoundedFormula L α β n s :=
  φ.not.allN.not

/-- Existential set quantifier `∃ˢ φ` as `∼∀ˢ ∼φ`. -/
@[match_pattern]
protected def BoundedFormula.exS {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}
    {n s : ℕ} (φ : BoundedFormula L α β n (s + 1)) : BoundedFormula L α β n s :=
  φ.not.allS.not

instance {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} {n s : ℕ} :
    Inhabited (BoundedFormula L α β n s) :=
  ⟨.falsum⟩

instance {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} {n s : ℕ} :
    Bot (BoundedFormula L α β n s) :=
  ⟨.falsum⟩

instance {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} {n s : ℕ} :
    Top (BoundedFormula L α β n s) :=
  ⟨BoundedFormula.not ⊥⟩

instance {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} {n s : ℕ} :
    Min (BoundedFormula L α β n s) :=
  ⟨fun φ ψ => (φ.imp ψ.not).not⟩

instance {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} {n s : ℕ} :
    Max (BoundedFormula L α β n s) :=
  ⟨fun φ ψ => φ.not.imp ψ⟩

/-- Biconditional `φ ⇔ ψ`. -/
protected def BoundedFormula.iff {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}
    {n s : ℕ} (φ ψ : BoundedFormula L α β n s) : BoundedFormula L α β n s :=
  φ.imp ψ ⊓ ψ.imp φ

/-- Embed a first-order bounded formula into monadic second-order logic. -/
def _root_.FirstOrder.Language.BoundedFormula.toSecondOrder {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {β : Type v'} {n : ℕ} (s : ℕ := 0) :
    L.BoundedFormula α n → BoundedFormula L α β n s
  | .falsum => .falsum
  | .equal t₁ t₂ => .equal t₁ t₂
  | .rel R ts => .rel R ts
  | .imp φ ψ => .imp (φ.toSecondOrder s) (ψ.toSecondOrder s)
  | .all φ => .allN (φ.toSecondOrder s)

/-- Embed a first-order formula into monadic second-order logic (`Formula L α β`). -/
abbrev _root_.FirstOrder.Language.Formula.toSecondOrder {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {β : Type v'} (φ : L.Formula α) : Formula L α β :=
  FirstOrder.Language.BoundedFormula.toSecondOrder 0 φ

/-- Embed a first-order sentence into monadic second-order logic (`Sentence L`). -/
abbrev _root_.FirstOrder.Language.Sentence.toSecondOrder {L : FirstOrder.Language.{u, v}}
    (φ : L.Sentence) : Sentence L :=
  FirstOrder.Language.BoundedFormula.toSecondOrder 0 φ

/-- Embed a first-order theory into monadic second-order logic (`Theory L`). -/
def _root_.FirstOrder.Language.Theory.toSecondOrder {L : FirstOrder.Language.{u, v}}
    (T : L.Theory) : Theory L :=
  FirstOrder.Language.Sentence.toSecondOrder '' T

@[inherit_doc] scoped infixl:88 " =' " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.equal
@[inherit_doc] scoped infixr:62 " ⟹ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.imp
@[inherit_doc] scoped infixl:61 " ⇔ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.iff
@[inherit_doc] scoped prefix:arg "∼" =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.not
@[inherit_doc] scoped prefix:110 "∀ⁿ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.allN
@[inherit_doc] scoped prefix:110 "∃ⁿ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.exN
@[inherit_doc] scoped prefix:110 "∀ˢ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.allS
@[inherit_doc] scoped prefix:110 "∃ˢ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.BoundedFormula.exS

namespace BoundedFormula

variable {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}

/-- Membership `t ∈ X` for a bound set variable `X : Fin s`. -/
def bdMem {n s : ℕ} (t : L.Term (α ⊕ Fin n)) (X : Fin s) : BoundedFormula L α β n s :=
  .mem t (.inr X)

/-- Relabel free number and set variables into free or newly bound variables
(`g : α → γ ⊕ Fin m`, `h : β → δ ⊕ Fin t`), matching
`FirstOrder.Language.BoundedFormula.relabel`. -/
def relabel {γ : Type*} {δ : Type*} {m t : ℕ} (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) :
    {n s : ℕ} → BoundedFormula L α β n s → BoundedFormula L γ δ (m + n) (t + s)
  | _, _, .falsum => .falsum
  | n, _, .equal t₁ t₂ =>
    .equal (t₁.relabel (FirstOrder.Language.BoundedFormula.relabelAux g n))
      (t₂.relabel (FirstOrder.Language.BoundedFormula.relabelAux g n))
  | n, _, .rel R ts =>
    .rel R fun i => (ts i).relabel (FirstOrder.Language.BoundedFormula.relabelAux g n)
  | n, s, .mem u X =>
    .mem (u.relabel (FirstOrder.Language.BoundedFormula.relabelAux g n))
      (FirstOrder.Language.BoundedFormula.relabelAux h s X)
  | _, _, .imp φ ψ => .imp (φ.relabel g h) (ψ.relabel g h)
  | _, _, .allN φ => .allN (φ.relabel g h)
  | _, _, .allS φ => .allS (φ.relabel g h)

@[simp] theorem relabel_falsum {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) :
    (.falsum : BoundedFormula L α β n s).relabel g h = .falsum :=
  rfl

@[simp] theorem relabel_bot {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) :
    (⊥ : BoundedFormula L α β n s).relabel g h = ⊥ :=
  rfl

@[simp] theorem relabel_imp {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ ψ : BoundedFormula L α β n s) :
    (φ ⟹ ψ).relabel g h = (φ.relabel g h) ⟹ (ψ.relabel g h) :=
  rfl

@[simp] theorem relabel_not {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ : BoundedFormula L α β n s) :
    (∼φ).relabel g h = ∼(φ.relabel g h) :=
  rfl

@[simp] theorem relabel_top {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) :
    (⊤ : BoundedFormula L α β n s).relabel g h = ⊤ :=
  rfl

@[simp] theorem relabel_sup {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ ψ : BoundedFormula L α β n s) :
    (φ ⊔ ψ).relabel g h = (φ.relabel g h) ⊔ (ψ.relabel g h) :=
  rfl

@[simp] theorem relabel_inf {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ ψ : BoundedFormula L α β n s) :
    (φ ⊓ ψ).relabel g h = (φ.relabel g h) ⊓ (ψ.relabel g h) :=
  rfl

@[simp] theorem relabel_iff {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ ψ : BoundedFormula L α β n s) :
    (φ ⇔ ψ).relabel g h = ((φ.relabel g h) ⇔ (ψ.relabel g h)) :=
  rfl

@[simp] theorem relabel_allN {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ : BoundedFormula L α β (n + 1) s) :
    (∀ⁿ φ).relabel g h = ∀ⁿ (φ.relabel g h) :=
  rfl

@[simp] theorem relabel_exN {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ : BoundedFormula L α β (n + 1) s) :
    (∃ⁿ φ).relabel g h = ∃ⁿ (φ.relabel g h) :=
  rfl

@[simp] theorem relabel_allS {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ : BoundedFormula L α β n (s + 1)) :
    (∀ˢ φ).relabel g h = ∀ˢ (φ.relabel g h) :=
  rfl

@[simp] theorem relabel_exS {γ : Type*} {δ : Type*} {m t n s : ℕ}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ : BoundedFormula L α β n (s + 1)) :
    (∃ˢ φ).relabel g h = ∃ˢ (φ.relabel g h) :=
  rfl

/-- Unbind the outermost `m` bound number variables and `t` bound set variables into free
variables `Fin m` and `Fin t`, inverse to `BoundedFormula.relabel Sum.inr Sum.inr`. -/
private def unbind {m t : ℕ} :
    {k r n s : ℕ} → (hk : k = m + n) → (hr : r = t + s) →
      BoundedFormula L Empty Empty k r → BoundedFormula L (Fin m) (Fin t) n s
  | _, _, _, _, _, _, .falsum => .falsum
  | _, _, _, _, hk, _, .equal t₁ t₂ =>
    let f := Sum.elim Empty.elim (finSumFinEquiv.symm ∘ Fin.cast hk)
    .equal (t₁.relabel f) (t₂.relabel f)
  | _, _, _, _, hk, _, .rel R ts =>
    let f := Sum.elim Empty.elim (finSumFinEquiv.symm ∘ Fin.cast hk)
    .rel R fun i => (ts i).relabel f
  | _, _, _, _, hk, hr, .mem u X =>
    let f := Sum.elim Empty.elim (finSumFinEquiv.symm ∘ Fin.cast hk)
    let g := Sum.elim Empty.elim (finSumFinEquiv.symm ∘ Fin.cast hr)
    .mem (u.relabel f) (g X)
  | _, _, _, _, hk, hr, .imp φ ψ => .imp (φ.unbind hk hr) (ψ.unbind hk hr)
  | _, _, _, _, hk, hr, .allN φ => .allN (φ.unbind (congrArg (· + 1) hk) hr)
  | _, _, _, _, hk, hr, .allS φ => .allS (φ.unbind hk (congrArg (· + 1) hr))

private theorem unbind_relabel_inr_aux {m : ℕ} :
    ∀ {n : ℕ} (hk : m + n = m + n),
      Sum.elim Empty.elim (finSumFinEquiv.symm ∘ Fin.cast hk) ∘
        FirstOrder.Language.BoundedFormula.relabelAux (Sum.inr : Fin m → Empty ⊕ Fin m) n =
      id := by
  intro n hk
  ext (i | j)
  · simp [FirstOrder.Language.BoundedFormula.relabelAux]
  · simp [FirstOrder.Language.BoundedFormula.relabelAux]

private theorem unbind_relabel_inr {m t n s : ℕ} (hk : m + n = m + n) (hr : t + s = t + s)
    (φ : BoundedFormula L (Fin m) (Fin t) n s) :
    (φ.relabel Sum.inr Sum.inr).unbind hk hr = φ := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    dsimp [unbind, relabel]
    rw [Term.relabel_relabel, unbind_relabel_inr_aux, Term.relabel_id,
      Term.relabel_relabel, unbind_relabel_inr_aux, Term.relabel_id]
  | rel R ts =>
    dsimp [unbind, relabel]
    congr 1
    funext i
    rw [Term.relabel_relabel, unbind_relabel_inr_aux, Term.relabel_id]
  | mem u X =>
    dsimp [unbind, relabel]
    rw [Term.relabel_relabel, unbind_relabel_inr_aux, Term.relabel_id]
    have hX := congrFun (unbind_relabel_inr_aux hr) X
    exact congrArg (BoundedFormula.mem u) hX
  | imp _ _ ihφ ihψ => simp [unbind, relabel, ihφ hk hr, ihψ hk hr]
  | allN _ ih => simp [unbind, relabel, ih (congrArg (· + 1) hk) hr]
  | allS _ ih => simp [unbind, relabel, ih hk (congrArg (· + 1) hr)]

private theorem relabel_inr_unbind_aux {m k n : ℕ} (hk : k = m + n) :
    FirstOrder.Language.BoundedFormula.relabelAux (Sum.inr : Fin m → Empty ⊕ Fin m) n ∘
        Sum.elim Empty.elim (finSumFinEquiv.symm ∘ Fin.cast hk) =
      Sum.map (id : Empty → Empty) (Fin.cast hk) := by
  ext (e | i)
  · exact Empty.elim e
  · simp only [Function.comp_apply, Sum.elim_inr, Sum.map_inr,
      FirstOrder.Language.BoundedFormula.relabelAux]
    rcases hx : (finSumFinEquiv.symm (Fin.cast hk i) : Fin m ⊕ Fin n) with j | j
    · have h' : Fin.cast hk i = finSumFinEquiv (Sum.inl j) := (Equiv.symm_apply_eq _).mp hx
      simp [← h']
    · have h' : Fin.cast hk i = finSumFinEquiv (Sum.inr j) := (Equiv.symm_apply_eq _).mp hx
      simp [← h']

private theorem allN_heq {a₁ a₂ b₁ b₂ : ℕ} (ha : a₁ = a₂) (hb : b₁ = b₂)
    {φ₁ : BoundedFormula L α β (a₁ + 1) b₁} {φ₂ : BoundedFormula L α β (a₂ + 1) b₂}
    (h : φ₁ ≍ φ₂) : BoundedFormula.allN φ₁ ≍ BoundedFormula.allN φ₂ := by
  cases ha
  cases hb
  cases eq_of_heq h
  rfl

private theorem allS_heq {a₁ a₂ b₁ b₂ : ℕ} (ha : a₁ = a₂) (hb : b₁ = b₂)
    {φ₁ : BoundedFormula L α β a₁ (b₁ + 1)} {φ₂ : BoundedFormula L α β a₂ (b₂ + 1)}
    (h : φ₁ ≍ φ₂) : BoundedFormula.allS φ₁ ≍ BoundedFormula.allS φ₂ := by
  cases ha
  cases hb
  cases eq_of_heq h
  rfl

private theorem relabel_inr_unbind_heq {m t k r : ℕ}
    (ψ : BoundedFormula L Empty Empty k r) :
    ∀ {n s : ℕ} (hk : k = m + n) (hr : r = t + s),
      ((ψ.unbind hk hr).relabel (Sum.inr : Fin m → Empty ⊕ Fin m)
        (Sum.inr : Fin t → Empty ⊕ Fin t)) ≍ ψ := by
  induction ψ with
  | falsum =>
    intro n s hk hr
    subst hk
    subst hr
    rfl
  | equal t₁ t₂ =>
    intro n s hk hr
    subst hk
    subst hr
    dsimp [unbind, relabel]
    rw [Term.relabel_relabel, relabel_inr_unbind_aux, Term.relabel_relabel,
      relabel_inr_unbind_aux]
    simp
  | rel R ts =>
    intro n s hk hr
    subst hk
    subst hr
    dsimp [unbind, relabel]
    rw [heq_eq_eq]
    congr 1
    funext i
    rw [Term.relabel_relabel, relabel_inr_unbind_aux]
    simp
  | mem u X =>
    intro n s hk hr
    subst hk
    subst hr
    dsimp [unbind, relabel]
    rw [Term.relabel_relabel, relabel_inr_unbind_aux]
    have hX := congrFun (relabel_inr_unbind_aux (m := t) rfl) X
    simp only [Fin.cast_refl, Sum.map_id_id, Term.relabel_id, heq_eq_eq]
    simpa [Fin.cast_refl] using congrArg (BoundedFormula.mem u) hX
  | imp φ ψ ihφ ihψ =>
    intro n s hk hr
    subst hk
    subst hr
    simp only [unbind, relabel, heq_eq_eq]
    rw [eq_of_heq (ihφ rfl rfl), eq_of_heq (ihψ rfl rfl)]
  | allN _ ih =>
    intro n s hk hr
    exact allN_heq hk.symm hr.symm (ih (n := n + 1) (s := s) (congrArg (· + 1) hk) hr)
  | allS _ ih =>
    intro n s hk hr
    exact allS_heq hk.symm hr.symm (ih (n := n) (s := s + 1) hk (congrArg (· + 1) hr))

private theorem relabel_inr_unbind {m t n s : ℕ} (hk : m + n = m + n) (hr : t + s = t + s)
    (ψ : BoundedFormula L Empty Empty (m + n) (t + s)) :
    (ψ.unbind hk hr).relabel Sum.inr Sum.inr = ψ :=
  eq_of_heq (relabel_inr_unbind_heq ψ hk hr)

/-- Substitute terms for free number variables, matching `FirstOrder.Language.BoundedFormula.subst`.
-/
def subst {γ : Type*} :
    {n s : ℕ} → BoundedFormula L α β n s → (α → L.Term γ) → BoundedFormula L γ β n s
  | _, _, .falsum, _ => .falsum
  | _, _, .equal t₁ t₂, tf =>
    .equal (t₁.subst (Sum.elim (fun a => (tf a).relabel Sum.inl) (Term.var ∘ Sum.inr)))
      (t₂.subst (Sum.elim (fun a => (tf a).relabel Sum.inl) (Term.var ∘ Sum.inr)))
  | _, _, .rel R ts, tf =>
    .rel R fun i => (ts i).subst (Sum.elim (fun a => (tf a).relabel Sum.inl) (Term.var ∘ Sum.inr))
  | _, _, .mem t X, tf =>
    .mem (t.subst (Sum.elim (fun a => (tf a).relabel Sum.inl) (Term.var ∘ Sum.inr))) X
  | _, _, .imp φ ψ, tf => .imp (φ.subst tf) (ψ.subst tf)
  | _, _, .allN φ, tf => .allN (φ.subst tf)
  | _, _, .allS φ, tf => .allS (φ.subst tf)

/-- Simultaneous substitution on bound number variables via Mathlib's `Term.subst`. -/
def substBoundN {m n s : ℕ} (σ : Fin m → L.Term (α ⊕ Fin n)) :
    BoundedFormula L α β m s → BoundedFormula L α β n s
  | .falsum => .falsum
  | .equal t₁ t₂ =>
    .equal (t₁.subst (Sum.elim (.var ∘ .inl) σ)) (t₂.subst (Sum.elim (.var ∘ .inl) σ))
  | .rel R ts => .rel R fun i => (ts i).subst (Sum.elim (.var ∘ .inl) σ)
  | .mem t X => .mem (t.subst (Sum.elim (.var ∘ .inl) σ)) X
  | .imp φ ψ => .imp (φ.substBoundN σ) (ψ.substBoundN σ)
  | .allN φ =>
    .allN (φ.substBoundN
      (Fin.snoc (fun i => (σ i).relabel (Sum.map id Fin.castSucc)) (&(Fin.last n))))
  | .allS φ => .allS (φ.substBoundN σ)

/-- Substitute `t` for the most recently bound number variable (`Fin.last n`). -/
def substLast {n s : ℕ} (t : L.Term (α ⊕ Fin n)) (φ : BoundedFormula L α β (n + 1) s) :
    BoundedFormula L α β n s :=
  φ.substBoundN (Fin.snoc (fun i => &i) t)

/-- Embed `0..n-1` into `Fin (n + 1)` via `Fin.castSucc` while substituting `t` for `Fin.last n`.
-/
def substLastShift {n s : ℕ} (t : L.Term (α ⊕ Fin (n + 1)))
    (φ : BoundedFormula L α β (n + 1) s) : BoundedFormula L α β (n + 1) s :=
  φ.substBoundN (Fin.snoc (fun i => &(i.castSucc)) t)

/-- Simultaneous renaming of bound number variables via Mathlib's `Term.relabel`. -/
def renameN {m n s : ℕ} (ρ : Fin m → Fin n) :
    BoundedFormula L α β m s → BoundedFormula L α β n s
  | .falsum => .falsum
  | .equal t₁ t₂ => .equal (t₁.relabel (Sum.map id ρ)) (t₂.relabel (Sum.map id ρ))
  | .rel R ts => .rel R fun i => (ts i).relabel (Sum.map id ρ)
  | .mem t X => .mem (t.relabel (Sum.map id ρ)) X
  | .imp φ ψ => .imp (φ.renameN ρ) (ψ.renameN ρ)
  | .allN φ => .allN (φ.renameN (Fin.snoc (fun i => (ρ i).castSucc) (Fin.last n)))
  | .allS φ => .allS (φ.renameN ρ)

/-- Simultaneous renaming of bound set variables. -/
def renameS {n s s' : ℕ} (τ : Fin s → Fin s') :
    BoundedFormula L α β n s → BoundedFormula L α β n s'
  | .falsum => .falsum
  | .equal t₁ t₂ => .equal t₁ t₂
  | .rel R ts => .rel R ts
  | .mem t (.inl Y) => .mem t (.inl Y)
  | .mem t (.inr X) => .mem t (.inr (τ X))
  | .imp φ ψ => .imp (φ.renameS τ) (ψ.renameS τ)
  | .allN φ => .allN (φ.renameS τ)
  | .allS φ => .allS (φ.renameS (Fin.snoc (fun i => (τ i).castSucc) (Fin.last s')))

/-- Weaken a bounded formula to larger bound-variable contexts `m ≤ n` and `s ≤ s'`. -/
def castLE {m n s s' : ℕ} (hn : m ≤ n) (hs : s ≤ s')
    (φ : BoundedFormula L α β m s) : BoundedFormula L α β n s' :=
  (φ.renameN (Fin.castLE hn)).renameS (Fin.castLE hs)

/-- Shift outer bound number variables `≥ m` up by `n'`, leaving indices `< m` fixed. -/
def liftAt (n' m : ℕ) {n s : ℕ} (φ : BoundedFormula L α β n s) :
    BoundedFormula L α β (n + n') s :=
  φ.renameN fun i => if ↑i < m then Fin.castAdd n' i else i.addNat n'

/-- Shift bound set variables up so the outer binder (`Fin.last s`) is left unused. -/
def liftS {n s : ℕ} (φ : BoundedFormula L α β n s) : BoundedFormula L α β n (s + 1) :=
  φ.renameS Fin.castSucc

/-- Map a second-order bounded formula along a language homomorphism `L →ᴸ L'`. -/
def _root_.FirstOrder.Language.LHom.onSecondOrder
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    (f : L →ᴸ L') {α : Type u'} {β : Type v'} :
    {n s : ℕ} → BoundedFormula L α β n s → BoundedFormula L' α β n s
  | _, _, .falsum => .falsum
  | _, _, .equal t₁ t₂ => .equal (f.onTerm t₁) (f.onTerm t₂)
  | _, _, .rel R ts => .rel (f.onRelation R) fun i => f.onTerm (ts i)
  | _, _, .mem t X => .mem (f.onTerm t) X
  | _, _, .imp φ ψ => .imp (f.onSecondOrder φ) (f.onSecondOrder ψ)
  | _, _, .allN φ => .allN (f.onSecondOrder φ)
  | _, _, .allS φ => .allS (f.onSecondOrder φ)

/-- Push a second-order theory forward along a language homomorphism `L →ᴸ L'`. -/
def _root_.FirstOrder.Language.LHom.onSecondOrderTheory
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    (f : L →ᴸ L') (T : Theory L) : Theory L' :=
  f.onSecondOrder '' T

@[simp] theorem _root_.FirstOrder.Language.LHom.id_onSecondOrder
    {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} {n s : ℕ}
    (φ : BoundedFormula L α β n s) :
    (LHom.id L).onSecondOrder φ = φ := by
  induction φ <;> simp [LHom.onSecondOrder, *]

@[simp] theorem _root_.FirstOrder.Language.LHom.id_onSecondOrderTheory
    {L : FirstOrder.Language.{u, v}} (T : Theory L) :
    (LHom.id L).onSecondOrderTheory T = T := by
  ext φ
  simp [LHom.onSecondOrderTheory]

@[simp] theorem _root_.FirstOrder.Language.LHom.comp_onSecondOrder
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    {L'' : FirstOrder.Language.{u₂, v₂}} (g : L' →ᴸ L'') (f : L →ᴸ L')
    {α : Type u'} {β : Type v'} {n s : ℕ} (φ : BoundedFormula L α β n s) :
    (g.comp f).onSecondOrder φ = g.onSecondOrder (f.onSecondOrder φ) := by
  induction φ <;> simp [LHom.onSecondOrder, LHom.comp_onTerm, LHom.comp_onRelation, *]

@[simp] theorem _root_.FirstOrder.Language.LHom.comp_onSecondOrderTheory
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    {L'' : FirstOrder.Language.{u₂, v₂}} (g : L' →ᴸ L'') (f : L →ᴸ L') (T : Theory L) :
    (g.comp f).onSecondOrderTheory T = g.onSecondOrderTheory (f.onSecondOrderTheory T) := by
  ext φ
  simp [LHom.onSecondOrderTheory]

/-- Universally close all `n` bound number variables. -/
def allsN : {n s : ℕ} → BoundedFormula L α β n s → BoundedFormula L α β 0 s
  | 0, _, φ => φ
  | _ + 1, _, φ => allsN (.allN φ)

/-- Universally close all `s` bound set variables. -/
def allsS : {n s : ℕ} → BoundedFormula L α β n s → BoundedFormula L α β n 0
  | _, 0, φ => φ
  | _, _ + 1, φ => allsS (.allS φ)

/-- Universal closure of all bound number and set variables. -/
def alls {n s : ℕ} (φ : BoundedFormula L α β n s) : Formula L α β :=
  allsS (allsN φ)

/-- Existentially close all `n` bound number variables. -/
def exsN : {n s : ℕ} → BoundedFormula L α β n s → BoundedFormula L α β 0 s
  | 0, _, φ => φ
  | _ + 1, _, φ => exsN (.exN φ)

/-- Existentially close all `s` bound set variables. -/
def exsS : {n s : ℕ} → BoundedFormula L α β n s → BoundedFormula L α β n 0
  | _, 0, φ => φ
  | _, _ + 1, φ => exsS (.exS φ)

/-- Existential closure of all bound number and set variables. -/
def exs {n s : ℕ} (φ : BoundedFormula L α β n s) : Formula L α β :=
  exsS (exsN φ)

end BoundedFormula

/-- Extensional second-order domain pairing a nonempty carrier `N : Type w` with a nonempty
collection `sets : Set (Set N)` [S, I.2.2]. -/
@[ext]
structure Model (N : Type w) where
  /-- The collection of coded subsets of `N` in this model. -/
  sets : Set (Set N)
  nonempty_carrier : Nonempty N := by infer_instance
  nonempty_sets : sets.Nonempty

/-- Wrapper for an internal set `X ∈ M.sets` of a second-order model `M`, providing `SetLike`
membership (`x ∈ X`) and extensionality without ambient-subset leakage. -/
structure CodedSet {N : Type w} (M : Model N) where
  /-- The underlying subset of `N` represented by this internal set. -/
  carrier : Set N
  mem_sets : carrier ∈ M.sets

instance {N : Type w} {M : Model N} : Nonempty (CodedSet M) :=
  let ⟨s, hs⟩ := M.nonempty_sets
  ⟨⟨s, hs⟩⟩

instance {N : Type w} {M : Model N} : SetLike (CodedSet M) N where
  coe X := X.carrier
  coe_injective X Y h := by
    cases X
    cases Y
    simp only [CodedSet.mk.injEq]
    exact h

namespace CodedSet

variable {N : Type w} {M : Model N}

@[ext] theorem ext {X Y : CodedSet M} (h : ∀ x : N, x ∈ X ↔ x ∈ Y) : X = Y :=
  SetLike.ext h

@[simp] theorem mem_mk {s : Set N} {h : s ∈ M.sets} {x : N} :
    x ∈ (⟨s, h⟩ : CodedSet M) ↔ x ∈ s :=
  Iff.rfl

@[simp] theorem coe_mk (s : Set N) (h : s ∈ M.sets) :
    ((⟨s, h⟩ : CodedSet M) : Set N) = s :=
  rfl

theorem mem_carrier {X : CodedSet M} {x : N} :
    x ∈ X.carrier ↔ x ∈ X :=
  Iff.rfl

@[simp] theorem coe_mem_sets {X : CodedSet M} : (X : Set N) ∈ M.sets :=
  X.mem_sets

@[simp] theorem carrier_eq_coe (X : CodedSet M) : X.carrier = (X : Set N) :=
  rfl

/-- Equivalence between `CodedSet M` and subtypes `{s // s ∈ M.sets}`. -/
def equivSets (M : Model N) : CodedSet M ≃ M.sets where
  toFun X := ⟨X.carrier, X.mem_sets⟩
  invFun X := ⟨X.val, X.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

@[simp] theorem equivSets_apply (X : CodedSet M) :
    ((equivSets M X : M.sets) : Set N) = X :=
  rfl

@[simp] theorem equivSets_symm_apply (X : M.sets) :
    ((equivSets M).symm X : Set N) = X :=
  rfl

end CodedSet

namespace BoundedFormula

variable {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}

/-- Satisfaction of a monadic second-order bounded `L`-formula in an extensional model `M` over
`[L.Structure N]`, taking `CodedSet M` valuations directly [S, I.2.2–I.2.3]. -/
def Realize {N : Type w} [L.Structure N] :
    ∀ {n s : ℕ}, BoundedFormula L α β n s → (M : Model N) →
      (α → N) → (Fin n → N) → (β → CodedSet M) → (Fin s → CodedSet M) → Prop
  | _, _, .falsum, _, _, _, _, _ => False
  | _, _, .equal t₁ t₂, _, v, xs, _, _ => t₁.realize (Sum.elim v xs) = t₂.realize (Sum.elim v xs)
  | _, _, .rel R ts, _, v, xs, _, _ =>
    FirstOrder.Language.Structure.RelMap R fun i => (ts i).realize (Sum.elim v xs)
  | _, _, .mem t X, _, v, xs, V, Xs => t.realize (Sum.elim v xs) ∈ Sum.elim V Xs X
  | _, _, .imp φ ψ, M, v, xs, V, Xs => φ.Realize M v xs V Xs → ψ.Realize M v xs V Xs
  | _, _, .allN φ, M, v, xs, V, Xs => ∀ x : N, φ.Realize M v (Fin.snoc xs x) V Xs
  | _, _, .allS φ, M, v, xs, V, Xs => ∀ X : CodedSet M, φ.Realize M v xs V (Fin.snoc Xs X)

section RealizeSimp

variable {N : Type w} [L.Structure N] {M : Model N}

theorem falsum_eq_bot {n s : ℕ} : (.falsum : BoundedFormula L α β n s) = ⊥ :=
  rfl

@[simp] theorem realize_falsum {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} :
    (.falsum : BoundedFormula L α β n s).Realize M v xs V Xs ↔ False :=
  Iff.rfl

@[simp] theorem realize_bot {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} :
    (⊥ : BoundedFormula L α β n s).Realize M v xs V Xs ↔ False :=
  Iff.rfl

@[simp] theorem realize_equal {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (t₁ t₂ : L.Term (α ⊕ Fin n)) :
    (t₁ =' t₂ : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      t₁.realize (Sum.elim v xs) = t₂.realize (Sum.elim v xs) :=
  Iff.rfl

@[simp] theorem realize_rel {n s l : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
    (rel R ts : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      FirstOrder.Language.Structure.RelMap R fun i => (ts i).realize (Sum.elim v xs) :=
  Iff.rfl

@[simp] theorem realize_mem {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin n)) (X : β ⊕ Fin s) :
    (mem t X : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      t.realize (Sum.elim v xs) ∈ Sum.elim V Xs X :=
  Iff.rfl

@[simp] theorem realize_bdMem {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin n)) (X : Fin s) :
    (bdMem t X : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      t.realize (Sum.elim v xs) ∈ Xs X :=
  Iff.rfl

@[simp] theorem realize_imp {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⟹ ψ).Realize M v xs V Xs ↔ (φ.Realize M v xs V Xs → ψ.Realize M v xs V Xs) :=
  Iff.rfl

@[simp] theorem realize_allN {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β (n + 1) s} :
    (∀ⁿ φ).Realize M v xs V Xs ↔ ∀ x : N, φ.Realize M v (Fin.snoc xs x) V Xs :=
  Iff.rfl

@[simp] theorem realize_allS {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β n (s + 1)} :
    (∀ˢ φ).Realize M v xs V Xs ↔ ∀ X : CodedSet M, φ.Realize M v xs V (Fin.snoc Xs X) :=
  Iff.rfl

@[simp] theorem realize_not {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β n s} :
    (∼φ).Realize M v xs V Xs ↔ ¬ φ.Realize M v xs V Xs :=
  Iff.rfl

@[simp] theorem realize_top {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} :
    (⊤ : BoundedFormula L α β n s).Realize M v xs V Xs ↔ True := by
  simp [Top.top]

@[simp] theorem realize_sup {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⊔ ψ).Realize M v xs V Xs ↔ φ.Realize M v xs V Xs ∨ ψ.Realize M v xs V Xs := by
  dsimp [Max.max]; simp; tauto

@[simp] theorem realize_inf {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⊓ ψ).Realize M v xs V Xs ↔ φ.Realize M v xs V Xs ∧ ψ.Realize M v xs V Xs := by
  dsimp [Min.min]; simp

@[simp] theorem realize_iff {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⇔ ψ).Realize M v xs V Xs ↔ (φ.Realize M v xs V Xs ↔ ψ.Realize M v xs V Xs) := by
  dsimp [BoundedFormula.iff]; simp only [realize_inf, realize_imp]; tauto

@[simp] theorem realize_exN {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β (n + 1) s} :
    (∃ⁿ φ).Realize M v xs V Xs ↔ ∃ x : N, φ.Realize M v (Fin.snoc xs x) V Xs := by
  simp [BoundedFormula.exN]

@[simp] theorem realize_exS {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β n (s + 1)} :
    (∃ˢ φ).Realize M v xs V Xs ↔ ∃ X : CodedSet M, φ.Realize M v xs V (Fin.snoc Xs X) := by
  simp [BoundedFormula.exS]

@[simp] theorem realize_relabel {γ : Type*} {δ : Type*} {m t n s : ℕ} {v : γ → N}
    {xs : Fin (m + n) → N} {V : δ → CodedSet M} {Xs : Fin (t + s) → CodedSet M}
    (g : α → γ ⊕ Fin m) (h : β → δ ⊕ Fin t) (φ : BoundedFormula L α β n s) :
    (φ.relabel g h).Realize M v xs V Xs ↔
      φ.Realize M (Sum.elim v (xs ∘ Fin.castAdd n) ∘ g) (xs ∘ Fin.natAdd m)
        (Sum.elim V (Xs ∘ Fin.castAdd s) ∘ h) (Xs ∘ Fin.natAdd t) := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [relabel, realize_equal, Term.realize_relabel,
      FirstOrder.Language.BoundedFormula.sumElim_comp_relabelAux]
  | rel R ts =>
    simp only [relabel, realize_rel, Term.realize_relabel,
      FirstOrder.Language.BoundedFormula.sumElim_comp_relabelAux]
  | @mem n s u X =>
    simp only [relabel, realize_mem, Term.realize_relabel,
      FirstOrder.Language.BoundedFormula.sumElim_comp_relabelAux]
    have hX := congrFun
      (FirstOrder.Language.BoundedFormula.sumElim_comp_relabelAux (g := h) (v := V) (xs := Xs)
        (m := s)) X
    dsimp only [Function.comp_apply] at hX
    rw [hX]
  | imp φ ψ ihφ ihψ => simp only [relabel, realize_imp, ihφ, ihψ]
  | @allN n s φ ih =>
    simp only [relabel, realize_allN]
    refine forall_congr' fun x => ?_
    rw [ih]
    have hfunN1 : Fin.snoc xs x ∘ Fin.castAdd (n + 1) = xs ∘ Fin.castAdd n := by
      ext i
      exact Fin.snoc_castSucc (α := fun _ => N) x xs (Fin.castAdd n i)
    have hfunN2 : Fin.snoc xs x ∘ Fin.natAdd m = Fin.snoc (xs ∘ Fin.natAdd m) x := by
      ext i
      refine Fin.lastCases ?_ ?_ i
      · have hl : Fin.natAdd m (Fin.last n) = Fin.last (m + n) := Fin.ext (by simp)
        simp only [Function.comp_apply, hl, Fin.snoc_last]
      · intro j
        have hc : Fin.natAdd m j.castSucc = (Fin.natAdd m j).castSucc := Fin.ext (by simp)
        simp only [Function.comp_apply, hc, Fin.snoc_castSucc]
    rw [hfunN1, hfunN2]
  | @allS n s φ ih =>
    simp only [relabel, realize_allS]
    refine forall_congr' fun X => ?_
    rw [ih]
    have hfunS1 : Fin.snoc Xs X ∘ Fin.castAdd (s + 1) = Xs ∘ Fin.castAdd s := by
      funext i
      exact Fin.snoc_castSucc (α := fun _ => CodedSet M) X Xs (Fin.castAdd s i)
    have hfunS2 : Fin.snoc Xs X ∘ Fin.natAdd t = Fin.snoc (Xs ∘ Fin.natAdd t) X := by
      funext i
      refine Fin.lastCases ?_ ?_ i
      · have hl : Fin.natAdd t (Fin.last s) = Fin.last (t + s) := Fin.ext (by simp)
        simp only [Function.comp_apply, hl, Fin.snoc_last]
      · intro j
        have hc : Fin.natAdd t j.castSucc = (Fin.natAdd t j).castSucc := Fin.ext (by simp)
        simp only [Function.comp_apply, hc, Fin.snoc_castSucc]
    rw [hfunS1, hfunS2]

@[simp] theorem realize_subst {γ : Type*} {n s : ℕ} {v : γ → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (φ : BoundedFormula L α β n s)
    (tf : α → L.Term γ) :
    (φ.subst tf).Realize M v xs V Xs ↔ φ.Realize M (fun a => (tf a).realize v) xs V Xs := by
  have hsub : ∀ {k : ℕ} (ys : Fin k → N),
      (fun x : α ⊕ Fin k =>
        (Sum.elim (fun a => (tf a).relabel Sum.inl) (Term.var ∘ Sum.inr) x).realize
          (Sum.elim v ys)) =
      Sum.elim (fun a => (tf a).realize v) ys := by
    intro k ys
    ext (a | i)
    · simp [Term.realize_relabel]
    · rfl
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => simp only [subst, realize_equal, Term.realize_subst, hsub]
  | rel R ts => simp only [subst, realize_rel, Term.realize_subst, hsub]
  | mem t X => simp only [subst, realize_mem, Term.realize_subst, hsub]
  | imp φ ψ ihφ ihψ => simp only [subst, realize_imp, ihφ, ihψ]
  | allN φ ih => simp only [subst, realize_allN, ih]
  | allS φ ih => simp only [subst, realize_allS, ih]

@[simp] theorem realize_substBoundN {m n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (σ : Fin m → L.Term (α ⊕ Fin n))
    (φ : BoundedFormula L α β m s) :
    (φ.substBoundN σ).Realize M v xs V Xs ↔
      φ.Realize M v (fun i => (σ i).realize (Sum.elim v xs)) V Xs := by
  induction φ generalizing n with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [substBoundN, realize_equal, Term.realize_subst]
    have hfun :
        (fun a => (Sum.elim (Term.var ∘ Sum.inl) σ a).realize (Sum.elim v xs)) =
          Sum.elim v fun i => (σ i).realize (Sum.elim v xs) := by
      ext (a | i) <;> rfl
    rw [hfun]
  | rel R ts =>
    simp only [substBoundN, realize_rel, Term.realize_subst]
    have hfun :
        (fun a => (Sum.elim (Term.var ∘ Sum.inl) σ a).realize (Sum.elim v xs)) =
          Sum.elim v fun i => (σ i).realize (Sum.elim v xs) := by
      ext (a | i) <;> rfl
    simp only [hfun]
  | mem t X =>
    simp only [substBoundN, realize_mem, Term.realize_subst]
    have hfun :
        (fun a => (Sum.elim (Term.var ∘ Sum.inl) σ a).realize (Sum.elim v xs)) =
          Sum.elim v fun i => (σ i).realize (Sum.elim v xs) := by
      ext (a | i) <;> rfl
    rw [hfun]
  | imp φ ψ ihφ ihψ => simp only [substBoundN, realize_imp, ihφ, ihψ]
  | @allN m s φ ih =>
    simp only [substBoundN, realize_allN]
    refine forall_congr' fun x => ?_
    rw [ih]
    refine iff_of_eq (congrArg (fun xs' => φ.Realize M v xs' V Xs) ?_)
    ext i
    refine Fin.lastCases ?_ ?_ i
    · simp
    · intro k
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc, Term.realize_relabel]
      congr 1
      ext (a | j) <;> simp
  | allS φ ih =>
    simp only [substBoundN, realize_allS]
    exact forall_congr' fun X => ih σ

@[simp] theorem realize_renameN {m n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (ρ : Fin m → Fin n) (φ : BoundedFormula L α β m s) :
    (φ.renameN ρ).Realize M v xs V Xs ↔ φ.Realize M v (fun i => xs (ρ i)) V Xs := by
  induction φ generalizing n with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [renameN, realize_equal, Term.realize_relabel]
    have h : Sum.elim v xs ∘ Sum.map id ρ = Sum.elim v fun i => xs (ρ i) := by
      ext (a | i) <;> rfl
    rw [h]
  | rel R ts =>
    simp only [renameN, realize_rel, Term.realize_relabel]
    have h : Sum.elim v xs ∘ Sum.map id ρ = Sum.elim v fun i => xs (ρ i) := by
      ext (a | i) <;> rfl
    simp only [h]
  | mem t X =>
    simp only [renameN, realize_mem, Term.realize_relabel]
    have h : Sum.elim v xs ∘ Sum.map id ρ = Sum.elim v fun i => xs (ρ i) := by
      ext (a | i) <;> rfl
    rw [h]
  | imp φ ψ ihφ ihψ => simp only [renameN, realize_imp, ihφ, ihψ]
  | allN φ ih =>
    simp only [renameN, realize_allN]
    refine forall_congr' fun x => ?_
    rw [ih]
    refine iff_of_eq (congrArg (fun xs' => φ.Realize M v xs' V Xs) ?_)
    ext i
    refine Fin.lastCases ?_ ?_ i <;> simp
  | allS φ ih =>
    simp only [renameN, realize_allS]
    exact forall_congr' fun X => ih ρ

@[simp] theorem realize_substLast {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin n)) (φ : BoundedFormula L α β (n + 1) s) :
    (φ.substLast t).Realize M v xs V Xs ↔
      φ.Realize M v (Fin.snoc xs (t.realize (Sum.elim v xs))) V Xs := by
  simp only [substLast, realize_substBoundN]
  refine iff_of_eq (congrArg (fun xs' => φ.Realize M v xs' V Xs) ?_)
  ext i
  refine Fin.lastCases ?_ ?_ i <;> simp

@[simp] theorem realize_substLastShift {n s : ℕ} {v : α → N} {xs : Fin (n + 1) → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin (n + 1)))
    (φ : BoundedFormula L α β (n + 1) s) :
    (φ.substLastShift t).Realize M v xs V Xs ↔
      φ.Realize M v (Fin.snoc (fun i => xs i.castSucc) (t.realize (Sum.elim v xs))) V Xs := by
  simp only [substLastShift, realize_substBoundN]
  refine iff_of_eq (congrArg (fun xs' => φ.Realize M v xs' V Xs) ?_)
  ext i
  refine Fin.lastCases ?_ ?_ i <;> simp

@[simp] theorem realize_renameS {n s s' : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s' → CodedSet M} (τ : Fin s → Fin s') (φ : BoundedFormula L α β n s) :
    (φ.renameS τ).Realize M v xs V Xs ↔ φ.Realize M v xs V (fun i => Xs (τ i)) := by
  induction φ generalizing s' with
  | falsum => rfl
  | equal => rfl
  | rel => rfl
  | mem t X => cases X <;> rfl
  | imp φ ψ ihφ ihψ => simp only [renameS, realize_imp, ihφ, ihψ]
  | allN φ ih =>
    simp only [renameS, realize_allN]
    exact forall_congr' fun x => ih τ
  | allS φ ih =>
    simp only [renameS, realize_allS]
    refine forall_congr' fun X => ?_
    rw [ih]
    refine iff_of_eq (congrArg (φ.Realize M v xs V) ?_)
    ext i
    refine Fin.lastCases ?_ ?_ i <;> simp

@[simp] theorem realize_castLE {m n s s' : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin s' → CodedSet M} (hn : m ≤ n) (hs : s ≤ s') (φ : BoundedFormula L α β m s) :
    (φ.castLE hn hs).Realize M v xs V Xs ↔
      φ.Realize M v (xs ∘ Fin.castLE hn) V (Xs ∘ Fin.castLE hs) := by
  rw [castLE, realize_renameS, realize_renameN]
  rfl

@[simp] theorem realize_liftAt {n' m n s : ℕ} {v : α → N} {xs : Fin (n + n') → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (φ : BoundedFormula L α β n s) :
    (φ.liftAt n' m).Realize M v xs V Xs ↔
      φ.Realize M v (xs ∘ fun i => if ↑i < m then Fin.castAdd n' i else i.addNat n') V Xs :=
  realize_renameN _ φ

@[simp] theorem realize_liftS {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs : Fin (s + 1) → CodedSet M} (φ : BoundedFormula L α β n s) :
    φ.liftS.Realize M v xs V Xs ↔ φ.Realize M v xs V (fun i => Xs i.castSucc) :=
  realize_renameS Fin.castSucc φ

@[simp] theorem _root_.FirstOrder.Language.LHom.realize_onSecondOrder
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    {N : Type w} [L.Structure N] [L'.Structure N] (f : L →ᴸ L') [f.IsExpansionOn N]
    {α : Type u'} {β : Type v'} {M : Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (φ : BoundedFormula L α β n s) :
    (f.onSecondOrder φ).Realize M v xs V Xs ↔ φ.Realize M v xs V Xs := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [_root_.FirstOrder.Language.LHom.onSecondOrder, realize_equal,
      FirstOrder.Language.LHom.realize_onTerm]
  | rel R ts =>
    simp only [_root_.FirstOrder.Language.LHom.onSecondOrder, realize_rel,
      FirstOrder.Language.LHom.realize_onTerm, FirstOrder.Language.LHom.map_onRelation]
  | mem t X =>
    simp only [_root_.FirstOrder.Language.LHom.onSecondOrder, realize_mem,
      FirstOrder.Language.LHom.realize_onTerm]
  | imp φ ψ ihφ ihψ =>
    simp only [_root_.FirstOrder.Language.LHom.onSecondOrder, realize_imp, ihφ, ihψ]
  | allN φ ih => simp only [_root_.FirstOrder.Language.LHom.onSecondOrder, realize_allN, ih]
  | allS φ ih => simp only [_root_.FirstOrder.Language.LHom.onSecondOrder, realize_allS, ih]

@[simp] theorem realize_allsN {n s : ℕ} {v : α → N} {xs₀ : Fin 0 → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (φ : BoundedFormula L α β n s) :
    (allsN φ).Realize M v xs₀ V Xs ↔ ∀ xs : Fin n → N, φ.Realize M v xs V Xs := by
  rw [Subsingleton.elim xs₀ Fin.elim0]
  induction n with
  | zero =>
    refine ⟨fun h xs => ?_, fun h => h Fin.elim0⟩
    rw [Subsingleton.elim xs Fin.elim0]
    exact h
  | succ n ih =>
    rw [allsN, ih]
    simp only [realize_allN]
    refine ⟨fun h xs => ?_, fun h xs x => h (Fin.snoc xs x)⟩
    have heq : Fin.snoc (fun i : Fin n => xs i.castSucc) (xs (Fin.last n)) = xs := by
      ext i
      refine Fin.lastCases ?_ ?_ i <;> simp
    rw [← heq]
    exact h _ _

@[simp] theorem realize_allsS {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs₀ : Fin 0 → CodedSet M} (φ : BoundedFormula L α β n s) :
    (allsS φ).Realize M v xs V Xs₀ ↔
      ∀ Xs : Fin s → CodedSet M, φ.Realize M v xs V Xs := by
  rw [Subsingleton.elim Xs₀ Fin.elim0]
  induction s with
  | zero =>
    refine ⟨fun h Xs => ?_, fun h => h Fin.elim0⟩
    rw [Subsingleton.elim Xs Fin.elim0]
    exact h
  | succ s ih =>
    rw [allsS, ih]
    simp only [realize_allS]
    refine ⟨fun h Xs => ?_, fun h Xs X => h (Fin.snoc Xs X)⟩
    have heq : Fin.snoc (fun i : Fin s => Xs i.castSucc) (Xs (Fin.last s)) = Xs := by
      ext i
      refine Fin.lastCases ?_ ?_ i <;> simp
    rw [← heq]
    exact h _ _

@[simp] theorem realize_alls {n s : ℕ} {v : α → N} {xs₀ : Fin 0 → N} {V : β → CodedSet M}
    {Xs₀ : Fin 0 → CodedSet M} (φ : BoundedFormula L α β n s) :
    φ.alls.Realize M v xs₀ V Xs₀ ↔
      ∀ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M v xs V Xs := by
  rw [alls, realize_allsS]
  simp only [realize_allsN]
  exact forall_comm

@[simp] theorem realize_exsN {n s : ℕ} {v : α → N} {xs₀ : Fin 0 → N} {V : β → CodedSet M}
    {Xs : Fin s → CodedSet M} (φ : BoundedFormula L α β n s) :
    (exsN φ).Realize M v xs₀ V Xs ↔ ∃ xs : Fin n → N, φ.Realize M v xs V Xs := by
  rw [Subsingleton.elim xs₀ Fin.elim0]
  induction n with
  | zero =>
    refine ⟨fun h => ⟨Fin.elim0, h⟩, fun ⟨xs, h⟩ => ?_⟩
    rw [← Subsingleton.elim xs Fin.elim0]
    exact h
  | succ n ih =>
    rw [exsN, ih]
    simp only [realize_exN]
    refine ⟨fun ⟨xs, x, h⟩ => ⟨Fin.snoc xs x, h⟩, fun ⟨xs, h⟩ => ?_⟩
    have heq : Fin.snoc (fun i : Fin n => xs i.castSucc) (xs (Fin.last n)) = xs := by
      ext i
      refine Fin.lastCases ?_ ?_ i <;> simp
    exact ⟨_, _, heq.symm ▸ h⟩

@[simp] theorem realize_exsS {n s : ℕ} {v : α → N} {xs : Fin n → N} {V : β → CodedSet M}
    {Xs₀ : Fin 0 → CodedSet M} (φ : BoundedFormula L α β n s) :
    (exsS φ).Realize M v xs V Xs₀ ↔
      ∃ Xs : Fin s → CodedSet M, φ.Realize M v xs V Xs := by
  rw [Subsingleton.elim Xs₀ Fin.elim0]
  induction s with
  | zero =>
    refine ⟨fun h => ⟨Fin.elim0, h⟩, fun ⟨Xs, h⟩ => ?_⟩
    rw [← Subsingleton.elim Xs Fin.elim0]
    exact h
  | succ s ih =>
    rw [exsS, ih]
    simp only [realize_exS]
    refine ⟨fun ⟨Xs, X, h⟩ => ⟨Fin.snoc Xs X, h⟩, fun ⟨Xs, h⟩ => ?_⟩
    have heq : Fin.snoc (fun i : Fin s => Xs i.castSucc) (Xs (Fin.last s)) = Xs := by
      ext i
      refine Fin.lastCases ?_ ?_ i <;> simp
    exact ⟨_, _, heq.symm ▸ h⟩

@[simp] theorem realize_exs {n s : ℕ} {v : α → N} {xs₀ : Fin 0 → N} {V : β → CodedSet M}
    {Xs₀ : Fin 0 → CodedSet M} (φ : BoundedFormula L α β n s) :
    φ.exs.Realize M v xs₀ V Xs₀ ↔
      ∃ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M v xs V Xs := by
  rw [exs, realize_exsS]
  simp only [realize_exsN]
  exact exists_comm

@[simp] theorem realize_toSecondOrder {n : ℕ} (s : ℕ) {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (φ : L.BoundedFormula α n) :
    (φ.toSecondOrder s : BoundedFormula L α β n s).Realize M v xs V Xs ↔ φ.Realize v xs := by
  induction φ with
  | falsum => rfl
  | equal => rfl
  | rel => rfl
  | imp φ ψ ihφ ihψ => simp only [FirstOrder.Language.BoundedFormula.toSecondOrder, realize_imp,
      FirstOrder.Language.BoundedFormula.realize_imp, ihφ, ihψ]
  | all φ ih => exact forall_congr' fun x => ih

end RealizeSimp

end BoundedFormula

/-- Satisfaction of a bare bounded formula (no free variables) in `M`. -/
abbrev BareFormula.Realize {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]
    {n s : ℕ} (φ : BareFormula L n s) (M : Model N) (xs : Fin n → N)
    (Xs : Fin s → CodedSet M) : Prop :=
  BoundedFormula.Realize φ M Empty.elim xs Empty.elim Xs

/-- Satisfaction of an open `Formula L α β` (no bound variables in scope) in `M`. -/
def Formula.Realize {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}
    (φ : Formula L α β) {N : Type w} [L.Structure N] (M : Model N) (v : α → N)
    (V : β → CodedSet M) : Prop :=
  BoundedFormula.Realize φ M v Fin.elim0 V Fin.elim0

namespace Formula

variable {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'}
  {N : Type w} [L.Structure N] {M : Model N} {v : α → N} {V : β → CodedSet M}

@[simp] theorem realize_falsum :
    Formula.Realize (.falsum : Formula L α β) M v V ↔ False :=
  by simp [Formula.Realize]

@[simp] theorem realize_bot : (⊥ : Formula L α β).Realize M v V ↔ False :=
  by simp [Formula.Realize]

@[simp] theorem realize_equal (t₁ t₂ : L.Term (α ⊕ Fin 0)) :
    Formula.Realize (t₁ =' t₂ : Formula L α β) M v V ↔
      t₁.realize (Sum.elim v Fin.elim0) = t₂.realize (Sum.elim v Fin.elim0) :=
  by simp [Formula.Realize]

@[simp] theorem realize_rel {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin 0)) :
    Formula.Realize (BoundedFormula.rel R ts : Formula L α β) M v V ↔
      Structure.RelMap R fun i => (ts i).realize (Sum.elim v Fin.elim0) :=
  by simp [Formula.Realize]

@[simp] theorem realize_mem (t : L.Term (α ⊕ Fin 0)) (X : β ⊕ Fin 0) :
    Formula.Realize (BoundedFormula.mem t X : Formula L α β) M v V ↔
      t.realize (Sum.elim v Fin.elim0) ∈ Sum.elim V Fin.elim0 X :=
  by simp [Formula.Realize]

@[simp] theorem realize_imp {φ ψ : Formula L α β} :
    Formula.Realize (φ ⟹ ψ : Formula L α β) M v V ↔ (φ.Realize M v V → ψ.Realize M v V) :=
  by simp [Formula.Realize]

@[simp] theorem realize_not {φ : Formula L α β} :
    Formula.Realize (∼φ : Formula L α β) M v V ↔ ¬ φ.Realize M v V :=
  by simp [Formula.Realize]

@[simp] theorem realize_top : (⊤ : Formula L α β).Realize M v V ↔ True :=
  by simp [Formula.Realize]

@[simp] theorem realize_sup {φ ψ : Formula L α β} :
    Formula.Realize (φ ⊔ ψ : Formula L α β) M v V ↔ φ.Realize M v V ∨ ψ.Realize M v V :=
  by simp [Formula.Realize]

@[simp] theorem realize_inf {φ ψ : Formula L α β} :
    Formula.Realize (φ ⊓ ψ : Formula L α β) M v V ↔ φ.Realize M v V ∧ ψ.Realize M v V :=
  by simp [Formula.Realize]

@[simp] theorem realize_iff {φ ψ : Formula L α β} :
    Formula.Realize (φ ⇔ ψ : Formula L α β) M v V ↔ (φ.Realize M v V ↔ ψ.Realize M v V) :=
  by simp [Formula.Realize]

@[simp] theorem realize_allN {φ : BoundedFormula L α β 1 0} :
    Formula.Realize (∀ⁿ φ : Formula L α β) M v V ↔
      ∀ x : N, φ.Realize M v (Fin.snoc Fin.elim0 x) V Fin.elim0 :=
  by simp [Formula.Realize]

@[simp] theorem realize_exN {φ : BoundedFormula L α β 1 0} :
    Formula.Realize (∃ⁿ φ : Formula L α β) M v V ↔
      ∃ x : N, φ.Realize M v (Fin.snoc Fin.elim0 x) V Fin.elim0 :=
  by simp [Formula.Realize]

@[simp] theorem realize_allS {φ : BoundedFormula L α β 0 1} :
    Formula.Realize (∀ˢ φ : Formula L α β) M v V ↔
      ∀ X : CodedSet M, φ.Realize M v Fin.elim0 V (Fin.snoc Fin.elim0 X) :=
  by simp [Formula.Realize]

@[simp] theorem realize_exS {φ : BoundedFormula L α β 0 1} :
    Formula.Realize (∃ˢ φ : Formula L α β) M v V ↔
      ∃ X : CodedSet M, φ.Realize M v Fin.elim0 V (Fin.snoc Fin.elim0 X) :=
  by simp [Formula.Realize]

/-- Relabel free number and set variables of a `Formula L α β`. -/
def relabel {γ δ : Type*} (g : α → γ) (h : β → δ) (φ : Formula L α β) : Formula L γ δ :=
  BoundedFormula.relabel (m := 0) (t := 0) (Sum.inl ∘ g) (Sum.inl ∘ h) φ

@[simp] theorem realize_relabel {γ δ : Type*} {v : γ → N} {V : δ → CodedSet M}
    (g : α → γ) (h : β → δ) (φ : Formula L α β) :
    Formula.Realize (φ.relabel g h) M v V ↔ Formula.Realize φ M (v ∘ g) (V ∘ h) := by
  have h1 : Sum.elim v (Fin.elim0 ∘ Fin.castAdd 0) ∘ Sum.inl ∘ g = v ∘ g := rfl
  have h2 : Sum.elim V (Fin.elim0 ∘ Fin.castAdd 0) ∘ Sum.inl ∘ h = V ∘ h := rfl
  simp only [Formula.Realize, Formula.relabel, BoundedFormula.realize_relabel]
  rw [h1, h2, Subsingleton.elim (Fin.elim0 ∘ Fin.natAdd 0 : Fin 0 → N) Fin.elim0,
    Subsingleton.elim (Fin.elim0 ∘ Fin.natAdd 0 : Fin 0 → CodedSet M) Fin.elim0]

/-- Equivalence between open formulas over `Fin n` and `Fin s` and bare formulas with `n` bound
number variables and `s` bound set variables. -/
@[no_expose] def equivBareFormula {n s : ℕ} : Formula L (Fin n) (Fin s) ≃ BareFormula L n s where
  toFun := BoundedFormula.relabel Sum.inr Sum.inr
  invFun := BoundedFormula.unbind rfl rfl
  left_inv φ := BoundedFormula.unbind_relabel_inr (m := n) (t := s) (n := 0) (s := 0) rfl rfl φ
  right_inv ψ := BoundedFormula.relabel_inr_unbind (m := n) (t := s) (n := 0) (s := 0) rfl rfl ψ

theorem equivBareFormula_apply {n s : ℕ} (φ : Formula L (Fin n) (Fin s)) :
    equivBareFormula φ = BoundedFormula.relabel Sum.inr Sum.inr φ :=
  (rfl)

@[simp] theorem realize_equivBareFormula {n s : ℕ} {xs : Fin n → N} {Xs : Fin s → CodedSet M}
    (φ : Formula L (Fin n) (Fin s)) :
    (equivBareFormula φ).Realize M xs Xs ↔ Formula.Realize φ M xs Xs := by
  simp only [BareFormula.Realize, equivBareFormula_apply, BoundedFormula.realize_relabel,
    Formula.Realize]
  rw [Subsingleton.elim (xs ∘ Fin.natAdd n) Fin.elim0,
    Subsingleton.elim (Xs ∘ Fin.natAdd s) Fin.elim0]
  have hxs : Sum.elim Empty.elim (xs ∘ Fin.castAdd 0) ∘ Sum.inr = xs := by
    ext i
    simp [Fin.castAdd_zero]
  have hXs : Sum.elim Empty.elim (Xs ∘ Fin.castAdd 0) ∘ Sum.inr = Xs := by
    ext i
    simp [Fin.castAdd_zero]
  rw [hxs, hXs]

@[simp] theorem realize_equivBareFormula_symm {n s : ℕ} {xs : Fin n → N} {Xs : Fin s → CodedSet M}
    (ψ : BareFormula L n s) :
    Formula.Realize (equivBareFormula.symm ψ) M xs Xs ↔ ψ.Realize M xs Xs := by
  simpa using (realize_equivBareFormula (M := M) (xs := xs) (Xs := Xs)
    (equivBareFormula.symm ψ)).symm

@[simp] theorem realize_subst {γ : Type*} {v : γ → N} (φ : Formula L α β) (tf : α → L.Term γ) :
    Formula.Realize (φ.subst tf) M v V ↔ Formula.Realize φ M (fun a => (tf a).realize v) V :=
  BoundedFormula.realize_subst φ tf

@[simp] theorem realize_alls {n s : ℕ} (φ : BoundedFormula L α β n s) :
    Formula.Realize φ.alls M v V ↔
      ∀ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M v xs V Xs :=
  BoundedFormula.realize_alls φ

@[simp] theorem realize_exs {n s : ℕ} (φ : BoundedFormula L α β n s) :
    Formula.Realize φ.exs M v V ↔
      ∃ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M v xs V Xs :=
  BoundedFormula.realize_exs φ

@[simp] theorem realize_toSecondOrder (φ : L.Formula α) :
    Formula.Realize (φ.toSecondOrder : Formula L α β) M v V ↔ φ.Realize v :=
  BoundedFormula.realize_toSecondOrder 0 φ

@[simp] theorem _root_.FirstOrder.Language.LHom.realize_onSecondOrder_formula
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    {N : Type w} [L.Structure N] [L'.Structure N] (f : L →ᴸ L') [f.IsExpansionOn N]
    {α : Type u'} {β : Type v'} {M : Model N} {v : α → N} {V : β → CodedSet M}
    (φ : Formula L α β) :
    Formula.Realize (f.onSecondOrder φ) M v V ↔ Formula.Realize φ M v V :=
  _root_.FirstOrder.Language.LHom.realize_onSecondOrder (N := N) f φ

end Formula

/-- Sentence satisfaction `M ⊨ φ` [S, I.2.2]. -/
def Sentence.Realize {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]
    (M : Model N) (φ : Sentence L) : Prop :=
  BoundedFormula.Realize φ M Empty.elim Fin.elim0 Empty.elim Fin.elim0

@[inherit_doc Sentence.Realize]
scoped infixl:51 " ⊨ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.Sentence.Realize

theorem Sentence.realize_def {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]
    (M : Model N) (φ : Sentence L) :
    (M ⊨ φ) ↔ BoundedFormula.Realize φ M Empty.elim Fin.elim0 Empty.elim Fin.elim0 :=
  Iff.rfl

namespace Sentence

variable {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N] {M : Model N}

@[simp] theorem realize_falsum : (M ⊨ (.falsum : Sentence L)) ↔ False :=
  BoundedFormula.realize_falsum

@[simp] theorem realize_bot : (M ⊨ (⊥ : Sentence L)) ↔ False :=
  BoundedFormula.realize_bot

@[simp] theorem realize_equal (t₁ t₂ : L.Term (Empty ⊕ Fin 0)) :
    (M ⊨ (t₁ =' t₂ : Sentence L)) ↔
      Term.realize (M := N) (Sum.elim Empty.elim Fin.elim0) t₁ =
        Term.realize (M := N) (Sum.elim Empty.elim Fin.elim0) t₂ :=
  BoundedFormula.realize_equal t₁ t₂

@[simp] theorem realize_rel {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (Empty ⊕ Fin 0)) :
    (M ⊨ (BoundedFormula.rel R ts : Sentence L)) ↔
      Structure.RelMap (M := N) R fun i =>
        Term.realize (M := N) (Sum.elim Empty.elim Fin.elim0) (ts i) :=
  BoundedFormula.realize_rel R ts

@[simp] theorem realize_top : (M ⊨ (⊤ : Sentence L)) ↔ True :=
  BoundedFormula.realize_top

@[simp] theorem realize_imp {φ ψ : Sentence L} : (M ⊨ (φ ⟹ ψ)) ↔ ((M ⊨ φ) → (M ⊨ ψ)) :=
  BoundedFormula.realize_imp

@[simp] theorem realize_not {φ : Sentence L} : (M ⊨ (∼φ)) ↔ ¬ (M ⊨ φ) :=
  BoundedFormula.realize_not

@[simp] theorem realize_sup {φ ψ : Sentence L} : (M ⊨ (φ ⊔ ψ)) ↔ (M ⊨ φ) ∨ (M ⊨ ψ) :=
  BoundedFormula.realize_sup

@[simp] theorem realize_inf {φ ψ : Sentence L} : (M ⊨ (φ ⊓ ψ)) ↔ (M ⊨ φ) ∧ (M ⊨ ψ) :=
  BoundedFormula.realize_inf

@[simp] theorem realize_iff {φ ψ : Sentence L} : (M ⊨ (φ ⇔ ψ)) ↔ ((M ⊨ φ) ↔ (M ⊨ ψ)) :=
  BoundedFormula.realize_iff

@[simp] theorem realize_allN {φ : BareFormula L 1 0} :
    (M ⊨ (∀ⁿ φ : Sentence L)) ↔ ∀ x : N, φ.Realize M (Fin.snoc Fin.elim0 x) Fin.elim0 :=
  BoundedFormula.realize_allN

@[simp] theorem realize_exN {φ : BareFormula L 1 0} :
    (M ⊨ (∃ⁿ φ : Sentence L)) ↔ ∃ x : N, φ.Realize M (Fin.snoc Fin.elim0 x) Fin.elim0 :=
  BoundedFormula.realize_exN

@[simp] theorem realize_allS {φ : BareFormula L 0 1} :
    (M ⊨ (∀ˢ φ : Sentence L)) ↔
      ∀ X : CodedSet M, φ.Realize M Fin.elim0 (Fin.snoc Fin.elim0 X) :=
  BoundedFormula.realize_allS

@[simp] theorem realize_exS {φ : BareFormula L 0 1} :
    (M ⊨ (∃ˢ φ : Sentence L)) ↔
      ∃ X : CodedSet M, φ.Realize M Fin.elim0 (Fin.snoc Fin.elim0 X) :=
  BoundedFormula.realize_exS

@[simp] theorem realize_alls {n s : ℕ} (φ : BareFormula L n s) :
    (M ⊨ φ.alls) ↔ ∀ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M xs Xs :=
  BoundedFormula.realize_alls φ

@[simp] theorem realize_exs {n s : ℕ} (φ : BareFormula L n s) :
    (M ⊨ φ.exs) ↔ ∃ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M xs Xs :=
  BoundedFormula.realize_exs φ

@[simp] theorem realize_toSecondOrder (φ : L.Sentence) :
    (M ⊨ φ.toSecondOrder) ↔ (N ⊨ φ) := by
  dsimp [Sentence.Realize, FirstOrder.Language.Sentence.Realize]
  rw [BoundedFormula.realize_toSecondOrder]
  exact iff_of_eq (congrArg (FirstOrder.Language.BoundedFormula.Realize φ · Fin.elim0)
    (Subsingleton.elim Empty.elim default))

@[simp] theorem _root_.FirstOrder.Language.LHom.realize_onSecondOrder_sentence
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    {N : Type w} [L.Structure N] [L'.Structure N] (f : L →ᴸ L') [f.IsExpansionOn N]
    {M : Model N} (φ : Sentence L) :
    (M ⊨ f.onSecondOrder φ) ↔ (M ⊨ φ) :=
  _root_.FirstOrder.Language.LHom.realize_onSecondOrder (N := N) f φ

end Sentence

/-- A model of a second-order theory `T` satisfies every sentence in `T`. -/
class Theory.Model {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]
    (M : Model N) (T : Theory L) : Prop where
  realize_of_mem : ∀ φ ∈ T, Sentence.Realize M φ

@[inherit_doc Theory.Model]
scoped infixl:51 " ⊨ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.Theory.Model

namespace Theory

variable {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]

@[simp default - 10]
theorem model_iff (M : SecondOrder.Model N) (T : Theory L) : M ⊨ T ↔ ∀ φ ∈ T, M ⊨ φ :=
  ⟨fun h => h.realize_of_mem, fun h => ⟨h⟩⟩

instance model_empty (M : SecondOrder.Model N) : M ⊨ (∅ : Theory L) :=
  ⟨fun _ h => absurd h (Set.notMem_empty _)⟩

@[simp] theorem model_empty_iff (M : SecondOrder.Model N) : M ⊨ (∅ : Theory L) ↔ True :=
  iff_true_intro (model_empty M)

@[simp] theorem model_union_iff (M : SecondOrder.Model N) (T T' : Theory L) :
    M ⊨ T ∪ T' ↔ M ⊨ T ∧ M ⊨ T' := by
  simp only [model_iff, Set.mem_union]
  aesop

@[simp] theorem model_singleton_iff (M : SecondOrder.Model N) (φ : Sentence L) :
    M ⊨ ({φ} : Theory L) ↔ M ⊨ φ := by
  simp

theorem model_insert_iff (M : SecondOrder.Model N) (φ : Sentence L) (T : Theory L) :
    M ⊨ insert φ T ↔ M ⊨ φ ∧ M ⊨ T := by
  rw [Set.insert_eq, model_union_iff, model_singleton_iff]

@[simp] theorem model_toSecondOrder_iff (M : SecondOrder.Model N) (T : L.Theory) :
    M ⊨ T.toSecondOrder ↔ N ⊨ T := by
  simp only [model_iff, FirstOrder.Language.Theory.toSecondOrder, Set.mem_image,
    forall_exists_index, and_imp, forall_apply_eq_imp_iff₂, Sentence.realize_toSecondOrder,
    FirstOrder.Language.Theory.model_iff]

@[simp] theorem _root_.FirstOrder.Language.LHom.model_onSecondOrderTheory_iff
    {L : FirstOrder.Language.{u, v}} {L' : FirstOrder.Language.{u₁, v₁}}
    {N : Type w} [L.Structure N] [L'.Structure N] (f : L →ᴸ L') [f.IsExpansionOn N]
    (M : SecondOrder.Model N) (T : Theory L) :
    (M ⊨ f.onSecondOrderTheory T) ↔ (M ⊨ T) := by
  simp only [model_iff, FirstOrder.Language.LHom.onSecondOrderTheory, Set.mem_image,
    forall_exists_index, and_imp, forall_apply_eq_imp_iff₂,
    FirstOrder.Language.LHom.realize_onSecondOrder_sentence]

theorem realize_sentence_of_mem {M : SecondOrder.Model N} (T : Theory L) [M ⊨ T]
    {φ : Sentence L} (h : φ ∈ T) : M ⊨ φ :=
  Theory.Model.realize_of_mem φ h

theorem Model.mono {M : SecondOrder.Model N} {T T' : Theory L} (h : M ⊨ T') (hs : T ⊆ T') :
    M ⊨ T :=
  ⟨fun _φ hφ => h.realize_of_mem _ (hs hφ)⟩

theorem Model.union {M : SecondOrder.Model N} {T T' : Theory L} (h : M ⊨ T) (h' : M ⊨ T') :
    M ⊨ T ∪ T' :=
  (model_union_iff M T T').mpr ⟨h, h'⟩

/-- A second-order theory `T` is **satisfiable** if it has an extensional model in minimal
universe `max u₃ v₃` (matching `FirstOrder.Language.Theory.IsSatisfiable`). -/
def IsSatisfiable.{u₃, v₃} {L : FirstOrder.Language.{u₃, v₃}} (T : Theory L) : Prop :=
  ∃ (N : Type (max u₃ v₃)) (_ : L.Structure N) (M : SecondOrder.Model N), Model M T

/-- Semantic entailment `T ⊨ φ` over extensional second-order models in minimal universe
`max u₃ v₃` (matching Mathlib's `FirstOrder.Language.Theory.IsSatisfiable`). Sound across
universes because `Model` uses Henkin semantics, where downward Löwenheim–Skolem holds (giving
universe-transfer `Entails.realize` via the §0.4 one-sorted translation). -/
def Entails.{u₃, v₃} {L : FirstOrder.Language.{u₃, v₃}} (T : Theory L) (φ : Sentence L) : Prop :=
  ∀ (N : Type (max u₃ v₃)) [L.Structure N] (M : SecondOrder.Model N),
    Model M T → Sentence.Realize M φ

/-- Semantic theory entailment `T₁ ⊨ T₂` over extensional second-order models in minimal
universe `max u₃ v₃` (sound across universes by Henkin Löwenheim–Skolem in §0.4). -/
def EntailsTheory.{u₃, v₃} {L : FirstOrder.Language.{u₃, v₃}} (T₁ T₂ : Theory L) : Prop :=
  ∀ (N : Type (max u₃ v₃)) [L.Structure N] (M : SecondOrder.Model N), Model M T₁ → Model M T₂

theorem entailsTheory_iff.{u₃, v₃} {L : FirstOrder.Language.{u₃, v₃}} (T₁ T₂ : Theory L) :
    T₁.EntailsTheory T₂ ↔ ∀ φ ∈ T₂, T₁.Entails φ := by
  simp only [EntailsTheory, Entails, model_iff]
  exact ⟨fun h φ hφ N _ M hM => h N M hM φ hφ, fun h N _ M hM φ hφ => h φ hφ N M hM⟩

theorem entails_iff_not_isSatisfiable.{u₃, v₃} {L : FirstOrder.Language.{u₃, v₃}}
    (T : Theory L) (φ : Sentence L) :
    T.Entails φ ↔ ¬ (insert (∼φ) T).IsSatisfiable := by
  simp only [Entails, IsSatisfiable, Theory.model_insert_iff, Sentence.realize_not, not_exists,
    not_and]
  constructor
  · intro h N inst M hneg hT
    exact hneg (h N M hT)
  · intro h N inst M hT
    by_contra hneg
    exact h N inst M hneg hT

/-- Every extensional model of `T` in an arbitrary universe `w` witnesses `T.IsSatisfiable`
(via downward Löwenheim–Skolem on the §0.4 one-sorted translation). -/
theorem Model.isSatisfiable {M : SecondOrder.Model N} {T : Theory L} (hM : M ⊨ T) :
    T.IsSatisfiable := by
  sorry

/-- Universe transfer for semantic entailment: `T ⊨ φ` implies `M ⊨ φ` in every extensional
model `M ⊨ T` in any universe `w` (via §0.4 downward Löwenheim–Skolem). -/
theorem Entails.realize {M : SecondOrder.Model N} {T : Theory L} {φ : Sentence L}
    (h : T.Entails φ) [hM : M ⊨ T] : M ⊨ φ := by
  by_contra hneg
  have hsat : (insert (∼φ) T).IsSatisfiable :=
    ((model_insert_iff M (∼φ) T).mpr ⟨Sentence.realize_not.mpr hneg, hM⟩).isSatisfiable
  exact (entails_iff_not_isSatisfiable T φ).mp h hsat

end Theory

end SecondOrder

/-- Function symbols of first-order arithmetic (`0`, `1`, `+`, `·`) [S, I.2.1]. -/
inductive L2Func : ℕ → Type
  | zero : L2Func 0
  | one : L2Func 0
  | add : L2Func 2
  | mul : L2Func 2
  deriving DecidableEq

/-- Relation symbols of first-order arithmetic (`<`) [S, I.2.1]. -/
inductive L2Rel : ℕ → Type
  | lt : L2Rel 2
  deriving DecidableEq

/-- The first-order language `L₂` of arithmetic (`0, 1, +, ·, <`) [S, I.2.1]. -/
def L2 : FirstOrder.Language.{0, 0} where
  Functions := L2Func
  Relations := L2Rel

/-- Explicit equivalence between the five symbols of `L₂` (`0, 1, +, ·, <`) and `Fin 5`. -/
def L2.symbolEquiv : L2.Symbols ≃ Fin 5 where
  toFun
    | .inl ⟨_, .zero⟩ => 0
    | .inl ⟨_, .one⟩ => 1
    | .inl ⟨_, .add⟩ => 2
    | .inl ⟨_, .mul⟩ => 3
    | .inr ⟨_, .lt⟩ => 4
  invFun
    | 0 => .inl ⟨0, .zero⟩
    | 1 => .inl ⟨0, .one⟩
    | 2 => .inl ⟨2, .add⟩
    | 3 => .inl ⟨2, .mul⟩
    | 4 => .inr ⟨2, .lt⟩
  left_inv x := by
    rcases x with ⟨_, f⟩ | ⟨_, r⟩
    · cases f <;> rfl
    · cases r; rfl
  right_inv i := by
    fin_cases i <;> rfl

instance : Fintype L2.Symbols :=
  Fintype.ofEquiv (Fin 5) L2.symbolEquiv.symm

@[simp] theorem card_L2_symbols : Fintype.card L2.Symbols = 5 := by
  simp [Fintype.card_congr L2.symbolEquiv]

@[simp] theorem card_L2 : FirstOrder.Language.card L2 = 5 := by
  simp [FirstOrder.Language.card]

namespace L2

open FirstOrder.Language

/-- Constant `0` as an `L2` function symbol. -/
abbrev zeroFunc : L2.Functions 0 := L2Func.zero

/-- Constant `1` as an `L2` function symbol. -/
abbrev oneFunc : L2.Functions 0 := L2Func.one

/-- Addition `+` as an `L2` function symbol. -/
abbrev addFunc : L2.Functions 2 := L2Func.add

/-- Multiplication `·` as an `L2` function symbol. -/
abbrev mulFunc : L2.Functions 2 := L2Func.mul

/-- Strict order `<` as an `L2` relation symbol. -/
abbrev ltRel : L2.Relations 2 := L2Rel.lt

instance {α : Type*} : Zero (L2.Term α) :=
  ⟨Constants.term zeroFunc⟩

instance {α : Type*} : One (L2.Term α) :=
  ⟨Constants.term oneFunc⟩

instance {α : Type*} : Add (L2.Term α) :=
  ⟨addFunc.apply₂⟩

instance {α : Type*} : Mul (L2.Term α) :=
  ⟨mulFunc.apply₂⟩

/-- Numeral `n` as an `L2` term (`0`, `1`, `1 + 1`, ...). -/
def natCastTerm {α : Type*} : ℕ → L2.Term α
  | 0 => 0
  | 1 => 1
  | n + 2 => natCastTerm (n + 1) + 1

instance {α : Type*} : NatCast (L2.Term α) :=
  ⟨natCastTerm⟩

instance {α : Type*} {n : ℕ} [Nat.AtLeastTwo n] : OfNat (L2.Term α) n :=
  ⟨natCastTerm n⟩

/-- Quadratic pairing term `(i + j) * (i + j) + i` in `L2.Term`. -/
def pairTerm {α : Type*} (i j : L2.Term α) : L2.Term α :=
  (i + j) * (i + j) + i

open scoped SecondOrder in
/-- Atomic order formula `t₁ < t₂` in `SecondOrder.BoundedFormula L2`. -/
def ltFormula {α : Type u'} {β : Type v'} {n s : ℕ} (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  .rel ltRel ![t₁, t₂]

open scoped SecondOrder in
/-- Non-strict order formula `t₁ ≤ t₂` (`t₁ < t₂ ∨ t₁ = t₂`) in `SecondOrder.BoundedFormula L2`. -/
def leFormula {α : Type u'} {β : Type v'} {n s : ℕ} (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  ltFormula t₁ t₂ ⊔ t₁ =' t₂

open scoped FirstOrder SecondOrder in
/-- Bounded universal number quantifier `(∀ x < t) φ` in `L2` [S, II.1.1]. -/
def bAllN {α : Type u'} {β : Type v'} {n s : ℕ} (t : L2.Term (α ⊕ Fin n))
    (φ : SecondOrder.BoundedFormula L2 α β (n + 1) s) :
    SecondOrder.BoundedFormula L2 α β n s :=
  ∀ⁿ (ltFormula (&(Fin.last n)) (t.liftAt 1 n) ⟹ φ)

open scoped SecondOrder in
/-- Bounded existential number quantifier `(∃ x < t) φ` in `L2` [S, II.1.1]. -/
def bExN {α : Type u'} {β : Type v'} {n s : ℕ} (t : L2.Term (α ⊕ Fin n))
    (φ : SecondOrder.BoundedFormula L2 α β (n + 1) s) :
    SecondOrder.BoundedFormula L2 α β n s :=
  ∼(bAllN t (∼φ))

/-- Zero element `0` interpreted by an `L2.Structure`. -/
def zero {N : Type w} [L2.Structure N] : N :=
  Structure.funMap (L := L2) zeroFunc Fin.elim0

/-- Unit element `1` interpreted by an `L2.Structure`. -/
def one {N : Type w} [L2.Structure N] : N :=
  Structure.funMap (L := L2) oneFunc Fin.elim0

/-- Addition `+` interpreted by an `L2.Structure`. -/
def add {N : Type w} [L2.Structure N] (x y : N) : N :=
  Structure.funMap (L := L2) addFunc ![x, y]

/-- Multiplication `·` interpreted by an `L2.Structure`. -/
def mul {N : Type w} [L2.Structure N] (x y : N) : N :=
  Structure.funMap (L := L2) mulFunc ![x, y]

/-- Strict order `<` interpreted by an `L2.Structure`. -/
def lt {N : Type w} [L2.Structure N] (x y : N) : Prop :=
  Structure.RelMap (L := L2) ltRel ![x, y]

/-- Non-strict order `x ≤ y` (`lt x y ∨ x = y`) in an `L2.Structure`. -/
def le {N : Type w} [L2.Structure N] (x y : N) : Prop :=
  lt x y ∨ x = y

/-- Standard numeral `n : ℕ` interpreted by an `L2.Structure` (`numOfNat 1 = one`,
`numOfNat 2 = add one one`). -/
def numOfNat {N : Type w} [L2.Structure N] : ℕ → N
  | 0 => zero
  | 1 => one
  | n + 2 => add (numOfNat (n + 1)) one

@[simp] theorem numOfNat_zero {N : Type w} [L2.Structure N] :
    numOfNat (N := N) 0 = zero :=
  rfl

@[simp] theorem numOfNat_one {N : Type w} [L2.Structure N] :
    numOfNat (N := N) 1 = one :=
  rfl

theorem numOfNat_add_two {N : Type w} [L2.Structure N] (n : ℕ) :
    numOfNat (N := N) (n + 2) = add (numOfNat (n + 1)) one :=
  rfl

/-- Quadratic pairing `(i, j) = (i + j)² + i` in an `L2.Structure` [S, II.2.2]. -/
def pair {N : Type w} [L2.Structure N] (i j : N) : N :=
  let s := add i j
  add (mul s s) i

/-- A type `M` is `CompatibleArith` if its `L2.Structure M` agrees with its `Zero`, `One`,
`Add`, `Mul`, and `LT` instances (paralleling Mathlib's `FirstOrder.Ring.CompatibleRing`). -/
class CompatibleArith (M : Type w) [Zero M] [One M] [Add M] [Mul M] [LT M]
    extends L2.Structure M where
  /-- Constant `0` in `L2.Structure M` equals `0 : M`. -/
  funMap_zero : ∀ x : Fin 0 → M, Structure.funMap (L := L2) zeroFunc x = 0
  /-- Constant `1` in `L2.Structure M` equals `1 : M`. -/
  funMap_one : ∀ x : Fin 0 → M, Structure.funMap (L := L2) oneFunc x = 1
  /-- Addition in `L2.Structure M` equals `(+) : M → M → M`. -/
  funMap_add : ∀ x : Fin 2 → M, Structure.funMap (L := L2) addFunc x = x 0 + x 1
  /-- Multiplication in `L2.Structure M` equals `(*) : M → M → M`. -/
  funMap_mul : ∀ x : Fin 2 → M, Structure.funMap (L := L2) mulFunc x = x 0 * x 1
  /-- Strict order in `L2.Structure M` equals `(<) : M → M → Prop`. -/
  relMap_lt : ∀ x : Fin 2 → M, Structure.RelMap (L := L2) ltRel x ↔ x 0 < x 1

attribute [simp] CompatibleArith.funMap_zero CompatibleArith.funMap_one
  CompatibleArith.funMap_add CompatibleArith.funMap_mul CompatibleArith.relMap_lt

/-- Build a `CompatibleArith M` from existing `Zero`, `One`, `Add`, `Mul`, `LT` instances. -/
@[instance_reducible]
def compatibleArithOfArith (M : Type w) [Zero M] [One M] [Add M] [Mul M] [LT M] :
    CompatibleArith M where
  funMap
    | .zero, _ => 0
    | .one, _ => 1
    | .add, v => v 0 + v 1
    | .mul, v => v 0 * v 1
  RelMap
    | .lt, v => v 0 < v 1
  funMap_zero _ := rfl
  funMap_one _ := rfl
  funMap_add _ := rfl
  funMap_mul _ := rfl
  relMap_lt _ := Iff.rfl

/-- Canonical `L2.CompatibleArith ℕ` (and `L2.Structure ℕ`) for standard arithmetic on `ℕ`, scoped
to `L2` so downstream models can attach nonstandard structures on `ℕ` without diamonds. -/
scoped instance instCompatibleArithNat : CompatibleArith ℕ :=
  compatibleArithOfArith ℕ

@[simp] theorem subst_zero {α β : Type*} (σ : α → L2.Term β) :
    (0 : L2.Term α).subst σ = 0 := by
  dsimp [OfNat.ofNat, Zero.zero, Constants.term, Term.subst]
  congr 1
  exact Subsingleton.elim _ _

@[simp] theorem subst_one {α β : Type*} (σ : α → L2.Term β) :
    (1 : L2.Term α).subst σ = 1 := by
  dsimp [OfNat.ofNat, One.one, Constants.term, Term.subst]
  congr 1
  exact Subsingleton.elim _ _

@[simp] theorem subst_add {α β : Type*} (σ : α → L2.Term β) (t₁ t₂ : L2.Term α) :
    (t₁ + t₂).subst σ = t₁.subst σ + t₂.subst σ := by
  dsimp [HAdd.hAdd, Add.add, Functions.apply₂, Term.subst]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] theorem subst_mul {α β : Type*} (σ : α → L2.Term β) (t₁ t₂ : L2.Term α) :
    (t₁ * t₂).subst σ = t₁.subst σ * t₂.subst σ := by
  dsimp [HMul.hMul, Mul.mul, Functions.apply₂, Term.subst]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] theorem subst_natCast {α β : Type*} (σ : α → L2.Term β) (n : ℕ) :
    (n : L2.Term α).subst σ = n := by
  induction n with
  | zero => exact subst_zero σ
  | succ k ih =>
    cases k with
    | zero => exact subst_one σ
    | succ m =>
      change (natCastTerm (m + 1) + 1).subst σ = natCastTerm (m + 1) + 1
      rw [subst_add, subst_one]
      exact congrArg (· + 1) ih

@[simp] theorem subst_ofNat {α β : Type*} (σ : α → L2.Term β) (n : ℕ) [Nat.AtLeastTwo n] :
    (no_index (OfNat.ofNat n) : L2.Term α).subst σ = OfNat.ofNat n :=
  subst_natCast σ n

@[simp] theorem subst_pairTerm {α β : Type*} (σ : α → L2.Term β) (t₁ t₂ : L2.Term α) :
    (pairTerm t₁ t₂).subst σ = pairTerm (t₁.subst σ) (t₂.subst σ) := by
  simp [pairTerm]

@[simp] theorem relabel_zero {α β : Type*} (g : α → β) :
    (0 : L2.Term α).relabel g = 0 := by
  dsimp [OfNat.ofNat, Zero.zero, Constants.term, Term.relabel]
  congr 1
  exact Subsingleton.elim _ _

@[simp] theorem relabel_one {α β : Type*} (g : α → β) :
    (1 : L2.Term α).relabel g = 1 := by
  dsimp [OfNat.ofNat, One.one, Constants.term, Term.relabel]
  congr 1
  exact Subsingleton.elim _ _

@[simp] theorem relabel_add {α β : Type*} (g : α → β) (t₁ t₂ : L2.Term α) :
    (t₁ + t₂).relabel g = t₁.relabel g + t₂.relabel g := by
  dsimp [HAdd.hAdd, Add.add, Functions.apply₂, Term.relabel]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] theorem relabel_mul {α β : Type*} (g : α → β) (t₁ t₂ : L2.Term α) :
    (t₁ * t₂).relabel g = t₁.relabel g * t₂.relabel g := by
  dsimp [HMul.hMul, Mul.mul, Functions.apply₂, Term.relabel]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] theorem relabel_natCast {α β : Type*} (g : α → β) (n : ℕ) :
    (n : L2.Term α).relabel g = n := by
  induction n with
  | zero => exact relabel_zero g
  | succ k ih =>
    cases k with
    | zero => exact relabel_one g
    | succ m =>
      change (natCastTerm (m + 1) + 1).relabel g = natCastTerm (m + 1) + 1
      rw [relabel_add, relabel_one]
      exact congrArg (· + 1) ih

@[simp] theorem relabel_ofNat {α β : Type*} (g : α → β) (n : ℕ) [Nat.AtLeastTwo n] :
    (no_index (OfNat.ofNat n) : L2.Term α).relabel g = OfNat.ofNat n :=
  relabel_natCast g n

@[simp] theorem relabel_pairTerm {α β : Type*} (g : α → β) (t₁ t₂ : L2.Term α) :
    (pairTerm t₁ t₂).relabel g = pairTerm (t₁.relabel g) (t₂.relabel g) := by
  simp [pairTerm]

@[simp] theorem liftAt_zero {α : Type*} {n : ℕ} (n' m : ℕ) :
    (0 : L2.Term (α ⊕ Fin n)).liftAt n' m = 0 := by
  simp [Term.liftAt]

@[simp] theorem liftAt_one {α : Type*} {n : ℕ} (n' m : ℕ) :
    (1 : L2.Term (α ⊕ Fin n)).liftAt n' m = 1 := by
  simp [Term.liftAt]

@[simp] theorem liftAt_add {α : Type*} {n : ℕ} (n' m : ℕ) (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (t₁ + t₂).liftAt n' m = t₁.liftAt n' m + t₂.liftAt n' m := by
  simp [Term.liftAt]

@[simp] theorem liftAt_mul {α : Type*} {n : ℕ} (n' m : ℕ) (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (t₁ * t₂).liftAt n' m = t₁.liftAt n' m * t₂.liftAt n' m := by
  simp [Term.liftAt]

@[simp] theorem liftAt_natCast {α : Type*} {n : ℕ} (n' m k : ℕ) :
    (k : L2.Term (α ⊕ Fin n)).liftAt n' m = k := by
  simp [Term.liftAt]

@[simp] theorem liftAt_ofNat {α : Type*} {n : ℕ} (n' m k : ℕ) [Nat.AtLeastTwo k] :
    (no_index (OfNat.ofNat k) : L2.Term (α ⊕ Fin n)).liftAt n' m = OfNat.ofNat k :=
  liftAt_natCast n' m k

@[simp] theorem liftAt_pairTerm {α : Type*} {n : ℕ} (n' m : ℕ)
    (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (pairTerm t₁ t₂).liftAt n' m = pairTerm (t₁.liftAt n' m) (t₂.liftAt n' m) := by
  simp [Term.liftAt]

@[simp] theorem realize_ltFormula {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (ltFormula t₁ t₂ : SecondOrder.BoundedFormula L2 α β n s).Realize M v xs V Xs ↔
      lt (t₁.realize (Sum.elim v xs)) (t₂.realize (Sum.elim v xs)) := by
  dsimp [ltFormula, lt]
  simp only [SecondOrder.BoundedFormula.realize_rel]
  refine iff_of_eq (congrArg (Structure.RelMap (L := L2) ltRel) ?_)
  ext i
  fin_cases i <;> rfl

@[simp] theorem realize_leFormula {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (leFormula t₁ t₂ : SecondOrder.BoundedFormula L2 α β n s).Realize M v xs V Xs ↔
      le (t₁.realize (Sum.elim v xs)) (t₂.realize (Sum.elim v xs)) := by
  simp [leFormula, le]

@[simp] theorem realize_bAllN {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t : L2.Term (α ⊕ Fin n)) (φ : SecondOrder.BoundedFormula L2 α β (n + 1) s) :
    (bAllN t φ).Realize M v xs V Xs ↔
      ∀ x : N, lt x (t.realize (Sum.elim v xs)) → φ.Realize M v (Fin.snoc xs x) V Xs := by
  dsimp [bAllN]
  simp only [SecondOrder.BoundedFormula.realize_allN, SecondOrder.BoundedFormula.realize_imp,
    realize_ltFormula, FirstOrder.Language.Term.realize_var, Sum.elim_inr, Fin.snoc_last,
    FirstOrder.Language.Term.realize_liftAt_one_snoc]

@[simp] theorem realize_bExN {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t : L2.Term (α ⊕ Fin n)) (φ : SecondOrder.BoundedFormula L2 α β (n + 1) s) :
    (bExN t φ).Realize M v xs V Xs ↔
      ∃ x : N, lt x (t.realize (Sum.elim v xs)) ∧ φ.Realize M v (Fin.snoc xs x) V Xs := by
  dsimp [bExN]
  simp only [SecondOrder.BoundedFormula.realize_not, realize_bAllN, not_forall,
    Classical.not_not, exists_prop]

@[simp] theorem formula_realize_ltFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {v : α → N}
    {V : β → SecondOrder.CodedSet M} (t₁ t₂ : L2.Term (α ⊕ Fin 0)) :
    SecondOrder.Formula.Realize (ltFormula t₁ t₂ : SecondOrder.Formula L2 α β) M v V ↔
      lt (t₁.realize (Sum.elim v Fin.elim0)) (t₂.realize (Sum.elim v Fin.elim0)) :=
  realize_ltFormula t₁ t₂

@[simp] theorem formula_realize_leFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {v : α → N}
    {V : β → SecondOrder.CodedSet M} (t₁ t₂ : L2.Term (α ⊕ Fin 0)) :
    SecondOrder.Formula.Realize (leFormula t₁ t₂ : SecondOrder.Formula L2 α β) M v V ↔
      le (t₁.realize (Sum.elim v Fin.elim0)) (t₂.realize (Sum.elim v Fin.elim0)) :=
  realize_leFormula t₁ t₂

@[simp] theorem formula_realize_bAllN {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {v : α → N} {V : β → SecondOrder.CodedSet M}
    (t : L2.Term (α ⊕ Fin 0)) (φ : SecondOrder.BoundedFormula L2 α β 1 0) :
    SecondOrder.Formula.Realize (bAllN t φ) M v V ↔
      ∀ x : N, lt x (t.realize (Sum.elim v Fin.elim0)) →
        φ.Realize M v (Fin.snoc Fin.elim0 x) V Fin.elim0 :=
  realize_bAllN t φ

@[simp] theorem formula_realize_bExN {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {v : α → N} {V : β → SecondOrder.CodedSet M}
    (t : L2.Term (α ⊕ Fin 0)) (φ : SecondOrder.BoundedFormula L2 α β 1 0) :
    SecondOrder.Formula.Realize (bExN t φ) M v V ↔
      ∃ x : N, lt x (t.realize (Sum.elim v Fin.elim0)) ∧
        φ.Realize M v (Fin.snoc Fin.elim0 x) V Fin.elim0 :=
  realize_bExN t φ

@[simp] theorem sentence_realize_ltFormula {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} (t₁ t₂ : L2.Term (Empty ⊕ Fin 0)) :
    SecondOrder.Sentence.Realize M (ltFormula t₁ t₂ : SecondOrder.Sentence L2) ↔
      lt (N := N) (t₁.realize (Sum.elim Empty.elim Fin.elim0))
        (t₂.realize (Sum.elim Empty.elim Fin.elim0)) :=
  realize_ltFormula t₁ t₂

@[simp] theorem sentence_realize_leFormula {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} (t₁ t₂ : L2.Term (Empty ⊕ Fin 0)) :
    SecondOrder.Sentence.Realize M (leFormula t₁ t₂ : SecondOrder.Sentence L2) ↔
      le (N := N) (t₁.realize (Sum.elim Empty.elim Fin.elim0))
        (t₂.realize (Sum.elim Empty.elim Fin.elim0)) :=
  realize_leFormula t₁ t₂

@[simp] theorem sentence_realize_bAllN {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} (t : L2.Term (Empty ⊕ Fin 0))
    (φ : SecondOrder.BareFormula L2 1 0) :
    SecondOrder.Sentence.Realize M (bAllN t φ : SecondOrder.Sentence L2) ↔
      ∀ x : N, lt x (t.realize (Sum.elim Empty.elim Fin.elim0)) →
        φ.Realize M (Fin.snoc Fin.elim0 x) Fin.elim0 :=
  realize_bAllN t φ

@[simp] theorem sentence_realize_bExN {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} (t : L2.Term (Empty ⊕ Fin 0))
    (φ : SecondOrder.BareFormula L2 1 0) :
    SecondOrder.Sentence.Realize M (bExN t φ : SecondOrder.Sentence L2) ↔
      ∃ x : N, lt x (t.realize (Sum.elim Empty.elim Fin.elim0)) ∧
        φ.Realize M (Fin.snoc Fin.elim0 x) Fin.elim0 :=
  realize_bExN t φ

@[simp] theorem realize_zero {M : Type w} [L2.Structure M] {α : Type*} (v : α → M) :
    Term.realize (L := L2) v (0 : L2.Term α) = zero := by
  dsimp [OfNat.ofNat, Zero.zero, Constants.term, Term.realize, zero]
  congr 1
  exact Subsingleton.elim _ _

@[simp] theorem realize_one {M : Type w} [L2.Structure M] {α : Type*} (v : α → M) :
    Term.realize (L := L2) v (1 : L2.Term α) = one := by
  dsimp [OfNat.ofNat, One.one, Constants.term, Term.realize, one]
  congr 1
  exact Subsingleton.elim _ _

@[simp] theorem realize_add {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (t₁ t₂ : L2.Term α) :
    Term.realize (L := L2) v (t₁ + t₂) = add (t₁.realize v) (t₂.realize v) := by
  dsimp [HAdd.hAdd, Add.add, Functions.apply₂, Term.realize, add]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] theorem realize_mul {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (t₁ t₂ : L2.Term α) :
    Term.realize (L := L2) v (t₁ * t₂) = mul (t₁.realize v) (t₂.realize v) := by
  dsimp [HMul.hMul, Mul.mul, Functions.apply₂, Term.realize, mul]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] theorem realize_natCast {M : Type w} [L2.Structure M] {α : Type*} (v : α → M) (n : ℕ) :
    Term.realize (L := L2) v (n : L2.Term α) = numOfNat n := by
  induction n with
  | zero => exact realize_zero v
  | succ k ih =>
    cases k with
    | zero => exact realize_one v
    | succ m =>
      change Term.realize (L := L2) v (natCastTerm (m + 1) + 1) = add (numOfNat (m + 1)) one
      rw [realize_add, realize_one]
      exact congrArg (add · one) ih

@[simp] theorem realize_ofNat {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (n : ℕ) [Nat.AtLeastTwo n] :
    Term.realize (L := L2) v (no_index (OfNat.ofNat n) : L2.Term α) = numOfNat n :=
  realize_natCast v n

@[simp] theorem realize_pairTerm {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (t₁ t₂ : L2.Term α) :
    Term.realize (L := L2) v (pairTerm t₁ t₂) = pair (t₁.realize v) (t₂.realize v) := by
  simp only [pairTerm, pair, realize_add, realize_mul]

section CompatibleArith

variable {M : Type w} [Zero M] [One M] [Add M] [Mul M] [LT M] [CompatibleArith M]

@[simp] theorem zero_eq : (zero : M) = 0 :=
  CompatibleArith.funMap_zero _

@[simp] theorem one_eq : (one : M) = 1 :=
  CompatibleArith.funMap_one _

@[simp] theorem add_eq (x y : M) : add x y = x + y :=
  CompatibleArith.funMap_add ![x, y]

@[simp] theorem mul_eq (x y : M) : mul x y = x * y :=
  CompatibleArith.funMap_mul ![x, y]

@[simp] theorem lt_iff (x y : M) : lt x y ↔ x < y :=
  CompatibleArith.relMap_lt ![x, y]

theorem pair_eq (i j : M) : pair i j = (i + j) * (i + j) + i := by
  simp [pair]

end CompatibleArith

@[simp] theorem le_iff {M : Type w} [Zero M] [One M] [Add M] [Mul M] [PartialOrder M]
    [CompatibleArith M] (x y : M) : le x y ↔ x ≤ y := by
  dsimp [le]
  rw [lt_iff, le_iff_lt_or_eq]

@[simp] theorem numOfNat_eq {M : Type w} [AddMonoidWithOne M] [Mul M] [LT M]
    [CompatibleArith M] (n : ℕ) : (numOfNat n : M) = (n : M) := by
  induction n with
  | zero => simp [numOfNat]
  | succ k ih =>
    cases k with
    | zero => simp [numOfNat]
    | succ m => simp [numOfNat, ih, Nat.cast_succ]

end L2

section OmegaModels

/-- The ω-model `(ℕ, S)` for any nonempty collection `S : Set (Set ℕ)` [S, I.2]. -/
def omegaModel (S : Set (Set ℕ)) (hS : S.Nonempty) : SecondOrder.Model ℕ where
  sets := S
  nonempty_sets := hS

@[simp] theorem omegaModel_sets (S : Set (Set ℕ)) (hS : S.Nonempty) :
    (omegaModel S hS).sets = S :=
  rfl

/-- The intended standard model `(ℕ, P(ℕ))`. -/
def stdModel : SecondOrder.Model ℕ :=
  omegaModel Set.univ ⟨∅, Set.mem_univ _⟩

@[simp] theorem stdModel_sets : stdModel.sets = Set.univ :=
  rfl

end OmegaModels

namespace SecondOrder.BoundedFormula

open scoped SecondOrder

/-- Bounded (`Σ⁰₀`) formulas of `L₂` [S, II.1.2]. -/
inductive IsSigma00 {α : Type u'} {β : Type v'} :
    {n s : ℕ} → BoundedFormula L2 α β n s → Prop
  | falsum {n s : ℕ} : IsSigma00 (.falsum : BoundedFormula L2 α β n s)
  | equal {n s : ℕ} (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
      IsSigma00 (.equal t₁ t₂ : BoundedFormula L2 α β n s)
  | rel {n s l : ℕ} (R : L2.Relations l) (ts : Fin l → L2.Term (α ⊕ Fin n)) :
      IsSigma00 (.rel R ts)
  | mem {n s : ℕ} (t : L2.Term (α ⊕ Fin n)) (X : β ⊕ Fin s) : IsSigma00 (.mem t X)
  | imp {n s : ℕ} {φ ψ : BoundedFormula L2 α β n s} :
      IsSigma00 φ → IsSigma00 ψ → IsSigma00 (.imp φ ψ)
  | bAllN {n s : ℕ} (t : L2.Term (α ⊕ Fin n)) {φ : BoundedFormula L2 α β (n + 1) s} :
      IsSigma00 φ → IsSigma00 (L2.bAllN t φ)

namespace IsSigma00

theorem bot {α : Type u'} {β : Type v'} {n s : ℕ} :
    IsSigma00 (⊥ : BoundedFormula L2 α β n s) :=
  .falsum

theorem not {α : Type u'} {β : Type v'} {n s : ℕ} {φ : BoundedFormula L2 α β n s}
    (h : IsSigma00 φ) : IsSigma00 (∼φ) :=
  h.imp .falsum

theorem top {α : Type u'} {β : Type v'} {n s : ℕ} :
    IsSigma00 (⊤ : BoundedFormula L2 α β n s) :=
  .not .falsum

theorem sup {α : Type u'} {β : Type v'} {n s : ℕ} {φ ψ : BoundedFormula L2 α β n s}
    (hφ : IsSigma00 φ) (hψ : IsSigma00 ψ) : IsSigma00 (φ ⊔ ψ) :=
  (hφ.not).imp hψ

theorem inf {α : Type u'} {β : Type v'} {n s : ℕ} {φ ψ : BoundedFormula L2 α β n s}
    (hφ : IsSigma00 φ) (hψ : IsSigma00 ψ) : IsSigma00 (φ ⊓ ψ) :=
  (hφ.imp hψ.not).not

theorem iff {α : Type u'} {β : Type v'} {n s : ℕ} {φ ψ : BoundedFormula L2 α β n s}
    (hφ : IsSigma00 φ) (hψ : IsSigma00 ψ) : IsSigma00 (φ ⇔ ψ) :=
  (hφ.imp hψ).inf (hψ.imp hφ)

theorem bExN {α : Type u'} {β : Type v'} {n s : ℕ} (t : L2.Term (α ⊕ Fin n))
    {φ : BoundedFormula L2 α β (n + 1) s} (hφ : IsSigma00 φ) :
    IsSigma00 (L2.bExN t φ) :=
  (IsSigma00.bAllN t hφ.not).not

theorem ltFormula {α : Type u'} {β : Type v'} {n s : ℕ} (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    IsSigma00 (L2.ltFormula t₁ t₂ : BoundedFormula L2 α β n s) :=
  .rel (s := s) _ _

theorem leFormula {α : Type u'} {β : Type v'} {n s : ℕ} (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    IsSigma00 (L2.leFormula t₁ t₂ : BoundedFormula L2 α β n s) :=
  (ltFormula t₁ t₂).sup (.equal (s := s) t₁ t₂)

end IsSigma00

/-- Alternating quantifier levels `Σ⁰ₖ` (`isSigma = true`) and `Π⁰ₖ` (`isSigma = false`) over a
`Σ⁰₀` matrix, closed under weakening from `k` to `k + 1` and matching quantifier blocks
[S, II.1.2]. -/
inductive IsArithLevel {α : Type u'} {β : Type v'} :
    Bool → ℕ → {n s : ℕ} → BoundedFormula L2 α β n s → Prop
  | sigma00 {b : Bool} {n s : ℕ} {φ : BoundedFormula L2 α β n s} :
      φ.IsSigma00 → IsArithLevel b 0 φ
  | lift {b : Bool} {k n s : ℕ} {φ : BoundedFormula L2 α β n s} :
      IsArithLevel (!b) k φ → IsArithLevel b (k + 1) φ
  | exN {k n s : ℕ} {φ : BoundedFormula L2 α β (n + 1) s} :
      IsArithLevel true (k + 1) φ → IsArithLevel true (k + 1) φ.exN
  | allN {k n s : ℕ} {φ : BoundedFormula L2 α β (n + 1) s} :
      IsArithLevel false (k + 1) φ → IsArithLevel false (k + 1) φ.allN

@[simp] theorem IsArithLevel.zero_iff {α : Type u'} {β : Type v'} {b : Bool} {n s : ℕ}
    {φ : BoundedFormula L2 α β n s} :
    φ.IsArithLevel b 0 ↔ φ.IsSigma00 :=
  ⟨fun h => by cases h with | sigma00 hs => exact hs, fun h => .sigma00 h⟩

/-- `Σ⁰ₖ` formulas of `L₂`. -/
abbrev IsSigma0 {α : Type u'} {β : Type v'} (k : ℕ) {n s : ℕ}
    (φ : BoundedFormula L2 α β n s) : Prop :=
  φ.IsArithLevel true k

/-- `Π⁰ₖ` formulas of `L₂`. -/
abbrev IsPi0 {α : Type u'} {β : Type v'} (k : ℕ) {n s : ℕ}
    (φ : BoundedFormula L2 α β n s) : Prop :=
  φ.IsArithLevel false k

/-- Second-order quantifier-free formulas over `L` (no set quantifiers; free set variables allowed)
[S, III.1.1]. -/
inductive IsSetQF {L : FirstOrder.Language.{u, v}} {α : Type u'} {β : Type v'} :
    {n s : ℕ} → BoundedFormula L α β n s → Prop
  | falsum {n s : ℕ} : IsSetQF (.falsum : BoundedFormula L α β n s)
  | equal {n s : ℕ} (t₁ t₂ : L.Term (α ⊕ Fin n)) :
      IsSetQF (.equal t₁ t₂ : BoundedFormula L α β n s)
  | rel {n s l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
      IsSetQF (.rel R ts)
  | mem {n s : ℕ} (t : L.Term (α ⊕ Fin n)) (X : β ⊕ Fin s) : IsSetQF (.mem t X)
  | imp {n s : ℕ} {φ ψ : BoundedFormula L α β n s} :
      IsSetQF φ → IsSetQF ψ → IsSetQF (.imp φ ψ)
  | allN {n s : ℕ} {φ : BoundedFormula L α β (n + 1) s} :
      IsSetQF φ → IsSetQF (.allN φ)

/-- Arithmetical formulas of `L₂` (no set quantifiers; free set variables allowed) [S, III.1.1]. -/
abbrev IsArithmetical {α : Type u'} {β : Type v'} {n s : ℕ}
    (φ : BoundedFormula L2 α β n s) : Prop :=
  φ.IsSetQF

end SecondOrder.BoundedFormula

section Schemes

open scoped FirstOrder SecondOrder

/-- The eight basic axioms of second-order arithmetic, indexed for individual addressing
[S, I.2.4(i)]. -/
inductive BasicAxiom : Type
  | succNeZero : BasicAxiom
  | succInj : BasicAxiom
  | addZero : BasicAxiom
  | addSucc : BasicAxiom
  | mulZero : BasicAxiom
  | mulSucc : BasicAxiom
  | notLtZero : BasicAxiom
  | ltSucc : BasicAxiom
  deriving DecidableEq

/-- Explicit equivalence between `BasicAxiom` and `Fin 8`. -/
def BasicAxiom.equivFin : BasicAxiom ≃ Fin 8 where
  toFun
    | .succNeZero => 0
    | .succInj => 1
    | .addZero => 2
    | .addSucc => 3
    | .mulZero => 4
    | .mulSucc => 5
    | .notLtZero => 6
    | .ltSucc => 7
  invFun
    | 0 => .succNeZero
    | 1 => .succInj
    | 2 => .addZero
    | 3 => .addSucc
    | 4 => .mulZero
    | 5 => .mulSucc
    | 6 => .notLtZero
    | 7 => .ltSucc
  left_inv a := by cases a <;> rfl
  right_inv i := by fin_cases i <;> rfl

instance : Fintype BasicAxiom :=
  Fintype.ofEquiv (Fin 8) BasicAxiom.equivFin.symm

@[simp] theorem card_basicAxiom : Fintype.card BasicAxiom = 8 := by
  simp [Fintype.card_congr BasicAxiom.equivFin]

/-- The closed `L₂`-sentence corresponding to each `BasicAxiom`. -/
def BasicAxiom.sentence : BasicAxiom → SecondOrder.Sentence L2
  | .succNeZero => SecondOrder.BoundedFormula.alls (n := 1) (s := 0) (∼((&0 + 1) =' 0))
  | .succInj =>
    SecondOrder.BoundedFormula.alls (n := 2) (s := 0) (((&0 + 1) =' (&1 + 1)) ⟹ (&0 =' &1))
  | .addZero => SecondOrder.BoundedFormula.alls (n := 1) (s := 0) ((&0 + 0) =' &0)
  | .addSucc =>
    SecondOrder.BoundedFormula.alls (n := 2) (s := 0) ((&0 + (&1 + 1)) =' ((&0 + &1) + 1))
  | .mulZero => SecondOrder.BoundedFormula.alls (n := 1) (s := 0) ((&0 * 0) =' 0)
  | .mulSucc =>
    SecondOrder.BoundedFormula.alls (n := 2) (s := 0) ((&0 * (&1 + 1)) =' ((&0 * &1) + &0))
  | .notLtZero => SecondOrder.BoundedFormula.alls (n := 1) (s := 0) (∼(L2.ltFormula (&0) 0))
  | .ltSucc =>
    SecondOrder.BoundedFormula.alls (n := 2) (s := 0)
      (L2.ltFormula (&0) (&1 + 1) ⇔ (L2.ltFormula (&0) (&1) ⊔ (&0 =' &1)))

/-- The eight basic axioms of second-order arithmetic [S, I.2.4(i)]. -/
def basicAxioms : SecondOrder.Theory L2 :=
  Set.range BasicAxiom.sentence

/-- The second-order induction axiom [S, I.2.4(ii)]. -/
def setInd : SecondOrder.Sentence L2 :=
  SecondOrder.BoundedFormula.alls (n := 0) (s := 1) <|
    (.bdMem (0 : L2.Term (Empty ⊕ Fin 0)) 0 ⊓
      ∀ⁿ (.bdMem (&0) 0 ⟹ .bdMem (&0 + 1) 0)) ⟹
    ∀ⁿ (.bdMem (&0) 0)

/-- Induction instance for a formula `φ(x)` with induction variable at `Fin.last n` [S, II.1.3]. -/
def indInstance {n s : ℕ} (φ : SecondOrder.BareFormula L2 (n + 1) s) :
    SecondOrder.Sentence L2 :=
  SecondOrder.BoundedFormula.alls <|
    (φ.substLast 0 ⊓ ∀ⁿ (φ ⟹ φ.substLastShift (&(Fin.last n) + 1))) ⟹ ∀ⁿ φ

/-- The `Σ⁰ₖ` induction scheme [S, II.1.3]. -/
def sigma0kInd (k : ℕ) : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ : SecondOrder.BareFormula L2 (n + 1) s),
      φ.IsSigma0 k ∧ σ = indInstance φ }

/-- The `Π⁰ₖ` induction scheme [S, II.1.3]. -/
def pi0kInd (k : ℕ) : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ : SecondOrder.BareFormula L2 (n + 1) s),
      φ.IsPi0 k ∧ σ = indInstance φ }

/-- `L₂` bounding instance `(∀ z) [(∀ x < z)(∃ y) φ(x, y) → (∃ w)(∀ x < z)(∃ y < w) φ(x, y)]`
for `φ(params, x, y)` where `Fin.last n` (`castSucc`) is `x` and `Fin.last (n + 1)` is `y`
[DM, Def. 6.1.1]. -/
def boundInstance {n s : ℕ} (φ : SecondOrder.BareFormula L2 (n + 2) s) :
    SecondOrder.Sentence L2 :=
  let φAnt : SecondOrder.BareFormula L2 (n + 3) s :=
    φ.substBoundN (Fin.snoc (Fin.snoc (fun i : Fin n => &(i.castSucc.castSucc.castSucc))
      (&(Fin.last (n + 1)).castSucc)) (&(Fin.last (n + 2))))
  let φCons : SecondOrder.BareFormula L2 (n + 4) s :=
    φ.substBoundN (Fin.snoc (Fin.snoc (fun i : Fin n => &(i.castSucc.castSucc.castSucc.castSucc))
      (&(Fin.last (n + 2)).castSucc)) (&(Fin.last (n + 3))))
  SecondOrder.BoundedFormula.alls <|
    ∀ⁿ (L2.bAllN (&(Fin.last n)) (∃ⁿ φAnt) ⟹
      ∃ⁿ (L2.bAllN (&(Fin.last n).castSucc) (L2.bExN (&(Fin.last (n + 1)).castSucc) φCons)))

/-- The `Σ⁰ₖ` bounding (collection) scheme `BΣ⁰ₖ` [DM, Def. 6.1.1]. -/
def sigma0kBound (k : ℕ) : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ : SecondOrder.BareFormula L2 (n + 2) s),
      φ.IsSigma0 k ∧ σ = boundInstance φ }

/-- Comprehension instance `∃ X ∀ n, n ∈ X ↔ φ(n)` for `φ` not mentioning `X` [S, I.2.4(iii)]. -/
def caInstance {n s : ℕ} (φ : SecondOrder.BareFormula L2 (n + 1) s) :
    SecondOrder.Sentence L2 :=
  SecondOrder.BoundedFormula.alls
    (∃ˢ (∀ⁿ (.bdMem (&(Fin.last n)) (Fin.last s) ⇔ φ.liftS)))

/-- `Δ⁰ₖ` comprehension instance for `Σ⁰ₖ` `φ` and `Π⁰ₖ` `ψ` [S, II.1.4]. -/
def deltaCAInstance {n s : ℕ} (φ ψ : SecondOrder.BareFormula L2 (n + 1) s) :
    SecondOrder.Sentence L2 :=
  SecondOrder.BoundedFormula.alls <|
    (∀ⁿ (φ ⇔ ψ)) ⟹ (∃ˢ (∀ⁿ (.bdMem (&(Fin.last n)) (Fin.last s) ⇔ φ.liftS)))

/-- The `Δ⁰ₖ` comprehension scheme. -/
def delta0kCA (k : ℕ) : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ ψ : SecondOrder.BareFormula L2 (n + 1) s),
      φ.IsSigma0 k ∧ ψ.IsPi0 k ∧ σ = deltaCAInstance φ ψ }

/-- The `Δ⁰₁` comprehension scheme [S, II.1.4]. -/
abbrev delta01CA : SecondOrder.Theory L2 :=
  delta0kCA 1

/-- `Σ⁰₁` separation instance `¬(∃ n, φ₀(n) ∧ φ₁(n)) → ∃ X ∀ n, ...` [S, IV.4.4]. -/
def sepInstance {n s : ℕ} (φ₀ φ₁ : SecondOrder.BareFormula L2 (n + 1) s) :
    SecondOrder.Sentence L2 :=
  SecondOrder.BoundedFormula.alls <|
    (∼(∃ⁿ (φ₀ ⊓ φ₁))) ⟹
      (∃ˢ (∀ⁿ ((φ₀.liftS ⟹ .bdMem (&(Fin.last n)) (Fin.last s)) ⊓
        (φ₁.liftS ⟹ ∼(.bdMem (&(Fin.last n)) (Fin.last s))))))

/-- The `Σ⁰₁` separation scheme [S, IV.4.4]. -/
def sigma01Sep : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ₀ φ₁ : SecondOrder.BareFormula L2 (n + 1) s),
      φ₀.IsSigma0 1 ∧ φ₁.IsSigma0 1 ∧ σ = sepInstance φ₀ φ₁ }

/-- The `Σ⁰ₖ` comprehension scheme. -/
def sigma0kCA (k : ℕ) : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ : SecondOrder.BareFormula L2 (n + 1) s),
      φ.IsSigma0 k ∧ σ = caInstance φ }

/-- The arithmetical comprehension scheme [S, I.3.2, III.1.2]. -/
def arithCA : SecondOrder.Theory L2 :=
  { σ | ∃ (n s : ℕ) (φ : SecondOrder.BareFormula L2 (n + 1) s),
      φ.IsArithmetical ∧ σ = caInstance φ }

/-- The formal system `RCA₀` [S, II.1.5]. -/
def RCA0 : SecondOrder.Theory L2 :=
  basicAxioms ∪ sigma0kInd 1 ∪ delta01CA

/-- The formal system `ACA₀` [S, III.1.2]. -/
def ACA0 : SecondOrder.Theory L2 :=
  basicAxioms ∪ {setInd} ∪ arithCA

end Schemes

namespace SecondOrder.Model

open scoped FirstOrder SecondOrder

/-- Semantic characterization of an induction instance `indInstance φ` in `M`. -/
theorem satisfies_indInstance {N : Type w} [L2.Structure N] (M : Model N) {n s : ℕ}
    (φ : BareFormula L2 (n + 1) s) :
    M ⊨ indInstance φ ↔
      ∀ (ρ : Fin n → N) (σ : Fin s → CodedSet M),
        (φ.Realize M (Fin.snoc ρ L2.zero) σ ∧
          ∀ x : N, φ.Realize M (Fin.snoc ρ x) σ →
            φ.Realize M (Fin.snoc ρ (L2.add x L2.one)) σ) →
        ∀ x : N, φ.Realize M (Fin.snoc ρ x) σ := by
  simp only [indInstance, Sentence.realize_alls, BareFormula.Realize,
    BoundedFormula.realize_imp, BoundedFormula.realize_inf, BoundedFormula.realize_substLast,
    BoundedFormula.realize_allN, BoundedFormula.realize_substLastShift, L2.realize_zero,
    L2.realize_add, L2.realize_one, FirstOrder.Language.Term.realize_var, Function.comp_apply,
    Sum.elim_inr, Fin.snoc_last]
  refine forall₂_congr fun ρ σ => ?_
  have hcast : ∀ x : N, (fun i : Fin n => Fin.snoc (α := fun _ => N) ρ x i.castSucc) = ρ :=
    fun x => funext fun i => by simp [Fin.snoc_castSucc]
  simp only [hcast]

/-- Semantic characterization of a bounding instance `boundInstance φ` in `M`. -/
theorem satisfies_boundInstance {N : Type w} [L2.Structure N] (M : Model N) {n s : ℕ}
    (φ : BareFormula L2 (n + 2) s) :
    M ⊨ boundInstance φ ↔
      ∀ (ρ : Fin n → N) (σ : Fin s → CodedSet M) (z : N),
        (∀ x : N, L2.lt x z → ∃ y : N, φ.Realize M (Fin.snoc (Fin.snoc ρ x) y) σ) →
        ∃ w : N, ∀ x : N, L2.lt x z →
          ∃ y : N, L2.lt y w ∧ φ.Realize M (Fin.snoc (Fin.snoc ρ x) y) σ := by
  simp only [boundInstance, Sentence.realize_alls, BareFormula.Realize,
    BoundedFormula.realize_allN, BoundedFormula.realize_imp, L2.realize_bAllN,
    BoundedFormula.realize_exN, L2.realize_bExN, BoundedFormula.realize_substBoundN,
    FirstOrder.Language.Term.realize_var, Function.comp_apply, Sum.elim_inr, Fin.snoc_last,
    Fin.snoc_castSucc]
  refine forall₂_congr fun ρ σ => forall_congr' fun z => ?_
  let σAnt : Fin (n + 2) → L2.Term (Empty ⊕ Fin (n + 3)) :=
    Fin.snoc (Fin.snoc (fun j : Fin n => &(j.castSucc.castSucc.castSucc))
      (&(Fin.last (n + 1)).castSucc)) (&(Fin.last (n + 2)))
  have hAnt : ∀ x y : N,
      (fun i : Fin (n + 2) => FirstOrder.Language.Term.realize (L := L2)
        (Sum.elim Empty.elim (Fin.snoc (Fin.snoc (Fin.snoc ρ z) x) y)) (σAnt i)) =
        Fin.snoc (Fin.snoc ρ x) y := by
    intro x y
    ext i
    refine Fin.lastCases ?_ (Fin.lastCases ?_ ?_) i
    · simp [σAnt]
    · simp [σAnt]
    · intro k
      simp [σAnt, Fin.snoc_castSucc]
  let σCons : Fin (n + 2) → L2.Term (Empty ⊕ Fin (n + 4)) :=
    Fin.snoc (Fin.snoc (fun j : Fin n => &(j.castSucc.castSucc.castSucc.castSucc))
      (&(Fin.last (n + 2)).castSucc)) (&(Fin.last (n + 3)))
  have hCons : ∀ w x y : N,
      (fun i : Fin (n + 2) => FirstOrder.Language.Term.realize (L := L2)
        (Sum.elim Empty.elim (Fin.snoc (Fin.snoc (Fin.snoc (Fin.snoc ρ z) w) x) y))
        (σCons i)) = Fin.snoc (Fin.snoc ρ x) y := by
    intro w x y
    ext i
    refine Fin.lastCases ?_ (Fin.lastCases ?_ ?_) i
    · simp [σCons]
    · simp [σCons]
    · intro k
      simp [σCons, Fin.snoc_castSucc]
  have h1 :
      (∀ x : N, L2.lt x z → ∃ y : N, BoundedFormula.Realize φ M Empty.elim
        (fun i : Fin (n + 2) => FirstOrder.Language.Term.realize (L := L2)
          (Sum.elim Empty.elim (Fin.snoc (Fin.snoc (Fin.snoc ρ z) x) y)) (σAnt i))
        Empty.elim σ) ↔
      (∀ x : N, L2.lt x z → ∃ y : N, φ.Realize M (Fin.snoc (Fin.snoc ρ x) y) σ) := by
    simp only [BareFormula.Realize, hAnt]
  have h2 :
      (∃ w : N, ∀ x : N, L2.lt x z → ∃ y : N, L2.lt y w ∧ BoundedFormula.Realize φ M Empty.elim
        (fun i : Fin (n + 2) => FirstOrder.Language.Term.realize (L := L2)
          (Sum.elim Empty.elim (Fin.snoc (Fin.snoc (Fin.snoc (Fin.snoc ρ z) w) x) y))
          (σCons i)) Empty.elim σ) ↔
      (∃ w : N, ∀ x : N, L2.lt x z →
        ∃ y : N, L2.lt y w ∧ φ.Realize M (Fin.snoc (Fin.snoc ρ x) y) σ) := by
    simp only [BareFormula.Realize, hCons]
  exact imp_congr h1 h2

/-- Semantic characterization of a comprehension instance `caInstance φ` in `M`. -/
theorem satisfies_caInstance {N : Type w} [L2.Structure N] (M : Model N) {n s : ℕ}
    (φ : BareFormula L2 (n + 1) s) :
    M ⊨ caInstance φ ↔
      ∀ (ρ : Fin n → N) (σ : Fin s → CodedSet M),
        ∃ X : CodedSet M, ∀ x : N, x ∈ X ↔ φ.Realize M (Fin.snoc ρ x) σ := by
  simp only [caInstance, Sentence.realize_alls, BareFormula.Realize, BoundedFormula.realize_exS,
    BoundedFormula.realize_allN, BoundedFormula.realize_iff, BoundedFormula.realize_bdMem,
    BoundedFormula.realize_liftS, FirstOrder.Language.Term.realize_var, Function.comp_apply,
    Sum.elim_inr, Fin.snoc_last, Fin.snoc_castSucc]

/-- Semantic characterization of a `Δ⁰ₖ` comprehension instance `deltaCAInstance φ ψ` in `M`. -/
theorem satisfies_deltaCAInstance {N : Type w} [L2.Structure N] (M : Model N) {n s : ℕ}
    (φ ψ : BareFormula L2 (n + 1) s) :
    M ⊨ deltaCAInstance φ ψ ↔
      ∀ (ρ : Fin n → N) (σ : Fin s → CodedSet M),
        (∀ x : N, φ.Realize M (Fin.snoc ρ x) σ ↔ ψ.Realize M (Fin.snoc ρ x) σ) →
        ∃ X : CodedSet M, ∀ x : N, x ∈ X ↔ φ.Realize M (Fin.snoc ρ x) σ := by
  simp only [deltaCAInstance, Sentence.realize_alls, BareFormula.Realize,
    BoundedFormula.realize_imp, BoundedFormula.realize_allN, BoundedFormula.realize_iff,
    BoundedFormula.realize_exS, BoundedFormula.realize_bdMem, BoundedFormula.realize_liftS,
    FirstOrder.Language.Term.realize_var, Function.comp_apply, Sum.elim_inr, Fin.snoc_last,
    Fin.snoc_castSucc]

/-- Semantic characterization of a `Σ⁰₁` separation instance `sepInstance φ₀ φ₁` in `M`. -/
theorem satisfies_sepInstance {N : Type w} [L2.Structure N] (M : Model N) {n s : ℕ}
    (φ₀ φ₁ : BareFormula L2 (n + 1) s) :
    M ⊨ sepInstance φ₀ φ₁ ↔
      ∀ (ρ : Fin n → N) (σ : Fin s → CodedSet M),
        (¬ ∃ x : N, φ₀.Realize M (Fin.snoc ρ x) σ ∧ φ₁.Realize M (Fin.snoc ρ x) σ) →
        ∃ X : CodedSet M, ∀ x : N,
          (φ₀.Realize M (Fin.snoc ρ x) σ → x ∈ X) ∧
          (φ₁.Realize M (Fin.snoc ρ x) σ → x ∉ X) := by
  simp only [sepInstance, Sentence.realize_alls, BareFormula.Realize,
    BoundedFormula.realize_imp, BoundedFormula.realize_not, BoundedFormula.realize_exN,
    BoundedFormula.realize_inf, BoundedFormula.realize_exS, BoundedFormula.realize_allN,
    BoundedFormula.realize_bdMem, BoundedFormula.realize_liftS,
    FirstOrder.Language.Term.realize_var, Function.comp_apply, Sum.elim_inr,
    Fin.snoc_last, Fin.snoc_castSucc]

end SecondOrder.Model

section SubsystemRelations

open scoped SecondOrder L2

/-- Sanity witness: the standard model satisfies `ACA₀` (and hence `RCA₀`) [S, I.2–3]. -/
theorem stdModel_models_ACA0 : stdModel ⊨ ACA0 := by
  sorry

/-- Every model of `ACA₀` is a model of `RCA₀` [S, III.1]. -/
theorem models_RCA0_of_models_ACA0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    (hM : M ⊨ ACA0) : M ⊨ RCA0 := by
  sorry

end SubsystemRelations

/-! ## Layer 1: ω-models (Turing ideals, Scott sets, and jump ideals) -/

/-- A **Turing ideal**: nonempty, closed under parity join, and downward closed under Turing
reducibility [S, II.1.7; DM, 4.6.1]. -/
structure IsTuringIdeal (S : Set (Set ℕ)) : Prop where
  nonempty : S.Nonempty
  join_mem : ∀ {X Y}, X ∈ S → Y ∈ S → X.join Y ∈ S
  downward : ∀ {X Y}, Y ∈ S → TuringReducible X.oracle Y.oracle → X ∈ S

/-- The collection `REC` of all computable sets of natural numbers [S, II.1.8; DM, 4.6.6]. -/
def REC : Set (Set ℕ) :=
  {X : Set ℕ | ComputablePred (· ∈ X)}

/-- The minimum `ω`-model `(ℕ, REC)` of `RCA₀` [S, II.1.8]. -/
def recModel : SecondOrder.Model ℕ :=
  omegaModel REC ⟨∅, ⟨fun _ => isFalse False.elim, Computable.const false⟩⟩

@[simp] theorem recModel_sets : recModel.sets = REC :=
  rfl

theorem isTuringIdeal_REC : IsTuringIdeal REC := by
  sorry

theorem REC_subset_of_isTuringIdeal {S : Set (Set ℕ)} (hS : IsTuringIdeal S) : REC ⊆ S := by
  sorry

/-- A **tree** on `α` represented via `List α`: downward closed under prefix. -/
def IsTree {α : Type*} (T : Set (List α)) : Prop :=
  ∀ {σ τ : List α}, τ <+: σ → σ ∈ T → τ ∈ T

/-- An infinite tree on `α`. -/
def IsInfiniteTree {α : Type*} (T : Set (List α)) : Prop :=
  IsTree T ∧ T.Infinite

/-- A tree `T ⊆ List α` is finitely branching if each node has finitely many immediate children. -/
def IsFinitelyBranching {α : Type*} (T : Set (List α)) : Prop :=
  ∀ σ ∈ T, { a : α | σ ++ [a] ∈ T }.Finite

/-- An infinite path `f : ℕ → α` through a tree `T ⊆ List α`. -/
def IsPath {α : Type*} (f : ℕ → α) (T : Set (List α)) : Prop :=
  ∀ n : ℕ, List.ofFn (fun i : Fin n => f i) ∈ T

/-- Encode a tree `T ⊆ List α` as a subset of `ℕ` via `Encodable.encode`. -/
def encodeTree {α : Type*} [Encodable α] (T : Set (List α)) : Set ℕ :=
  Encodable.encode '' T

/-- A **binary tree** on `ℕ` represented via `List Bool`: downward closed under prefix. -/
abbrev IsBinaryTree : Set (List Bool) → Prop :=
  IsTree

/-- An infinite binary tree. -/
abbrev IsInfiniteBinaryTree : Set (List Bool) → Prop :=
  IsInfiniteTree

/-- A tree on `ℕ` represented via `List ℕ`. -/
abbrev IsNatTree : Set (List ℕ) → Prop :=
  IsTree

/-- An infinite path `f : ℕ → ℕ` through a tree `T ⊆ List ℕ`. -/
abbrev IsNatPath : (ℕ → ℕ) → Set (List ℕ) → Prop :=
  IsPath

/-- Encode a tree `T ⊆ List ℕ` as a subset of `ℕ`. -/
abbrev encodeNatTree : Set (List ℕ) → Set ℕ :=
  encodeTree

/-- Code an infinite path `f : ℕ → Bool` as `{n | f n = true}`. -/
def pathSet (f : ℕ → Bool) : Set ℕ :=
  {n | f n = true}

/-- A **Scott set**: a Turing ideal closed under infinite paths through coded infinite binary
trees [S, VIII.2; DM, 4.6.3]. -/
structure IsScottSet (S : Set (Set ℕ)) : Prop extends IsTuringIdeal S where
  has_path : ∀ T : Set (List Bool), IsInfiniteBinaryTree T → encodeTree T ∈ S →
    ∃ f : ℕ → Bool, IsPath f T ∧ pathSet f ∈ S

theorem isScottSet_univ : IsScottSet Set.univ := by
  sorry

/-- A **jump ideal**: a Turing ideal closed under the Turing jump [S, VIII.1; DM, 5.6.3]. -/
structure IsJumpIdeal (S : Set (Set ℕ)) : Prop extends IsTuringIdeal S where
  jump_mem : ∀ {X}, X ∈ S → X.jump ∈ S

/-- The collection `ARITH` of all arithmetical sets of natural numbers [S, VIII.1.11; DM, 5.6.4]. -/
def ARITH : Set (Set ℕ) :=
  {X : Set ℕ | ∃ n : ℕ, TuringReducible X.oracle (Set.jump^[n] ∅).oracle}

theorem isJumpIdeal_ARITH : IsJumpIdeal ARITH := by
  sorry

theorem ARITH_subset_of_isJumpIdeal {S : Set (Set ℕ)} (hS : IsJumpIdeal S) : ARITH ⊆ S := by
  sorry

theorem isScottSet_of_isJumpIdeal {S : Set (Set ℕ)} (hS : IsJumpIdeal S) : IsScottSet S := by
  sorry

/-! ## Layer 2: Internal coding and WKL₀ in arbitrary models of RCA₀ -/

namespace SecondOrder

open scoped SecondOrder

namespace CodedSet

/-- Internal infiniteness (unboundedness in `N`): distinct from ambient `Set.Infinite` [S, II]. -/
protected def Infinite {N : Type w} [L2.Structure N] {M : Model N} (X : CodedSet M) : Prop :=
  ∀ a : N, ∃ x ∈ X, L2.lt a x

end CodedSet

namespace Model

section Coding

variable {N : Type w} [L2.Structure N]

/-- `f : dom → N` is coded in `M` by its graph `{(x, f x) | x ∈ dom} ∈ M.sets`. -/
def IsCodedFun (M : Model N) (dom : Set N) (f : N → N) : Prop :=
  { p : N | ∃ x ∈ dom, p = L2.pair x (f x) } ∈ M.sets

/-- Binary coded function `dom₁ × dom₂ → N` in an `L₂`-model `M`. -/
def IsCodedFun2 (M : Model N) (dom₁ dom₂ : Set N) (f : N → N → N) : Prop :=
  { p : N | ∃ x ∈ dom₁, ∃ y ∈ dom₂, p = L2.pair (L2.pair x y) (f x y) } ∈ M.sets

end Coding

end Model

end SecondOrder

namespace L2

open scoped SecondOrder

section Coding

variable {N : Type w} [L2.Structure N]

/-- Membership predicate `i ∈ (k, m, n)` for Gödel's `β`-encoding:
`i < k ∧ ∃ q < n + 1, (m·(i + 1) + 1) · q = n` (`Σ⁰₀`) [S, II.2.5; DM, 5.5.5]. -/
def BetaMem (k m n i : N) : Prop :=
  L2.lt i k ∧ ∃ q : N, L2.lt q (L2.add n L2.one) ∧
    L2.mul (L2.add (L2.mul m (L2.add i L2.one)) L2.one) q = n

/-- `c = (k, (m, n))` represents `X : Set N` via Gödel's `β`-encoding [S, II.2.5; DM, 5.5.5]. -/
def RepresentsFiniteSet (c : N) (X : Set N) : Prop :=
  ∃ k m n : N, c = L2.pair k (L2.pair m n) ∧ ∀ i : N, i ∈ X ↔ L2.BetaMem k m n i

/-- `c` is the least representative (the canonical code) of `X` [S, II.2.5; DM, 5.5.5]. -/
def CodesFiniteSet (c : N) (X : Set N) : Prop :=
  L2.RepresentsFiniteSet c X ∧ ∀ c' : N, L2.lt c' c → ¬ L2.RepresentsFiniteSet c' X

/-- `c = (k, (m, n))` is the canonical (`<`-least) `β`-code for its represented set inside `N`
(purely first-order, bounded `Σ⁰₀`, without ambient sets). -/
def IsCanonBeta (c k m n : N) : Prop :=
  c = L2.pair k (L2.pair m n) ∧
  ∀ c' : N, L2.lt c' c →
    ∀ k' : N, L2.lt k' (L2.add c' L2.one) →
    ∀ m' : N, L2.lt m' (L2.add c' L2.one) →
    ∀ n' : N, L2.lt n' (L2.add c' L2.one) →
      c' = L2.pair k' (L2.pair m' n') →
      ¬ ∀ i : N, L2.lt i (L2.add k k') → (L2.BetaMem k' m' n' i ↔ L2.BetaMem k m n i)

/-- `s` canonically codes a finite sequence of length `l` in `N` (`Σ⁰₀`) [S, II.2.6]. -/
def IsSeqCode (s l : N) : Prop :=
  ∃ k : N, L2.lt k (L2.add s L2.one) ∧
    ∃ m : N, L2.lt m (L2.add s L2.one) ∧
    ∃ n : N, L2.lt n (L2.add s L2.one) ∧
      L2.IsCanonBeta s k m n ∧
      (∀ p : N, L2.lt p k → L2.BetaMem k m n p →
        ∃ i : N, L2.lt i l ∧ ∃ j : N, L2.lt j k ∧ p = L2.pair i j) ∧
      (∀ i : N, L2.lt i l →
        ∃ j : N, L2.lt j k ∧ L2.BetaMem k m n (L2.pair i j) ∧
          ∀ j' : N, L2.lt j' k → L2.BetaMem k m n (L2.pair i j') → j' = j)

/-- Entry `s(i) = j` of coded sequence `s` (`Σ⁰₀`) [S, II.2.6]. -/
def SeqAt (s i j : N) : Prop :=
  ∃ k : N, L2.lt k (L2.add s L2.one) ∧
    ∃ m : N, L2.lt m (L2.add s L2.one) ∧
    ∃ n : N, L2.lt n (L2.add s L2.one) ∧
      L2.IsCanonBeta s k m n ∧ L2.BetaMem k m n (L2.pair i j)

/-- Coded binary sequence of length `l`: every entry is `0` or `1` (`Σ⁰₀`) [S, I.10.1]. -/
def IsBinarySeqCode (s l : N) : Prop :=
  L2.IsSeqCode s l ∧
    ∀ i : N, L2.lt i l → ∀ j : N, L2.lt j (L2.add s L2.one) →
      L2.SeqAt s i j → j = L2.zero ∨ j = L2.one

/-- `s` is an initial segment of `t` as coded sequences in `N` (`Σ⁰₀`) [S, II.2.6]. -/
def IsSeqPrefix (s t : N) : Prop :=
  ∃ l₁ : N, L2.lt l₁ (L2.add s L2.one) ∧
    ∃ l₂ : N, L2.lt l₂ (L2.add t L2.one) ∧
      L2.IsSeqCode s l₁ ∧ L2.IsSeqCode t l₂ ∧ L2.le l₁ l₂ ∧
      ∀ i : N, L2.lt i l₁ → ∀ j : N, L2.lt j (L2.add s (L2.add t L2.one)) →
        (L2.SeqAt s i j ↔ L2.SeqAt t i j)

/-- `s'` extends coded sequence `s` (of length `l`) by appending `j` [S, II.2.6]. -/
def ExtendsSeq (s l j s' : N) : Prop :=
  L2.IsSeqCode s l ∧ L2.IsSeqCode s' (L2.add l L2.one) ∧
    (∀ i y : N, L2.lt i l → (L2.SeqAt s i y ↔ L2.SeqAt s' i y)) ∧ L2.SeqAt s' l j

/-- `s` codes a strictly increasing sequence of length `n` in `N`. -/
def IsIncSeq (s n : N) : Prop :=
  L2.IsSeqCode s n ∧
    ∀ i₁ i₂ y₁ y₂ : N, L2.lt i₁ i₂ → L2.lt i₂ n → L2.SeqAt s i₁ y₁ → L2.SeqAt s i₂ y₂ →
      L2.lt y₁ y₂

end Coding

section WKLFormulas

open scoped FirstOrder SecondOrder
open SecondOrder.Term

/-- Bounded `Σ⁰₀` formula expressing `L2.BetaMem` on open terms. -/
def betaMemFormula {α : Type u'} {β : Type v'} {n s : ℕ} (k m nr i : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  L2.ltFormula i k ⊓
    L2.bExN (nr + 1)
      ((((liftEnd 1 m * (liftEnd 1 i + 1)) + 1) * &(Fin.last n)) =' liftEnd 1 nr)

theorem isSigma00_betaMemFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (k m nr i : L2.Term (α ⊕ Fin n)) :
    (betaMemFormula (β := β) k m nr i : SecondOrder.BoundedFormula L2 α β n s).IsSigma00 :=
  (SecondOrder.BoundedFormula.IsSigma00.ltFormula _ _).inf
    (SecondOrder.BoundedFormula.IsSigma00.bExN _ (.equal _ _))

@[simp] theorem realize_betaMemFormula {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (k m nr i : L2.Term (α ⊕ Fin n)) :
    (betaMemFormula (β := β) k m nr i : SecondOrder.BoundedFormula L2 α β n s).Realize
        M v xs V Xs ↔
      L2.BetaMem (k.realize (Sum.elim v xs)) (m.realize (Sum.elim v xs))
        (nr.realize (Sum.elim v xs)) (i.realize (Sum.elim v xs)) := by
  simp [betaMemFormula, L2.BetaMem, liftEnd]

/-- Bounded `Σ⁰₀` formula expressing `L2.IsCanonBeta` on open terms. -/
def isCanonBetaFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (c k m nr : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  (c =' L2.pairTerm k (L2.pairTerm m nr)) ⊓
    L2.bAllN c
      (L2.bAllN (&(Fin.last n) + 1)
        (L2.bAllN (&(Fin.last n).castSucc + 1)
          (L2.bAllN (&(Fin.last n).castSucc.castSucc + 1)
            ((&(Fin.last n).castSucc.castSucc.castSucc ='
                L2.pairTerm (&(Fin.last (n + 1)).castSucc.castSucc)
                  (L2.pairTerm (&(Fin.last (n + 2)).castSucc) (&(Fin.last (n + 3))))) ⟹
              ∼(L2.bAllN (liftEnd 4 k + &(Fin.last (n + 1)).castSucc.castSucc)
                (betaMemFormula (&(Fin.last (n + 1)).castSucc.castSucc.castSucc)
                    (&(Fin.last (n + 2)).castSucc.castSucc) (&(Fin.last (n + 3)).castSucc)
                    (&(Fin.last (n + 4))) ⇔
                  betaMemFormula (liftEnd 5 k) (liftEnd 5 m) (liftEnd 5 nr)
                    (&(Fin.last (n + 4)))))))))

theorem isSigma00_isCanonBetaFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (c k m nr : L2.Term (α ⊕ Fin n)) :
    (isCanonBetaFormula (β := β) c k m nr : SecondOrder.BoundedFormula L2 α β n s).IsSigma00 :=
  (SecondOrder.BoundedFormula.IsSigma00.equal (s := s) _ _).inf
    (SecondOrder.BoundedFormula.IsSigma00.bAllN _
      (SecondOrder.BoundedFormula.IsSigma00.bAllN _
        (SecondOrder.BoundedFormula.IsSigma00.bAllN _
          (SecondOrder.BoundedFormula.IsSigma00.bAllN _
            ((SecondOrder.BoundedFormula.IsSigma00.equal _ _).imp
              (SecondOrder.BoundedFormula.IsSigma00.bAllN _
                ((isSigma00_betaMemFormula _ _ _ _).iff
                  (isSigma00_betaMemFormula _ _ _ _))).not)))))

@[simp] theorem realize_isCanonBetaFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (c k m nr : L2.Term (α ⊕ Fin n)) :
    (isCanonBetaFormula (β := β) c k m nr : SecondOrder.BoundedFormula L2 α β n s).Realize
        M v xs V Xs ↔
      L2.IsCanonBeta (c.realize (Sum.elim v xs)) (k.realize (Sum.elim v xs))
        (m.realize (Sum.elim v xs)) (nr.realize (Sum.elim v xs)) := by
  simp [isCanonBetaFormula, L2.IsCanonBeta, liftEnd]

/-- Bounded `Σ⁰₀` formula expressing `L2.SeqAt sc i j`. -/
def seqAtFormula {α : Type u'} {β : Type v'} {n s : ℕ} (sc i j : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  L2.bExN (sc + 1)
    (L2.bExN (liftEnd 1 sc + 1)
      (L2.bExN (liftEnd 2 sc + 1)
        (isCanonBetaFormula (liftEnd 3 sc)
            (&(Fin.last n).castSucc.castSucc) (&(Fin.last (n + 1)).castSucc) (&(Fin.last (n + 2))) ⊓
          betaMemFormula (&(Fin.last n).castSucc.castSucc) (&(Fin.last (n + 1)).castSucc)
            (&(Fin.last (n + 2))) (L2.pairTerm (liftEnd 3 i) (liftEnd 3 j)))))

theorem isSigma00_seqAtFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (sc i j : L2.Term (α ⊕ Fin n)) :
    (seqAtFormula (β := β) sc i j : SecondOrder.BoundedFormula L2 α β n s).IsSigma00 :=
  SecondOrder.BoundedFormula.IsSigma00.bExN _
    (SecondOrder.BoundedFormula.IsSigma00.bExN _
      (SecondOrder.BoundedFormula.IsSigma00.bExN _
        ((isSigma00_isCanonBetaFormula _ _ _ _).inf (isSigma00_betaMemFormula _ _ _ _))))

@[simp] theorem realize_seqAtFormula {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (sc i j : L2.Term (α ⊕ Fin n)) :
    (seqAtFormula (β := β) sc i j : SecondOrder.BoundedFormula L2 α β n s).Realize
        M v xs V Xs ↔
      L2.SeqAt (sc.realize (Sum.elim v xs)) (i.realize (Sum.elim v xs))
        (j.realize (Sum.elim v xs)) := by
  simp [seqAtFormula, L2.SeqAt, liftEnd]

/-- Bounded `Σ⁰₀` formula expressing `L2.IsSeqCode sc lc`. -/
def isSeqCodeFormula {α : Type u'} {β : Type v'} {n s : ℕ} (sc lc : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  L2.bExN (sc + 1)
    (L2.bExN (liftEnd 1 sc + 1)
      (L2.bExN (liftEnd 2 sc + 1)
        (isCanonBetaFormula (liftEnd 3 sc)
            (&(Fin.last n).castSucc.castSucc) (&(Fin.last (n + 1)).castSucc) (&(Fin.last (n + 2))) ⊓
          L2.bAllN (&(Fin.last n).castSucc.castSucc)
            (betaMemFormula (&(Fin.last n).castSucc.castSucc.castSucc)
                (&(Fin.last (n + 1)).castSucc.castSucc) (&(Fin.last (n + 2)).castSucc)
                (&(Fin.last (n + 3))) ⟹
              L2.bExN (liftEnd 4 lc)
                (L2.bExN (&(Fin.last n).castSucc.castSucc.castSucc.castSucc)
                  (&(Fin.last (n + 3)).castSucc.castSucc ='
                    L2.pairTerm (&(Fin.last (n + 4)).castSucc) (&(Fin.last (n + 5)))))) ⊓
          L2.bAllN (liftEnd 3 lc)
            (L2.bExN (&(Fin.last n).castSucc.castSucc.castSucc)
              (betaMemFormula (&(Fin.last n).castSucc.castSucc.castSucc.castSucc)
                  (&(Fin.last (n + 1)).castSucc.castSucc.castSucc)
                  (&(Fin.last (n + 2)).castSucc.castSucc)
                  (L2.pairTerm (&(Fin.last (n + 3)).castSucc) (&(Fin.last (n + 4)))) ⊓
                L2.bAllN (&(Fin.last n).castSucc.castSucc.castSucc.castSucc)
                  (betaMemFormula (&(Fin.last n).castSucc.castSucc.castSucc.castSucc.castSucc)
                      (&(Fin.last (n + 1)).castSucc.castSucc.castSucc.castSucc)
                      (&(Fin.last (n + 2)).castSucc.castSucc.castSucc)
                      (L2.pairTerm (&(Fin.last (n + 3)).castSucc.castSucc) (&(Fin.last (n + 5)))) ⟹
                    (&(Fin.last (n + 5)) =' &(Fin.last (n + 4)).castSucc)))))))

theorem isSigma00_isSeqCodeFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (sc lc : L2.Term (α ⊕ Fin n)) :
    (isSeqCodeFormula (β := β) sc lc : SecondOrder.BoundedFormula L2 α β n s).IsSigma00 :=
  SecondOrder.BoundedFormula.IsSigma00.bExN _
    (SecondOrder.BoundedFormula.IsSigma00.bExN _
      (SecondOrder.BoundedFormula.IsSigma00.bExN _
        (((isSigma00_isCanonBetaFormula _ _ _ _).inf
          (SecondOrder.BoundedFormula.IsSigma00.bAllN _
            ((isSigma00_betaMemFormula _ _ _ _).imp
              (SecondOrder.BoundedFormula.IsSigma00.bExN _
                (SecondOrder.BoundedFormula.IsSigma00.bExN _ (.equal _ _)))))).inf
          (SecondOrder.BoundedFormula.IsSigma00.bAllN _
            (SecondOrder.BoundedFormula.IsSigma00.bExN _
              ((isSigma00_betaMemFormula _ _ _ _).inf
                (SecondOrder.BoundedFormula.IsSigma00.bAllN _
                  ((isSigma00_betaMemFormula _ _ _ _).imp (.equal _ _)))))))))

@[simp] theorem realize_isSeqCodeFormula {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (sc lc : L2.Term (α ⊕ Fin n)) :
    (isSeqCodeFormula (β := β) sc lc : SecondOrder.BoundedFormula L2 α β n s).Realize
        M v xs V Xs ↔
      L2.IsSeqCode (sc.realize (Sum.elim v xs)) (lc.realize (Sum.elim v xs)) := by
  simp [isSeqCodeFormula, L2.IsSeqCode, liftEnd, and_assoc]

/-- Bounded `Σ⁰₀` formula expressing `L2.IsBinarySeqCode sc lc`. -/
def isBinarySeqCodeFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (sc lc : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  isSeqCodeFormula sc lc ⊓
    L2.bAllN lc
      (L2.bAllN (liftEnd 1 sc + 1)
        (seqAtFormula (liftEnd 2 sc) (&(Fin.last n).castSucc) (&(Fin.last (n + 1))) ⟹
          ((&(Fin.last (n + 1)) =' 0) ⊔ (&(Fin.last (n + 1)) =' 1))))

theorem isSigma00_isBinarySeqCodeFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (sc lc : L2.Term (α ⊕ Fin n)) :
    (isBinarySeqCodeFormula (β := β) sc lc : SecondOrder.BoundedFormula L2 α β n s).IsSigma00 :=
  (isSigma00_isSeqCodeFormula _ _).inf
    (SecondOrder.BoundedFormula.IsSigma00.bAllN _
      (SecondOrder.BoundedFormula.IsSigma00.bAllN _
        ((isSigma00_seqAtFormula _ _ _).imp
          ((SecondOrder.BoundedFormula.IsSigma00.equal _ _).sup
            (SecondOrder.BoundedFormula.IsSigma00.equal _ _)))))

@[simp] theorem realize_isBinarySeqCodeFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (sc lc : L2.Term (α ⊕ Fin n)) :
    (isBinarySeqCodeFormula (β := β) sc lc : SecondOrder.BoundedFormula L2 α β n s).Realize
        M v xs V Xs ↔
      L2.IsBinarySeqCode (sc.realize (Sum.elim v xs)) (lc.realize (Sum.elim v xs)) := by
  simp [isBinarySeqCodeFormula, L2.IsBinarySeqCode, liftEnd]

/-- Bounded `Σ⁰₀` formula expressing `L2.IsSeqPrefix sc tc`. -/
def isSeqPrefixFormula {α : Type u'} {β : Type v'} {n s : ℕ} (sc tc : L2.Term (α ⊕ Fin n)) :
    SecondOrder.BoundedFormula L2 α β n s :=
  L2.bExN (sc + 1)
    (L2.bExN (liftEnd 1 tc + 1)
      (isSeqCodeFormula (liftEnd 2 sc) (&(Fin.last n).castSucc) ⊓
        isSeqCodeFormula (liftEnd 2 tc) (&(Fin.last (n + 1))) ⊓
        L2.leFormula (&(Fin.last n).castSucc) (&(Fin.last (n + 1))) ⊓
        L2.bAllN (&(Fin.last n).castSucc)
          (L2.bAllN (liftEnd 3 sc + (liftEnd 3 tc + 1))
            (seqAtFormula (liftEnd 4 sc)
                (&(Fin.last (n + 2)).castSucc) (&(Fin.last (n + 3))) ⇔
              seqAtFormula (liftEnd 4 tc)
                (&(Fin.last (n + 2)).castSucc) (&(Fin.last (n + 3)))))))

theorem isSigma00_isSeqPrefixFormula {α : Type u'} {β : Type v'} {n s : ℕ}
    (sc tc : L2.Term (α ⊕ Fin n)) :
    (isSeqPrefixFormula (β := β) sc tc : SecondOrder.BoundedFormula L2 α β n s).IsSigma00 :=
  SecondOrder.BoundedFormula.IsSigma00.bExN _
    (SecondOrder.BoundedFormula.IsSigma00.bExN _
      ((((isSigma00_isSeqCodeFormula _ _).inf (isSigma00_isSeqCodeFormula _ _)).inf
          (SecondOrder.BoundedFormula.IsSigma00.leFormula _ _)).inf
        (SecondOrder.BoundedFormula.IsSigma00.bAllN _
          (SecondOrder.BoundedFormula.IsSigma00.bAllN _
            ((isSigma00_seqAtFormula _ _ _).iff (isSigma00_seqAtFormula _ _ _))))))

@[simp] theorem realize_isSeqPrefixFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (sc tc : L2.Term (α ⊕ Fin n)) :
    (isSeqPrefixFormula (β := β) sc tc : SecondOrder.BoundedFormula L2 α β n s).Realize
        M v xs V Xs ↔
      L2.IsSeqPrefix (sc.realize (Sum.elim v xs)) (tc.realize (Sum.elim v xs)) := by
  simp [isSeqPrefixFormula, L2.IsSeqPrefix, liftEnd, and_assoc]

end WKLFormulas

end L2

namespace SecondOrder

open scoped SecondOrder

namespace CodedSet

section Trees

variable {N : Type w} [L2.Structure N]

/-- Coded total function `g : N → N` inside `M`. -/
def IsNatSeq {M : Model N} (g : CodedSet M) : Prop :=
  (∀ p ∈ g, ∃ i j : N, p = L2.pair i j) ∧
  ∀ i : N, ∃! j : N, L2.pair i j ∈ g

/-- `T : CodedSet M` is a coded tree in `N^{<N}` [S, III.7.1]. -/
def IsNatTree {M : Model N} (T : CodedSet M) : Prop :=
  (∀ s ∈ T, ∃ l : N, L2.IsSeqCode s l) ∧
  (∀ s t : N, t ∈ T → L2.IsSeqPrefix s t → s ∈ T)

/-- `T : CodedSet M` is an infinite coded tree in `N^{<N}` [S, III.7.1]. -/
def IsInfiniteNatTree {M : Model N} (T : CodedSet M) : Prop :=
  T.IsNatTree ∧ ∀ k : N, ∃ s ∈ T, L2.IsSeqCode s k

/-- `T : CodedSet M` is finitely branching inside `M`: every node `s ∈ T` has bounded child
labels [S, III.7.1]. -/
def IsFinitelyBranchingTree {M : Model N} (T : CodedSet M) : Prop :=
  T.IsNatTree ∧
  ∀ s ∈ T, ∀ l : N, L2.IsSeqCode s l →
    ∃ b : N, ∀ j s' : N, s' ∈ T → L2.ExtendsSeq s l j s' → L2.lt j b

/-- `f : CodedSet M` codes an infinite path through coded tree `T` in `M` [S, III.7.1]. -/
def IsNatPath {M : Model N} (f T : CodedSet M) : Prop :=
  f.IsNatSeq ∧
  (∀ k : N, ∃ s ∈ T, L2.IsSeqCode s k ∧ ∀ i j : N, L2.lt i k → (L2.pair i j ∈ f ↔ L2.SeqAt s i j))

/-- `T : CodedSet M` is a coded binary tree in `2^{<N}` [S, I.10.1]. -/
def IsBinaryTree {M : Model N} (T : CodedSet M) : Prop :=
  (∀ s ∈ T, ∃ l : N, L2.IsBinarySeqCode s l) ∧
  (∀ s t : N, t ∈ T → L2.IsSeqPrefix s t → s ∈ T)

theorem IsBinaryTree.isNatTree {M : Model N} {T : CodedSet M} (h : T.IsBinaryTree) :
    T.IsNatTree :=
  ⟨fun s hs => let ⟨l, hl⟩ := h.1 s hs; ⟨l, hl.1⟩, h.2⟩

/-- `T : CodedSet M` is a coded infinite binary tree in `M` [S, I.10.1]. -/
def IsInfiniteBinaryTree {M : Model N} (T : CodedSet M) : Prop :=
  T.IsBinaryTree ∧ ∀ k : N, ∃ s ∈ T, L2.IsBinarySeqCode s k

theorem IsInfiniteBinaryTree.isInfiniteNatTree {M : Model N} {T : CodedSet M}
    (h : T.IsInfiniteBinaryTree) : T.IsInfiniteNatTree :=
  ⟨h.1.isNatTree, fun k => let ⟨s, hs, hbin⟩ := h.2 k; ⟨s, hs, hbin.1⟩⟩

/-- `f : CodedSet M` codes an infinite binary path through `T` in `M` [S, I.10.1]. -/
def IsPath {M : Model N} (f T : CodedSet M) : Prop :=
  f.IsNatPath T ∧ ∀ i j : N, L2.pair i j ∈ f → j = L2.zero ∨ j = L2.one

end Trees

end CodedSet

namespace Model

/-- Weak König's Lemma in `M` [S, I.10.1; DM, 5.6.13]. -/
def ModelsWKL {N : Type w} [L2.Structure N] (M : Model N) : Prop :=
  ∀ T : CodedSet M, T.IsInfiniteBinaryTree → ∃ f : CodedSet M, f.IsPath T

end Model

end SecondOrder

section WKLTheory

open scoped FirstOrder SecondOrder

/-- Syntactic Weak König's Lemma axiom `WKL` in `L₂` [S, I.10.1]. -/
def WKL : SecondOrder.Sentence L2 :=
  let tree : SecondOrder.BareFormula L2 0 1 :=
    (∀ⁿ (.bdMem (&(Fin.last 0)) (Fin.last 0) ⟹
        ∃ⁿ (L2.isBinarySeqCodeFormula (&((Fin.last 0).castSucc)) (&(Fin.last 1))))) ⊓
    (∀ⁿ (∀ⁿ (.bdMem (&(Fin.last 1)) (Fin.last 0) ⟹
      L2.isSeqPrefixFormula (&((Fin.last 0).castSucc)) (&(Fin.last 1)) ⟹
      .bdMem (&((Fin.last 0).castSucc)) (Fin.last 0)))) ⊓
    (∀ⁿ (∃ⁿ (.bdMem (&(Fin.last 1)) (Fin.last 0) ⊓
      L2.isBinarySeqCodeFormula (&(Fin.last 1)) (&((Fin.last 0).castSucc)))))
  let path : SecondOrder.BareFormula L2 0 2 :=
    (∀ⁿ (.bdMem (&(Fin.last 0)) (Fin.last 1) ⟹
      ∃ⁿ (∃ⁿ (&((Fin.last 0).castSucc.castSucc) ='
        L2.pairTerm (&((Fin.last 1).castSucc)) (&(Fin.last 2)))))) ⊓
    (∀ⁿ (∃ⁿ (.bdMem (L2.pairTerm (&((Fin.last 0).castSucc)) (&(Fin.last 1))) (Fin.last 1) ⊓
      ∀ⁿ (.bdMem (L2.pairTerm (&((Fin.last 0).castSucc.castSucc)) (&(Fin.last 2))) (Fin.last 1) ⟹
        (&(Fin.last 2) =' (&((Fin.last 1).castSucc))))))) ⊓
    (∀ⁿ (∀ⁿ (.bdMem (L2.pairTerm (&((Fin.last 0).castSucc)) (&(Fin.last 1))) (Fin.last 1) ⟹
      ((&(Fin.last 1) =' 0) ⊔ (&(Fin.last 1) =' 1))))) ⊓
    (∀ⁿ (∃ⁿ (.bdMem (&(Fin.last 1)) (Fin.last 0).castSucc ⊓
      L2.isSeqCodeFormula (&(Fin.last 1)) (&((Fin.last 0).castSucc)) ⊓
      L2.bAllN (&((Fin.last 0).castSucc))
        (∀ⁿ (.bdMem (L2.pairTerm (&((Fin.last 2).castSucc)) (&(Fin.last 3))) (Fin.last 1) ⇔
          L2.seqAtFormula (&((Fin.last 1).castSucc.castSucc))
            (&((Fin.last 2).castSucc)) (&(Fin.last 3)))))))
  ∀ˢ (tree ⟹ ∃ˢ path)

/-- The formal system `WKL₀ := RCA₀ ∪ {WKL}` [S, I.10.1]. -/
def WKL0 : SecondOrder.Theory L2 :=
  RCA0 ∪ {WKL}

/-- Every model of `WKL₀` is a model of `RCA₀`. -/
theorem models_RCA0_of_models_WKL0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    (hM : M ⊨ WKL0) : M ⊨ RCA0 :=
  SecondOrder.Theory.Model.mono hM Set.subset_union_left

/-- Typeclass projection for the syntactic subtheory inclusion `RCA₀ ⊆ WKL₀`. -/
instance instModelRCA0OfModelWKL0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [hM : M ⊨ WKL0] : M ⊨ RCA0 :=
  models_RCA0_of_models_WKL0 hM

/-- Semantic characterization of the syntactic sentence `WKL` in `M`. -/
theorem SecondOrder.Model.satisfies_WKL {N : Type w} [L2.Structure N] (M : Model N) :
    M ⊨ WKL ↔ M.ModelsWKL := by
  simp only [WKL, Sentence.realize_allS, BareFormula.Realize, BoundedFormula.realize_imp,
    BoundedFormula.realize_exS, BoundedFormula.realize_inf, BoundedFormula.realize_allN,
    BoundedFormula.realize_exN, BoundedFormula.realize_bdMem, BoundedFormula.realize_sup,
    BoundedFormula.realize_iff, BoundedFormula.realize_equal, L2.realize_isBinarySeqCodeFormula,
    L2.realize_isSeqPrefixFormula, L2.realize_isSeqCodeFormula, L2.realize_bAllN,
    L2.realize_seqAtFormula, L2.realize_pairTerm, L2.realize_zero, L2.realize_one,
    FirstOrder.Language.Term.realize_var, Function.comp_apply, Sum.elim_inr, Fin.snoc_last,
    Fin.snoc_castSucc, and_assoc]
  dsimp [ModelsWKL, CodedSet.IsInfiniteBinaryTree, CodedSet.IsBinaryTree, CodedSet.IsPath,
    CodedSet.IsNatPath, CodedSet.IsNatSeq]
  refine forall_congr' fun T => imp_congr (by simp only [and_assoc]) (exists_congr fun f => ?_)
  simp only [and_assoc]
  refine and_congr_right fun _ => and_congr (forall_congr' fun _ => Iff.rfl) ?_
  refine ⟨fun ⟨hbin, hpath⟩ => ⟨fun k => ?_, hbin⟩, fun ⟨hpath, hbin⟩ => ⟨hbin, fun k => ?_⟩⟩
  · obtain ⟨s, hs, hlen, hseq⟩ := hpath k
    exact ⟨s, hs, hlen, fun i j hlt => hseq i hlt j⟩
  · obtain ⟨s, hs, hlen, hseq⟩ := hpath k
    exact ⟨s, hs, hlen, fun i hlt j => hseq i j hlt⟩

/-- A model satisfies `WKL₀` iff it satisfies `RCA₀` and `ModelsWKL`. -/
theorem SecondOrder.Model.models_WKL0_iff {N : Type w} [L2.Structure N] (M : Model N) :
    M ⊨ WKL0 ↔ M ⊨ RCA0 ∧ M.ModelsWKL := by
  rw [WKL0, Theory.model_union_iff, Theory.model_singleton_iff, satisfies_WKL]

end WKLTheory

section Layer2And3

open scoped SecondOrder L2

/-- `ACA₀` entails `WKL₀` [S, I.10.2; DM, 5.6.14(1)]. -/
theorem models_WKL0_of_models_ACA0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    (hM : M ⊨ ACA0) : M ⊨ WKL0 := by
  sorry

/-! ## Layer 3: ω-model characterizations, separations, and normal forms -/

/-- `ω`-models of `RCA₀` are precisely Turing ideals [S, II.1.7; DM, 5.5.3]. -/
theorem omegaModel_models_RCA0_iff (S : Set (Set ℕ)) (hS : S.Nonempty) :
    omegaModel S hS ⊨ RCA0 ↔ IsTuringIdeal S := by
  sorry

/-- `ω`-models of `WKL₀` are precisely Scott sets [DM, 4.6.3, 5.6.2]. -/
theorem omegaModel_models_WKL0_iff (S : Set (Set ℕ)) (hS : S.Nonempty) :
    omegaModel S hS ⊨ WKL0 ↔ IsScottSet S := by
  sorry

/-- `ω`-models of `ACA₀` are precisely jump ideals [S, VIII.1.11; DM, 5.6.3]. -/
theorem omegaModel_models_ACA0_iff (S : Set (Set ℕ)) (hS : S.Nonempty) :
    omegaModel S hS ⊨ ACA0 ↔ IsJumpIdeal S := by
  sorry

/-- **Relativized Kleene tree**: for every oracle `X`, there is an infinite `X`-computable
binary tree with no `X`-computable infinite path [S, I.8.8, VIII.2.15; DM, 2.8.15]. -/
theorem exists_infinite_binaryTree_no_computable_path (X : Set ℕ) :
    ∃ T : Set (List Bool), IsInfiniteBinaryTree T ∧
      TuringReducible (encodeTree T).oracle X.oracle ∧
      ∀ f : ℕ → Bool, IsPath f T → ¬ TuringReducible (pathSet f).oracle X.oracle := by
  sorry

/-- **Relativized Low Basis Theorem** (Jockusch–Soare) [S, VIII.2.16; DM, 2.8.18]: every infinite
`X`-computable binary tree has a path `f` with `(pathSet f ⊕ X)' ≤_T X'`. -/
theorem low_basis_theorem (X : Set ℕ) (T : Set (List Bool)) (hT : IsInfiniteBinaryTree T)
    (hTc : TuringReducible (encodeTree T).oracle X.oracle) :
    ∃ f : ℕ → Bool, IsPath f T ∧
      TuringReducible ((pathSet f).join X).jump.oracle X.jump.oracle := by
  sorry

/-- **Relativized Simultaneous Cone Avoidance Basis Theorem** [DM, Thm. 2.8.23, Cor. 2.8.24]:
if `∀ n, C n ≰_T X`, every infinite `X`-computable binary tree has a path `f` such that
`∀ n, C n ≰_T pathSet f ⊕ X`. -/
theorem cone_avoidance_basis_theorem (X : Set ℕ) (C : ℕ → Set ℕ)
    (hCX : ∀ n : ℕ, ¬ TuringReducible (C n).oracle X.oracle) (T : Set (List Bool))
    (hT : IsInfiniteBinaryTree T) (hTc : TuringReducible (encodeTree T).oracle X.oracle) :
    ∃ f : ℕ → Bool, IsPath f T ∧
      ∀ n : ℕ, ¬ TuringReducible (C n).oracle ((pathSet f).join X).oracle := by
  sorry

/-- `P` has **PA degree over `X`**: `P` computes an infinite path through every infinite
`X`-computable binary tree [DM, §2.8, §3.6]. -/
def IsPAOver (P X : Set ℕ) : Prop :=
  ∀ T : Set (List Bool), IsInfiniteBinaryTree T →
    TuringReducible (encodeTree T).oracle X.oracle →
    ∃ f : ℕ → Bool, IsPath f T ∧ TuringReducible (pathSet f).oracle P.oracle

/-- `f : ℕ → Bool` is a 2-valued diagonally non-computable function relative to `X` (`DNC₂(X)`)
[DM, Prop. 2.8.14, Thm. 2.8.25]. -/
def IsDNC2 (X : Set ℕ) (f : ℕ → Bool) : Prop :=
  ∀ c : TauCeti.Oracle.Single.Code,
    TauCeti.Oracle.Single.Code.eval X.oracle c c.encodeCode ≠
      Part.some (if f c.encodeCode then 1 else 0)

/-- `f : ℕ → Bool` is `P`-computable iff its coded path set `pathSet f` is Turing reducible to
`P`. -/
theorem computableIn_iff_turingReducible_pathSet (P : Set ℕ) (f : ℕ → Bool) :
    ComputableIn {P.oracle} f ↔ TuringReducible (pathSet f).oracle P.oracle := by
  sorry

/-- `P` is PA over `X` iff `P` computes a 2-valued `X`-DNC function [DM, Thm. 2.8.25]. -/
theorem isPAOver_iff_exists_computableIn_DNC2 (P X : Set ℕ) :
    IsPAOver P X ↔ ∃ f : ℕ → Bool, ComputableIn {P.oracle} f ∧ IsDNC2 X f := by
  sorry

/-- Existence of a Scott set consisting entirely of low sets [S, VIII.2.18; DM, 5.6.14(3)]. -/
theorem exists_low_scottSet :
    ∃ S : Set (Set ℕ), IsScottSet S ∧ ∀ X ∈ S, X.Low := by
  sorry

/-- `RCA₀` does not entail `WKL` [S, I.10.2; DM, 5.6.14(2)]. -/
theorem not_RCA0_entails_WKL : ¬ RCA0.Entails WKL := by
  sorry

/-- `WKL₀` does not entail `ACA₀` [S, I.10.2; DM, 5.6.14(3)]. -/
theorem not_WKL0_entails_ACA0 : ¬ WKL0.EntailsTheory ACA0 := by
  sorry

/-- Over `RCA₀`, `WKL₀` is equivalent to `Σ⁰₁` separation [S, IV.4.4]. -/
theorem models_WKL0_iff_sigma01Sep {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ WKL0 ↔ M ⊨ sigma01Sep := by
  sorry

/-- Over `RCA₀`, `ACA₀` is equivalent to `Σ⁰₁` comprehension [S, III.1.3; DM, 5.6.2]. -/
theorem models_ACA0_iff_sigma01CA {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ ACA0 ↔ M ⊨ sigma0kCA 1 := by
  sorry

end Layer2And3

/-! ## Layer 4: Coded rationals, real numbers, and sequences of reals in RCA₀ -/

namespace L2

section Reals

variable {N : Type w} [L2.Structure N]

/-- `p = 2^k` witnessed by a coded finite doubling sequence of length `k + 1` in `N`. When
building its syntactic `Σ⁰₁` formula in Layer 4, `x` is bounded by `s + 1` via `SeqAt s i x`. -/
def IsPowTwo (k p : N) : Prop :=
  ∃ s : N, L2.IsSeqCode s (L2.add k L2.one) ∧
    L2.SeqAt s L2.zero L2.one ∧
    (∀ i x : N, L2.lt i k → L2.SeqAt s i x → L2.SeqAt s (L2.add i L2.one) (L2.add x x)) ∧
    L2.SeqAt s k p

/-- `q` represents `(a - b) / d` (`d > 0`) as `pair (pair a b) d` [S, II.4.1–II.4.2]. -/
def RatRep (q a b d : N) : Prop :=
  q = L2.pair (L2.pair a b) d ∧ L2.lt L2.zero d

/-- Equality of signed rational representatives `(a₁ - b₁)/d₁ = (a₂ - b₂)/d₂` [S, II.4.2]. -/
def RatEq (a₁ b₁ d₁ a₂ b₂ d₂ : N) : Prop :=
  L2.add (L2.mul a₁ d₂) (L2.mul b₂ d₁) = L2.add (L2.mul a₂ d₁) (L2.mul b₁ d₂)

/-- `q` is the least representative in its `RatEq`-class: canonical coded rational [S, II.4.2]. -/
def IsCodedRat (q : N) : Prop :=
  ∃ a b d : N, L2.RatRep q a b d ∧
    ∀ q' a' b' d' : N, L2.RatRep q' a' b' d' → L2.RatEq a b d a' b' d' → ¬ L2.lt q' q

/-- One-sided rational difference bound `q₁ - q₂ ≤ 2 / p` (`p > 0`). -/
def RatDiffLeTwoInv (q₁ q₂ p : N) : Prop :=
  ∃ a₁ b₁ d₁ a₂ b₂ d₂ : N, L2.RatRep q₁ a₁ b₁ d₁ ∧ L2.RatRep q₂ a₂ b₂ d₂ ∧
    let lhs := L2.add (L2.mul a₁ d₂) (L2.mul b₂ d₁)
    let rhs := L2.add (L2.mul a₂ d₁) (L2.mul b₁ d₂)
    let twoD := L2.add (L2.mul d₁ d₂) (L2.mul d₁ d₂)
    L2.le (L2.mul p lhs) (L2.add (L2.mul p rhs) twoD)

/-- Two-sided rational distance bound `|q₁ - q₂| ≤ 1 / p` (`p > 0`). -/
def RatDistLeInv (q₁ q₂ p : N) : Prop :=
  ∃ a₁ b₁ d₁ a₂ b₂ d₂ : N, L2.RatRep q₁ a₁ b₁ d₁ ∧ L2.RatRep q₂ a₂ b₂ d₂ ∧
    let lhs := L2.add (L2.mul a₁ d₂) (L2.mul b₂ d₁)
    let rhs := L2.add (L2.mul a₂ d₁) (L2.mul b₁ d₂)
    L2.le (L2.mul p lhs) (L2.add (L2.mul p rhs) (L2.mul d₁ d₂)) ∧
    L2.le (L2.mul p rhs) (L2.add (L2.mul p lhs) (L2.mul d₁ d₂))

/-- Canonical constant coded real set `{pair k q | k : N}`. -/
def realRatSet (q : N) : Set N :=
  { u | ∃ k : N, u = L2.pair k q }

/-- Canonical coded real `0` set. -/
def realZeroSet : Set N :=
  L2.realRatSet (L2.pair (L2.pair L2.zero L2.zero) L2.one)

/-- Canonical coded real `1` set. -/
def realOneSet : Set N :=
  L2.realRatSet (L2.pair (L2.pair L2.one L2.zero) L2.one)

end Reals

end L2

namespace SecondOrder

/-- Coded fast-Cauchy real number `x : CodedSet M`: `k ↦ q_k` with `|q_k - q_{k+i}| ≤ 2^{-k}`
[S, II.4.3–II.4.4]. -/
@[ext]
structure CodedReal {N : Type w} [L2.Structure N] (M : Model N) where
  /-- The coded set `k ↦ q_k` representing the Cauchy sequence of rationals. -/
  toCodedSet : CodedSet M
  mem_pair : ∀ u ∈ toCodedSet, ∃ k q : N, L2.IsCodedRat q ∧ u = L2.pair k q
  unique_approx : ∀ k : N, ∃! q : N, L2.IsCodedRat q ∧ L2.pair k q ∈ toCodedSet
  cauchy : ∀ k i q₁ q₂ pk : N,
    L2.pair k q₁ ∈ toCodedSet → L2.pair (L2.add k i) q₂ ∈ toCodedSet → L2.IsPowTwo k pk →
    L2.RatDistLeInv q₁ q₂ pk

namespace CodedReal

section Ops

variable {N : Type w} [L2.Structure N] {M : Model N}

/-- Real equivalence `x =_ℝ y` (`∀ k, |x_k - y_k| ≤ 2 · 2^{-k}`) [S, II.4.4]. -/
protected def Eq (x y : CodedReal M) : Prop :=
  ∀ k q₁ q₂ pk : N,
    L2.pair k q₁ ∈ x.toCodedSet → L2.pair k q₂ ∈ y.toCodedSet → L2.IsPowTwo k pk →
    L2.RatDiffLeTwoInv q₁ q₂ pk ∧ L2.RatDiffLeTwoInv q₂ q₁ pk

/-- Real order `x ≤_ℝ y` (`∀ k, x_k ≤ y_k + 2 · 2^{-k}`) [S, II.4.4]. -/
protected def Le (x y : CodedReal M) : Prop :=
  ∀ k q₁ q₂ pk : N,
    L2.pair k q₁ ∈ x.toCodedSet → L2.pair k q₂ ∈ y.toCodedSet → L2.IsPowTwo k pk →
    L2.RatDiffLeTwoInv q₁ q₂ pk

/-- Strict real order `x <_ℝ y` (`¬ (y ≤_ℝ x)`) [S, II.4.4]. -/
protected def Lt (x y : CodedReal M) : Prop :=
  ¬ y.Le x

-- Unconditional `LE`/`LT` on `CodedReal M`; Layer 4's `Preorder (CodedReal M)` under
-- `[M ⊨ RCA0]` must reuse these instances to avoid typeclass diamonds.
instance instLE : LE (CodedReal M) := ⟨CodedReal.Le⟩
instance instLT : LT (CodedReal M) := ⟨CodedReal.Lt⟩

theorem le_def (x y : CodedReal M) : (x ≤ y) ↔ x.Le y := Iff.rfl
theorem lt_def (x y : CodedReal M) : (x < y) ↔ x.Lt y := Iff.rfl

theorem eq_iff_le_and_le (x y : CodedReal M) : x.Eq y ↔ x ≤ y ∧ y ≤ x :=
  ⟨fun h => ⟨fun k q₁ q₂ pk h₁ h₂ hpk => (h k q₁ q₂ pk h₁ h₂ hpk).1,
    fun k q₁ q₂ pk h₁ h₂ hpk => (h k q₂ q₁ pk h₂ h₁ hpk).2⟩,
   fun ⟨hxy, hyx⟩ k q₁ q₂ pk h₁ h₂ hpk => ⟨hxy k q₁ q₂ pk h₁ h₂ hpk, hyx k q₂ q₁ pk h₂ h₁ hpk⟩⟩

/-- Distance bound `|x - y|_ℝ ≤ 1 / p` expressed on Cauchy approximants: for every `m`,
`|x_m - y_m| ≤ 1/p + 2/2^m`. Intended for `L2.lt L2.zero p` (`p = 0` makes `scale = 0`, where the
inequality holds vacuously; all callers guard with `L2.lt L2.zero p`). -/
def DistLeInv (x y : CodedReal M) (p : N) : Prop :=
  ∀ m q₁ q₂ pm : N,
    L2.pair m q₁ ∈ x.toCodedSet → L2.pair m q₂ ∈ y.toCodedSet → L2.IsPowTwo m pm →
    ∃ a₁ b₁ d₁ a₂ b₂ d₂ : N, L2.RatRep q₁ a₁ b₁ d₁ ∧ L2.RatRep q₂ a₂ b₂ d₂ ∧
      let lhs := L2.add (L2.mul a₁ d₂) (L2.mul b₂ d₁)
      let rhs := L2.add (L2.mul a₂ d₁) (L2.mul b₁ d₂)
      let scale := L2.mul p pm
      let err := L2.mul (L2.mul d₁ d₂) (L2.add pm (L2.add p p))
      L2.le (L2.mul scale lhs) (L2.add (L2.mul scale rhs) err) ∧
      L2.le (L2.mul scale rhs) (L2.add (L2.mul scale lhs) err)

end Ops

end CodedReal

/-- Coded sequence of real numbers `xs : CodedSet M`, packaged with slice invariants [S, II.4.6]. -/
@[ext]
structure CodedRealSeq {N : Type w} [L2.Structure N] (M : Model N) where
  /-- The coded set encoding `L2.pair n (L2.pair k q)` for all indices `n`. -/
  toCodedSet : CodedSet M
  mem_pair : ∀ z ∈ toCodedSet, ∃ n k q : N, L2.IsCodedRat q ∧ z = L2.pair n (L2.pair k q)
  slice_mem : ∀ n : N, { u : N | L2.pair n u ∈ toCodedSet } ∈ M.sets
  slice_mem_pair : ∀ n u : N, L2.pair n u ∈ toCodedSet →
    ∃ k q : N, L2.IsCodedRat q ∧ u = L2.pair k q
  slice_unique : ∀ n k : N, ∃! q : N, L2.IsCodedRat q ∧ L2.pair n (L2.pair k q) ∈ toCodedSet
  slice_cauchy : ∀ n k i q₁ q₂ pk : N,
    L2.pair n (L2.pair k q₁) ∈ toCodedSet →
    L2.pair n (L2.pair (L2.add k i) q₂) ∈ toCodedSet →
    L2.IsPowTwo k pk → L2.RatDistLeInv q₁ q₂ pk

namespace CodedRealSeq

/-- Slice `xs_n` of a coded sequence of reals `xs` [S, II.4.6]. -/
def nth {N : Type w} [L2.Structure N] {M : Model N} (xs : CodedRealSeq M) (n : N) :
    CodedReal M where
  toCodedSet := ⟨{ u : N | L2.pair n u ∈ xs.toCodedSet }, xs.slice_mem n⟩
  mem_pair u hu := xs.slice_mem_pair n u hu
  unique_approx k := xs.slice_unique n k
  cauchy k i q₁ q₂ pk h₁ h₂ hpk := xs.slice_cauchy n k i q₁ q₂ pk h₁ h₂ hpk

@[simp] theorem mem_nth_toCodedSet {N : Type w} [L2.Structure N] {M : Model N}
    (xs : CodedRealSeq M) (n u : N) :
    u ∈ (xs.nth n).toCodedSet ↔ L2.pair n u ∈ xs.toCodedSet :=
  Iff.rfl

/-- Sequential convergence `x = lim_n xs_n` inside `M` [S, II.4.6]. -/
def ConvergesTo {N : Type w} [L2.Structure N] {M : Model N} (xs : CodedRealSeq M)
    (x : CodedReal M) : Prop :=
  ∀ p : N, L2.lt L2.zero p → ∃ n : N, ∀ i : N, (xs.nth (L2.add n i)).DistLeInv x p

end CodedRealSeq

end SecondOrder

section RealTheorems

open scoped SecondOrder

/-- Real equivalence `CodedReal.Eq` is an equivalence relation in every `M ⊨ RCA₀` [S, II.4.4]. -/
theorem SecondOrder.CodedReal.equivalence_eq {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    Equivalence (SecondOrder.CodedReal.Eq (M := M)) := by
  sorry

/-- **Nested interval completeness** in `RCA₀` [S, II.4.8]. -/
theorem nested_interval_completeness {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] (as bs : SecondOrder.CodedRealSeq M)
    (hle : ∀ n : N, as.nth n ≤ as.nth (L2.add n L2.one) ∧
      as.nth n ≤ bs.nth n ∧ bs.nth (L2.add n L2.one) ≤ bs.nth n)
    (hgap : ∀ p : N, L2.lt L2.zero p → ∃ n : N, ∀ i : N,
      (as.nth (L2.add n i)).DistLeInv (bs.nth (L2.add n i)) p) :
    ∃ x : SecondOrder.CodedReal M, as.ConvergesTo x ∧ bs.ConvergesTo x := by
  sorry

/-- **Uncountability of `ℝ`** in `RCA₀` [S, II.4.9]. -/
theorem reals_uncountable {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] (xs : SecondOrder.CodedRealSeq M) :
    ∃ y : SecondOrder.CodedReal M, ∀ n : N, ¬ (xs.nth n).Eq y := by
  sorry

end RealTheorems

open scoped L2 in
/-- **Specker counterexample in `REC`** [S, II.4.7]: there is a bounded monotone increasing coded
sequence of reals in `(ℕ, REC)` that converges to no coded real in `(ℕ, REC)`. -/
theorem specker_not_convergent_in_REC :
    ∃ (xs : SecondOrder.CodedRealSeq recModel) (B : SecondOrder.CodedReal recModel),
      (B.toCodedSet : Set ℕ) = L2.realOneSet ∧
      (∀ n : ℕ, xs.nth n ≤ xs.nth (n + 1)) ∧
      (∀ n : ℕ, xs.nth n ≤ B) ∧
      ¬ ∃ x : SecondOrder.CodedReal recModel, xs.ConvergesTo x := by
  sorry

end TauCetiRoadmap.SecondOrderArithmetic
