module

public import Mathlib
public import TauCeti.Computability.Jump.Basic
public import TauCeti.Computability.Hierarchy.Basic
public import TauCeti.SetTheory.Descriptive.Tree

/-!
# Higher recursion theory: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Definitions:
* the positive coding convention for Kleene's `O`: the generators `StarGen` of the c.e. relation
  `StarLT` (`<*`), the relation `Denotes a α` (the notation `a` denotes `α`), `KleeneO` and `LtO`
  (Layer 2; BN.1);
* lightface `Σ¹₁`, `Π¹₁` and `Δ¹₁` subsets of `ℕ` in Kleene normal form, uniformly by one oracle
  program (Layer 1);
* the valid-notation hierarchy interface: columns `col Z b`, the arithmetical predicate
  `Hierarchy a Z`, and `H a` defined by its existential form (Layer 3.2);
* tree codes `IsTreeCode`, the coded tree `treeOf e`, and the bounded classes `WFLe α` in Tau
  Ceti's rank (BN.2).

Proved here:
* `starGen_ne_one`, `not_starLT_one`: nothing lies `<*`-below the zero notation `1`;
* `Denotes.one_le`, `KleeneO.one_le`: notations are positive; `KleeneO.one`, `KleeneO.two_pow`;
* `KleeneO.of_starGen`, `KleeneO.of_starLT`: predecessors of valid notations are valid;
* `H_eq_col`, `mem_H_iff_forall`: on valid notations, the existential and universal forms of
  `H a` agree, from existence and uniqueness of the hierarchy;
* `H_one`: `H 1 = ∅`.

Admitted, with `sorry`: every other theorem below.
-/

@[expose] public section

open Encodable Denumerable

namespace TauCetiRoadmap.HigherRecursionTheory

/-- `φ_e(n)`: the `e`-th partial computable function. -/
def phi (e n : ℕ) : Part ℕ := Nat.Partrec.Code.eval (ofNat Nat.Partrec.Code e) n

/-! ### Layer 2 and BN.1: Kleene's `O` with positive codes -/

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

/-- BN.1, coding convention: nothing lies `<*`-below the zero notation. -/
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

/-- BN.1: the `<*`-predecessors of a valid notation are valid notations. -/
theorem KleeneO.of_starLT {b c : ℕ} (hc : KleeneO c) (h : StarLT b c) : KleeneO b := by
  induction h using Relation.TransGen.head_induction_on with
  | single h => exact hc.of_starGen h
  | head h _ ih => exact ih.of_starGen h

/-- BN.1: `<*` is c.e. -/
theorem rePred_starLT : REPred fun p : ℕ × ℕ => StarLT p.1 p.2 := by
  sorry

/-- BN.1, uniform form (Astor–Dzhafarov–Montalbán–Solomon–Westrick, §2.3): a computable `p` with
`W_{p(a)} = {b : b <* a}` for every `a`. -/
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

/-! ### Layer 1: lightface analytical classes on `ℕ` -/

open TauCeti.Oracle.Single

/-- Lightface `Σ¹₁` subsets of `ℕ`, in Kleene normal form: a set quantifier over a `Π⁰₁` condition
given by one oracle program, uniformly in the oracle. -/
def IsSigma11 (p : ℕ → Prop) : Prop :=
  ∃ c : Code, ∀ n, p n ↔ ∃ Z : Set ℕ, ¬ (Code.eval Z.oracle c n).Dom

/-- Lightface `Π¹₁`: the complement is `Σ¹₁`. -/
def IsPi11 (p : ℕ → Prop) : Prop := IsSigma11 fun n => ¬ p n

/-- Lightface `Δ¹₁`. -/
def IsDelta11 (p : ℕ → Prop) : Prop := IsSigma11 p ∧ IsPi11 p

/-- Layer 2.1 (Sacks I.2.2(i)): `O` is `Π¹₁`. -/
theorem isPi11_kleeneO : IsPi11 KleeneO := by
  sorry

/-- Layer 2.1 (Π¹₁-completeness of `O`): `O` is not `Σ¹₁`. This is why the graph of `a ↦ H a`
over valid notations is not `Σ¹₁`. -/
theorem not_isSigma11_kleeneO : ¬ IsSigma11 KleeneO := by
  sorry

/-! ### Layer 3.2: the valid-notation hierarchy interface -/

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

/-- Layer 3.2: `Hierarchy a Z` is `Π⁰₂` in `Z` (uniformly in `a`; Montalbán Obs. V.13). -/
theorem isPi_hierarchy (Z : Set ℕ) :
    TauCeti.ArithmeticalHierarchy.IsPi Z 2 fun a => Hierarchy a Z := by
  sorry

/-- Layer 3.2: a valid notation has a hierarchy (well-founded recursion on `<_O`). -/
theorem exists_hierarchy {a : ℕ} (ha : KleeneO a) : ∃ Z, Hierarchy a Z := by
  sorry

/-- Layer 3.2: a valid notation has at most one hierarchy (`<_O`-induction and the support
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

/-- Layer 3.2: the universal form, from existence and uniqueness. With the definition of `H` this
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

/-- Layer 3.1: the successor clause on valid notations. -/
theorem H_two_pow {a : ℕ} (ha : KleeneO a) : H (2 ^ a) = (H a).jump := by
  sorry

/-- Layer 3.2: `H a` is `Δ¹₁` uniformly on valid notations: one pair of programs serves every
`a ∈ O`. -/
theorem exists_uniform_delta11_H :
    ∃ c₁ c₂ : Code, ∀ a, KleeneO a → ∀ n,
      (n ∈ H a ↔ ∃ Z : Set ℕ, ¬ (Code.eval Z.oracle c₁ (Nat.pair a n)).Dom) ∧
      (n ∉ H a ↔ ∃ Z : Set ℕ, ¬ (Code.eval Z.oracle c₂ (Nat.pair a n)).Dom) := by
  sorry

/-- Layer 3.2: the global relation restricted to valid notations is `Π¹₁`. -/
theorem isPi11_graph_H : IsPi11 fun q => KleeneO q.unpair.1 ∧ q.unpair.2 ∈ H q.unpair.1 := by
  sorry

/-! ### BN.2: bounded tree problems -/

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
/-- BN.2, successor case, on trees: the guard `[n] ∈ T` restricts to the children present. -/
theorem rank_le_succ_succ_iff {T : Descriptive.tree ℕ} (hT : [] ∈ T) (α : Ordinal.{0}) :
    (IsWellFounded T ∧ rank T ≤ Order.succ (Order.succ α)) ↔
      ∀ n, [n] ∈ T →
        IsWellFounded (Descriptive.Tree.subAt T [n]) ∧
          rank (Descriptive.Tree.subAt T [n]) ≤ Order.succ α := by
  sorry

open Descriptive.Tree in
/-- BN.2, limit case, on trees: every child present is bounded by some earlier level. Without the
guard `[n] ∈ T`, an absent child would give the empty subtree, and even the one-node tree would
fail. -/
theorem rank_le_succ_iSup_iff {T : Descriptive.tree ℕ} (hT : [] ∈ T) {α : ℕ → Ordinal.{0}}
    (hα : StrictMono α) :
    (IsWellFounded T ∧ rank T ≤ Order.succ (⨆ m, α m)) ↔
      ∀ n, [n] ∈ T → ∃ m,
        IsWellFounded (Descriptive.Tree.subAt T [n]) ∧
          rank (Descriptive.Tree.subAt T [n]) ≤ Order.succ (α m) := by
  sorry

/-- **BN.2, uniformity (i)**: uniformly in a valid notation `b`, the bounded tree problem
`WF_{≤b}` is decided by `H_{2^{2^b}} = (H_b)″`. -/
theorem bounded_tree_decision :
    ∃ g : ℕ → ℕ, Computable g ∧ ∀ b α, Denotes b α → ∀ e,
      Code.eval (H (2 ^ 2 ^ b)).oracle (ofNat Code (g b)) e = (WFLe α).oracle e := by
  sorry

open Descriptive.Tree in
/-- Uniformity (ii), step 3 (uniform Markwald–Spector, one direction): from a code of a
well-founded tree, compute a notation bounding its rank. No source states this uniform form; the
sketch is effective transfinite recursion with padded `+_O`-sums. -/
theorem exists_computable_notation_bound :
    ∃ h : ℕ → ℕ, Computable h ∧ ∀ e, IsTreeCode e → IsWellFounded (treeOf e) →
      ∃ α, Denotes (h e) α ∧ rank (treeOf e) ≤ Order.succ α := by
  sorry

/-- **Uniformity (ii)**: uniformly in a pair of `Σ¹₁` programs for complementary sets, compute a
valid notation and a reduction to its H-set (Kleene's theorem in uniform form; Moschovakis survey
3E.1–3E.4 for the route through computable well-orders). -/
theorem uniform_delta11_subset_hyp :
    ∃ u : ℕ → ℕ × ℕ, Computable u ∧ ∀ (c₁ c₂ : Code) (A : Set ℕ),
      (∀ n, n ∈ A ↔ ∃ Z : Set ℕ, ¬ (Code.eval Z.oracle c₁ n).Dom) →
      (∀ n, n ∉ A ↔ ∃ Z : Set ℕ, ¬ (Code.eval Z.oracle c₂ n).Dom) →
        KleeneO (u (Nat.pair (encode c₁) (encode c₂))).1 ∧ ∀ n,
          Code.eval (H (u (Nat.pair (encode c₁) (encode c₂))).1).oracle
            (ofNat Code (u (Nat.pair (encode c₁) (encode c₂))).2) n = A.oracle n := by
  sorry

end TauCetiRoadmap.HigherRecursionTheory
