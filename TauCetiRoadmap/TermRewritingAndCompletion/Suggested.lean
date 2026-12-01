import Mathlib
import TauCeti.ModelTheory.Algebra.Group.Basic

/-!
# Term rewriting and completion: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Terms are Mathlib's first-order terms
`L.Term α`, substitution is Mathlib's `Term.subst`, and the group signature, its term notation and
the interpretation of the signature in a group are Tau Ceti's (`FirstOrder.Language.group`,
`TauCeti.Group.structureOfGroup`). Every headline theorem of the README is statable at the pins
and is stated here.

The rewrite relation `Rewrites`, the lexicographic path order `LpoLT` and the properties
`IsMonotoneTermRel` and `IsStableTermRel` of relations on terms are copied verbatim from
WellQuasiOrdersAndKruskal (§3.1 and §4.1), each in a small section with that roadmap's `variable`
line; a roadmap's Lean file does not import another roadmap.

Conventions, as in the README. A rule set is a relation `R` on terms, `R l r` standing for the
rule `l → r`. A relation `r` on terms used as an order is read "`r s t`: `s` lies below `t`", and
a precedence on the function symbols is read the same way. Confluence of a relation `→` is
written out: any two `→*`-reducts of a term have a common `→*`-reduct; local confluence is the
same with one-step reducts. Termination of `→` is the well-foundedness of `flip (→)`, that is, of
the converse relation, so that there is no infinite chain `t₀ → t₁ → t₂ → ⋯`.
-/

namespace TauCetiRoadmap.TermRewritingAndCompletion

open FirstOrder FirstOrder.Language Relation

universe u v w

/-! ## Layer 1: rewriting, equational consequence and Newman's lemma -/

section CopiedRewrites

variable {L : Language} {α : Type*}

/-- 1.1 The one-step rewrite relation of a set of rules `R` (`R l r` for the rule `l → r`): an
instance of a rule by a substitution, applied at the root or inside one argument. Copied verbatim
from WellQuasiOrdersAndKruskal §3.1. -/
inductive Rewrites (R : L.Term α → L.Term α → Prop) : L.Term α → L.Term α → Prop
  | root {l r : L.Term α} (σ : α → L.Term α) : R l r → Rewrites R (l.subst σ) (r.subst σ)
  | arg {n : ℕ} (f : L.Functions n) (ts : Fin n → L.Term α) (i : Fin n) {t : L.Term α} :
      Rewrites R (ts i) t → Rewrites R (Term.func f ts) (Term.func f (Function.update ts i t))

end CopiedRewrites

section Layers12

variable {L : FirstOrder.Language.{u, v}} {α : Type w}

/-- 1.2 Birkhoff's completeness theorem in rewriting form: two terms are convertible by the
equations `E`, used in both directions, exactly when they have the same value under every
valuation in every `L`-structure in which every equation of `E` holds under every valuation. -/
theorem eqvGen_rewrites_iff (E : L.Term α → L.Term α → Prop) (s t : L.Term α) :
    EqvGen (Rewrites E) s t ↔
      ∀ (M : Type (max u w)) [L.Structure M],
        (∀ l r, E l r → ∀ v : α → M, l.realize v = r.realize v) →
          ∀ v : α → M, s.realize v = t.realize v := by
  sorry

/-- 1.3 Newman's lemma: a relation whose converse is well-founded and which is locally confluent
is confluent. -/
theorem confluent_of_terminating_of_locallyConfluent {β : Type*} (r : β → β → Prop)
    (hr : WellFounded (flip r))
    (hlc : ∀ a b c, r a b → r a c → Join (ReflTransGen r) b c) :
    ∀ a b c, ReflTransGen r a b → ReflTransGen r a c → Join (ReflTransGen r) b c := by
  sorry

/-! ## Layer 2: critical pairs and confluence -/

/-- 2.1 Replacement at an overlap. `OverlapReplace σ a b l w` holds when `w` arises from
`l.subst σ` by choosing an occurrence of a non-variable subterm `u` of `l` with
`u.subst σ = a` and replacing the image of that occurrence by `b`. -/
inductive OverlapReplace (σ : α → L.Term α) (a b : L.Term α) : L.Term α → L.Term α → Prop
  | root {n : ℕ} (f : L.Functions n) (ts : Fin n → L.Term α)
      (h : (Term.func f ts).subst σ = a) :
      OverlapReplace σ a b (Term.func f ts) b
  | arg {n : ℕ} (f : L.Functions n) (ts : Fin n → L.Term α) (i : Fin n) {w : L.Term α}
      (h : OverlapReplace σ a b (ts i) w) :
      OverlapReplace σ a b (Term.func f ts)
        (Term.func f (Function.update (fun j => (ts j).subst σ) i w))

/-- 2.1 The critical pairs of the rule set `R`, in all their instances: for rules `l₁ → r₁` and
`l₂ → r₂` of `R`, substitutions `σ`, `τ` and a non-variable subterm occurrence `u` of `l₁` with
`u.subst σ = l₂.subst τ`, the pair whose first entry is `l₁.subst σ` with that occurrence
contracted by the second rule and whose second entry is `r₁.subst σ`. -/
def CriticalPair (R : L.Term α → L.Term α → Prop) (s t : L.Term α) : Prop :=
  ∃ l₁ r₁ l₂ r₂ : L.Term α, R l₁ r₁ ∧ R l₂ r₂ ∧
    ∃ σ τ : α → L.Term α, OverlapReplace σ (l₂.subst τ) (r₂.subst τ) l₁ s ∧ t = r₁.subst σ

/-- 2.2 The critical pair lemma: the rewrite relation of `R` is locally confluent exactly when
every critical pair of `R` is joinable. -/
theorem localConfluent_iff_criticalPair_join (R : L.Term α → L.Term α → Prop) :
    (∀ a b c, Rewrites R a b → Rewrites R a c → Join (ReflTransGen (Rewrites R)) b c) ↔
      ∀ s t, CriticalPair R s t → Join (ReflTransGen (Rewrites R)) s t := by
  sorry

/-- 2.3 The Knuth–Bendix criterion: a terminating rewrite relation is confluent exactly when
every critical pair is joinable. -/
theorem confluent_iff_criticalPair_join (R : L.Term α → L.Term α → Prop)
    (hR : WellFounded (flip (Rewrites R))) :
    (∀ a b c, ReflTransGen (Rewrites R) a b → ReflTransGen (Rewrites R) a c →
        Join (ReflTransGen (Rewrites R)) b c) ↔
      ∀ s t, CriticalPair R s t → Join (ReflTransGen (Rewrites R)) s t := by
  sorry

end Layers12

/-! ## Layer 3: the lexicographic path order -/

section CopiedOrders

variable {L : Language} {α : Type*}

/-- 3.1 A relation on terms is monotone if replacing one argument of a term by a term below it
gives a term below the original. Copied verbatim from WellQuasiOrdersAndKruskal §3.1. -/
def IsMonotoneTermRel (r : L.Term α → L.Term α → Prop) : Prop :=
  ∀ {n : ℕ} (f : L.Functions n) (ts : Fin n → L.Term α) (i : Fin n) (s : L.Term α),
    r s (ts i) → r (Term.func f (Function.update ts i s)) (Term.func f ts)

/-- 3.1 A relation on terms is stable if it is preserved by every substitution. Copied verbatim
from WellQuasiOrdersAndKruskal §3.1. -/
def IsStableTermRel (r : L.Term α → L.Term α → Prop) : Prop :=
  ∀ (s t : L.Term α) (σ : α → L.Term α), r s t → r (s.subst σ) (t.subst σ)

/-- 3.1 The lexicographic path order of a precedence `prec` (`prec g f`: `g` below `f`);
`LpoLT prec s t` says that `s` lies below `t`. Below `f(t₁, …, tₙ)` lie each `tᵢ` and everything
below it; every `g(s₁, …, sₘ)` with `g` below `f` whose arguments all lie below `f(t₁, …, tₙ)`;
and `f(s₁, …, sₙ)` if every `sⱼ` lies below `f(t₁, …, tₙ)` and, at some index `i` with `sₖ = tₖ`
for all `k < i`, `sᵢ` lies below `tᵢ`. Copied verbatim from WellQuasiOrdersAndKruskal §4.1. -/
inductive LpoLT (prec : (Σ n, L.Functions n) → (Σ n, L.Functions n) → Prop) :
    L.Term α → L.Term α → Prop
  | arg {n : ℕ} (f : L.Functions n) (ts : Fin n → L.Term α) (i : Fin n) :
      LpoLT prec (ts i) (Term.func f ts)
  | subterm {n : ℕ} (f : L.Functions n) (ts : Fin n → L.Term α) (i : Fin n) {s : L.Term α} :
      LpoLT prec s (ts i) → LpoLT prec s (Term.func f ts)
  | prec {m n : ℕ} (g : L.Functions m) (ss : Fin m → L.Term α) (f : L.Functions n)
      (ts : Fin n → L.Term α) :
      prec ⟨m, g⟩ ⟨n, f⟩ → (∀ j, LpoLT prec (ss j) (Term.func f ts)) →
        LpoLT prec (Term.func g ss) (Term.func f ts)
  | lex {n : ℕ} (f : L.Functions n) (ss ts : Fin n → L.Term α) (i : Fin n) :
      (∀ j, LpoLT prec (ss j) (Term.func f ts)) → (∀ k, k < i → ss k = ts k) →
      LpoLT prec (ss i) (ts i) → LpoLT prec (Term.func f ss) (Term.func f ts)

end CopiedOrders

section Layer3

variable {L : FirstOrder.Language.{u, v}} {α : Type w}

/-- 3.2 For a strict order on the function symbols, the lexicographic path order is a strict
order on terms: irreflexive and transitive. -/
theorem lpoLT_isStrictOrder (prec : (Σ n, L.Functions n) → (Σ n, L.Functions n) → Prop)
    [IsStrictOrder (Σ n, L.Functions n) prec] :
    IsStrictOrder (L.Term α) (LpoLT prec) := by
  sorry

/-- 3.3 For any relation on the function symbols, the lexicographic path order is monotone
(closed under contexts) and stable (closed under substitutions). -/
theorem lpoLT_isMonotoneTermRel_and_isStableTermRel
    (prec : (Σ n, L.Functions n) → (Σ n, L.Functions n) → Prop) :
    IsMonotoneTermRel (LpoLT (α := α) prec) ∧ IsStableTermRel (LpoLT (α := α) prec) := by
  sorry

end Layer3

/-! ## Layer 4: the completed system of group theory -/

/-- 4.1 The ten rules of Knuth and Bendix for groups, in the group signature, with the variables
`x = 0`, `y = 1`, `z = 2`: `1·x → x`, `x⁻¹·x → 1`, `(x·y)·z → x·(y·z)`, `x⁻¹·(x·z) → z`,
`y·1 → y`, `(y⁻¹)⁻¹ → y`, `1⁻¹ → 1`, `y·y⁻¹ → 1`, `y·(y⁻¹·x) → x`, `(x·y)⁻¹ → y⁻¹·x⁻¹`;
`groupRules l r` says that `l → r` is one of them. -/
def groupRules (l r : Language.group.Term ℕ) : Prop :=
  let x : Language.group.Term ℕ := Term.var 0
  let y : Language.group.Term ℕ := Term.var 1
  let z : Language.group.Term ℕ := Term.var 2
  (l, r) ∈ ({(1 * x, x), (x⁻¹ * x, 1), ((x * y) * z, x * (y * z)), (x⁻¹ * (x * z), z),
    (y * 1, y), (y⁻¹⁻¹, y), (1⁻¹, 1), (y * y⁻¹, 1), (y * (y⁻¹ * x), x),
    ((x * y)⁻¹, y⁻¹ * x⁻¹)} : Set (Language.group.Term ℕ × Language.group.Term ℕ))

/-- 4.2 The ten group rules form a convergent system: the rewrite relation terminates and is
confluent. -/
theorem groupRules_terminating_and_confluent :
    WellFounded (flip (Rewrites groupRules)) ∧
      ∀ a b c, ReflTransGen (Rewrites groupRules) a b →
        ReflTransGen (Rewrites groupRules) a c →
          Join (ReflTransGen (Rewrites groupRules)) b c := by
  sorry

/-- 4.3 The word problem for groups by rewriting: two group terms have the same value under
every valuation in every group of a given (arbitrary) universe exactly when they have a common
reduct under the ten rules. -/
theorem group_identity_iff_join (s t : Language.group.Term ℕ) :
    (∀ (G : Type w) [Group G] (v : ℕ → G),
        @Term.realize _ G (TauCeti.Group.structureOfGroup G) _ v s =
          @Term.realize _ G (TauCeti.Group.structureOfGroup G) _ v t) ↔
      Join (ReflTransGen (Rewrites groupRules)) s t := by
  sorry

end TauCetiRoadmap.TermRewritingAndCompletion
