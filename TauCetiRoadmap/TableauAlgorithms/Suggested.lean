import Mathlib
import TauCeti.Combinatorics.Young.Addable
import TauCeti.Combinatorics.Young.Interlacing
import TauCeti.Combinatorics.Young.KnuthCorrespondence
import TauCeti.Combinatorics.Young.RSK
import TauCeti.Combinatorics.Young.SkewTableau.Basic
import TauCeti.Combinatorics.Young.StandardTableau.Skew.Basic

/-!
# Promotion, insertion and jeu de taquin: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the operators `τ_i` on
linear extensions, their words in any monoid and the resulting group action (§0.1); promotion and
evacuation, the sliding description of promotion and the three operator identities (§0.2); Knuth
reading words, the plactic monoid and the representatives of Knuth classes (§1.1); standardization
of words under insertion (§1.2); union lengths, the dual Greene theorem, the first row of the
insertion tableau and the Greene–Schensted counts (§1.3); dual row insertion and column insertion
(§1.4); skew tableaux as chains of diagrams, as linear extensions and as lattice paths (§2.2); the
count of standard skew tableaux with a given rectification (§2.3); the triangle of shapes of a
word, its local rule and its reflection (§2.4); promotion and evacuation of standard tableaux read
off that triangle (§2.5); symmetric matrices, involutions and their fixed points (§3.1); dual RSK
(§3.2); the growth diagram of a permutation with its local rules (§3.3).

Rectification enters these statements as insertion of the Knuth reading word, which §2.1 proves
equivalent. What needs a Lean form of the slides of SchurWeyl §7.1 or of the evacuation of
SchurWeyl §7.2, which Tau Ceti does not have at the pin, is specified in the README only: jeu de
taquin equivalence, restriction and relabelling (§2.1), the growth rectangle of a sequence of
slides (§2.3), the operator `Δ` (§2.4) and the sliding form of tableau promotion (§2.5). Evacuation
of linear extensions by freezing (§0.2), which runs over a shrinking family of subposets, and the
layers of the inversion poset (§3.3) are also in the README only.

This file imports Mathlib and Tau Ceti modules only, so three objects of other roadmaps are written
out: the linear extensions of SymmetricFunctions §5.2 (`LinExt`), the standardization of a word of
WordAndPermutationStatistics §1.1 (`standardize`) and the Knuth relations of SchurWeyl §7.1
(`KnuthMove`).
-/

noncomputable section

open Finset TauCeti
open scoped Classical

namespace TauCetiRoadmap.TableauAlgorithms

/-! ## Objects of other roadmaps (not targets here) -/

/-- SymmetricFunctions §5.2: the linear extensions of a finite poset `P` with `p` elements, the
bijections `w : Fin p ≃ P` with `w i < w j` only if `i < j`. -/
def LinExt (P : Type*) [PartialOrder P] [Fintype P] : Type _ :=
  {w : Fin (Fintype.card P) ≃ P // ∀ i j, w i < w j → i < j}

/-- WordAndPermutationStatistics §1.1: the standardization of a word, position `j` going to the rank
of `(w j, j)` in the lexicographic order; equal letters are ranked from left to right. -/
def standardize {n : ℕ} {α : Type*} [LinearOrder α] (w : Fin n → α) : Equiv.Perm (Fin n) :=
  (Tuple.sort w)⁻¹

/-! ## Layer 0: adjacent swaps, promotion and evacuation of linear extensions -/

section Words

variable {M : Type*} [Monoid M] (τ : ℕ → M)

/-- §0.1 The word `δ_j = τ_0 τ_1 ⋯ τ_(j-1)`. -/
def deltaWord (j : ℕ) : M := ((List.range j).map τ).prod

/-- §0.1 The word `γ_j = δ_j δ_(j-1) ⋯ δ_1`. -/
def gammaWord (j : ℕ) : M := ((List.range j).reverse.map fun i => deltaWord τ (i + 1)).prod

/-- §0.1 The word `γ*_j`: the product over `k = 0, …, j - 1` of `τ_(j-1) τ_(j-2) ⋯ τ_k`. -/
def gammaStarWord (j : ℕ) : M :=
  ((List.range j).map fun k => (((List.range j).reverse.filter (k ≤ ·)).map τ).prod).prod

/-- §0.1 The word identities, in any monoid whose elements `τ_i` are involutions commuting at
distance at least two. No braid relation is assumed. -/
theorem words_relations (h1 : ∀ i, τ i * τ i = 1)
    (h2 : ∀ i j, i + 1 < j → τ i * τ j = τ j * τ i) (j : ℕ) :
    gammaWord τ j ^ 2 = 1 ∧ gammaStarWord τ j ^ 2 = 1 ∧
      deltaWord τ j ^ (j + 1) = gammaWord τ j * gammaStarWord τ j ∧
      deltaWord τ j * gammaWord τ j * deltaWord τ j = gammaWord τ j := by
  sorry

end Words

section LinearExtensions

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- §0.1 The operator `τ_i` on bijections: exchange the letters in positions `i` and `i + 1` when
they are incomparable. -/
def tauFun (i : ℕ) (w : Fin (Fintype.card P) ≃ P) : Fin (Fintype.card P) ≃ P :=
  if h : i + 1 < Fintype.card P then
    if ¬ (w ⟨i, by omega⟩ ≤ w ⟨i + 1, h⟩) ∧ ¬ (w ⟨i + 1, h⟩ ≤ w ⟨i, by omega⟩) then
      (Equiv.swap (⟨i, by omega⟩ : Fin _) ⟨i + 1, h⟩).trans w
    else w
  else w

/-- §0.1 `τ_i` preserves linear extensions. -/
theorem tauFun_mem (i : ℕ) (w : LinExt P) : ∀ a b, tauFun i w.1 a < tauFun i w.1 b → a < b := by
  intro a b hab
  unfold tauFun at hab
  split_ifs at hab with h hinc
  · simp only [Equiv.trans_apply] at hab
    have hs := w.2 _ _ hab
    simp only [Equiv.swap_apply_def] at hab hs
    split_ifs at hab hs with h1 h2 h3 h4 h5 h6 <;> subst_vars <;>
      simp_all only [Fin.lt_def, Fin.ext_iff, lt_self_iff_false] <;>
      first
        | omega
        | exact absurd hab.le hinc.1
  · exact w.2 _ _ hab
  · exact w.2 _ _ hab

/-- §0.1 `τ_i` on linear extensions. -/
def tau (i : ℕ) (w : LinExt P) : LinExt P := ⟨tauFun i w.1, tauFun_mem i w⟩

/-- §0.1 Each `τ_i` is an involution. -/
theorem tau_involutive (i : ℕ) : Function.Involutive (tau (P := P) i) := by
  intro w
  apply Subtype.ext
  change tauFun i (tauFun i w.1) = w.1
  unfold tauFun
  split_ifs with h h1 h2 <;> simp_all [Equiv.ext_iff]

/-- §0.1 `τ_i` and `τ_j` commute at distance at least two. -/
theorem tau_comm {i j : ℕ} (h : i + 1 < j) (w : LinExt P) :
    tau i (tau j w) = tau j (tau i w) := by
  apply Subtype.ext
  change tauFun i (tauFun j w.1) = tauFun j (tauFun i w.1)
  by_cases hj : j + 1 < Fintype.card P
  · have hi : i + 1 < Fintype.card P := by omega
    have e1 : ∀ v : Fin (Fintype.card P) ≃ P, tauFun j v ⟨i, by omega⟩ = v ⟨i, by omega⟩ := by
      intro v; unfold tauFun; split_ifs <;> simp
      rw [Equiv.swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
    have e2 : ∀ v : Fin (Fintype.card P) ≃ P, tauFun j v ⟨i + 1, hi⟩ = v ⟨i + 1, hi⟩ := by
      intro v; unfold tauFun; split_ifs <;> simp
      rw [Equiv.swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
    have e3 : ∀ v : Fin (Fintype.card P) ≃ P, tauFun i v ⟨j, by omega⟩ = v ⟨j, by omega⟩ := by
      intro v; unfold tauFun; split_ifs <;> simp
      rw [Equiv.swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
    have e4 : ∀ v : Fin (Fintype.card P) ≃ P, tauFun i v ⟨j + 1, hj⟩ = v ⟨j + 1, hj⟩ := by
      intro v; unfold tauFun; split_ifs <;> simp
      rw [Equiv.swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
    have hd : (Equiv.swap (⟨i, by omega⟩ : Fin (Fintype.card P)) ⟨i + 1, hi⟩).trans
        (Equiv.swap ⟨j, by omega⟩ ⟨j + 1, hj⟩) =
        (Equiv.swap (⟨j, by omega⟩ : Fin (Fintype.card P)) ⟨j + 1, hj⟩).trans
        (Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) := by
      ext x
      simp only [Equiv.trans_apply, Equiv.swap_apply_def]
      grind
    have u : ∀ (k : ℕ) (hk : k + 1 < Fintype.card P) (v : Fin (Fintype.card P) ≃ P),
        tauFun k v = if ¬ (v ⟨k, by omega⟩ ≤ v ⟨k + 1, hk⟩) ∧ ¬ (v ⟨k + 1, hk⟩ ≤ v ⟨k, by omega⟩)
          then (Equiv.swap (⟨k, by omega⟩ : Fin _) ⟨k + 1, hk⟩).trans v else v := by
      intro k hk v; unfold tauFun; simp only [hk, ↓reduceDIte]
    rw [u i hi (tauFun j w.1), u j hj (tauFun i w.1)]
    simp only [e1, e2, e3, e4]
    rw [u i hi w.1, u j hj w.1]
    split_ifs
    · rw [← Equiv.trans_assoc, ← Equiv.trans_assoc, hd]
    · rfl
    · rfl
    · rfl
  · have : ∀ v : Fin (Fintype.card P) ≃ P, tauFun j v = v := fun v => by
      unfold tauFun; simp only [hj, ↓reduceDIte]
    rw [this, this]

/-- §0.1 The Coxeter matrix of the group `G_p` (with `m = p - 1`): no relation between
neighbouring generators (entry `0`), commuting generators at distance at least two. -/
def promotionCoxeterMatrix (m : ℕ) : CoxeterMatrix (Fin m) where
  M := Matrix.of fun i j : Fin m =>
    if i = j then 1 else if (j : ℕ) + 1 = i ∨ (i : ℕ) + 1 = j then 0 else 2
  isSymm := by
    ext i j
    simp only [Matrix.transpose_apply, Matrix.of_apply, eq_comm (a := j) (b := i),
      or_comm (a := (i : ℕ) + 1 = j)]
  diagonal i := by simp
  off_diagonal i j h := by
    simp only [Matrix.of_apply, h, ↓reduceIte]
    split_ifs <;> omega

/-- §0.1 The action of `G_p` on the linear extensions of a `p`-element poset. The relations hold by
`tau_involutive` and `tau_comm`. -/
def promotionGroupHom :
    (promotionCoxeterMatrix (Fintype.card P - 1)).Group →* Equiv.Perm (LinExt P) :=
  PresentedGroup.toGroup (rels := (promotionCoxeterMatrix (Fintype.card P - 1)).relationsSet)
    (f := fun i : Fin (Fintype.card P - 1) => (tau_involutive (P := P) (i : ℕ)).toPerm) (by
      rintro _ ⟨⟨i, j⟩, rfl⟩
      ext1 w
      simp only [Function.uncurry_apply_pair, CoxeterMatrix.relation, promotionCoxeterMatrix,
        Matrix.of_apply, map_pow, map_mul, FreeGroup.lift_apply_of]
      split_ifs with hij hadj
      · subst hij
        simp [tau_involutive (P := P) (i : ℕ) w]
      · simp
      · have hne : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
        have hcomm : tau (i : ℕ) (tau (j : ℕ) w) = tau (j : ℕ) (tau (i : ℕ) w) := by
          rcases lt_or_gt_of_ne hne with h | h
          · exact tau_comm (by omega) w
          · exact (tau_comm (by omega) w).symm
        simp only [pow_two, Equiv.Perm.mul_apply, Function.Involutive.coe_toPerm,
          Equiv.Perm.one_apply]
        rw [hcomm, tau_involutive (j : ℕ), tau_involutive (i : ℕ)])

/-- §0.2 Promotion as a word: apply `τ_0`, then `τ_1`, …, then `τ_(p-2)`. -/
def promotion (w : LinExt P) : LinExt P :=
  (List.range (Fintype.card P - 1)).foldl (fun v i => tau i v) w

/-- §0.2 Evacuation as the word `γ_(p-1)`, its letters applied from left to right. -/
def evacuation (w : LinExt P) : LinExt P :=
  ((List.range (Fintype.card P - 1)).reverse.flatMap fun j => List.range (j + 1)).foldl
    (fun v i => tau i v) w

/-- §0.2 Dual evacuation as the word `γ*_(p-1)`, its letters applied from left to right. -/
def dualEvacuation (w : LinExt P) : LinExt P :=
  ((List.range (Fintype.card P - 1)).flatMap fun k =>
      (List.range (Fintype.card P - 1)).reverse.filter (k ≤ ·)).foldl (fun v i => tau i v) w

/-- §0.2 The sliding chain of `w`: it starts at the element in position `0`, each element is
followed by the cover of it in the least position, and it ends at a maximal element. -/
structure IsPromotionChain (w : LinExt P) (c : List P) : Prop where
  ne_nil : c ≠ []
  head : ∀ t ∈ c.head?, (w.1.symm t : ℕ) = 0
  step : c.IsChain fun s t => s ⋖ t ∧ ∀ u, s ⋖ u → w.1.symm t ≤ w.1.symm u
  last : ∀ t ∈ c.getLast?, IsMax t

/-- §0.2 Every linear extension of a nonempty poset has exactly one sliding chain. -/
theorem existsUnique_isPromotionChain [Nonempty P] (w : LinExt P) :
    ∃! c, IsPromotionChain w c := by
  sorry

/-- §0.2 **Promotion by sliding.** Along the sliding chain each element takes the position of its
successor, lowered by one; its last element goes to position `p - 1`; every element off the chain
moves down by one position. -/
theorem promotion_eq_slide (w : LinExt P) {c : List P} (hc : IsPromotionChain w c) :
    (∀ t ∉ c, ((promotion w).1.symm t : ℕ) + 1 = w.1.symm t) ∧
      (∀ (k : ℕ) (h : k + 1 < c.length),
        ((promotion w).1.symm (c.get ⟨k, by omega⟩) : ℕ) + 1 = w.1.symm (c.get ⟨k + 1, h⟩)) ∧
      ∀ t ∈ c.getLast?, ((promotion w).1.symm t : ℕ) + 1 = Fintype.card P := by
  sorry

/-- §0.2 **Schützenberger's theorem.** Operators compose as functions, so `ε* ∘ ε` applies `ε`
first. -/
theorem promotion_evacuation :
    evacuation ∘ evacuation = (id : LinExt P → LinExt P) ∧
      dualEvacuation ∘ dualEvacuation = (id : LinExt P → LinExt P) ∧
      promotion^[Fintype.card P] = dualEvacuation ∘ (evacuation : LinExt P → LinExt P) ∧
      promotion ∘ evacuation ∘ promotion = (evacuation : LinExt P → LinExt P) := by
  sorry

end LinearExtensions

/-! ## Layer 1: reading words, Knuth classes, standardization, insertion -/

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- §1.1 The Knuth reading word of a list of rows (listed top to bottom): the rows from the bottom
up, each from left to right. -/
def rowsKnuthReadingWord (rows : List (List α)) : List α :=
  rows.reverse.flatten

/-- §1.1 The Knuth reading word of a skew semistandard tableau: the rows from the bottom up, each
from left to right. -/
def knuthReadingWord {inner outer : YoungDiagram}
    (T : SkewSemistandardYoungTableau inner outer) : List ℕ :=
  (List.range (outer.colLen 0)).reverse.flatMap fun i =>
    (List.range' (inner.rowLen i) (outer.rowLen i - inner.rowLen i)).map (T i)

/-- §1.1 Agreement with Tau Ceti's reading word, which runs through the cells in the opposite
order. -/
theorem knuthReadingWord_eq_reverse_readingWord {inner outer : YoungDiagram}
    (T : SkewSemistandardYoungTableau inner outer) :
    knuthReadingWord T = T.readingWord.reverse := by
  sorry

/-- The two Knuth relations of SchurWeyl §7.1, applied inside a word: `x z y ↦ z x y` for
`x ≤ y < z` and `y x z ↦ y z x` for `x < y ≤ z`. They are SchurWeyl's objects, written out so that
the statements below can be read. -/
inductive KnuthMove : List α → List α → Prop
  | xzy (u v : List α) {x y z : α} (hxy : x ≤ y) (hyz : y < z) :
      KnuthMove (u ++ [x, z, y] ++ v) (u ++ [z, x, y] ++ v)
  | yxz (u v : List α) {x y z : α} (hxy : x < y) (hyz : y ≤ z) :
      KnuthMove (u ++ [y, x, z] ++ v) (u ++ [y, z, x] ++ v)

/-- Knuth equivalence, the equivalence relation generated by the Knuth relations (SchurWeyl
§7.1). -/
def KnuthEquiv (u v : List α) : Prop :=
  Relation.EqvGen KnuthMove u v

/-- §1.1 The congruence on the free monoid generated by the Knuth relations. -/
def knuthCon (α : Type*) [LinearOrder α] : Con (FreeMonoid α) :=
  conGen fun a b => KnuthMove (FreeMonoid.toList a) (FreeMonoid.toList b)

/-- §1.1 The plactic monoid. -/
abbrev Plactic (α : Type*) [LinearOrder α] : Type _ :=
  (knuthCon α).Quotient

/-- §1.1 The congruence is Knuth equivalence of words. -/
theorem knuthCon_ofList_iff (u v : List α) :
    knuthCon α (FreeMonoid.ofList u) (FreeMonoid.ofList v) ↔ KnuthEquiv u v := by
  sorry

/-- §1.1 Every word is Knuth equivalent to the reading word of its insertion tableau. -/
theorem knuthEquiv_rowsKnuthReadingWord_robinsonSchensted (w : List α) :
    KnuthEquiv w (rowsKnuthReadingWord (robinsonSchensted w).1) := by
  sorry

/-- §1.1 Inserting the reading word of a tableau gives back the tableau. -/
theorem robinsonSchensted_rowsKnuthReadingWord {rows : List (List α)}
    (h : rows.IsTableauRows) : (robinsonSchensted (rowsKnuthReadingWord rows)).1 = rows := by
  sorry

/-- §1.1 Each Knuth class contains the reading word of exactly one tableau. -/
theorem existsUnique_isTableauRows_knuthEquiv (w : List α) :
    ∃! rows : List (List α), rows.IsTableauRows ∧ KnuthEquiv w (rowsKnuthReadingWord rows) := by
  sorry

/-- §1.1 The plactic monoid is in bijection with tableaux, a word going to its insertion
tableau. -/
theorem exists_plactic_equiv :
    ∃ e : Plactic α ≃ {rows : List (List α) // rows.IsTableauRows},
      ∀ w : List α, (e ((knuthCon α).mk' (FreeMonoid.ofList w)) : List (List α)) =
        (robinsonSchensted w).1 := by
  sorry

/-- §1.1 Insertion of the small letters: the insertion tableau of the letters below `k` is the part
of the insertion tableau with entries below `k`. -/
theorem robinsonSchensted_filter_lt (w : List α) (k : α) :
    (robinsonSchensted (w.filter fun x => decide (x < k))).1 =
      ((robinsonSchensted w).1.map fun row => row.filter fun x => decide (x < k)).filter
        fun row => !row.isEmpty := by
  sorry

/-- §1.2 Two words have the same standardization exactly when they compare alike at every pair of
positions `i < j`. The words `0 0` and `0 1` do, although no map of letters sends `0 0` to
`0 1`. -/
theorem standardize_eq_iff {n : ℕ} (u : Fin n → α) (v : Fin n → β) :
    standardize u = standardize v ↔ ∀ i j, i < j → (u i ≤ u j ↔ v i ≤ v j) := by
  sorry

/-- §1.2 The standardization of WordAndPermutationStatistics §1.1 as a word in `0, …, n - 1`. -/
def stdWord (w : List α) : List ℕ :=
  List.ofFn fun i => (standardize w.get i : ℕ)

/-- §1.2 Insertion is equivariant under strictly monotone relabelling of letters. -/
theorem robinsonSchensted_map_of_strictMono {f : α → β} (hf : StrictMono f) (w : List α) :
    robinsonSchensted (w.map f) =
      ((robinsonSchensted w).1.map (List.map f), (robinsonSchensted w).2) := by
  sorry

/-- §1.2 Standardization preserves the recording word. -/
theorem robinsonSchensted_stdWord_snd (w : List α) :
    (robinsonSchensted (stdWord w)).2 = (robinsonSchensted w).2 := by
  sorry

/-- §1.2 Destandardization: replacing each label `k` of the insertion tableau of `stdWord w` by the
`k`-th smallest letter of `w` gives the insertion tableau of `w`. -/
theorem robinsonSchensted_stdWord_fst (w : List α) :
    (robinsonSchensted (stdWord w)).1.map
        (List.map fun k => (w.mergeSort fun a b => decide (a ≤ b))[k]?) =
      (robinsonSchensted w).1.map (List.map some) := by
  sorry

/-- §1.2 Standardization preserves Knuth equivalence. -/
theorem knuthEquiv_stdWord {u v : List α} (h : KnuthEquiv u v) :
    KnuthEquiv (stdWord u) (stdWord v) := by
  sorry

/-- §1.3 The union length of a word for a relation `r`: the largest size of a union of `k` sets of
positions on each of which `w` is an `r`-chain in the order of positions. -/
def maxUnionLength (r : α → α → Prop) (w : List α) (k : ℕ) : ℕ :=
  sSup {m | ∃ S : Fin k → Finset (Fin w.length),
    (∀ i, ∀ p ∈ S i, ∀ q ∈ S i, p < q → r w[p] w[q]) ∧ (univ.biUnion S).card = m}

/-- The length of column `j` of a list of rows. -/
def colLength (rows : List (List α)) (j : ℕ) : ℕ :=
  rows.countP fun row => decide (j < row.length)

/-- §1.3 **The dual Greene theorem**: the largest union of `k` strictly decreasing subsequences has
the size of the first `k` columns of the insertion tableau. -/
theorem maxUnionLength_gt_eq_sum_colLength (w : List α) (k : ℕ) :
    maxUnionLength (· > ·) w k = ∑ j ∈ range k, colLength (robinsonSchensted w).1 j := by
  sorry

/-- §1.3 Two words have insertion tableaux of the same shape iff they have the same decreasing
union lengths. -/
theorem map_length_robinsonSchensted_eq_iff (u : List α) (v : List β) :
    (robinsonSchensted u).1.map List.length = (robinsonSchensted v).1.map List.length ↔
      ∀ k, maxUnionLength (· > ·) u k = maxUnionLength (· > ·) v k := by
  sorry

/-- §1.3 **The first row** of the insertion tableau lists the least possible final letters of
weakly increasing subsequences of lengths `1, 2, …`. -/
theorem isLeast_getElem_firstRow (w : List α) (k : ℕ)
    (hk : k < ((robinsonSchensted w).1.headD []).length) :
    IsLeast {a | ∃ s : List α, s.Sublist w ∧ s.SortedLE ∧ s.length = k + 1 ∧ s.getLast? = some a}
      ((robinsonSchensted w).1.headD [])[k] := by
  sorry

/-- §1.3 **Erdős–Szekeres** for words. -/
theorem lt_maxUnionLength_or_lt_maxUnionLength (w : List α) (p q : ℕ)
    (h : p * q < w.length) :
    p < maxUnionLength (· ≤ ·) w 1 ∨ q < maxUnionLength (· > ·) w 1 := by
  sorry

/-- §1.3 The number of permutations with longest increasing subsequence of length `p` and longest
decreasing subsequence of length `q`. -/
theorem card_perm_maxUnionLength_eq (n p q : ℕ) :
    #{σ : Equiv.Perm (Fin n) | maxUnionLength (· < ·) (List.ofFn σ) 1 = p ∧
        maxUnionLength (· > ·) (List.ofFn σ) 1 = q} =
      ∑ μ : n.Partition with (YoungDiagram.ofPartition μ).rowLen 0 = p ∧
          (YoungDiagram.ofPartition μ).colLen 0 = q,
        standardCount (YoungDiagram.ofPartition μ) ^ 2 := by
  sorry

/-- §1.4 **Dual row bumping**: `x` replaces the leftmost entry at least `x`, which is returned, or
is appended when there is none. -/
def dualRowBump (x : α) : List α → List α × Option α
  | [] => ([x], none)
  | y :: row =>
    if x ≤ y then (x :: row, some y) else (y :: (dualRowBump x row).1, (dualRowBump x row).2)

/-- §1.4 Dual row insertion into a list of rows. -/
def dualRowInsert (x : α) : List (List α) → List (List α)
  | [] => [[x]]
  | row :: rows =>
    match dualRowBump x row with
    | (r, none) => r :: rows
    | (r, some y) => r :: dualRowInsert y rows

/-- §1.4 The row in which dual row insertion adds its cell. -/
def dualRowInsertIndex (x : α) : List (List α) → ℕ
  | [] => 0
  | row :: rows =>
    match (dualRowBump x row).2 with
    | none => 0
    | some y => dualRowInsertIndex y rows + 1

/-- §1.4 The list of columns of a tableau given by its rows. -/
def transposeRows (rows : List (List α)) : List (List α) :=
  (List.range (rows.headD []).length).map fun j => rows.filterMap fun row => row[j]?

/-- §1.4 **Column insertion** `x → T`: dual row insertion into the columns. -/
def colInsert (x : α) (rows : List (List α)) : List (List α) :=
  transposeRows (dualRowInsert x (transposeRows rows))

/-- §1.4 Column insertion into a tableau gives a tableau. -/
theorem isTableauRows_colInsert (x : α) {rows : List (List α)} (h : rows.IsTableauRows) :
    (colInsert x rows).IsTableauRows := by
  sorry

/-- §1.4 A letter put in front of a word is column inserted into the insertion tableau. -/
theorem robinsonSchensted_cons_fst (x : α) (w : List α) :
    (robinsonSchensted (x :: w)).1 = colInsert x (robinsonSchensted w).1 := by
  sorry

/-- §1.4 Row and column insertion commute. -/
theorem rowInsert_colInsert (x y : α) {rows : List (List α)} (h : rows.IsTableauRows) :
    rowInsert y (colInsert x rows) = colInsert x (rowInsert y rows) := by
  sorry

/-! ## Layer 2: skew tableaux, jeu de taquin and evacuation -/

/-- §2.2 Standard skew tableaux are saturated chains in Young's lattice: the `k`-th diagram of the
chain of `T` consists of the inner cells and the cells labelled below `k`. -/
theorem exists_skewStandard_equiv_chain (inner outer : YoungDiagram) :
    ∃ e : SkewStandardYoungTableau inner outer ≃
        {κ : Fin (outer.card - inner.card + 1) → YoungDiagram //
          κ 0 = inner ∧ κ (Fin.last _) = outer ∧
            ∀ i : Fin (outer.card - inner.card), κ i.castSucc ⋖ κ i.succ},
      ∀ T k (c : ↥(outer.cells \ inner.cells)),
        (c : ℕ × ℕ) ∈ (e T).1 k ↔ (T c : ℕ) < k := by
  sorry

/-- §2.2 Semistandard skew tableaux with entries below `d` are chains of `d` horizontal strips. -/
theorem exists_boundedSkew_equiv_stripChain (d : ℕ) (inner outer : YoungDiagram) :
    ∃ e : BoundedSkewSSYT d inner outer ≃
        {κ : Fin (d + 1) → YoungDiagram //
          κ 0 = inner ∧ κ (Fin.last _) = outer ∧
            ∀ i : Fin d, (κ i.succ).InterlacedBy (κ i.castSucc)},
      ∀ T k, ∀ c ∈ outer.cells \ inner.cells, c ∈ (e T).1 k ↔ T.1 c.1 c.2 < k := by
  sorry

/-- §2.2 Standard skew tableaux are the linear extensions of the poset of skew cells: a label is a
position. -/
theorem exists_skewStandard_equiv_linExt {inner outer : YoungDiagram} (h : inner ≤ outer) :
    ∃ e : SkewStandardYoungTableau inner outer ≃ LinExt ↥(outer.cells \ inner.cells),
      ∀ T c, ((e T).1.symm c : ℕ) = T c := by
  sorry

/-- §2.2 Standard tableaux are lattice paths in the cone `x₀ ≥ x₁ ≥ ⋯ ≥ 0`. -/
theorem nonempty_standardYoungTableau_equiv_conePath (μ : YoungDiagram) :
    Nonempty (StandardYoungTableau μ ≃
      {p : Fin (μ.card + 1) → Fin (μ.colLen 0) → ℕ //
        p 0 = 0 ∧ p (Fin.last _) = (fun r : Fin (μ.colLen 0) => μ.rowLen r) ∧
          (∀ i : Fin μ.card, ∃ r, p i.succ = p i.castSucc + Pi.single r 1) ∧
            ∀ i, Antitone (p i)}) := by
  sorry

/-- The shape of the insertion tableau of a word. -/
def wordShape (w : List α) : YoungDiagram :=
  YoungDiagram.ofRowLens ((robinsonSchensted w).1.map List.length)
    (isTableauRows_robinsonSchensted_fst w).sortedGE_map_length

/-- §2.3 The number of standard skew tableaux of shape `lam/μ` rectifying to a standard tableau `U`
of shape `ν`, times `f^μ`, is the number of standard skew tableaux of shape `lam/ν` whose
rectification has shape `μ`. The right side does not involve `U`. -/
theorem natCard_rectify_mul_standardCount {μ ν lam : YoungDiagram} (U : StandardYoungTableau ν) :
    Nat.card {T : SkewStandardYoungTableau μ lam //
        (robinsonSchensted (knuthReadingWord T.toSemistandard)).1 =
          U.toRows.map (List.map Fin.val)} * standardCount μ =
      Nat.card {S : SkewStandardYoungTableau ν lam //
        wordShape (knuthReadingWord S.toSemistandard) = μ} := by
  sorry

/-- §2.4 The triangle of shapes of a word of natural numbers: the shape of the insertion tableau of
the letters in `[k, j)`. For the Knuth reading word of a standard tableau `P` it is the shape of
the rectification of the part of `P` with entries in `[k, j)`. -/
def shapeTriangle (w : List ℕ) (k j : ℕ) : YoungDiagram :=
  wordShape (w.filter fun x => decide (k ≤ x ∧ x < j))

/-- The triangle of shapes of a standard tableau. -/
def tableauTriangle {μ : YoungDiagram} (T : StandardYoungTableau μ) (k j : ℕ) : YoungDiagram :=
  shapeTriangle (rowsKnuthReadingWord (T.toRows.map (List.map Fin.val))) k j

/-- §2.4 **The local rule**, symmetric in the two middle shapes: the diagrams strictly between
opposite corners of a unit square are exactly the other two corners, which may coincide. -/
theorem covBy_and_covBy_shapeTriangle_iff {w : List ℕ} {n : ℕ} (hw : w.Perm (List.range n))
    {k j : ℕ} (hkj : k < j) (hj : j < n) (κ : YoungDiagram) :
    (shapeTriangle w (k + 1) j ⋖ κ ∧ κ ⋖ shapeTriangle w k (j + 1)) ↔
      (κ = shapeTriangle w k j ∨ κ = shapeTriangle w (k + 1) (j + 1)) := by
  sorry

/-- §2.4 **Evacuation by reflection**: there is exactly one standard tableau whose triangle is the
reflection of the triangle of `T`. -/
theorem existsUnique_tableauTriangle_reflect {μ : YoungDiagram} (T : StandardYoungTableau μ) :
    ∃! E : StandardYoungTableau μ, ∀ k j, k ≤ j → j ≤ μ.card →
      tableauTriangle E k j = tableauTriangle T (μ.card - j) (μ.card - k) := by
  sorry

/-- §2.5 Evacuation of the linear extension of a standard tableau is the reflection of its
triangle. -/
theorem tableauTriangle_evacuation {μ : YoungDiagram} {T E : StandardYoungTableau μ}
    {w : LinExt ↥μ.cells} (hT : ∀ c, (w.1.symm c : ℕ) = T c)
    (hE : ∀ c, ((evacuation w).1.symm c : ℕ) = E c) {k j : ℕ} (hkj : k ≤ j) (hj : j ≤ μ.card) :
    tableauTriangle E k j = tableauTriangle T (μ.card - j) (μ.card - k) := by
  sorry

/-- §2.5 Promotion of the linear extension of a standard tableau removes the first row of its
triangle. -/
theorem tableauTriangle_promotion {μ : YoungDiagram} {T U : StandardYoungTableau μ}
    {w : LinExt ↥μ.cells} (hT : ∀ c, (w.1.symm c : ℕ) = T c)
    (hU : ∀ c, ((promotion w).1.symm c : ℕ) = U c) {k j : ℕ} (hkj : k ≤ j) (hj : j < μ.card) :
    tableauTriangle U k j = tableauTriangle T (k + 1) (j + 1) := by
  sorry

/-! ## Layer 3: matrix correspondences and growth diagrams of permutations -/

/-- §3.1 A matrix, written as its two-line array, is symmetric iff its two RSK tableaux agree. -/
theorem robinsonSchenstedKnuth_fst_eq_snd_iff {ws : List (α × α)}
    (h : (ws.map toLex).SortedLE) :
    (robinsonSchenstedKnuth ws).1 = (robinsonSchenstedKnuth ws).2 ↔
      (ws.map Prod.swap).Perm ws := by
  sorry

/-- §3.1 **Symmetric matrices are single tableaux**: RSK is a bijection from the two-line arrays of
symmetric matrices with row content `a` onto the tableaux of content `a`. -/
theorem bijOn_robinsonSchenstedKnuth_symmetric (a : Multiset α) :
    Set.BijOn (fun ws : List (α × α) => (robinsonSchenstedKnuth ws).1)
      {ws | (ws.map toLex).SortedLE ∧ (ws.map Prod.swap).Perm ws ∧
        (ws.map Prod.fst : Multiset α) = a}
      {rows | rows.IsTableauRows ∧ (rows.flatten : Multiset α) = a} := by
  sorry

/-- §3.1 `∑_λ f^λ` is the number of involutions. -/
theorem sum_standardCount_eq_card_involutions (n : ℕ) :
    ∑ μ : n.Partition, standardCount (YoungDiagram.ofPartition μ) =
      Fintype.card {σ : Equiv.Perm (Fin n) // σ * σ = 1} := by
  sorry

/-- §3.1 The fixed points of an involution are as many as the columns of odd length of its
tableau. -/
theorem card_fixedPoints_eq_card_odd_colLen {n : ℕ} {σ : Equiv.Perm (Fin n)} (hσ : σ * σ = 1) :
    #{i | σ i = i} =
      #{j ∈ range ((YoungDiagram.ofPartition (rsk n σ).1).rowLen 0) |
        Odd ((YoungDiagram.ofPartition (rsk n σ).1).colLen j)} := by
  sorry

/-- §3.2 **Dual RSK** of a list of pairs: dual row insertion of the bottom letters, recording the
top letters. -/
def dualRSK (ws : List (α × β)) : List (List β) × List (List α) :=
  ws.foldl (fun p w => (dualRowInsert w.2 p.1, appendToRow w.1 (dualRowInsertIndex w.2 p.1) p.2))
    ([], [])

/-- §3.2 The insertion tableau of dual RSK is the transpose of the ordinary insertion tableau of the
reversed bottom word. -/
theorem dualRSK_fst (ws : List (α × β)) :
    (dualRSK ws).1 = transposeRows (robinsonSchensted (ws.map Prod.snd).reverse).1 := by
  sorry

/-- §3.2 **Dual RSK is a bijection** from the two-line arrays of `0`-`1` matrices (strictly sorted
lists of pairs) onto the pairs `(P, Q)` of one shape with `Pᵗ` and `Q` tableaux. -/
theorem bijOn_dualRSK :
    Set.BijOn (dualRSK (α := α) (β := β)) {ws | (ws.map toLex).SortedLT}
      {p | (∃ T : List (List β), T.IsTableauRows ∧ p.1 = transposeRows T) ∧ p.2.IsTableauRows ∧
        p.1.map List.length = p.2.map List.length} := by
  sorry

/-- §3.3 The growth diagram of a permutation: the shape of the insertion tableau of the letters
below `k` among the first `i` letters of its one-line word. -/
def rskGrowth {n : ℕ} (σ : Equiv.Perm (Fin n)) (i k : ℕ) : YoungDiagram :=
  wordShape ((((List.ofFn σ).map Fin.val).take i).filter fun x => decide (x < k))

/-- §3.3 **Fomin's local rules** for RSK. -/
theorem rskGrowth_localRules {n : ℕ} (σ : Equiv.Perm (Fin n)) (i k : Fin n) :
    (rskGrowth σ (i + 1) k ≠ rskGrowth σ i (k + 1) →
      rskGrowth σ (i + 1) (k + 1) = rskGrowth σ (i + 1) k ⊔ rskGrowth σ i (k + 1)) ∧
    (rskGrowth σ (i + 1) k = rskGrowth σ i (k + 1) → rskGrowth σ (i + 1) k ≠ rskGrowth σ i k →
      ∃ c c' : ℕ × ℕ, (rskGrowth σ i k).IsAddable c ∧
        rskGrowth σ (i + 1) k = (rskGrowth σ i k).addCell c ∧
        (rskGrowth σ (i + 1) k).IsAddable c' ∧ c'.1 = c.1 + 1 ∧
        rskGrowth σ (i + 1) (k + 1) = (rskGrowth σ (i + 1) k).addCell c') ∧
    (rskGrowth σ (i + 1) k = rskGrowth σ i k → rskGrowth σ i (k + 1) = rskGrowth σ i k →
      σ i ≠ k → rskGrowth σ (i + 1) (k + 1) = rskGrowth σ i k) ∧
    (σ i = k → rskGrowth σ (i + 1) k = rskGrowth σ i k ∧ rskGrowth σ i (k + 1) = rskGrowth σ i k ∧
      rskGrowth σ (i + 1) (k + 1) =
        (rskGrowth σ i k).addCell (0, (rskGrowth σ i k).rowLen 0)) := by
  sorry

/-- §3.3 Inverting a permutation reflects its growth diagram. -/
theorem rskGrowth_inv {n : ℕ} (σ : Equiv.Perm (Fin n)) {i k : ℕ} (hi : i ≤ n) (hk : k ≤ n) :
    rskGrowth σ⁻¹ i k = rskGrowth σ k i := by
  sorry

end TauCetiRoadmap.TableauAlgorithms
