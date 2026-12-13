module

public import Mathlib
public import TauCeti.Computability.Jump.Basic
public import TauCeti.Computability.Hierarchy.Basic
public import TauCeti.SetTheory.Descriptive.Tree
public import TauCeti.ModelTheory.Scott.Rank

/-!
# Higher recursion theory: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Definitions:
* the positive coding convention for Kleene's `O`: the generators `StarGen` of the c.e. relation
  `StarLT` (`<*`), the relation `Denotes a α` (the notation `a` denotes `α`), `KleeneO` and `LtO`
  (§§2.1–2.2);
* lightface `Σ¹₁`, `Π¹₁` and `Δ¹₁` subsets of `ℕ` in Kleene normal form, with witnesses in Baire
  space (`baireOracle`) and one oracle program for every witness (§1.2); `IsSigma11Cantor`, the
  same form over Cantor space, which collapses to `Π⁰₁`;
* the valid-notation hierarchy interface: columns `col Z b`, the arithmetical predicate
  `Hierarchy a Z`, and `H a` defined by its existential form (§3.1);
* tree codes `IsTreeCode`, the coded tree `treeOf e`, and the bounded classes `WFLe α` in Tau
  Ceti's rank (§§0.2, 3.4);
* `omega1CK`, `IsHyp`, computable structures `IsComputableStructure`, and Harrison orders
  `IsHarrisonOrder` on `OrderedBy R` (§§7.4, 9.4).

Proved here:
* `starGen_ne_one`, `not_starLT_one`: nothing lies `<*`-below the zero notation `1`;
* `Denotes.one_le`, `KleeneO.one_le`: notations are positive; `KleeneO.one`, `KleeneO.two_pow`;
* `KleeneO.of_starGen`, `KleeneO.of_starLT`: predecessors of valid notations are valid;
* `H_eq_col`, `mem_H_iff_forall`: on valid notations, the existential and universal forms of
  `H a` agree, from existence and uniqueness of the hierarchy;
* `H_one`: `H 1 = ∅`;
* `exists_computable_notation_bound`, from the node form of the compiler;
* `omega1CK_mem_orbitStable`, `orbitRank_le_omega1CK`, `internalScottRank_le`: the effective
  Nadel bound in Tau Ceti's vocabulary, from its tuple form;
* `IsHarrisonOrder.isComputableStructure`, `exists_orbitRank_eq`, `internalScottRank_eq`: the
  Harrison order attains the bound, from the fixed-witness lemma and the tuple form.

Admitted, with `sorry`: every other theorem below.
-/

@[expose] public section

open Encodable Denumerable

namespace TauCetiRoadmap.HigherRecursionTheory

/-- `φ_e(n)`: the `e`-th partial computable function. -/
def phi (e n : ℕ) : Part ℕ := Nat.Partrec.Code.eval (ofNat Nat.Partrec.Code e) n

/-! ### §§2.1–2.2: Kleene's `O` with positive codes -/

/-- The generators of `<*`, each restricted to positive codes: `1 <* x` for `x ≥ 2`,
`x <* 2^x` for `x ≥ 1`, and `φ_e(n) <* 3·5^e` for a convergent positive `φ_e(n)`. Without the
restrictions `0 <* 2^0 = 1` and `1 <* 0` would give `1 <* 1`. -/
inductive StarGen : ℕ → ℕ → Prop
  | zero {x : ℕ} : 2 ≤ x → StarGen 1 x
  | succ {x : ℕ} : 1 ≤ x → StarGen x (2 ^ x)
  | lim {e n m : ℕ} : m ∈ phi e n → 1 ≤ m → StarGen m (3 * 5 ^ e)

/-- The c.e. relation `<*`: the transitive closure of the generators. -/
def StarLT : ℕ → ℕ → Prop := Relation.TransGen StarGen

theorem three_mul_five_pow_ne_one (e : ℕ) : 3 * 5 ^ e ≠ 1 := by
  have := Nat.one_le_pow e 5 (by norm_num)
  omega

/-- No generator has the zero notation `1` on its right. -/
theorem starGen_ne_one {b c : ℕ} (h : StarGen b c) : c ≠ 1 := by
  cases h with
  | zero hx => omega
  | succ hx => exact (Nat.one_lt_two_pow (by omega)).ne'
  | lim _ _ => exact three_mul_five_pow_ne_one _

/-- §2.1, coding convention: nothing lies `<*`-below the zero notation. -/
theorem not_starLT_one (b : ℕ) : ¬ StarLT b 1 := by
  intro h
  cases h with
  | single h => exact starGen_ne_one h rfl
  | tail _ h => exact starGen_ne_one h rfl

/-- `Denotes a α`: the notation `a` denotes the ordinal `α` (Sacks I.2.1, I.2.3). The limit clause
uses `<*`, which agrees with `<_O` below valid notations. -/
inductive Denotes : ℕ → Ordinal.{0} → Prop
  | one : Denotes 1 0
  | succ {a : ℕ} {α : Ordinal.{0}} : Denotes a α → Denotes (2 ^ a) (Order.succ α)
  | lim {e : ℕ} {f : ℕ → ℕ} {α : ℕ → Ordinal.{0}} :
      (∀ n, f n ∈ phi e n) → (∀ n, Denotes (f n) (α n)) → (∀ n, StarLT (f n) (f (n + 1))) →
      Denotes (3 * 5 ^ e) (⨆ n, α n)

/-- Kleene's `O`: the notations that denote some ordinal. -/
def KleeneO (a : ℕ) : Prop := ∃ α, Denotes a α

/-- `b <_O a`: `a` is a valid notation and `b <* a`. -/
def LtO (b a : ℕ) : Prop := KleeneO a ∧ StarLT b a

/-- Notations are positive. -/
theorem Denotes.one_le {a : ℕ} {α : Ordinal.{0}} (h : Denotes a α) : 1 ≤ a := by
  cases h with
  | one => exact le_rfl
  | succ _ => exact Nat.one_le_two_pow
  | @lim e _ _ _ _ _ => have := Nat.one_le_pow e 5 (by norm_num); omega

theorem KleeneO.one_le {a : ℕ} (h : KleeneO a) : 1 ≤ a := h.elim fun _ h => h.one_le

theorem KleeneO.one : KleeneO 1 := ⟨0, .one⟩

theorem KleeneO.two_pow {a : ℕ} (h : KleeneO a) : KleeneO (2 ^ a) :=
  h.elim fun _ h => ⟨_, .succ h⟩

theorem two_pow_ne_three_mul_five_pow {x : ℕ} (hx : 1 ≤ x) (e : ℕ) : 2 ^ x ≠ 3 * 5 ^ e := by
  intro h
  have h2 : 2 ∣ 3 * 5 ^ e := h ▸ dvd_pow_self 2 (by omega)
  have : ¬ 2 ∣ 3 * 5 ^ e := by
    rw [Nat.Prime.dvd_mul Nat.prime_two]
    rintro (h | h)
    · omega
    · exact absurd (Nat.Prime.dvd_of_dvd_pow Nat.prime_two h) (by omega)
  exact this h2

/-- A generator below a valid notation starts at a valid notation. -/
theorem KleeneO.of_starGen {b c : ℕ} (hc : KleeneO c) (h : StarGen b c) : KleeneO b := by
  obtain ⟨γ, hγ⟩ := hc
  cases h with
  | zero _ => exact KleeneO.one
  | succ hx =>
    generalize hc : 2 ^ b = c' at hγ
    cases hγ with
    | one => exact absurd hc (Nat.one_lt_two_pow (by omega)).ne'
    | @succ a α ha =>
      obtain rfl := Nat.pow_right_injective le_rfl hc
      exact ⟨α, ha⟩
    | lim _ _ _ => exact absurd hc (two_pow_ne_three_mul_five_pow hx _)
  | @lim e n _ hm _ =>
    generalize hc : 3 * 5 ^ e = c' at hγ
    cases hγ with
    | one => exact absurd hc (three_mul_five_pow_ne_one e)
    | @succ a α ha => exact absurd hc.symm (two_pow_ne_three_mul_five_pow ha.one_le e)
    | @lim e' f α hf hd _ =>
      obtain rfl : e = e' :=
        Nat.pow_right_injective (le_refl 2 |>.trans (by norm_num : 2 ≤ 5))
          (show 5 ^ e = 5 ^ e' by omega)
      obtain rfl := Part.mem_unique hm (hf n)
      exact ⟨α n, hd n⟩

/-- §2.1: the `<*`-predecessors of a valid notation are valid notations. -/
theorem KleeneO.of_starLT {b c : ℕ} (hc : KleeneO c) (h : StarLT b c) : KleeneO b := by
  induction h using Relation.TransGen.head_induction_on with
  | single h => exact hc.of_starGen h
  | head h _ ih => exact ih.of_starGen h

/-- §2.2: `<*` is c.e. -/
theorem rePred_starLT : REPred fun p : ℕ × ℕ => StarLT p.1 p.2 := by
  sorry

/-- §2.2, uniform form (Astor–Dzhafarov–Montalbán–Solomon–Westrick, section 2.3): a computable `p`
with `W_{p(a)} = {b : b <* a}` for every `a`. -/
theorem exists_computable_predecessor_index :
    ∃ p : ℕ → ℕ, Computable p ∧ ∀ a b, (phi (p a) b).Dom ↔ StarLT b a := by
  sorry

/-- `<_O` is well-founded (Sacks I.2.2(ii)). -/
theorem wellFounded_ltO : WellFounded LtO := by
  sorry

/-- `<_O` is linear below each notation (Sacks I.2.2(iii)). -/
theorem LtO.trichotomous {a b c : ℕ} (hb : LtO b a) (hc : LtO c a) :
    LtO b c ∨ b = c ∨ LtO c b := by
  sorry

/-- Each notation denotes exactly one ordinal. -/
theorem Denotes.unique {a : ℕ} {α β : Ordinal.{0}} (hα : Denotes a α) (hβ : Denotes a β) :
    α = β := by
  sorry

/-- The ordinal order type of the predecessors (Sacks I.2.3). -/
theorem Denotes.lt_of_ltO {a b : ℕ} {α β : Ordinal.{0}} (hα : Denotes a α) (hβ : Denotes b β)
    (h : StarLT b a) : β < α := by
  sorry

/-! ### §1.2: lightface analytical classes on `ℕ` -/

open TauCeti.Oracle.Single

/-- The oracle of a point `x` of Baire space: the total, natural-valued partial function
`k ↦ x k`. -/
def baireOracle (x : ℕ → ℕ) : ℕ →. ℕ := fun k => Part.some (x k)

/-- Lightface `Σ¹₁` subsets of `ℕ`, in Kleene normal form: a quantifier over Baire space in front
of a `Π⁰₁` condition, given by one oracle program for every oracle. The witnesses must range over
`ℕ → ℕ`: over Cantor space the same form gives only `Π⁰₁` (`isSigma11Cantor_iff`). -/
def IsSigma11 (p : ℕ → Prop) : Prop :=
  ∃ c : Code, ∀ n, p n ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (baireOracle x) c n).Dom

/-- The same normal form with witnesses in Cantor space. This is not `Σ¹₁`; see
`isSigma11Cantor_iff`. -/
def IsSigma11Cantor (p : ℕ → Prop) : Prop :=
  ∃ c : Code, ∀ n, p n ↔ ∃ Z : Set ℕ, ¬ (Code.eval Z.oracle c n).Dom

/-- **The compactness obstruction (§1.2).** Set-valued witnesses give exactly the
lightface `Π⁰₁` predicates. For fixed `c` and `n`, the set of `Z` on which `Φ_c^Z(n)` halts is
effectively open in Cantor space, and by effective compactness the condition that it is
everything is c.e. Conversely, a program that ignores its oracle gives every `Π⁰₁` predicate. -/
theorem isSigma11Cantor_iff (p : ℕ → Prop) :
    IsSigma11Cantor p ↔ TauCeti.ArithmeticalHierarchy.IsPi ∅ 1 p := by
  sorry

/-- Lightface `Π¹₁`: the complement is `Σ¹₁`. -/
def IsPi11 (p : ℕ → Prop) : Prop := IsSigma11 fun n => ¬ p n

/-- Lightface `Δ¹₁`. -/
def IsDelta11 (p : ℕ → Prop) : Prop := IsSigma11 p ∧ IsPi11 p

/-- §2.1 (Sacks I.2.2(i)): `O` is `Π¹₁`. The witness for `a ∉ O` codes a set closed under
the clauses of `O` and omitting `a`, with Skolem functions for the convergence conditions; with
Cantor-space witnesses the statement would say that `O` is c.e. -/
theorem isPi11_kleeneO : IsPi11 KleeneO := by
  sorry

/-- §2.5 (Π¹₁-completeness of `O`): `O` is not `Σ¹₁`. This is why the graph of `a ↦ H a`
over valid notations is not `Σ¹₁`. -/
theorem not_isSigma11_kleeneO : ¬ IsSigma11 KleeneO := by
  sorry

/-! ### §3.1: the valid-notation hierarchy interface -/

/-- Column `b` of a coded hierarchy `Z`. -/
def col (Z : Set ℕ) (b : ℕ) : Set ℕ := {n | Nat.pair b n ∈ Z}

/-- `Hierarchy a Z`: `Z` codes the whole jump hierarchy through `a`. Columns outside
`{b : b = a ∨ b <* a}` are empty; `Z_1 = ∅`; `Z_{2^c} = (Z_c)′`; and at a limit the column collects
the earlier columns. The predicate makes sense, and is arithmetical, for every `a`. -/
def Hierarchy (a : ℕ) (Z : Set ℕ) : Prop :=
  (∀ b n, Nat.pair b n ∈ Z → b = a ∨ StarLT b a) ∧
    ∀ b, (b = a ∨ StarLT b a) →
      (b = 1 → col Z b = ∅) ∧
      (∀ c, 1 ≤ c → b = 2 ^ c → col Z b = (col Z c).jump) ∧
      (∀ d, b = 3 * 5 ^ d →
        col Z b = {n | StarLT n.unpair.1 b ∧ n.unpair.2 ∈ col Z n.unpair.1})

/-- §3.1, **uniform form**: one oracle program `c` puts `Hierarchy a Z` in `Π⁰₂` normal form
for every oracle `Z` and every `a` (Montalbán Obs. V.13). The quantifier order `∃ c ∀ Z` is what
the `Σ¹₁` and `Π¹₁` definitions of `H` consume (`exists_uniform_delta11_H`). There the Baire-space
witness codes `Z`, a Skolem function `m ↦ k(m)` and a stage function `m ↦ s(m)`, and the matrix
says that the run of `c` on `⟨a, ⟨m, k(m)⟩⟩` against `Z` succeeds at fuel `s(m)`
(`TauCeti.Oracle.Single.Code.evaln`): each instance is decidable, so the matrix is `Π⁰₁`.
Skolemizing only `m ↦ k(m)` would leave the halting predicate under `∀ m`. -/
theorem exists_code_hierarchy :
    ∃ c : Code, ∀ (Z : Set ℕ) (a : ℕ),
      Hierarchy a Z ↔ ∀ m, ∃ k, (Code.eval Z.oracle c (Nat.pair a (Nat.pair m k))).Dom := by
  sorry

/-- §3.1, per-oracle form: `Hierarchy a Z` is `Π⁰₂` in `Z`. This is a corollary of
`exists_code_hierarchy`, and it is too weak for the normal forms: there the matrix may not depend
on `Z`. -/
theorem isPi_hierarchy (Z : Set ℕ) :
    TauCeti.ArithmeticalHierarchy.IsPi Z 2 fun a => Hierarchy a Z := by
  sorry

/-- §3.1: a valid notation has a hierarchy (well-founded recursion on `<_O`). -/
theorem exists_hierarchy {a : ℕ} (ha : KleeneO a) : ∃ Z, Hierarchy a Z := by
  sorry

/-- §3.1: a valid notation has at most one hierarchy (`<_O`-induction and the support
condition). -/
theorem Hierarchy.unique {a : ℕ} (ha : KleeneO a) {Z Y : Set ℕ} (hZ : Hierarchy a Z)
    (hY : Hierarchy a Y) : Z = Y := by
  sorry

/-- The H-set of a notation, defined by the existential form. On valid notations it agrees with
the universal form (`mem_H_iff_forall`); nothing is claimed off `O`. -/
def H (a : ℕ) : Set ℕ := {n | ∃ Z, Hierarchy a Z ∧ n ∈ col Z a}

/-- On a valid notation, `H a` is the top column of its hierarchy. -/
theorem H_eq_col {a : ℕ} (ha : KleeneO a) {Z : Set ℕ} (hZ : Hierarchy a Z) : H a = col Z a := by
  ext n
  constructor
  · rintro ⟨Y, hY, hn⟩
    rwa [Hierarchy.unique ha hY hZ] at hn
  · exact fun hn => ⟨Z, hZ, hn⟩

/-- §3.1: the universal form, from existence and uniqueness. With the definition of `H` this
gives the `Σ¹₁` and `Π¹₁` definitions of `H a`, uniformly on valid notations. -/
theorem mem_H_iff_forall {a n : ℕ} (ha : KleeneO a) :
    n ∈ H a ↔ ∀ Z, Hierarchy a Z → n ∈ col Z a := by
  obtain ⟨Z, hZ⟩ := exists_hierarchy ha
  constructor
  · intro hn Y hY
    rwa [← H_eq_col ha hY]
  · intro h
    exact ⟨Z, hZ, h Z hZ⟩

/-- `H 1 = ∅`, with no appeal to existence. -/
theorem H_one : H 1 = ∅ := by
  ext n
  refine ⟨?_, fun h => h.elim⟩
  rintro ⟨Z, hZ, hn⟩
  have h1 := (hZ.2 1 (Or.inl rfl)).1 rfl
  rw [h1] at hn
  exact hn

/-- §3.2: the successor clause on valid notations. -/
theorem H_two_pow {a : ℕ} (ha : KleeneO a) : H (2 ^ a) = (H a).jump := by
  sorry

/-- §3.1: `H a` is `Δ¹₁` uniformly on valid notations: one pair of programs serves every `a ∈ O`.
The witness `x` codes a hierarchy `Z` together with a Skolem function and halting stages for the
`Π⁰₂` matrix of `exists_code_hierarchy`, so that what remains is `Π⁰₁` in `x`. The first clause
holds for every `a`, by the definition of `H`; the second needs existence and uniqueness of the
hierarchy. -/
theorem exists_uniform_delta11_H :
    ∃ c₁ c₂ : Code, ∀ a, KleeneO a → ∀ n,
      (n ∈ H a ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (baireOracle x) c₁ (Nat.pair a n)).Dom) ∧
      (n ∉ H a ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (baireOracle x) c₂ (Nat.pair a n)).Dom) := by
  sorry

/-- §3.1: the global relation restricted to valid notations is `Π¹₁`. -/
theorem isPi11_graph_H : IsPi11 fun q => KleeneO q.unpair.1 ∧ q.unpair.2 ∈ H q.unpair.1 := by
  sorry

/-! ### §§0.2–0.3 and 3.4: tree codes and bounded tree problems -/

/-- The set of finite sequences accepted by `φ_e`. -/
def treeSet (e : ℕ) : Set (List ℕ) := {s | 1 ∈ phi e (encode s)}

/-- `e` is a tree code: `φ_e` is total and `{0,1}`-valued, and accepts a nonempty tree. -/
def IsTreeCode (e : ℕ) : Prop :=
  (∀ n, ∃ v ∈ phi e n, v ≤ 1) ∧ [] ∈ treeSet e ∧
    ∀ ⦃x : List ℕ⦄ ⦃a : ℕ⦄, x ++ [a] ∈ treeSet e → x ∈ treeSet e

open Classical in
/-- The tree coded by `e` (the empty tree if `e` is not a tree code). -/
noncomputable def treeOf (e : ℕ) : Descriptive.tree ℕ :=
  if h : IsTreeCode e then ⟨treeSet e, h.2.2⟩ else ⊥

open Descriptive.Tree in
/-- `WF_{≤b}` for `b` denoting `α`, in Tau Ceti's rank (source rank `≤ α`). Well-foundedness is
stated separately because Tau Ceti gives ill-founded trees rank `0`. -/
def WFLe (α : Ordinal.{0}) : Set ℕ :=
  {e | IsTreeCode e ∧ IsWellFounded (treeOf e) ∧ rank (treeOf e) ≤ Order.succ α}

open Descriptive.Tree in
/-- §0.3, successor case, on trees: the guard `[n] ∈ T` restricts to the children present. -/
theorem rank_le_succ_succ_iff {T : Descriptive.tree ℕ} (hT : [] ∈ T) (α : Ordinal.{0}) :
    (IsWellFounded T ∧ rank T ≤ Order.succ (Order.succ α)) ↔
      ∀ n, [n] ∈ T →
        IsWellFounded (Descriptive.Tree.subAt T [n]) ∧
          rank (Descriptive.Tree.subAt T [n]) ≤ Order.succ α := by
  sorry

open Descriptive.Tree in
/-- §0.3, limit case, on trees: every child present is bounded by some earlier level. Without the
guard `[n] ∈ T`, an absent child would give the empty subtree, and even the one-node tree would
fail. -/
theorem rank_le_succ_iSup_iff {T : Descriptive.tree ℕ} (hT : [] ∈ T) {α : ℕ → Ordinal.{0}}
    (hα : StrictMono α) :
    (IsWellFounded T ∧ rank T ≤ Order.succ (⨆ m, α m)) ↔
      ∀ n, [n] ∈ T → ∃ m,
        IsWellFounded (Descriptive.Tree.subAt T [n]) ∧
          rank (Descriptive.Tree.subAt T [n]) ≤ Order.succ (α m) := by
  sorry

/-- **§3.4, the bounded tree decision**: uniformly in a valid notation `b`, the bounded tree problem
`WF_{≤b}` is decided by `H_{2^{2^b}} = (H_b)″`. -/
theorem bounded_tree_decision :
    ∃ g : ℕ → ℕ, Computable g ∧ ∀ b α, Denotes b α → ∀ e,
      Code.eval (H (2 ^ 2 ^ b)).oracle (ofNat Code (g b)) e = (WFLe α).oracle e := by
  sorry


/-! ### §2.6 and §5.2: the padded-sum compiler and the uniform Kleene theorem

No source states the compiler below; it is a derived target, proved in README §2.6. -/

/-- §2.3: notation addition `+_O`, defined by the recursion theorem through
`a +_O 1 = a`, `a +_O 2^b = 2^(a +_O b)` and `a +_O 3·5^e = 3·5^{e'}` with
`φ_{e'}(n) = a +_O φ_e(n)`. On valid notations it adds the denoted ordinals, and adding a nonzero
notation moves strictly `<*`-up. The second clause is what makes padded partial sums usable as a
limit notation: `Denotes.lim` asks for a `<*`-increasing sequence. -/
theorem exists_addO :
    ∃ add : ℕ → ℕ → ℕ, Computable₂ add ∧ ∀ {a b : ℕ} {α β : Ordinal.{0}},
      Denotes a α → Denotes b β → Denotes (add a b) (α + β) ∧ (b ≠ 1 → StarLT a (add a b)) := by
  sorry

open Descriptive.Tree in
/-- **The padded-sum compiler**, node form (derived target). By the recursion theorem there is a
total computable `N e s` returning, immediately, the limit code `3·5^{g(e,s)}`, where `g` is the
s-m-n index of the partial-sum program
`a₀ = 1`, `a_{i+1} = a_i +_O 2^{N e (s ++ [i])}` if `s ++ [i] ∈ T_e`, else `a_{i+1} = a_i +_O 2`.
`N` is total even on invalid `e`; only correctness uses that `e` codes a well-founded tree.
By induction on the well-founded tree, each `N e s` with `s ∈ T_e` is a valid notation and
bounds the source rank of the subtree at `s` (Tau Ceti's rank is one more). -/
theorem exists_computable_notation_compiler :
    ∃ N : ℕ → List ℕ → ℕ, Computable₂ N ∧ ∀ e, IsTreeCode e → IsWellFounded (treeOf e) →
      ∀ s ∈ treeOf e, ∃ α, Denotes (N e s) α ∧
        rank (Descriptive.Tree.subAt (treeOf e) s) ≤ Order.succ α := by
  sorry

open Descriptive.Tree in
/-- §2.6, root case (uniform Markwald–Spector, one direction): from a code of a well-founded
tree, compute a notation bounding its rank. -/
theorem exists_computable_notation_bound :
    ∃ h : ℕ → ℕ, Computable h ∧ ∀ e, IsTreeCode e → IsWellFounded (treeOf e) →
      ∃ α, Denotes (h e) α ∧ rank (treeOf e) ≤ Order.succ α := by
  obtain ⟨N, hN, hNT⟩ := exists_computable_notation_compiler
  refine ⟨fun e => N e [], hN.comp Computable.id (Computable.const []), fun e he hwf => ?_⟩
  have hnil : [] ∈ treeOf e := by
    simp only [treeOf, he, ↓reduceDIte]
    exact he.2.1
  simpa using hNT e he hwf [] hnil

open Descriptive.Tree in
/-- §1.3, halting trees: from an oracle program `c` and an input `n`, a code of the tree of finite
sequences against which the run of `c` on `n`, with fuel the length of the sequence, does not
succeed. The code is a tree code for every input, and the tree is ill-founded exactly when some
real is a witness for `c` at `n`. -/
theorem exists_computable_haltTree :
    ∃ t : ℕ → ℕ, Computable t ∧ ∀ (c : Code) (n : ℕ),
      IsTreeCode (t (Nat.pair (encode c) n)) ∧
        (¬ IsWellFounded (treeOf (t (Nat.pair (encode c) n))) ↔
          ∃ x : ℕ → ℕ, ¬ (Code.eval (baireOracle x) c n).Dom) := by
  sorry

/-- **§5.2, the uniform Kleene theorem** (Moschovakis survey, Theorem 3E.1: `Δ¹₁ ⊆ HYP`, uniformly):
from a pair of `Σ¹₁` programs for complementary sets, compute a valid notation and a reduction to
its H-set. Route (README §5.2): `T_n` is the halting tree of `c₂`, the program of the complement, so
`n ∈ A` iff `T_n` is well-founded; `S_n` is the halting tree of `c₁`. The synchronous products `T_n
× S_n` are all well-founded, and so is their sum `P`. The compiler of §2.6 bounds `P` by a notation
`b₀`, and pairing with a path of `S_n` embeds `T_n` into `T_n × S_n` when `n ∈ A`. So `n ∈ A` iff
`T_n` has rank at most `|b₀|`, which `bounded_tree_decision` decides from `H (2^2^b₀)`. -/
theorem uniform_delta11_subset_hyp :
    ∃ u : ℕ → ℕ × ℕ, Computable u ∧ ∀ (c₁ c₂ : Code) (A : Set ℕ),
      (∀ n, n ∈ A ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (baireOracle x) c₁ n).Dom) →
      (∀ n, n ∉ A ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (baireOracle x) c₂ n).Dom) →
        KleeneO (u (Nat.pair (encode c₁) (encode c₂))).1 ∧ ∀ n,
          Code.eval (H (u (Nat.pair (encode c₁) (encode c₂))).1).oracle
            (ofNat Code (u (Nat.pair (encode c₁) (encode c₂))).2) n = A.oracle n := by
  sorry

/-! ### §9.4: the effective Nadel bound, in Tau Ceti's Scott-rank vocabulary -/

universe u v

open FirstOrder FirstOrder.Language TauCeti

/-- `ω₁ᶜᵏ`: the least ordinal with no notation in `O`. -/
noncomputable def omega1CK : Ordinal.{0} := sInf {α | ∀ a, ¬ Denotes a α}

/-- Hyperarithmetic predicates: computable from the H-set of some valid notation. -/
def IsHyp (p : ℕ → Prop) : Prop :=
  ∃ b, KleeneO b ∧ ∃ c : Code, ∀ m, Code.eval (H b).oracle c m = {m | p m}.oracle m

/-- A computable structure in a finite relational language: the carrier is presented by its
`Primcodable` instance and every relation is computable. This is the finite-language case of the
README's notion (§9.4), in which the language has a computable presentation and the relations are
uniformly computable in the symbol; the theorems below are stated for this case. -/
structure IsComputableStructure (L : FirstOrder.Language.{u, v}) [L.IsRelational] (M : Type)
    [L.Structure M] [Primcodable M] : Prop where
  finite : Finite (Σ n, L.Relations n)
  computable : ∀ n (r : L.Relations n), ComputablePred fun v : Fin n → M => Structure.RelMap r v

variable {L : FirstOrder.Language.{u, v}} [L.IsRelational] {M : Type} [L.Structure M]
  [Primcodable M]

/-- §9.4, effective input: on a computable structure, each level `β < ω₁ᶜᵏ` of Tau Ceti's
back-and-forth relation is hyperarithmetic (effective transfinite recursion along a notation for
`β`; a successor level is `Π⁰₂` over the previous one). -/
theorem IsComputableStructure.isHyp_bfEquiv (hM : IsComputableStructure L M) {β : Ordinal.{0}}
    (hβ : β < omega1CK) (n : ℕ) :
    IsHyp fun q => ∃ a b : Fin n → M,
      q = Nat.pair (encode a) (encode b) ∧ BFEquiv (L := L) β n a b := by
  sorry

/-- **Effective Nadel bound**, tuple form (Montalbán VI.17–VI.19; Nadel 1974): on a computable
structure, tuples that agree at every level `β < ω₁ᶜᵏ` of `BFEquiv` are automorphic. The
statement is insensitive to the level convention, because `ω₁ᶜᵏ` is closed under the ordinal
arithmetic relating Tau Ceti's one-element levels to Ash–Knight's. -/
theorem IsComputableStructure.exists_equiv_of_bfEquiv (hM : IsComputableStructure L M) {n : ℕ}
    (a b : Fin n → M) (h : ∀ β < omega1CK, BFEquiv (L := L) β n a b) :
    ∃ σ : M ≃[L] M, σ ∘ a = b := by
  sorry

/-- On a computable structure, `ω₁ᶜᵏ` is an orbit-stable level for every tuple. -/
theorem IsComputableStructure.omega1CK_mem_orbitStable (hM : IsComputableStructure L M) {n : ℕ}
    (a : Fin n → M) : omega1CK ∈ orbitStable (L := L) a :=
  (mem_orbitStable_iff_of_countable a _).mpr fun b hab =>
    hM.exists_equiv_of_bfEquiv a b fun _ hβ => hab.mono hβ.le

theorem IsComputableStructure.orbitRank_le_omega1CK (hM : IsComputableStructure L M) {n : ℕ}
    (a : Fin n → M) : orbitRank (L := L) a ≤ omega1CK :=
  orbitRank_le a (hM.omega1CK_mem_orbitStable a)

/-- Headline 10, upper bound: a computable structure has internal Scott rank at most
`ω₁ᶜᵏ + 1`. -/
theorem IsComputableStructure.internalScottRank_le (hM : IsComputableStructure L M) :
    internalScottRank (L := L) M ≤ omega1CK + 1 := by
  rw [internalScottRank_le_iff]
  exact fun _ a => Order.lt_add_one_iff.mpr (hM.orbitRank_le_omega1CK a)

/-! ### §§7.4 and 9.5: the Harrison order attains the bound -/

/-- `ℕ` ordered by a relation `R`. -/
def OrderedBy (_R : ℕ → ℕ → Prop) : Type := ℕ

instance (R : ℕ → ℕ → Prop) : LE (OrderedBy R) := ⟨R⟩

instance (R : ℕ → ℕ → Prop) : Primcodable (OrderedBy R) := inferInstanceAs (Primcodable ℕ)

instance (R : ℕ → ℕ → Prop) : Language.order.Structure (OrderedBy R) :=
  Language.orderStructure (OrderedBy R)

/-- A Harrison order: a computable order on `ℕ` of type `ω₁ᶜᵏ·(1 + η)`, with blocks indexed by
`WithBot ℚ`, and no hyperarithmetic descending sequence. -/
structure IsHarrisonOrder (R : ℕ → ℕ → Prop) : Prop where
  computable : ComputablePred fun p : ℕ × ℕ => R p.1 p.2
  orderType : Nonempty (OrderedBy R ≃o Lex (WithBot ℚ × omega1CK.ToType))
  noHypDescending : ∀ f : ℕ → ℕ, IsHyp (fun m => f m.unpair.1 = m.unpair.2) →
    ¬ ∀ k, R (f (k + 1)) (f k) ∧ f (k + 1) ≠ f k

/-- Headline 7 (Harrison; Montalbán VI.6, VI.7, VI.11). -/
theorem exists_isHarrisonOrder : ∃ R, IsHarrisonOrder R := by
  sorry

theorem IsHarrisonOrder.isComputableStructure {R : ℕ → ℕ → Prop} (hR : IsHarrisonOrder R) :
    IsComputableStructure Language.order (OrderedBy R) := by
  refine ⟨Finite.of_surjective (fun _ : Unit => (⟨2, .le⟩ : Σ n, Language.order.Relations n))
    (by rintro ⟨n, r⟩; cases r; exact ⟨(), rfl⟩), fun n r => ?_⟩
  cases r
  obtain ⟨f, hf, hfR⟩ := ComputablePred.computable_iff.mp hR.computable
  refine ComputablePred.computable_iff.mpr ⟨fun v => f (v 0, v 1), ?_, ?_⟩
  · exact hf.comp ((Computable.fin_app.comp Computable.id (Computable.const 0)).pair
      (Computable.fin_app.comp Computable.id (Computable.const 1)))
  · funext v
    exact congrFun hfR (v 0, v 1)

/-- **The fixed-witness lower bound** (§9.5). Take `x` the
least element of a non-initial block. For each `β < ω₁ᶜᵏ` the set
`D = {z : BFEquiv β ![x] ![z]}` is hyperarithmetic, contains the least elements of all
non-initial blocks, and so has no least element if it misses the well-founded part; it would
then yield a hyperarithmetic descending sequence. So some `y` in the well-founded part has
`BFEquiv β ![x] ![y]`, and `y` is not automorphic to `x`: the initial segment below `y` is
well-ordered and the one below `x` is not. -/
theorem IsHarrisonOrder.exists_fixed_witness {R : ℕ → ℕ → Prop} (hR : IsHarrisonOrder R) :
    ∃ x : OrderedBy R, ∀ β < omega1CK, ∃ y : OrderedBy R,
      BFEquiv (L := Language.order) β 1 ![x] ![y] ∧
        ¬ ∃ σ : OrderedBy R ≃[Language.order] OrderedBy R, σ ∘ ![x] = ![y] := by
  sorry

/-- The fixed witness has orbit rank exactly `ω₁ᶜᵏ`. -/
theorem IsHarrisonOrder.exists_orbitRank_eq {R : ℕ → ℕ → Prop} (hR : IsHarrisonOrder R) :
    ∃ x : OrderedBy R, orbitRank (L := Language.order) ![x] = omega1CK := by
  obtain ⟨x, hx⟩ := hR.exists_fixed_witness
  refine ⟨x, le_antisymm (hR.isComputableStructure.orbitRank_le_omega1CK _) ?_⟩
  by_contra hlt
  obtain ⟨y, hxy, hne⟩ := hx _ (not_le.mp hlt)
  exact hne ((bfEquiv_orbitRank_iff_exists_equiv_comp_eq _ _).mp hxy)

/-- Headline 10, attained: the Harrison order has internal Scott rank `ω₁ᶜᵏ + 1`. -/
theorem IsHarrisonOrder.internalScottRank_eq {R : ℕ → ℕ → Prop} (hR : IsHarrisonOrder R) :
    internalScottRank (L := Language.order) (OrderedBy R) = omega1CK + 1 := by
  obtain ⟨x, hx⟩ := hR.exists_orbitRank_eq
  exact internalScottRank_eq_add_one_of_mem_orbitStable_of_orbitRank_eq
    (fun _ a => hR.isComputableStructure.omega1CK_mem_orbitStable a) hx

end TauCetiRoadmap.HigherRecursionTheory
