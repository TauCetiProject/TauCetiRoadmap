module

public import Mathlib
public import TauCeti.Computability.TuringDegree
public import TauCeti.Computability.Join
public import TauCeti.Computability.Jump.Basic
public import TauCeti.Computability.Jump.Low
public import TauCeti.Computability.SingleOracle.Code

/-!
# Second-order arithmetic and its basic subsystems: target signatures

`README.md` is the definitive specification. This file states suggested target signatures for
the headline definitions and theorems against the pinned Mathlib and Tau Ceti, together with six
proved semantic characterizations (`satisfies_*Instance` and `satisfies_WKL`) serving as sanity
checks that the syntactic axiom schemes match `README.md`. Every definition below has a real
body, and `sorry` marks target theorems only.

Several Summary headlines are left out of this file where their intermediate carriers are not
declared here:
- closure under primitive recursion (needs the recursion / course-of-values operator API);
- the Archimedean ordered-field axioms on `CodedReal` (needs coded `+`, `-`, `·`, `⁻¹`).

Monadic second-order syntax (`SecondOrder.BoundedFormula L`, `Formula L`, `BareFormula L`,
`Sentence L`, `Theory L`) and semantics (`SecondOrder.Model N` pairing `N : Type w` with
`sets : Set (Set N)`, with `BoundedFormula.Realize` taking `M : Model N`, `[L.Structure N]`,
and `CodedSet M` valuations directly) are universe-polymorphic over Mathlib's
`FirstOrder.Language`, reusing `L.Term`, `&` (`open scoped FirstOrder`), second-order scoped
notations (`='`, `⟹`, `⇔`, `∼`, `∀ⁿ`, `∃ⁿ`, `∀ˢ`, `∃ˢ`, `⊨`), and `[M ⊨ T]` (`Theory.Model`), then
specialized to `L2` (`0, 1, +, ·, <`). Concrete `ω`-models (`omegaModel`, `stdModel`, `recModel`)
live in `SecondOrder.Model ℕ`, internal sets use `CodedSet M` (`SetLike`), coded reals use
`CodedReal M` / `CodedRealSeq M`, and external `ω`-model notions consume Tau Ceti's computability
carriers (`Set.oracle`, `Set.join`, `Set.jump`, `Set.Low`, `TuringReducible`).

References:
- [S] S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Cambridge University Press,
  2009.
- [DM] D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*,
  Springer, 2022.
-/

@[expose] public section

universe u v u' v' w u₁ v₁ u₂ v₂

namespace TauCetiRoadmap.SecondOrderArithmetic

section TermHelpers

open FirstOrder.Language

private theorem realize_liftAt_self {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n k : ℕ} {v : α → N} {xs : Fin (n + k) → N}
    (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt k n).realize (Sum.elim v xs) =
      t.realize (Sum.elim v fun i => xs (i.castAdd k)) := by
  rw [FirstOrder.Language.Term.realize_liftAt]
  congr 1
  ext (a | i)
  · rfl
  · simp

private theorem realize_liftAt_one_snoc {L : FirstOrder.Language.{u, v}}
    {α : Type u'} {N : Type w} [L.Structure N] {n : ℕ} {v : α → N} {xs : Fin n → N} {x : N}
    (t : L.Term (α ⊕ Fin n)) :
    (t.liftAt 1 n).realize (Sum.elim v (Fin.snoc xs x)) = t.realize (Sum.elim v xs) := by
  have h1 := realize_liftAt_self (k := 1) (v := v) (xs := Fin.snoc xs x) t
  rw [h1]
  congr 1
  ext (a | i)
  · rfl
  · exact Fin.snoc_castSucc (α := fun _ => N) x xs i

namespace SecondOrder.Term

/-- Lift a term `t : L.Term (α ⊕ Fin n)` past one newly bound variable at the end of the context
(`Term.liftAt 1 n`). -/
def lift1 {L : FirstOrder.Language.{u, v}} {α : Type u'}
    {n : ℕ} (t : L.Term (α ⊕ Fin n)) : L.Term (α ⊕ Fin (n + 1)) :=
  t.liftAt 1 n

/-- Lift a term `t : L.Term (α ⊕ Fin n)` past `k` newly bound variables at the end of the context
via `k` steps of `lift1`. -/
def liftEnd {L : FirstOrder.Language.{u, v}} {α : Type u'}
    {n : ℕ} : (k : ℕ) → L.Term (α ⊕ Fin n) → L.Term (α ⊕ Fin (n + k))
  | 0, t => t
  | k + 1, t => lift1 (liftEnd k t)

@[simp] private theorem realize_lift1_snoc
    {L : FirstOrder.Language.{u, v}} {α : Type u'} {N : Type w} [L.Structure N]
    {n : ℕ} {v : α → N} {xs : Fin n → N} {x : N} (t : L.Term (α ⊕ Fin n)) :
    (lift1 t).realize (Sum.elim v (Fin.snoc xs x)) = t.realize (Sum.elim v xs) :=
  realize_liftAt_one_snoc t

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

/-- Shift bound set variables up so the outer binder (`Fin.last s`) is left unused. -/
def liftS {n s : ℕ} (φ : BoundedFormula L α β n s) : BoundedFormula L α β n (s + 1) :=
  φ.renameS Fin.castSucc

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

@[simp] private theorem realize_falsum {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} :
    (.falsum : BoundedFormula L α β n s).Realize M v xs V Xs ↔ False :=
  Iff.rfl

@[simp] private theorem realize_equal {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (t₁ t₂ : L.Term (α ⊕ Fin n)) :
    (t₁ =' t₂ : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      t₁.realize (Sum.elim v xs) = t₂.realize (Sum.elim v xs) :=
  Iff.rfl

@[simp] private theorem realize_rel {n s l : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (R : L.Relations l)
    (ts : Fin l → L.Term (α ⊕ Fin n)) :
    (rel R ts : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      FirstOrder.Language.Structure.RelMap R fun i => (ts i).realize (Sum.elim v xs) :=
  Iff.rfl

@[simp] private theorem realize_bdMem {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin n)) (X : Fin s) :
    (bdMem t X : BoundedFormula L α β n s).Realize M v xs V Xs ↔
      t.realize (Sum.elim v xs) ∈ Xs X :=
  Iff.rfl

@[simp] private theorem realize_imp {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⟹ ψ).Realize M v xs V Xs ↔ (φ.Realize M v xs V Xs → ψ.Realize M v xs V Xs) :=
  Iff.rfl

@[simp] private theorem realize_allN {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β (n + 1) s} :
    (∀ⁿ φ).Realize M v xs V Xs ↔ ∀ x : N, φ.Realize M v (Fin.snoc xs x) V Xs :=
  Iff.rfl

@[simp] private theorem realize_allS {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β n (s + 1)} :
    (∀ˢ φ).Realize M v xs V Xs ↔ ∀ X : CodedSet M, φ.Realize M v xs V (Fin.snoc Xs X) :=
  Iff.rfl

@[simp] private theorem realize_not {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β n s} :
    (∼φ).Realize M v xs V Xs ↔ ¬ φ.Realize M v xs V Xs :=
  Iff.rfl

@[simp] private theorem realize_sup {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⊔ ψ).Realize M v xs V Xs ↔ φ.Realize M v xs V Xs ∨ ψ.Realize M v xs V Xs := by
  dsimp [Max.max]; simp; tauto

@[simp] private theorem realize_inf {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⊓ ψ).Realize M v xs V Xs ↔ φ.Realize M v xs V Xs ∧ ψ.Realize M v xs V Xs := by
  dsimp [Min.min]; simp

@[simp] private theorem realize_iff {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ ψ : BoundedFormula L α β n s} :
    (φ ⇔ ψ).Realize M v xs V Xs ↔ (φ.Realize M v xs V Xs ↔ ψ.Realize M v xs V Xs) := by
  dsimp [BoundedFormula.iff]; simp only [realize_inf, realize_imp]; tauto

@[simp] private theorem realize_exN {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β (n + 1) s} :
    (∃ⁿ φ).Realize M v xs V Xs ↔ ∃ x : N, φ.Realize M v (Fin.snoc xs x) V Xs := by
  simp [BoundedFormula.exN]

@[simp] private theorem realize_exS {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} {φ : BoundedFormula L α β n (s + 1)} :
    (∃ˢ φ).Realize M v xs V Xs ↔ ∃ X : CodedSet M, φ.Realize M v xs V (Fin.snoc Xs X) := by
  simp [BoundedFormula.exS]

@[simp] private theorem realize_substBoundN {m n s : ℕ} {v : α → N} {xs : Fin n → N}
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
    simp only [substBoundN, Realize, Term.realize_subst]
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

@[simp] private theorem realize_substLast {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin n))
    (φ : BoundedFormula L α β (n + 1) s) :
    (φ.substLast t).Realize M v xs V Xs ↔
      φ.Realize M v (Fin.snoc xs (t.realize (Sum.elim v xs))) V Xs := by
  simp only [substLast, realize_substBoundN]
  refine iff_of_eq (congrArg (fun xs' => φ.Realize M v xs' V Xs) ?_)
  ext i
  refine Fin.lastCases ?_ ?_ i <;> simp

@[simp] private theorem realize_substLastShift {n s : ℕ} {v : α → N} {xs : Fin (n + 1) → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (t : L.Term (α ⊕ Fin (n + 1)))
    (φ : BoundedFormula L α β (n + 1) s) :
    (φ.substLastShift t).Realize M v xs V Xs ↔
      φ.Realize M v (Fin.snoc (fun i => xs i.castSucc) (t.realize (Sum.elim v xs))) V Xs := by
  simp only [substLastShift, realize_substBoundN]
  refine iff_of_eq (congrArg (fun xs' => φ.Realize M v xs' V Xs) ?_)
  ext i
  refine Fin.lastCases ?_ ?_ i <;> simp

@[simp] private theorem realize_renameS {n s s' : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin s' → CodedSet M} (τ : Fin s → Fin s')
    (φ : BoundedFormula L α β n s) :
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

@[simp] private theorem realize_liftS {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs : Fin (s + 1) → CodedSet M} (φ : BoundedFormula L α β n s) :
    φ.liftS.Realize M v xs V Xs ↔ φ.Realize M v xs V (fun i => Xs i.castSucc) :=
  realize_renameS Fin.castSucc φ

@[simp] private theorem realize_allsN {n s : ℕ} {v : α → N} {xs₀ : Fin 0 → N}
    {V : β → CodedSet M} {Xs : Fin s → CodedSet M} (φ : BoundedFormula L α β n s) :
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

@[simp] private theorem realize_allsS {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → CodedSet M} {Xs₀ : Fin 0 → CodedSet M} (φ : BoundedFormula L α β n s) :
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

@[simp] private theorem realize_alls {n s : ℕ} {v : α → N} {xs₀ : Fin 0 → N}
    {V : β → CodedSet M} {Xs₀ : Fin 0 → CodedSet M} (φ : BoundedFormula L α β n s) :
    φ.alls.Realize M v xs₀ V Xs₀ ↔
      ∀ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M v xs V Xs := by
  rw [alls, realize_allsS]
  simp only [realize_allsN]
  exact forall_comm

end RealizeSimp

end BoundedFormula

/-- Satisfaction of a bare bounded formula (no free variables) in `M`. -/
abbrev BareFormula.Realize {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]
    {n s : ℕ} (φ : BareFormula L n s) (M : Model N) (xs : Fin n → N)
    (Xs : Fin s → CodedSet M) : Prop :=
  BoundedFormula.Realize φ M Empty.elim xs Empty.elim Xs

/-- Sentence satisfaction `M ⊨ φ` [S, I.2.2]. -/
def Sentence.Realize {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N]
    (M : Model N) (φ : Sentence L) : Prop :=
  BoundedFormula.Realize φ M Empty.elim Fin.elim0 Empty.elim Fin.elim0

@[inherit_doc Sentence.Realize]
scoped infixl:51 " ⊨ " =>
  TauCetiRoadmap.SecondOrderArithmetic.SecondOrder.Sentence.Realize

namespace Sentence

variable {L : FirstOrder.Language.{u, v}} {N : Type w} [L.Structure N] {M : Model N}

@[simp] private theorem realize_not {φ : Sentence L} : (M ⊨ (∼φ)) ↔ ¬ (M ⊨ φ) :=
  BoundedFormula.realize_not

@[simp] private theorem realize_allS {φ : BareFormula L 0 1} :
    (M ⊨ (∀ˢ φ : Sentence L)) ↔
      ∀ X : CodedSet M, φ.Realize M Fin.elim0 (Fin.snoc Fin.elim0 X) :=
  BoundedFormula.realize_allS

@[simp] private theorem realize_alls {n s : ℕ} (φ : BareFormula L n s) :
    (M ⊨ φ.alls) ↔ ∀ (xs : Fin n → N) (Xs : Fin s → CodedSet M), φ.Realize M xs Xs :=
  BoundedFormula.realize_alls φ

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
private theorem model_iff (M : SecondOrder.Model N) (T : Theory L) : M ⊨ T ↔ ∀ φ ∈ T, M ⊨ φ :=
  ⟨fun h => h.realize_of_mem, fun h => ⟨h⟩⟩

/-- Every model trivially satisfies the empty theory `∅`. -/
instance model_empty (M : SecondOrder.Model N) : M ⊨ (∅ : Theory L) :=
  ⟨fun _ h => absurd h (Set.notMem_empty _)⟩

@[simp] private theorem model_union_iff (M : SecondOrder.Model N) (T T' : Theory L) :
    M ⊨ T ∪ T' ↔ M ⊨ T ∧ M ⊨ T' := by
  simp only [model_iff, Set.mem_union]
  aesop

@[simp] private theorem model_singleton_iff (M : SecondOrder.Model N) (φ : Sentence L) :
    M ⊨ ({φ} : Theory L) ↔ M ⊨ φ := by
  simp

private theorem model_insert_iff (M : SecondOrder.Model N) (φ : Sentence L) (T : Theory L) :
    M ⊨ insert φ T ↔ M ⊨ φ ∧ M ⊨ T := by
  rw [Set.insert_eq, model_union_iff, model_singleton_iff]

private theorem Model.mono {M : SecondOrder.Model N} {T T' : Theory L} (h : M ⊨ T')
    (hs : T ⊆ T') : M ⊨ T :=
  ⟨fun _φ hφ => h.realize_of_mem _ (hs hφ)⟩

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

private theorem entails_iff_not_isSatisfiable.{u₃, v₃} {L : FirstOrder.Language.{u₃, v₃}}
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

@[simp] private theorem realize_ltFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (ltFormula t₁ t₂ : SecondOrder.BoundedFormula L2 α β n s).Realize M v xs V Xs ↔
      lt (t₁.realize (Sum.elim v xs)) (t₂.realize (Sum.elim v xs)) := by
  dsimp [ltFormula, lt]
  simp only [SecondOrder.BoundedFormula.realize_rel]
  refine iff_of_eq (congrArg (Structure.RelMap (L := L2) ltRel) ?_)
  ext i
  fin_cases i <;> rfl

@[simp] private theorem realize_leFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t₁ t₂ : L2.Term (α ⊕ Fin n)) :
    (leFormula t₁ t₂ : SecondOrder.BoundedFormula L2 α β n s).Realize M v xs V Xs ↔
      le (t₁.realize (Sum.elim v xs)) (t₂.realize (Sum.elim v xs)) := by
  simp [leFormula, le]

@[simp] private theorem realize_bAllN {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t : L2.Term (α ⊕ Fin n)) (φ : SecondOrder.BoundedFormula L2 α β (n + 1) s) :
    (bAllN t φ).Realize M v xs V Xs ↔
      ∀ x : N, lt x (t.realize (Sum.elim v xs)) → φ.Realize M v (Fin.snoc xs x) V Xs := by
  dsimp [bAllN]
  simp only [SecondOrder.BoundedFormula.realize_allN, SecondOrder.BoundedFormula.realize_imp,
    realize_ltFormula, FirstOrder.Language.Term.realize_var, Sum.elim_inr, Fin.snoc_last,
    realize_liftAt_one_snoc]

@[simp] private theorem realize_bExN {α : Type u'} {β : Type v'} {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
    {V : β → SecondOrder.CodedSet M} {Xs : Fin s → SecondOrder.CodedSet M}
    (t : L2.Term (α ⊕ Fin n)) (φ : SecondOrder.BoundedFormula L2 α β (n + 1) s) :
    (bExN t φ).Realize M v xs V Xs ↔
      ∃ x : N, lt x (t.realize (Sum.elim v xs)) ∧ φ.Realize M v (Fin.snoc xs x) V Xs := by
  dsimp [bExN]
  simp only [SecondOrder.BoundedFormula.realize_not, realize_bAllN, not_forall,
    Classical.not_not, exists_prop]

@[simp] private theorem realize_zero {M : Type w} [L2.Structure M] {α : Type*} (v : α → M) :
    Term.realize (L := L2) v (0 : L2.Term α) = zero := by
  dsimp [OfNat.ofNat, Zero.zero, Constants.term, Term.realize, zero]
  congr 1
  exact Subsingleton.elim _ _

@[simp] private theorem realize_one {M : Type w} [L2.Structure M] {α : Type*} (v : α → M) :
    Term.realize (L := L2) v (1 : L2.Term α) = one := by
  dsimp [OfNat.ofNat, One.one, Constants.term, Term.realize, one]
  congr 1
  exact Subsingleton.elim _ _

@[simp] private theorem realize_add {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (t₁ t₂ : L2.Term α) :
    Term.realize (L := L2) v (t₁ + t₂) = add (t₁.realize v) (t₂.realize v) := by
  dsimp [HAdd.hAdd, Add.add, Functions.apply₂, Term.realize, add]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] private theorem realize_mul {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (t₁ t₂ : L2.Term α) :
    Term.realize (L := L2) v (t₁ * t₂) = mul (t₁.realize v) (t₂.realize v) := by
  dsimp [HMul.hMul, Mul.mul, Functions.apply₂, Term.realize, mul]
  congr 1
  ext i
  fin_cases i <;> rfl

@[simp] private theorem realize_pairTerm {M : Type w} [L2.Structure M] {α : Type*} (v : α → M)
    (t₁ t₂ : L2.Term α) :
    Term.realize (L := L2) v (pairTerm t₁ t₂) = pair (t₁.realize v) (t₂.realize v) := by
  simp only [pairTerm, pair, realize_add, realize_mul]

end L2

section OmegaModels

/-- The ω-model `(ℕ, S)` for any nonempty collection `S : Set (Set ℕ)` [S, I.2]. -/
def omegaModel (S : Set (Set ℕ)) (hS : S.Nonempty) : SecondOrder.Model ℕ where
  sets := S
  nonempty_sets := hS

/-- The intended standard model `(ℕ, P(ℕ))`. -/
def stdModel : SecondOrder.Model ℕ :=
  omegaModel Set.univ ⟨∅, Set.mem_univ _⟩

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

/-- The computable sets `REC` form a Turing ideal [S, II.1.8; DM, 4.6.6]. -/
theorem isTuringIdeal_REC : IsTuringIdeal REC := by
  sorry

/-- `REC` is contained in every Turing ideal [S, II.1.8; DM, 4.6.6]. -/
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

/-- The full powerset `Set.univ` of `ℕ` is a Scott set. -/
theorem isScottSet_univ : IsScottSet Set.univ := by
  sorry

/-- A **jump ideal**: a Turing ideal closed under the Turing jump [S, VIII.1; DM, 5.6.3]. -/
structure IsJumpIdeal (S : Set (Set ℕ)) : Prop extends IsTuringIdeal S where
  jump_mem : ∀ {X}, X ∈ S → X.jump ∈ S

/-- The collection `ARITH` of all arithmetical sets of natural numbers [S, VIII.1.11; DM, 5.6.4]. -/
def ARITH : Set (Set ℕ) :=
  {X : Set ℕ | ∃ n : ℕ, TuringReducible X.oracle (Set.jump^[n] ∅).oracle}

/-- The arithmetical sets `ARITH` form a jump ideal [S, VIII.1.11; DM, 5.6.4]. -/
theorem isJumpIdeal_ARITH : IsJumpIdeal ARITH := by
  sorry

/-- `ARITH` is contained in every jump ideal [S, VIII.1.11; DM, 5.6.4]. -/
theorem ARITH_subset_of_isJumpIdeal {S : Set (Set ℕ)} (hS : IsJumpIdeal S) : ARITH ⊆ S := by
  sorry

/-- Every jump ideal is a Scott set [DM, 5.6.3]. -/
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
def IsCodedFun (M : Model N) (dom : CodedSet M) (f : N → N) : Prop :=
  { p : N | ∃ x ∈ dom, p = L2.pair x (f x) } ∈ M.sets

/-- Binary coded function `dom₁ × dom₂ → N` in an `L₂`-model `M`. -/
def IsCodedFun2 (M : Model N) (dom₁ dom₂ : CodedSet M) (f : N → N → N) : Prop :=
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

@[simp] private theorem realize_betaMemFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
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

@[simp] private theorem realize_isCanonBetaFormula {α : Type u'} {β : Type v'} {N : Type w}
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

@[simp] private theorem realize_seqAtFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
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

@[simp] private theorem realize_isSeqCodeFormula {α : Type u'} {β : Type v'} {N : Type w}
    [L2.Structure N] {M : SecondOrder.Model N} {n s : ℕ} {v : α → N} {xs : Fin n → N}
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

@[simp] private theorem realize_isBinarySeqCodeFormula {α : Type u'} {β : Type v'} {N : Type w}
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

@[simp] private theorem realize_isSeqPrefixFormula {α : Type u'} {β : Type v'} {N : Type w}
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

/-- `T : CodedSet M` is a coded infinite binary tree in `M` [S, I.10.1]. -/
def IsInfiniteBinaryTree {M : Model N} (T : CodedSet M) : Prop :=
  T.IsBinaryTree ∧ ∀ k : N, ∃ s ∈ T, L2.IsBinarySeqCode s k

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

/-- Every bounded coded set in a model of `RCA₀` has a unique least Gödel `β`-code
[S, II.2.5]. -/
theorem existsUnique_codesFiniteSet {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] (X : SecondOrder.CodedSet M)
    (hX : ∃ k : N, ∀ i ∈ X, L2.lt i k) :
    ∃! c : N, L2.CodesFiniteSet c (X : Set N) := by
  sorry

/-- Every coded function on `{i | i < l}` inside `M ⊨ RCA₀` has a unique canonical Gödel
`β`-sequence code of length `l` [S, II.2.6]. -/
theorem existsUnique_seqCode {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] (l : N) (f : SecondOrder.CodedSet M)
    (hf : ∀ i : N, L2.lt i l → ∃! j : N, L2.pair i j ∈ f) :
    ∃! s : N, L2.IsSeqCode s l ∧
      ∀ i j : N, L2.lt i l → (L2.SeqAt s i j ↔ L2.pair i j ∈ f) := by
  sorry

/-- Bounded `Σ⁰₁` comprehension in `M ⊨ RCA₀`: for every `Σ⁰₁` formula `φ(x)` with parameters
and every bound `b : N`, `{i < b | φ(i)}` is a coded set in `M` [S, II.3.9; DM, 5.5.11]. -/
theorem exists_bounded_sigma01_set {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] {n s : ℕ}
    (φ : SecondOrder.BareFormula L2 (n + 1) s) (hφ : φ.IsSigma0 1)
    (xs : Fin n → N) (Xs : Fin s → SecondOrder.CodedSet M) (b : N) :
    ∃ Y : SecondOrder.CodedSet M, ∀ i : N,
      i ∈ Y ↔ L2.lt i b ∧ φ.Realize M (Fin.snoc xs i) Xs := by
  sorry

/-- `Σ⁰₁` minimization in `M ⊨ RCA₀`: every nonempty `Σ⁰₁`-definable predicate with parameters
has a `<`-least witness [S, II.3.10]. -/
theorem exists_least_sigma01 {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] {n s : ℕ}
    (φ : SecondOrder.BareFormula L2 (n + 1) s) (hφ : φ.IsSigma0 1)
    (xs : Fin n → N) (Xs : Fin s → SecondOrder.CodedSet M)
    (hne : ∃ x : N, φ.Realize M (Fin.snoc xs x) Xs) :
    ∃ x : N, φ.Realize M (Fin.snoc xs x) Xs ∧
      ∀ y : N, L2.lt y x → ¬ φ.Realize M (Fin.snoc xs y) Xs := by
  sorry

/-- Every model of `RCA₀` satisfies `Π⁰₁` induction [S, II.3.10]. -/
theorem models_pi01Ind {N : Type w} [L2.Structure N] {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ pi0kInd 1 := by
  sorry

/-- Every model of `RCA₀` satisfies `Σ⁰₁` bounding (`BΣ⁰₁`) [S, II.3.10; DM, 6.1.5]. -/
theorem models_sigma01Bound {N : Type w} [L2.Structure N] {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ sigma0kBound 1 := by
  sorry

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

/-- Over `RCA₀`, `WKL₀` is equivalent to bounded König's lemma: every infinite coded tree
bounded coordinatewise by a coded function `g : N → N` has a coded infinite path [S, IV.1.4]. -/
theorem models_WKL0_iff_boundedKonig {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ WKL0 ↔
      ∀ (T g : SecondOrder.CodedSet M), T.IsInfiniteNatTree → g.IsNatSeq →
        (∀ s l i j b : N, s ∈ T → L2.IsSeqCode s l → L2.lt i l →
          L2.SeqAt s i j → L2.pair i b ∈ g → L2.lt j b) →
        ∃ f : SecondOrder.CodedSet M, f.IsNatPath T := by
  sorry

/-- Over `RCA₀`, `ACA₀` is equivalent to the existence of the range of every injective coded
function `f : N → N` [S, III.1.3]. -/
theorem models_ACA0_iff_range {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ ACA0 ↔
      ∀ f : SecondOrder.CodedSet M, f.IsNatSeq →
        (∀ i j k : N, L2.pair i k ∈ f → L2.pair j k ∈ f → i = j) →
        ∃ X : SecondOrder.CodedSet M, ∀ n : N, n ∈ X ↔ ∃ m : N, L2.pair m n ∈ f := by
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
/-- Order relation `≤` on coded reals, given by `CodedReal.Le` [S, II.4.4]. -/
instance instLE : LE (CodedReal M) := ⟨CodedReal.Le⟩

/-- Strict order relation `<` on coded reals, given by `CodedReal.Lt` [S, II.4.4]. -/
instance instLT : LT (CodedReal M) := ⟨CodedReal.Lt⟩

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
