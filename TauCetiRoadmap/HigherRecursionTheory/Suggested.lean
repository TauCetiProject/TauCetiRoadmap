module

public import Mathlib
public import TauCeti.Computability.Jump.Basic
public import TauCeti.Computability.Join
public import TauCeti.Computability.Hierarchy.Basic
public import TauCeti.SetTheory.Descriptive.Tree
public import TauCeti.SetTheory.Descriptive.Antichain
public import TauCeti.ModelTheory.Scott.Rank

/-!
# Higher recursion theory: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Definitions:
* the positive coding convention for Kleene's `O^Y` relative to an oracle `Y`, with
  `φ^Y_e = phiRel Y e`: the generators `StarGen Y` of the relation `StarLT Y` (`<*`), the relation
  `Denotes Y a α` (the notation `a` denotes `α`), `KleeneO Y` and `LtO Y` (§§2.1–2.2). The
  unrelativized notions are the case `Y = ∅`;
* lightface `Σ¹₁`, `Π¹₁` and `Δ¹₁` subsets of `ℕ` in Kleene normal form, with witnesses in Baire
  space (through Mathlib's coercion `(x : ℕ →. ℕ)`) and one oracle program for every witness
  (§1.2); `IsSigma11Cantor`, the same form over Cantor space, which collapses to `Π⁰₁`;
* the valid-notation hierarchy interface relative to `Y`: columns `col Z b`, the arithmetical
  predicate `Hierarchy Y a Z`, and `H Y a` defined by its existential form (§3.1);
  hyperarithmetic reducibility `HypReducible` (§3.3);
* tree codes `IsTreeCode`, the coded tree `treeOf e`, and the bounded classes `WFLe α` in Tau
  Ceti's rank (§§0.2, 3.4);
* `omega1CK`, `IsHyp`, computable structures `IsComputableStructure` over a computable
  presentation of the language, and Harrison orders `IsHarrisonOrder` on `OrderedBy R`
  (§§7.4, 9.1, 9.4).

Proved here:
* `starGen_ne_one`, `not_starLT_one`: nothing lies `<*`-below the zero notation `1`;
* `Denotes.one_le`, `KleeneO.one_le`: notations are positive; `KleeneO.one`, `KleeneO.two_pow`;
* `KleeneO.of_starGen`, `KleeneO.of_starLT`: predecessors of valid notations are valid;
* `H_eq_col`, `mem_H_iff_forall`: on valid notations, the existential and universal forms of
  `H Y a` agree, from existence and uniqueness of the hierarchy;
* `H_one`: `H ∅ 1 = ∅`;
* `exists_computable_notation_bound`, from the node form of the compiler;
* `silver_coanalytic`: Silver's theorem for coanalytic equivalence relations on a Polish space,
  from its form on Baire space through a continuous surjection;
* `omega1CK_mem_orbitStable`, `orbitRank_le_omega1CK`, `internalScottRank_le`: the effective
  Nadel bound in Tau Ceti's vocabulary, from its tuple form;
* `IsHarrisonOrder.isComputableStructure`, from the admitted finite-language case
  `IsComputableStructure.of_finite`;
* `exists_orbitRank_eq`, `internalScottRank_eq`: a Harrison order attains the bound, from the
  fixed-witness lemma and the tuple form.

Admitted, with `sorry`: every other theorem below.

Headlines of the README stated here: Kleene normal form for halting trees
(`exists_computable_haltTree`), `Π¹₁`-completeness of `O` (`exists_computable_reduction_kleeneO`),
effective boundedness (`sigma11_bounding`), Kleene's theorem (`isHyp_iff_isDelta11`,
`uniform_delta11_subset_hyp`), Harrison orders, Silver's theorem for coanalytic relations, and the
effective Nadel bound. Headlines not stated here, with what the file lacks to state them:
* Spector–Gandy (§6.1): a predicate on `ℕ × Set ℕ` with an arithmetical matrix;
* the Kleene and Gandy basis theorems (§§6.2–6.3): `Σ¹₁` sets of reals, and `ω₁ˣ` for a real `x`;
* the effective perfect set theorem (§6.5) and the Gandy–Harrington topology (§8.1): `Σ¹₁` sets
  of reals;
* the relativized Kleene theorem `X ≤_h Y ↔ X ∈ Δ¹₁(Y)` (§5.3): `Σ¹₁(Y)` and `Δ¹₁(Y)`;
* computable infinitary definability and Barwise–Kreisel compactness (§§9.2–9.3): codes of
  computable infinitary formulas, which are a README target.
-/

@[expose] public section

open Encodable Denumerable

namespace TauCetiRoadmap.HigherRecursionTheory

/-- `φ_e(n)`: the `e`-th partial computable function (Mathlib's codes). -/
def phi (e n : ℕ) : Part ℕ := Nat.Partrec.Code.eval (ofNat Nat.Partrec.Code e) n

open TauCeti.Oracle.Single

/-- `φ^Y_e(n)`: the oracle program with index `e`, run against the set oracle `Y`. The notation
system relative to `Y` uses these programs; the unrelativized system is the case `Y = ∅`. -/
noncomputable def phiRel (Y : Set ℕ) (e n : ℕ) : Part ℕ := Code.eval Y.oracle (ofNat Code e) n

/-! ### §§2.1–2.2: Kleene's `O^Y` with positive codes -/

/-- The generators of `<*` relative to `Y`, each restricted to positive codes: `1 <* x` for
`x ≥ 2`, `x <* 2^x` for `x ≥ 1`, and `φ^Y_e(n) <* 3·5^e` for a convergent positive `φ^Y_e(n)`.
Without the restrictions `0 <* 2^0 = 1` and `1 <* 0` would give `1 <* 1`. -/
inductive StarGen (Y : Set ℕ) : ℕ → ℕ → Prop
  | zero {x : ℕ} : 2 ≤ x → StarGen Y 1 x
  | succ {x : ℕ} : 1 ≤ x → StarGen Y x (2 ^ x)
  | lim {e n m : ℕ} : m ∈ phiRel Y e n → 1 ≤ m → StarGen Y m (3 * 5 ^ e)

/-- The relation `<*` relative to `Y` (c.e. in `Y`): the transitive closure of the generators. -/
def StarLT (Y : Set ℕ) : ℕ → ℕ → Prop := Relation.TransGen (StarGen Y)

/-- A limit code is never the zero notation. -/
theorem three_mul_five_pow_ne_one (e : ℕ) : 3 * 5 ^ e ≠ 1 := by
  have := Nat.one_le_pow e 5 (by norm_num)
  omega

variable {Y : Set ℕ}

/-- No generator has the zero notation `1` on its right. -/
theorem starGen_ne_one {b c : ℕ} (h : StarGen Y b c) : c ≠ 1 := by
  cases h with
  | zero hx => omega
  | succ hx => exact (Nat.one_lt_two_pow (by omega)).ne'
  | lim _ _ => exact three_mul_five_pow_ne_one _

/-- §2.1, coding convention: nothing lies `<*`-below the zero notation. -/
theorem not_starLT_one (b : ℕ) : ¬ StarLT Y b 1 := by
  intro h
  cases h with
  | single h => exact starGen_ne_one h rfl
  | tail _ h => exact starGen_ne_one h rfl

/-- `Denotes Y a α`: relative to `Y`, the notation `a` denotes the ordinal `α` (Sacks I.2.1,
I.2.3). The limit clause uses `<*`, which agrees with `<_O` below valid notations. -/
inductive Denotes (Y : Set ℕ) : ℕ → Ordinal.{0} → Prop
  | one : Denotes Y 1 0
  | succ {a : ℕ} {α : Ordinal.{0}} : Denotes Y a α → Denotes Y (2 ^ a) (Order.succ α)
  | lim {e : ℕ} {f : ℕ → ℕ} {α : ℕ → Ordinal.{0}} :
      (∀ n, f n ∈ phiRel Y e n) → (∀ n, Denotes Y (f n) (α n)) →
      (∀ n, StarLT Y (f n) (f (n + 1))) → Denotes Y (3 * 5 ^ e) (⨆ n, α n)

/-- Kleene's `O^Y`: the notations relative to `Y` that denote some ordinal. `O = O^∅`. -/
def KleeneO (Y : Set ℕ) (a : ℕ) : Prop := ∃ α, Denotes Y a α

/-- `b <_O a` relative to `Y`: `a` is a valid notation and `b <* a`. -/
def LtO (Y : Set ℕ) (b a : ℕ) : Prop := KleeneO Y a ∧ StarLT Y b a

/-- Notations are positive. -/
theorem Denotes.one_le {a : ℕ} {α : Ordinal.{0}} (h : Denotes Y a α) : 1 ≤ a := by
  cases h with
  | one => exact le_rfl
  | succ _ => exact Nat.one_le_two_pow
  | @lim e _ _ _ _ _ => have := Nat.one_le_pow e 5 (by norm_num); omega

/-- Every member of `O^Y` is positive. -/
theorem KleeneO.one_le {a : ℕ} (h : KleeneO Y a) : 1 ≤ a := h.elim fun _ h => h.one_le

/-- The zero notation `1` is in `O^Y`. -/
theorem KleeneO.one : KleeneO Y 1 := ⟨0, .one⟩

/-- `O^Y` is closed under the successor notation `a ↦ 2^a`. -/
theorem KleeneO.two_pow {a : ℕ} (h : KleeneO Y a) : KleeneO Y (2 ^ a) :=
  h.elim fun _ h => ⟨_, .succ h⟩

/-- A successor code is never a limit code. -/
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
theorem KleeneO.of_starGen {b c : ℕ} (hc : KleeneO Y c) (h : StarGen Y b c) : KleeneO Y b := by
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
theorem KleeneO.of_starLT {b c : ℕ} (hc : KleeneO Y c) (h : StarLT Y b c) : KleeneO Y b := by
  induction h using Relation.TransGen.head_induction_on with
  | single h => exact hc.of_starGen h
  | head h _ ih => exact ih.of_starGen h

/-- §2.2: `<*` is c.e. -/
theorem rePred_starLT : REPred fun p : ℕ × ℕ => StarLT ∅ p.1 p.2 := by
  sorry

/-- §2.2, uniform form (Astor–Dzhafarov–Montalbán–Solomon–Westrick, section 2.3): a computable `p`
with `W_{p(a)} = {b : b <* a}` for every `a`. -/
theorem exists_computable_predecessor_index :
    ∃ p : ℕ → ℕ, Computable p ∧ ∀ a b, (phi (p a) b).Dom ↔ StarLT ∅ b a := by
  sorry

/-- `<_O` is well-founded (Sacks I.2.2(ii)). -/
theorem wellFounded_ltO : WellFounded (LtO Y) := by
  sorry

/-- `<_O` is linear below each notation (Sacks I.2.2(iii)). -/
theorem LtO.trichotomous {a b c : ℕ} (hb : LtO Y b a) (hc : LtO Y c a) :
    LtO Y b c ∨ b = c ∨ LtO Y c b := by
  sorry

/-- Each notation denotes exactly one ordinal. -/
theorem Denotes.unique {a : ℕ} {α β : Ordinal.{0}} (hα : Denotes Y a α) (hβ : Denotes Y a β) :
    α = β := by
  sorry

/-- The ordinal order type of the predecessors (Sacks I.2.3). -/
theorem Denotes.lt_of_ltO {a b : ℕ} {α β : Ordinal.{0}} (hα : Denotes Y a α)
    (hβ : Denotes Y b β) (h : StarLT Y b a) : β < α := by
  sorry

/-! ### §1.2: lightface analytical classes on `ℕ` -/

/-- Lightface `Σ¹₁` subsets of `ℕ`, in Kleene normal form: a quantifier over Baire space in front
of a `Π⁰₁` condition, given by one oracle program for every oracle. A point `x` of Baire space is
the oracle `(x : ℕ →. ℕ)`, Mathlib's coercion `PFun.lift`. The witnesses must range over
`ℕ → ℕ`: over Cantor space the same form gives only `Π⁰₁` (`isSigma11Cantor_iff`). -/
def IsSigma11 (p : ℕ → Prop) : Prop :=
  ∃ c : Code, ∀ n, p n ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c n).Dom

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
theorem isPi11_kleeneO : IsPi11 (KleeneO ∅) := by
  sorry

/-- §2.6 (Π¹₁-completeness of `O`, through the compiler of §2.5): `O` is not `Σ¹₁`. This is why
the graph of `a ↦ H ∅ a` over valid notations is not `Σ¹₁`. -/
theorem not_isSigma11_kleeneO : ¬ IsSigma11 (KleeneO ∅) := by
  sorry

/-- §2.6, `Π¹₁`-completeness of `O` as a reduction: every `Π¹₁` predicate reduces to `O` by a
computable function. §1.3 turns `p` into computable tree codes `t n` with `p n` iff `treeOf (t n)`
is well-founded, and the compiler of §2.5 sends them to `O`. -/
theorem exists_computable_reduction_kleeneO {p : ℕ → Prop} (hp : IsPi11 p) :
    ∃ f : ℕ → ℕ, Computable f ∧ ∀ n, p n ↔ KleeneO ∅ (f n) := by
  sorry

/-! ### §3.1: the valid-notation hierarchy interface, relative to an oracle `Y` -/

/-- Column `b` of a coded hierarchy `Z`. -/
def col (Z : Set ℕ) (b : ℕ) : Set ℕ := {n | Nat.pair b n ∈ Z}

/-- `Hierarchy Y a Z`: `Z` codes the whole jump hierarchy relative to `Y` through `a`. Columns
outside `{b : b = a ∨ b <* a}` are empty; `Z_1 = Y`; `Z_{2^c} = (Z_c)′`; and at a limit the column
collects the earlier columns. The predicate makes sense, and is arithmetical in `Y ⊕ Z`, for
every `a`. -/
def Hierarchy (Y : Set ℕ) (a : ℕ) (Z : Set ℕ) : Prop :=
  (∀ b n, Nat.pair b n ∈ Z → b = a ∨ StarLT Y b a) ∧
    ∀ b, (b = a ∨ StarLT Y b a) →
      (b = 1 → col Z b = Y) ∧
      (∀ c, 1 ≤ c → b = 2 ^ c → col Z b = (col Z c).jump) ∧
      (∀ d, b = 3 * 5 ^ d →
        col Z b = {n | StarLT Y n.unpair.1 b ∧ n.unpair.2 ∈ col Z n.unpair.1})

/-- §3.1, **uniform form**: one oracle program `c` puts `Hierarchy Y a Z` in `Π⁰₂` normal form
against `Y ⊕ Z`, for every pair of oracles and every `a` (Montalbán Obs. V.13 for the shape). The
quantifier order `∃ c ∀ Y Z` is what the `Σ¹₁` and `Π¹₁` definitions of `H` consume
(`exists_uniform_delta11_H`). There the Baire-space witness codes `Z`, a Skolem function
`m ↦ k(m)` and a stage function `m ↦ s(m)`, and the matrix says that the run of `c` on
`⟨a, ⟨m, k(m)⟩⟩` succeeds at fuel `s(m)` (`TauCeti.Oracle.Single.Code.evaln`): each instance is
decidable, so the matrix is `Π⁰₁`. Skolemizing only `m ↦ k(m)` would leave the halting predicate
under `∀ m`. -/
theorem exists_code_hierarchy :
    ∃ c : Code, ∀ (Y Z : Set ℕ) (a : ℕ),
      Hierarchy Y a Z ↔
        ∀ m, ∃ k, (Code.eval (Y.join Z).oracle c (Nat.pair a (Nat.pair m k))).Dom := by
  sorry

/-- §3.1, per-oracle form: `Hierarchy Y a Z` is `Π⁰₂` in `Y ⊕ Z`. This is a corollary of
`exists_code_hierarchy`, and it is too weak for the normal forms: there the matrix may not depend
on the oracles. -/
theorem isPi_hierarchy (Y Z : Set ℕ) :
    TauCeti.ArithmeticalHierarchy.IsPi (Y.join Z) 2 fun a => Hierarchy Y a Z := by
  sorry

/-- §3.1: a valid notation has a hierarchy (well-founded recursion on `<_O`). -/
theorem exists_hierarchy {a : ℕ} (ha : KleeneO Y a) : ∃ Z, Hierarchy Y a Z := by
  sorry

/-- §3.1: a valid notation has at most one hierarchy (`<_O`-induction and the support
condition). -/
theorem Hierarchy.unique {a : ℕ} (ha : KleeneO Y a) {Z W : Set ℕ} (hZ : Hierarchy Y a Z)
    (hW : Hierarchy Y a W) : Z = W := by
  sorry

/-- The H-set `H^Y_a` of a notation, defined by the existential form. On valid notations it
agrees with the universal form (`mem_H_iff_forall`); nothing is claimed off `O^Y`. -/
def H (Y : Set ℕ) (a : ℕ) : Set ℕ := {n | ∃ Z, Hierarchy Y a Z ∧ n ∈ col Z a}

/-- On a valid notation, `H Y a` is the top column of its hierarchy. -/
theorem H_eq_col {a : ℕ} (ha : KleeneO Y a) {Z : Set ℕ} (hZ : Hierarchy Y a Z) :
    H Y a = col Z a := by
  ext n
  constructor
  · rintro ⟨W, hW, hn⟩
    rwa [Hierarchy.unique ha hW hZ] at hn
  · exact fun hn => ⟨Z, hZ, hn⟩

/-- §3.1: the universal form, from existence and uniqueness. With the definition of `H` this
gives the `Σ¹₁` and `Π¹₁` definitions of `H Y a`, uniformly on valid notations. -/
theorem mem_H_iff_forall {a n : ℕ} (ha : KleeneO Y a) :
    n ∈ H Y a ↔ ∀ Z, Hierarchy Y a Z → n ∈ col Z a := by
  obtain ⟨Z, hZ⟩ := exists_hierarchy ha
  constructor
  · intro hn W hW
    rwa [← H_eq_col ha hW]
  · intro h
    exact ⟨Z, hZ, h Z hZ⟩

/-- `H ∅ 1 = ∅`, with no appeal to existence. -/
theorem H_one : H ∅ 1 = ∅ := by
  ext n
  refine ⟨?_, fun h => h.elim⟩
  rintro ⟨Z, hZ, hn⟩
  have h1 := (hZ.2 1 (Or.inl rfl)).1 rfl
  rw [h1] at hn
  exact hn

/-- §3.2: the successor clause on valid notations. -/
theorem H_two_pow {a : ℕ} (ha : KleeneO Y a) : H Y (2 ^ a) = (H Y a).jump := by
  sorry

/-- §3.1: `H a` is `Δ¹₁` uniformly on valid notations: one pair of programs serves every `a ∈ O`.
The witness `x` codes a hierarchy `Z` together with a Skolem function and halting stages for the
`Π⁰₂` matrix of `exists_code_hierarchy`, so that what remains is `Π⁰₁` in `x`. The first clause
holds for every `a`, by the definition of `H`; the second needs existence and uniqueness of the
hierarchy. -/
theorem exists_uniform_delta11_H :
    ∃ c₁ c₂ : Code, ∀ a, KleeneO ∅ a → ∀ n,
      (n ∈ H ∅ a ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c₁ (Nat.pair a n)).Dom) ∧
      (n ∉ H ∅ a ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c₂ (Nat.pair a n)).Dom) := by
  sorry

/-- §3.1: the global relation restricted to valid notations is `Π¹₁`. -/
theorem isPi11_graph_H :
    IsPi11 fun q => KleeneO ∅ q.unpair.1 ∧ q.unpair.2 ∈ H ∅ q.unpair.1 := by
  sorry

/-- §3.3: hyperarithmetic reducibility, `X ≤_h Y`: `X` is computable from `H^Y_a` for some
`a ∈ O^Y`. -/
def HypReducible (X Y : Set ℕ) : Prop :=
  ∃ a, KleeneO Y a ∧ TuringReducible X.oracle (H Y a).oracle

/-- §3.3, relativized Spector uniqueness: for `a, b ∈ O^Y` with `|a| ≤ |b|`, `H^Y_a ≤_T H^Y_b`,
with a reduction index computable from `(a, b)` and the same for every `Y`. -/
theorem exists_uniform_spector :
    ∃ u : ℕ → ℕ, Computable u ∧ ∀ (Y : Set ℕ) (a b : ℕ) (α β : Ordinal.{0}),
      Denotes Y a α → Denotes Y b β → α ≤ β → ∀ n,
        Code.eval (H Y b).oracle (ofNat Code (u (Nat.pair a b))) n = (H Y a).oracle n := by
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
/-- §0.3, limit case, on trees: every child present is bounded by some earlier level. The guard
`[n] ∈ T` is harmless here, since an absent child gives the empty subtree, which is well-founded of
rank `0`; it is kept because §3.4 applies the clause to codes, and a code of the empty tree is not
a tree code. -/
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
    ∃ g : ℕ → ℕ, Computable g ∧ ∀ b α, Denotes ∅ b α → ∀ e,
      Code.eval (H ∅ (2 ^ 2 ^ b)).oracle (ofNat Code (g b)) e = (WFLe α).oracle e := by
  sorry


/-! ### §2.5 and §5.2: the padded-sum compiler and the uniform Kleene theorem

No source states the compiler below; it is a derived target, proved in README §2.5. -/

/-- §2.3: notation addition `+_O`, defined by the recursion theorem through
`a +_O 1 = a`, `a +_O 2^b = 2^(a +_O b)`, `a +_O 3·5^e = 3·5^{e'}` with
`φ_{e'}(n) = a +_O φ_e(n)`, and `a +_O b = 7` (a fixed malformed code) when `b` has none of these
shapes; the left operand or `0` as fallback would break inversion (README §2.3). On valid notations
it adds the denoted ordinals, and adding a nonzero notation moves strictly `<*`-up; this second
clause is what makes padded partial sums usable as a limit notation (`Denotes.lim` asks for a
`<*`-increasing sequence). The third clause is the inversion property that makes the compiler a
reduction: if `a ∈ O` and `a +_O b ∈ O`, then `b ∈ O` and `|b| ≤ |a +_O b|`. Its proof uses
injectivity of `x ↦ a +_O x` on valid notations and then cancellation. -/
theorem exists_addO :
    ∃ add : ℕ → ℕ → ℕ, Computable₂ add ∧
      (∀ {a b : ℕ} {α β : Ordinal.{0}}, Denotes ∅ a α → Denotes ∅ b β →
        Denotes ∅ (add a b) (α + β) ∧ (b ≠ 1 → StarLT ∅ a (add a b))) ∧
      (∀ {a b : ℕ} {α γ : Ordinal.{0}}, Denotes ∅ a α → Denotes ∅ (add a b) γ →
        ∃ β ≤ γ, Denotes ∅ b β) := by
  sorry

open Descriptive.Tree in
/-- **The padded-sum compiler**, node form (derived target). By the recursion theorem there is a
total computable `N e s` returning, immediately, the limit code `3·5^{g(e,s)}`, where `g` is the
s-m-n index of the partial-sum program
`a₀ = 1`, `a_{i+1} = a_i +_O 2^{N e (s ++ [i])}` if `s ++ [i] ∈ T_e`, else `a_{i+1} = a_i +_O 2`.
`N` is total even on invalid `e`; only correctness uses that `e` codes a tree.
By induction on the well-founded tree, each `N e s` with `s ∈ T_e` is a valid notation and
bounds the source rank of the subtree at `s` (Tau Ceti's rank is one more). Conversely, by
induction on `|N e s|` with the inversion clause of `exists_addO`, `N e s ∈ O` forces the subtree
at `s` to be well-founded; so `e ↦ N e []` reduces well-foundedness of coded trees to `O`. -/
theorem exists_computable_notation_compiler :
    ∃ N : ℕ → List ℕ → ℕ, Computable₂ N ∧
      (∀ e, IsTreeCode e → IsWellFounded (treeOf e) →
        ∀ s ∈ treeOf e, ∃ α, Denotes ∅ (N e s) α ∧
          rank (Descriptive.Tree.subAt (treeOf e) s) ≤ Order.succ α) ∧
      (∀ e, IsTreeCode e → ∀ s ∈ treeOf e, KleeneO ∅ (N e s) →
        IsWellFounded (Descriptive.Tree.subAt (treeOf e) s)) := by
  sorry

open Descriptive.Tree in
/-- §2.5, root case (uniform Markwald–Spector, one direction): from a code of a well-founded
tree, compute a notation bounding its rank. -/
theorem exists_computable_notation_bound :
    ∃ h : ℕ → ℕ, Computable h ∧ ∀ e, IsTreeCode e → IsWellFounded (treeOf e) →
      ∃ α, Denotes ∅ (h e) α ∧ rank (treeOf e) ≤ Order.succ α := by
  obtain ⟨N, hN, hNT, -⟩ := exists_computable_notation_compiler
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
          ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c n).Dom) := by
  sorry

/-- **§5.2, the uniform Kleene theorem** (Moschovakis survey, Theorem 3E.1: `Δ¹₁ ⊆ HYP`, uniformly):
from a pair of `Σ¹₁` programs for complementary sets, compute a valid notation and a reduction to
its H-set. Route (README §5.2): `T_n` is the halting tree of `c₂`, the program of the complement,
so `n ∈ A` iff `T_n` is well-founded; `S_n` is the halting tree of `c₁`. The synchronous products
`T_n × S_n` are all well-founded, and so is their sum `P`. The compiler of §2.5 bounds `P` by a
notation `b₀`, and pairing with a path of `S_n` embeds `T_n` into `T_n × S_n` when `n ∈ A`. So
`n ∈ A` iff the code of `T_n` is in `WFLe |b₀|`, which `bounded_tree_decision` decides from
`H ∅ (2^2^b₀)`. -/
theorem uniform_delta11_subset_hyp :
    ∃ u : ℕ → ℕ × ℕ, Computable u ∧ ∀ (c₁ c₂ : Code) (A : Set ℕ),
      (∀ n, n ∈ A ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c₁ n).Dom) →
      (∀ n, n ∉ A ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c₂ n).Dom) →
        KleeneO ∅ (u (Nat.pair (encode c₁) (encode c₂))).1 ∧ ∀ n,
          Code.eval (H ∅ (u (Nat.pair (encode c₁) (encode c₂))).1).oracle
            (ofNat Code (u (Nat.pair (encode c₁) (encode c₂))).2) n = A.oracle n := by
  sorry

/-! ### §8.4: Silver's theorem for coanalytic equivalence relations -/

/-- **§8.4, Silver's theorem on Baire space.** A coanalytic equivalence relation on Baire space
has countably many classes or a Cantor antichain. By boldface agreement (§1.2) such a relation is
`Π¹₁(p)` for a real `p`, and the Gandy–Harrington proof of §8.4, relativized to `p`, applies. -/
theorem silver_coanalytic_baire (E : Setoid (ℕ → ℕ))
    (hE : MeasureTheory.AnalyticSet {q : (ℕ → ℕ) × (ℕ → ℕ) | ¬ E q.1 q.2}) :
    Countable (Quotient E) ∨ E.HasCantorAntichainOn Set.univ := by
  sorry

/-- **§8.4, Silver's theorem on a Polish space.** Pull `E` back along a continuous surjection
`f` from Baire space. The pulled-back relation is coanalytic and has the same classes; a Cantor
antichain `g` for it gives the Cantor antichain `f ∘ g` for `E`, injective because its values are
pairwise inequivalent. -/
theorem silver_coanalytic {X : Type*} [TopologicalSpace X] [PolishSpace X] (E : Setoid X)
    (hE : MeasureTheory.AnalyticSet {q : X × X | ¬ E q.1 q.2}) :
    Countable (Quotient E) ∨ E.HasCantorAntichainOn Set.univ := by
  rcases isEmpty_or_nonempty X with hX | hX
  · have : IsEmpty (Quotient E) := ⟨fun q => Quotient.inductionOn q isEmptyElim⟩
    exact Or.inl inferInstance
  obtain ⟨f, hf, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective X
  let E' : Setoid (ℕ → ℕ) :=
    ⟨fun a b => E (f a) (f b), ⟨fun _ => E.refl _, fun h => E.symm h, fun h k => E.trans h k⟩⟩
  have hE' : MeasureTheory.AnalyticSet {q : (ℕ → ℕ) × (ℕ → ℕ) | ¬ E' q.1 q.2} :=
    hE.preimage (hf.prodMap hf)
  rcases silver_coanalytic_baire E' hE' with h | h
  · refine Or.inl (Function.Surjective.countable (f := Quotient.map' f fun _ _ h => h) ?_)
    intro q
    induction q using Quotient.inductionOn with
    | h x => obtain ⟨y, rfl⟩ := hs x; exact ⟨Quotient.mk _ y, rfl⟩
  · obtain ⟨g, hg, -, hgE⟩ := Setoid.hasCantorAntichainOn_iff.mp h
    exact Or.inr (Setoid.hasCantorAntichainOn_iff.mpr ⟨f ∘ g, hf.comp hg, fun _ => trivial, hgE⟩)

/-! ### §9.4: the effective Nadel bound, in Tau Ceti's Scott-rank vocabulary -/

universe u v

open FirstOrder FirstOrder.Language TauCeti

/-- `ω₁ᶜᵏ`: the least ordinal with no notation in `O`. -/
noncomputable def omega1CK : Ordinal.{0} := sInf {α | ∀ a, ¬ Denotes ∅ a α}

/-- Hyperarithmetic predicates: computable from the H-set of some valid notation. -/
def IsHyp (p : ℕ → Prop) : Prop :=
  ∃ b, KleeneO ∅ b ∧ ∃ c : Code, ∀ m, Code.eval (H ∅ b).oracle c m = {m | p m}.oracle m

open Descriptive.Tree in
/-- **§4.2, `Σ¹₁` bounding** (Spector; Montalbán IV.12–IV.13): the ranks of a `Σ¹₁` set of codes of
well-founded trees are bounded below `ω₁ᶜᵏ`. -/
theorem sigma11_bounding (A : Set ℕ) (hA : IsSigma11 (· ∈ A))
    (h : ∀ e ∈ A, IsTreeCode e ∧ IsWellFounded (treeOf e)) :
    ∃ α < omega1CK, ∀ e ∈ A, rank (treeOf e) < α := by
  sorry

/-- **§5.2, Kleene's theorem**: a predicate on `ℕ` is hyperarithmetic exactly when it is `Δ¹₁`. The
uniform form of the inclusion `Δ¹₁ ⊆ HYP` is `uniform_delta11_subset_hyp`. -/
theorem isHyp_iff_isDelta11 (p : ℕ → Prop) : IsHyp p ↔ IsDelta11 p := by
  sorry

/-- §§9.1, 9.4: a computable structure. The relational language carries a computable presentation:
the `Primcodable` instance on its symbols `Σ n, L.Relations n`, in which the arity is computable.
The carrier is presented by its `Primcodable` instance, and the relations are uniformly computable:
the predicate on pairs of a symbol and a list of the right length is `ComputablePred`. -/
structure IsComputableStructure (L : FirstOrder.Language.{u, v}) [L.IsRelational] (M : Type)
    [L.Structure M] [Primcodable M] [Primcodable (Σ n, L.Relations n)] : Prop where
  arity : Computable fun r : Σ n, L.Relations n => r.1
  relMap : ComputablePred fun p : (Σ n, L.Relations n) × List M =>
    ∃ h : p.2.length = p.1.1, Structure.RelMap p.1.2 fun i => p.2.get (Fin.cast h.symm i)

variable {L : FirstOrder.Language.{u, v}} [L.IsRelational] {M : Type} [L.Structure M]
  [Primcodable M] [Primcodable (Σ n, L.Relations n)]

/-- §9.4, the finite-language case: for finitely many relation symbols, computability of each
relation separately gives a computable structure. -/
theorem IsComputableStructure.of_finite [Finite (Σ n, L.Relations n)]
    (h : ∀ n (r : L.Relations n), ComputablePred fun v : Fin n → M => Structure.RelMap r v) :
    IsComputableStructure L M := by
  sorry

/-- §9.4, effective input: on a computable structure, each level `β < ω₁ᶜᵏ` of Tau Ceti's
back-and-forth relation is hyperarithmetic (effective transfinite recursion along a notation for
`β`; a successor level is `Π⁰₂` over the previous one). -/
theorem IsComputableStructure.isHyp_bfEquiv (hM : IsComputableStructure L M) {β : Ordinal.{0}}
    (hβ : β < omega1CK) (n : ℕ) :
    IsHyp fun q => ∃ a b : Fin n → M,
      q = Nat.pair (encode a) (encode b) ∧ BFEquiv (L := L) β n a b := by
  sorry

/-- **Effective Nadel bound**, tuple form (the overspill argument of Montalbán Theorem VI.17,
applied to the expansions `(M, a)` and `(M, b)`; Nadel 1974): on a computable structure, tuples
that agree at every level `β < ω₁ᶜᵏ` of `BFEquiv` are automorphic. The statement is insensitive to
the level convention, because `ω₁ᶜᵏ` is closed under the ordinal arithmetic relating Tau Ceti's
one-element levels to Ash–Knight's. -/
theorem IsComputableStructure.exists_equiv_of_bfEquiv (hM : IsComputableStructure L M) {n : ℕ}
    (a b : Fin n → M) (h : ∀ β < omega1CK, BFEquiv (L := L) β n a b) :
    ∃ σ : M ≃[L] M, σ ∘ a = b := by
  sorry

/-- On a computable structure, `ω₁ᶜᵏ` is an orbit-stable level for every tuple. -/
theorem IsComputableStructure.omega1CK_mem_orbitStable (hM : IsComputableStructure L M) {n : ℕ}
    (a : Fin n → M) : omega1CK ∈ orbitStable (L := L) a :=
  (mem_orbitStable_iff_of_countable a _).mpr fun b hab =>
    hM.exists_equiv_of_bfEquiv a b fun _ hβ => hab.mono hβ.le

/-- On a computable structure, every tuple has orbit rank at most `ω₁ᶜᵏ`. -/
theorem IsComputableStructure.orbitRank_le_omega1CK (hM : IsComputableStructure L M) {n : ℕ}
    (a : Fin n → M) : orbitRank (L := L) a ≤ omega1CK :=
  orbitRank_le a (hM.omega1CK_mem_orbitStable a)

/-- §9.4, the bound: a computable structure has internal Scott rank at most `ω₁ᶜᵏ + 1`. -/
theorem IsComputableStructure.internalScottRank_le (hM : IsComputableStructure L M) :
    internalScottRank (L := L) M ≤ omega1CK + 1 := by
  rw [internalScottRank_le_iff]
  exact fun _ a => Order.lt_add_one_iff.mpr (hM.orbitRank_le_omega1CK a)

/-! ### §§7.4 and 9.5: a Harrison order attains the bound -/

/-- `ℕ` ordered by a relation `R`. -/
def OrderedBy (_R : ℕ → ℕ → Prop) : Type := ℕ

/-- The order of `OrderedBy R` is `R`. -/
instance (R : ℕ → ℕ → Prop) : LE (OrderedBy R) := ⟨R⟩

/-- `OrderedBy R` is presented by the identity coding of `ℕ`. -/
instance (R : ℕ → ℕ → Prop) : Primcodable (OrderedBy R) := inferInstanceAs (Primcodable ℕ)

/-- The order-language structure on `OrderedBy R`, interpreting the order symbol by `R`. -/
instance (R : ℕ → ℕ → Prop) : Language.order.Structure (OrderedBy R) :=
  Language.orderStructure (OrderedBy R)

/-- The order language has a single relation symbol. -/
def orderSymbolsEquiv : (Σ n, Language.order.Relations n) ≃ Unit where
  toFun _ := ()
  invFun _ := ⟨2, .le⟩
  left_inv := by rintro ⟨n, r⟩; cases r; rfl
  right_inv _ := rfl

/-- The computable presentation of the order language. -/
instance : Primcodable (Σ n, Language.order.Relations n) :=
  Primcodable.ofEquiv Unit orderSymbolsEquiv

/-- A Harrison order: a computable order on `ℕ` of type `ω₁ᶜᵏ·(1 + η)`, with blocks indexed by
`WithBot ℚ`, and no hyperarithmetic descending sequence. -/
structure IsHarrisonOrder (R : ℕ → ℕ → Prop) : Prop where
  computable : ComputablePred fun p : ℕ × ℕ => R p.1 p.2
  orderType : Nonempty (OrderedBy R ≃o Lex (WithBot ℚ × omega1CK.ToType))
  noHypDescending : ∀ f : ℕ → ℕ, IsHyp (fun m => f m.unpair.1 = m.unpair.2) →
    ¬ ∀ k, R (f (k + 1)) (f k) ∧ f (k + 1) ≠ f k

/-- §7.4 (Harrison; Montalbán VI.6, VI.7, VI.11): a Harrison order exists. -/
theorem exists_isHarrisonOrder : ∃ R, IsHarrisonOrder R := by
  sorry

/-- A Harrison order is a computable structure in the order language, by the finite-language
case `IsComputableStructure.of_finite`. -/
theorem IsHarrisonOrder.isComputableStructure {R : ℕ → ℕ → Prop} (hR : IsHarrisonOrder R) :
    IsComputableStructure Language.order (OrderedBy R) := by
  have : Finite (Σ n, Language.order.Relations n) := Finite.of_equiv _ orderSymbolsEquiv.symm
  refine IsComputableStructure.of_finite fun n r => ?_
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

/-- §9.5: a Harrison order has internal Scott rank `ω₁ᶜᵏ + 1`. -/
theorem IsHarrisonOrder.internalScottRank_eq {R : ℕ → ℕ → Prop} (hR : IsHarrisonOrder R) :
    internalScottRank (L := Language.order) (OrderedBy R) = omega1CK + 1 := by
  obtain ⟨x, hx⟩ := hR.exists_orbitRank_eq
  exact internalScottRank_eq_add_one_of_mem_orbitStable_of_orbitRank_eq
    (fun _ a => hR.isComputableStructure.omega1CK_mem_orbitStable a) hx

end TauCetiRoadmap.HigherRecursionTheory
