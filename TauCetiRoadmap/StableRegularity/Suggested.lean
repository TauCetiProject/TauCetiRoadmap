module

public import Mathlib

/-!
# Stable graph regularity: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Stated here: the order property and special trees (§§0.1–0.2), the trace bound (§1.1), good,
excellent and uniform sets with the bridge lemma (§§2.1–2.2), prescribed-size extraction (§3.1),
the sampling estimate and the splitting lemma (§§4.1–4.2), balanced redistribution (§5.1), the
stable regularity lemma with its bound (§§5.2–5.3) and its regular form (§§6.1–6.2).

Proved here: prescribed-size extraction (§3.1) and the redistribution lemmas (§5.1). Some proved
declarations ask an implementer for nothing and are marked in their docstrings: the auxiliary steps
of §3.1 and of the half-graph, which unfold one definition each, and two sanity checks of the
definitions, `hasOrderProperty_halfGraph` and `IsExcellent.isUniformPair`. The other statements are
targets, admitted with `sorry`. The bounds of §5.3 and §6.2 are targets supported by
the parameter calculation of README §5.2.

Not stated here: Malliaris–Shelah's Claim 5.13(3), which is false as stated (README §4.2, Checks);
the splitting lemma replaces it.
-/

@[expose] public section

noncomputable section

open Finset

namespace TauCetiRoadmap.StableRegularity

universe u

variable {V : Type*} (G : SimpleGraph V) [DecidableRel G.Adj]

/-! ## Layer 0: the order property and special trees -/

/-- §0.1, Malliaris–Shelah Definition 2.3: `G` has the `k`-order property. Vertices may repeat. -/
def HasOrderProperty (k : ℕ) : Prop :=
  ∃ a b : Fin k → V, ∀ i j, i < j → G.Adj (a i) (b j) ∧ ¬ G.Adj (a j) (b i)

/-- The relation `inl i → inr j` for `i < j`, symmetrized by `SimpleGraph.fromRel`. -/
def halfGraphRel (k : ℕ) : Fin k ⊕ Fin k → Fin k ⊕ Fin k → Prop
  | .inl i, .inr j => i < j
  | _, _ => False

/-- §0.1, the half-graph of size `k` on `Fin k ⊕ Fin k`: `inl i ~ inr j` exactly when `i < j`. -/
def halfGraph (k : ℕ) : SimpleGraph (Fin k ⊕ Fin k) := SimpleGraph.fromRel (halfGraphRel k)

/-- Adjacency in `halfGraph k` is decided classically. -/
instance (k : ℕ) : DecidableRel (halfGraph k).Adj := Classical.decRel _

/-- Auxiliary: across the two sides, `inl i ~ inr j` exactly when `i < j`. -/
theorem halfGraph_adj_inl_inr {k : ℕ} {i j : Fin k} :
    (halfGraph k).Adj (.inl i) (.inr j) ↔ i < j := by
  simp [halfGraph, halfGraphRel]

/-- §0.1, sanity check of the definitions (the first Check of §0.1): the half-graph of size `k` has
the `k`-order property. -/
theorem hasOrderProperty_halfGraph (k : ℕ) : HasOrderProperty (halfGraph k) k :=
  ⟨Sum.inl, Sum.inr, fun _ _ hij =>
    ⟨halfGraph_adj_inl_inr.2 hij, fun h => lt_asymm hij (halfGraph_adj_inl_inr.1 h)⟩⟩

/-- The prefix of length `i` of a branch `η`, as a list. Special trees index their internal nodes by
these prefixes; only prefixes of length less than the height occur. -/
def pre {t : ℕ} (η : Fin t → Bool) (i : Fin t) : List Bool :=
  List.ofFn fun j : Fin i => η (Fin.castLE i.2.le j)

/-- §0.2, Malliaris–Shelah Definition 2.11, with leaves in `X`: leaves are indexed by branches,
internal nodes by their prefixes, and the leaf `a η` is adjacent to the node at level `i` on its
branch exactly when `η i = true`. The internal nodes are vertices of the whole graph. -/
def HasSpecialTreeIn (X : Finset V) (t : ℕ) : Prop :=
  ∃ (a : (Fin t → Bool) → V) (b : List Bool → V), (∀ η, a η ∈ X) ∧
    ∀ (η : Fin t → Bool) (i : Fin t), G.Adj (a η) (b (pre η i)) ↔ η i = true

/-- §0.2, Malliaris–Shelah Definition 2.11: a special tree of height `t` in `G`. -/
def HasSpecialTree (t : ℕ) : Prop :=
  ∃ (a : (Fin t → Bool) → V) (b : List Bool → V),
    ∀ (η : Fin t → Bool) (i : Fin t), G.Adj (a η) (b (pre η i)) ↔ η i = true

omit [DecidableRel G.Adj] in
/-- Auxiliary: a special tree with leaves in `X` is a special tree. -/
theorem HasSpecialTreeIn.hasSpecialTree {X : Finset V} {t : ℕ} (h : HasSpecialTreeIn G X t) :
    HasSpecialTree G t := by
  obtain ⟨a, b, -, h⟩ := h
  exact ⟨a, b, h⟩

omit [DecidableRel G.Adj] in
/-- §0.2, the tree bound (Malliaris–Shelah, Notes, Fact 1.7(1)): a graph without the `k`-order
property has no special tree of height `2 ^ (k + 2) - 2`. -/
theorem not_hasSpecialTree_of_not_hasOrderProperty {k : ℕ} (h : ¬ HasOrderProperty G k) :
    ¬ HasSpecialTree G (2 ^ (k + 2) - 2) := by
  sorry

/-! ## Layer 1: neighbourhood traces -/

open scoped Classical in
/-- The neighbourhood traces on a finite `A`: the subsets of `A` of the form `A ∩ N(b)` for some
vertex `b` of the whole graph. The family is finite even when the vertex type is not. -/
def traces (A : Finset V) : Finset (Finset V) :=
  A.powerset.filter fun T => ∃ b : V, A.filter (G.Adj b ·) = T

/-- §1.1, Malliaris–Shelah Claim 2.6: without the `k`-order property, a finite `A` has at most
`Σ_{i ≤ k} C(#A, i)` neighbourhood traces. -/
theorem card_traces_le {k : ℕ} (h : ¬ HasOrderProperty G k) (A : Finset V) :
    #(traces G A) ≤ ∑ i ∈ range (k + 1), (#A).choose i := by
  sorry

/-! ## Layer 2: good, excellent and uniform sets -/

/-- The vertices of `P` whose adjacency to `b` differs from the vote `v`. -/
def disagree (P : Finset V) (b : V) (v : Bool) : Finset V :=
  P.filter fun a => decide (G.Adj a b) ≠ v

/-- §2.1, Malliaris–Shelah Definition 5.2(1): every vertex has a vote on `P` at tolerance `η`. -/
def IsGood (η : ℝ) (P : Finset V) : Prop :=
  ∀ b : V, ∃ v : Bool, (#(disagree G P b v) : ℝ) < η * #P

/-- §2.1, Malliaris–Shelah Claim 5.6 with `ε = ζ`: for some `σ`, fewer than `ε #A` vertices of `A`
fail to have vote `σ` on `B` at tolerance `ε`. -/
def IsUniformPair (ε : ℝ) (A B : Finset V) : Prop :=
  ∃ σ : Bool, (#(A.filter fun a => ¬ ((#(disagree G B a σ) : ℝ) < ε * #B)) : ℝ) < ε * #A

/-- §2.1, Malliaris–Shelah Definition 5.2(2) with `ε = ζ`: `A` is `ε`-good and forms a uniform pair
with every `ε`-good set. -/
def IsExcellent (ε : ℝ) (A : Finset V) : Prop :=
  IsGood G ε A ∧ ∀ B : Finset V, IsGood G ε B → IsUniformPair G ε A B

/-- §2.1, sanity check of the definitions (Malliaris–Shelah Claim 5.6 with `ε = ζ`): an excellent
set and a good set form a uniform pair. It is a projection of `IsExcellent`. -/
theorem IsExcellent.isUniformPair {ε : ℝ} {A B : Finset V} (hA : IsExcellent G ε A)
    (hB : IsGood G ε B) : IsUniformPair G ε A B :=
  hA.2 B hB

/-- §2.2, the bridge: for `0 < δ < 1/2` and `η ≤ δ (1 - 2 δ)`, every `η`-good set is
`δ`-excellent. The vertex type must be nonempty: on an empty type the empty set is good at every
tolerance, but it forms no uniform pair with itself. -/
theorem IsGood.isExcellent [Nonempty V] {δ η : ℝ} (hδ : 0 < δ) (hδ' : δ < 1 / 2)
    (hη : η ≤ δ * (1 - 2 * δ))
    {A : Finset V} (hA : IsGood G η A) : IsExcellent G δ A := by
  sorry

/-! ## Layer 3: extraction -/

omit [DecidableRel G.Adj] in
/-- Auxiliary step of §3.1: a set that is not `1/q`-good has a vertex disagreeing with either vote
on at least a `1/q` fraction of it. -/
theorem exists_sides_of_not_isGood [DecidableRel G.Adj] {q : ℕ} {X : Finset V}
    (h : ¬ IsGood G (1 / q) X) :
    ∃ b, ∀ v, (1 / (q : ℝ)) * #X ≤ #(disagree G X b v) := by
  unfold IsGood at h
  push Not at h
  exact h

/-- Auxiliary step of §3.1: the vertices disagreeing with vote `false` are adjacent to `b`. -/
theorem mem_disagree_false {X : Finset V} {b a : V} (h : a ∈ disagree G X b false) :
    a ∈ X ∧ G.Adj a b := by
  simp only [disagree, mem_filter, ne_eq, decide_eq_false_iff_not, not_not] at h
  exact h

/-- Auxiliary step of §3.1: the vertices disagreeing with vote `true` are not adjacent to `b`. -/
theorem mem_disagree_true {X : Finset V} {b a : V} (h : a ∈ disagree G X b true) :
    a ∈ X ∧ ¬ G.Adj a b := by
  simp only [disagree, mem_filter, ne_eq, decide_eq_true_eq] at h
  exact h

/-- §3.1, contrapositive form: a set of size `q ^ n * s` has a `1/q`-good subset of size
`q ^ j * s` with `j ≤ n`, or contains the leaves of a special tree of height `n + 1`. -/
theorem isGood_or_hasSpecialTreeIn {q s : ℕ} (hq : 1 ≤ q) (hs : q ≤ s) :
    ∀ (n : ℕ) (X : Finset V), #X = q ^ n * s →
      (∃ j ≤ n, ∃ Y ⊆ X, #Y = q ^ j * s ∧ IsGood G (1 / q) Y) ∨
        HasSpecialTreeIn G X (n + 1) := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  intro n
  induction n with
  | zero =>
    intro X hX
    by_cases hg : IsGood G (1 / q) X
    · exact Or.inl ⟨0, le_rfl, X, subset_rfl, by simpa using hX, hg⟩
    right
    obtain ⟨b, hb⟩ := exists_sides_of_not_isGood G hg
    have hone : (1 : ℝ) ≤ (1 / (q : ℝ)) * #X := by
      rw [hX, pow_zero, one_mul, one_div, inv_mul_eq_div, le_div_iff₀ hq0, one_mul]
      exact_mod_cast hs
    have hne : ∀ v, (disagree G X b v).Nonempty := fun v => by
      rw [← card_pos]
      have := hone.trans (hb v)
      exact_mod_cast (show (0 : ℝ) < #(disagree G X b v) by linarith)
    obtain ⟨a1, ha1⟩ := hne false
    obtain ⟨a0, ha0⟩ := hne true
    obtain ⟨ha1X, ha1b⟩ := mem_disagree_false G ha1
    obtain ⟨ha0X, ha0b⟩ := mem_disagree_true G ha0
    refine ⟨fun η => if η 0 then a1 else a0, fun _ => b, fun η => ?_, fun η i => ?_⟩
    · by_cases h : η 0 <;> simp [h, ha1X, ha0X]
    · have hi : i = 0 := Fin.ext (by have := i.2; omega)
      subst hi
      by_cases h : η 0 <;> simp [h, ha1b, ha0b]
  | succ k ih =>
    intro X hX
    by_cases hg : IsGood G (1 / q) X
    · exact Or.inl ⟨k + 1, le_rfl, X, subset_rfl, hX, hg⟩
    obtain ⟨b, hb⟩ := exists_sides_of_not_isGood G hg
    have hside : ∀ v, q ^ k * s ≤ #(disagree G X b v) := fun v => by
      have h := hb v
      rw [hX] at h
      have : (1 / (q : ℝ)) * ((q ^ (k + 1) * s : ℕ) : ℝ) = (q ^ k * s : ℕ) := by
        push_cast
        field_simp
        ring
      rw [this] at h
      exact_mod_cast h
    obtain ⟨T1, hT1, hT1c⟩ := exists_subset_card_eq (hside false)
    obtain ⟨T0, hT0, hT0c⟩ := exists_subset_card_eq (hside true)
    have hsub : ∀ v, disagree G X b v ⊆ X := fun v => filter_subset _ _
    rcases ih T1 hT1c with ⟨j, hj, Y, hY, hYc, hYg⟩ | ⟨a1, b1, ha1, hc1⟩
    · exact Or.inl ⟨j, hj.trans (Nat.le_succ k), Y, hY.trans (hT1.trans (hsub _)), hYc, hYg⟩
    rcases ih T0 hT0c with ⟨j, hj, Y, hY, hYc, hYg⟩ | ⟨a0, b0, ha0, hc0⟩
    · exact Or.inl ⟨j, hj.trans (Nat.le_succ k), Y, hY.trans (hT0.trans (hsub _)), hYc, hYg⟩
    right
    let tail : (Fin (k + 2) → Bool) → Fin (k + 1) → Bool := fun η i => η i.succ
    let bb : List Bool → V := fun l =>
      match l with
      | [] => b
      | x :: l => if x then b1 l else b0 l
    refine ⟨fun η => if η 0 then a1 (tail η) else a0 (tail η), bb, fun η => ?_, fun η i => ?_⟩
    · by_cases h : η 0
      · simp only [h, ite_true]; exact hsub _ (hT1 (ha1 _))
      · simp only [h]; exact hsub _ (hT0 (ha0 _))
    · refine Fin.cases ?_ (fun i' => ?_) i
      · have hpre : pre η 0 = [] := rfl
        rw [hpre]
        by_cases h : η 0
        · simp only [h, ite_true, bb]
          exact iff_of_true (mem_disagree_false G (hT1 (ha1 _))).2 trivial
        · simp only [h, bb, Bool.false_eq_true, ite_false]
          exact iff_of_false (mem_disagree_true G (hT0 (ha0 _))).2 (by simp)
      · have hpre : pre η i'.succ = η 0 :: pre (tail η) i' := by
          simp only [pre, List.ofFn_succ]
          congr 1
        rw [hpre]
        by_cases h : η 0
        · simp only [h, ite_true, bb]
          exact hc1 (tail η) i'
        · simp only [h, bb, Bool.false_eq_true, ite_false]
          exact hc0 (tail η) i'

/-- §3.1, prescribed-size extraction (the tree argument of Malliaris–Shelah Claim 5.4, here
delivering goodness): if `G` has no special tree of height `t ≥ 1` and `q ≤ s`, every `X` of size
`q ^ (t - 1) * s` has a `1/q`-good subset of size `q ^ j * s` for some `j < t`. -/
theorem exists_isGood_of_card_eq {t q s : ℕ} (ht : 1 ≤ t) (hq : 1 ≤ q) (hs : q ≤ s)
    (hT : ¬ HasSpecialTree G t) (X : Finset V) (hX : #X = q ^ (t - 1) * s) :
    ∃ j < t, ∃ Y ⊆ X, #Y = q ^ j * s ∧ IsGood G (1 / q) Y := by
  obtain ⟨n, rfl⟩ : ∃ n, t = n + 1 := ⟨t - 1, by omega⟩
  rcases isGood_or_hasSpecialTreeIn G hq hs n X (by simpa using hX) with
    ⟨j, hj, Y, hY, hYc, hYg⟩ | hT'
  · exact ⟨j, Nat.lt_succ_of_le hj, Y, hY, hYc, hYg⟩
  · exact absurd hT'.hasSpecialTree hT

/-! ## Layer 4: splitting -/

omit [DecidableRel G.Adj] in
/-- §4.1, sampling without replacement: for `n = #P`, `r ∣ n`, `s = n / r` and `E ⊆ P` with
`#E < η n`, at most `(n + 1) exp (-2 γ² n / r²) C(n, s)` of the `s`-subsets of `P` meet `E` in at
least `(η + γ) s` elements. -/
theorem card_powersetCard_filter_le [DecidableEq V] {P E : Finset V} {r : ℕ} (hr : 0 < r)
    (hrn : r ∣ #P) (hE : E ⊆ P) {η γ : ℝ} (hγ : 0 < γ) (hEη : (#E : ℝ) < η * #P) :
    (#((P.powersetCard (#P / r)).filter fun S => (η + γ) * (#P / r : ℕ) ≤ #(S ∩ E)) : ℝ) ≤
      (#P + 1) * Real.exp (-2 * γ ^ 2 * #P / r ^ 2) * (#P).choose (#P / r) := by
  sorry

/-- §4.2, the splitting lemma: a large `η`-good set whose size `r` divides splits into `r` equal
`(η + γ)`-good blocks. -/
theorem exists_isEquipartition_isGood (k r : ℕ) (hr : 0 < r) {η γ : ℝ} (hγ : 0 < γ)
    (hηγ : η + γ < 1 / 2) :
    ∃ N : ℕ, ∀ {W : Type u} [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj],
      ¬ HasOrderProperty H k → ∀ P : Finset W, IsGood H η P → N ≤ #P → r ∣ #P →
        ∃ Q : Finpartition P, Q.IsEquipartition ∧ #Q.parts = r ∧
          ∀ B ∈ Q.parts, IsGood H (η + γ) B := by
  sorry

/-! ## Layer 5: assembly -/

section Redistribution

variable [DecidableEq V]

/-- §5.1: adding `L` to an `η`-good block `B` keeps each vertex's vote on `B`, with at most `#L` new
disagreements. -/
theorem exists_vote_card_disagree_union_lt {η : ℝ} {B : Finset V} (hB : IsGood G η B)
    (L : Finset V) (b : V) :
    ∃ v : Bool, (#(disagree G B b v) : ℝ) < η * #B ∧
      (#(disagree G (B ∪ L) b v) : ℝ) < η * #B + #L := by
  obtain ⟨v, hv⟩ := hB b
  refine ⟨v, hv, ?_⟩
  have hle : #(disagree G (B ∪ L) b v) ≤ #(disagree G B b v) + #L := by
    unfold disagree
    rw [filter_union]
    exact (card_union_le _ _).trans (Nat.add_le_add_left (card_le_card (filter_subset _ _)) _)
  calc (#(disagree G (B ∪ L) b v) : ℝ) ≤ #(disagree G B b v) + #L := by exact_mod_cast hle
    _ < η * #B + #L := by linarith

/-- §5.1: if `B` is `η`-good and nonempty, then `B ∪ L` is `(η + #L / #B)`-good. -/
theorem IsGood.union {η : ℝ} {B : Finset V} (hB : IsGood G η B) (hpos : 0 < #B)
    (L : Finset V) : IsGood G (η + #L / #B) (B ∪ L) := by
  intro b
  obtain ⟨v, hv, hvL⟩ := exists_vote_card_disagree_union_lt G hB L b
  refine ⟨v, lt_of_lt_of_le hvL ?_⟩
  have hBpos : (0 : ℝ) < #B := by exact_mod_cast hpos
  have hη : 0 < η := by
    have : (0 : ℝ) ≤ #(disagree G B b v) := Nat.cast_nonneg _
    nlinarith
  have hsub : (#B : ℝ) ≤ #(B ∪ L) := by exact_mod_cast card_le_card subset_union_left
  calc η * #B + #L = (η + #L / #B) * #B := by field_simp
    _ ≤ (η + #L / #B) * #(B ∪ L) := by
      apply mul_le_mul_of_nonneg_left hsub
      positivity

end Redistribution

/-- §5.2, Malliaris–Shelah Theorem 5.18 with its published quantifiers: `m` and `N` depend only on
`k` and `ε`. -/
theorem exists_isEquipartition_isExcellent (k : ℕ) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 1 / 2) :
    ∃ m N : ℕ, ∀ {W : Type u} [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj],
      ¬ HasOrderProperty H k → ∀ A : Finset W, N ≤ #A →
        ∃ P : Finpartition A, P.IsEquipartition ∧ #P.parts ≤ m ∧
          (∀ X ∈ P.parts, IsExcellent H ε X) ∧
          ∀ X ∈ P.parts, ∀ Y ∈ P.parts, IsUniformPair H ε X Y := by
  sorry

/-- §5.3, the bound on the number of parts, a target supported by the parameter calculation of
README §5.2: within Malliaris–Shelah's `(3 + ε) (8/ε) ^ k∗∗`. -/
theorem exists_isEquipartition_isExcellent_card_lt (k t : ℕ) {ε : ℝ} (hε : 0 < ε)
    (hε' : ε ≤ 1 / 4) :
    ∃ N : ℕ, ∀ {W : Type u} [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj],
      ¬ HasOrderProperty H k → ¬ HasSpecialTree H t → ∀ A : Finset W, N ≤ #A →
        ∃ P : Finpartition A, P.IsEquipartition ∧ (#P.parts : ℝ) < 2 * (8 / ε) ^ t ∧
          (∀ X ∈ P.parts, IsExcellent H ε X) ∧
          ∀ X ∈ P.parts, ∀ Y ∈ P.parts, IsUniformPair H ε X Y := by
  sorry

/-! ## Layer 6: the regular form -/

/-- §6.1, Malliaris–Shelah Claim 5.17(1)–(2) with both tolerances `u` and `ξ = ε`: a
`(u, u)`-uniform pair with `u ≤ ε² / 2` is `ε`-uniform in Mathlib's sense, and its large subsets
have density below `ε` or at least `1 - ε`. -/
theorem IsUniformPair.isUniform [DecidableEq V] {u ε : ℝ} (hε : 0 < ε) (hε' : ε < 1 / 2)
    (hu : u ≤ ε ^ 2 / 2) {A B : Finset V} (hAB : IsUniformPair G u A B) :
    G.IsUniform ε A B ∧
      ∀ A' ⊆ A, ∀ B' ⊆ B, ε * #A ≤ #A' → ε * #B ≤ #B' →
        (G.edgeDensity A' B' : ℝ) < ε ∨ 1 - ε ≤ G.edgeDensity A' B' := by
  sorry

/-- §6.2, Malliaris–Shelah Conclusion 5.19: both conclusions at the requested `ε`, every part
`ε`-excellent and every pair of distinct parts `ε`-regular with densities near `0` or `1`. -/
theorem exists_isEquipartition_isUniform (k : ℕ) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 1 / 2) :
    ∃ m N : ℕ, ∀ {W : Type u} [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj],
      ¬ HasOrderProperty H k → ∀ A : Finset W, N ≤ #A →
        ∃ P : Finpartition A, P.IsEquipartition ∧ #P.parts ≤ m ∧
          (∀ X ∈ P.parts, IsExcellent H ε X) ∧
          ∀ X ∈ P.parts, ∀ Y ∈ P.parts, X ≠ Y →
            H.IsUniform ε X Y ∧
              ∀ X' ⊆ X, ∀ Y' ⊆ Y, ε * #X ≤ #X' → ε * #Y ≤ #Y' →
                (H.edgeDensity X' Y' : ℝ) < ε ∨ 1 - ε ≤ H.edgeDensity X' Y' := by
  sorry

/-- §6.2, the bound on the number of parts for `ε ≤ 2/5`, a target supported by the parameter
calculation: within Malliaris–Shelah's `(3 + ε² / 2) (4/ε) ^ (2 k∗∗)`. -/
theorem exists_isEquipartition_isUniform_card_lt (k t : ℕ) {ε : ℝ} (hε : 0 < ε)
    (hε' : ε ≤ 2 / 5) :
    ∃ N : ℕ, ∀ {W : Type u} [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj],
      ¬ HasOrderProperty H k → ¬ HasSpecialTree H t → ∀ A : Finset W, N ≤ #A →
        ∃ P : Finpartition A, P.IsEquipartition ∧ (#P.parts : ℝ) < 2 * (4 / ε) ^ (2 * t) ∧
          (∀ X ∈ P.parts, IsExcellent H ε X) ∧
          ∀ X ∈ P.parts, ∀ Y ∈ P.parts, X ≠ Y →
            H.IsUniform ε X Y ∧
              ∀ X' ⊆ X, ∀ Y' ⊆ Y, ε * #X ≤ #X' → ε * #Y ≤ #Y' →
                (H.edgeDensity X' Y' : ℝ) < ε ∨ 1 - ε ≤ H.edgeDensity X' Y' := by
  sorry

end TauCetiRoadmap.StableRegularity
