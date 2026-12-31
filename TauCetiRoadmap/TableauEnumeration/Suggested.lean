import Mathlib
import TauCeti.Combinatorics.Young.SkewTableau.Basic
import TauCeti.Combinatorics.Young.StandardTableau.Skew.Basic
import TauCeti.Combinatorics.Young.StandardTableau.LatticeWord
import TauCeti.Combinatorics.Young.StandardTableau.Rows
import TauCeti.Combinatorics.Young.LittlewoodRichardson.Basic
import TauCeti.Combinatorics.Young.RSK
import TauCeti.Combinatorics.Young.Schensted.Symmetry
import TauCeti.Combinatorics.Young.RimHook
import TauCeti.Combinatorics.Young.Rect.Basic
import TauCeti.RepresentationTheory.Symmetric.Specht.Character
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.MurnaghanNakayama
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic

/-!
# Tableau enumeration: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: descents of the RSK
tableaux and the counts of pairs of descent sets (§1.1); the symmetry of descents
and the finite principal specialization on skew shapes (§1.2); the double Eulerian identity in
`ℤ[q][t]` (§1.4); descents of two-row tableaux and the Narayana count (§1.5); reverse skew
tableaux (§2.1); border-strip tableaux, the expansion of `s_μ p_α` in finitely many variables with
the skew characters as coefficients, their order independence, their expansion in
Littlewood–Richardson coefficients and the comparison with the Specht characters
(§2.2); the rectification count, with rectification read as insertion of the Knuth reading word
(§3.1); the intertwining numbers in Littlewood–Richardson form (§3.2); Berenstein–Zelevinsky
patterns (§3.3).

Not stated, with the object each statement lacks at the pins: §1.3 and the formula for one
fundamental function in §1.2 need the ring `QSym`; the window lemma, the
recognition of standardizations and the bijection behind §3.1 need slides and the standardization of
skew tableaux; the bijection of two-row tableaux with Dyck words is
SymbolicMethodAndCombinatorialClasses §6.5's. Not stated either: the stable form of §1.2 and
items 2 and 4 of §2.2 in `Λ_R` (item 2 is stated in its Littlewood–Richardson form); their skew
Schur functions are Tau Ceti's `TauCeti.SymmetricFunction.skewSchur`. Item 1 of §2.2 for `μ = ∅` in finitely many
variables is Tau Ceti's `psumPart_eq_sum_spechtCharValue_smul_schurPoly`.

The declarations of the section `Suppliers` have their home in the roadmaps their docstrings name;
they are written out so that the targets below can be read here.
-/

noncomputable section

open Finset TauCeti
open scoped Polynomial

namespace TauCetiRoadmap.TableauEnumeration

/-! ## Suppliers -/

section Suppliers

/-- The zero-indexed descent set of a word: WordAndPermutationStatistics §1.1. -/
def descentSet {n : ℕ} {α : Type*} [LinearOrder α] (w : Fin n → α) : Finset ℕ :=
  (range n).filter fun j ↦ ∃ h : j + 1 < n, w ⟨j + 1, h⟩ < w ⟨j, by omega⟩

/-- The descent set of a standard skew tableau: the `i` such that the entry `i + 1` lies in a row
strictly below the entry `i` (SymmetricFunctions §2.6). -/
def skewDescents {inner outer : YoungDiagram} (T : SkewStandardYoungTableau inner outer) :
    Finset ℕ :=
  open Classical in
  (range (outer.card - inner.card)).filter fun i ↦
    ∃ c c' : ↥(outer.cells \ inner.cells), (T c : ℕ) = i ∧ (T c' : ℕ) = i + 1 ∧ c.1.1 < c'.1.1

/-- The descent set of a standard tableau of straight shape (SymmetricFunctions §2.6), the case
`inner = ⊥` of `skewDescents`. -/
def descents {μ : YoungDiagram} (T : StandardYoungTableau μ) : Finset ℕ :=
  open Classical in
  (range μ.card).filter fun i ↦
    ∃ c c' : ↥μ.cells, (T c : ℕ) = i ∧ (T c' : ℕ) = i + 1 ∧ c.1.1 < c'.1.1

/-- The major index attached to a zero-indexed descent set: the descent `i` contributes `i + 1`. -/
def majOf (D : Finset ℕ) : ℕ :=
  ∑ i ∈ D, (i + 1)

/-- The Knuth reading word of a skew tableau, its rows from the bottom up and each from left to
right: the reverse of Tau Ceti's `readingWord` (TableauAlgorithms §1.1). -/
def knuthReadingWord {inner outer : YoungDiagram}
    (T : SkewSemistandardYoungTableau inner outer) : List ℕ :=
  T.readingWord.reverse

end Suppliers

/-! ## Layer 1: descents -/

/-- The recording tableau of a permutation has the descents of the permutation (§1.1). -/
theorem descents_rsk_recording {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    descents (rsk n σ).2.2 = descentSet ⇑σ := by
  sorry

/-- The insertion tableau of a permutation has the descents of the inverse (§1.1). -/
theorem descents_rsk_insertion {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    descents (rsk n σ).2.1 = descentSet ⇑σ⁻¹ := by
  sorry

/-- The number `d_λ(S)` of standard tableaux with a given descent set (§1.1). -/
def descentCount (μ : YoungDiagram) (S : Finset ℕ) : ℕ :=
  Fintype.card {T : StandardYoungTableau μ // descents T = S}

/-- **Pairs of descent sets** (§1.1): permutations with `Des σ⁻¹ = S` and `Des σ = T` are counted by
the sum over shapes of the products of the numbers of tableaux with these descent sets. -/
theorem card_perm_descentSet_pair (n : ℕ) (S T : Finset ℕ) :
    #{σ : Equiv.Perm (Fin n) | descentSet ⇑σ⁻¹ = S ∧ descentSet ⇑σ = T} =
      ∑ μ : n.Partition, descentCount (YoungDiagram.ofPartition μ) S *
        descentCount (YoungDiagram.ofPartition μ) T := by
  sorry

/-- The transposed form of the count of pairs of descent sets (§1.1). -/
theorem card_perm_descentSet_pair_compl (n : ℕ) (S T : Finset ℕ) (hT : T ⊆ range (n - 1)) :
    #{σ : Equiv.Perm (Fin n) | descentSet ⇑σ⁻¹ = S ∧ descentSet ⇑σ = range (n - 1) \ T} =
      ∑ μ : n.Partition, descentCount (YoungDiagram.ofPartition μ) S *
        descentCount (YoungDiagram.ofPartition μ).transpose T := by
  sorry

/-- The number of standard tableaux of a skew shape with a descent at `i` does not depend on `i`
(§1.2, item 1). -/
theorem card_mem_skewDescents_eq (inner outer : YoungDiagram) {i j : ℕ}
    (hi : i + 1 < outer.card - inner.card) (hj : j + 1 < outer.card - inner.card) :
    #{T : SkewStandardYoungTableau inner outer | i ∈ skewDescents T} =
      #{T : SkewStandardYoungTableau inner outer | j ∈ skewDescents T} := by
  sorry

/-- Descent sets and their reflections are equidistributed on a skew shape (§1.2, item 2). -/
theorem card_skewDescents_eq_reflect (inner outer : YoungDiagram) (S : Finset ℕ) :
    #{T : SkewStandardYoungTableau inner outer | skewDescents T = S} =
      #{T : SkewStandardYoungTableau inner outer |
        (skewDescents T).image (fun d ↦ outer.card - inner.card - 2 - d) = S} := by
  sorry

/-- **The finite principal specialization through the major index** (§1.2, item 5): the left side is
the skew Schur polynomial in `m` variables at `(1, q, …, q^(m-1))`, as a sum over tableaux. -/
theorem sum_pow_skewWeight_eq (R : Type*) [CommRing R] (q : R) (inner outer : YoungDiagram)
    (m : ℕ) (hn : inner.card < outer.card) :
    ∑ᶠ T : BoundedSkewSSYT m inner outer, q ^ ∑ c ∈ outer.cells \ inner.cells, T.1 c.1 c.2 =
      ∑ T : SkewStandardYoungTableau inner outer, q ^ majOf (skewDescents T) *
        gaussianBinomial q (m + (outer.card - inner.card) - 1 - #(skewDescents T))
          (outer.card - inner.card) := by
  sorry

/-- **The double Eulerian identity** (§1.4, item 1), in `ℤ[q][t]` with `q = C X` and `t = X`. -/
theorem sum_majorIndex_inv_majorIndex_eq_sum (n : ℕ) :
    ∑ σ : Equiv.Perm (Fin n),
        Polynomial.C ((Polynomial.X : ℤ[X]) ^ majOf (descentSet ⇑σ⁻¹)) *
          Polynomial.X ^ majOf (descentSet ⇑σ) =
      ∑ μ : n.Partition,
        (∑ P : StandardYoungTableau (YoungDiagram.ofPartition μ),
            Polynomial.C ((Polynomial.X : ℤ[X]) ^ majOf (descents P))) *
          ∑ Q : StandardYoungTableau (YoungDiagram.ofPartition μ),
            (Polynomial.X : (ℤ[X])[X]) ^ majOf (descents Q) := by
  sorry

/-- Descents of a tableau with two equal rows are the changes of row from top to bottom (§1.5). -/
theorem mem_descents_rect_two_iff {n : ℕ} (T : StandardYoungTableau (YoungDiagram.rect 2 n))
    (i : ℕ) : i ∈ descents T ↔ T.rowWord[i]? = some 0 ∧ T.rowWord[i + 1]? = some 1 := by
  sorry

/-- **The Narayana count** (§1.5): among the standard tableaux of shape `(n, n)`, those with `k`
descents number `C(n, k) C(n, k - 1) / n`. -/
theorem mul_card_descents_rect_two {n k : ℕ} (hk : 1 ≤ k) (hkn : k ≤ n) :
    n * #{T : StandardYoungTableau (YoungDiagram.rect 2 n) | #(descents T) = k} =
      n.choose k * n.choose (k - 1) := by
  sorry

/-! ## Layer 2: contents and characters -/

/-- **Reverse semistandard tableaux** of skew shape `outer / inner` (§2.1): fillings vanishing off
the skew cells, weakly decreasing along rows and strictly decreasing down columns. -/
structure ReverseSkewTableau (inner outer : YoungDiagram) where
  /-- `entry i j` is the entry in row `i` and column `j`. -/
  entry : ℕ → ℕ → ℕ
  /-- The inner diagram is contained in the outer one. -/
  le : inner ≤ outer
  /-- Entries weakly decrease from left to right along rows. -/
  row_weak : ∀ {i j₁ j₂ : ℕ}, j₁ < j₂ → (i, j₁) ∉ inner → (i, j₂) ∈ outer →
    entry i j₂ ≤ entry i j₁
  /-- Entries strictly decrease down columns. -/
  col_strict : ∀ {i₁ i₂ j : ℕ}, i₁ < i₂ → (i₁, j) ∉ inner → (i₂, j) ∈ outer →
    entry i₂ j < entry i₁ j
  /-- The filling vanishes off the skew cells. -/
  zeros : ∀ {i j : ℕ}, (i, j) ∉ outer.cells \ inner.cells → entry i j = 0

/-- **Reverse and ordinary skew Kostka numbers agree** (§2.1). -/
theorem natCard_reverse_eq_natCard (inner outer : YoungDiagram) (a : ℕ → ℕ) :
    Nat.card {T : ReverseSkewTableau inner outer //
        ∀ k, #{c ∈ outer.cells \ inner.cells | T.entry c.1 c.2 = k} = a k} =
      Nat.card {T : SkewSemistandardYoungTableau inner outer // ⇑T.content = a} := by
  sorry

/-- **Border-strip tableaux** of shape `λ/μ` and type `a`: chains of diagrams from `μ` to `λ` whose
steps are rim hooks of the prescribed sizes (§2.2). -/
def BorderStripTableau (μ lam : YoungDiagram) (a : List ℕ) : Type :=
  {κ : Fin (a.length + 1) → YoungDiagram //
    κ 0 = μ ∧ κ (Fin.last _) = lam ∧
      ∀ i : Fin a.length, (κ i.succ).IsRimHook (κ i.castSucc) ∧
        (κ i.succ).card = (κ i.castSucc).card + a.get i}

/-- Border-strip tableaux of given shape and type are finite in number (§2.2). -/
instance (μ lam : YoungDiagram) (a : List ℕ) : Finite (BorderStripTableau μ lam a) := by
  have hle (T : BorderStripTableau μ lam a) (i) : T.1 i ≤ lam := by
    induction i using Fin.reverseInduction with
    | last => exact T.2.2.1.le
    | cast i ih => exact (T.2.2.2 i).1.le.trans ih
  refine Finite.of_injective
    (fun T i ↦ (⟨(T.1 i).cells, mem_powerset.mpr (hle T i)⟩ : lam.cells.powerset)) ?_
  intro T U h
  refine Subtype.ext (funext fun i ↦ YoungDiagram.ext ?_)
  exact congrArg Subtype.val (congrFun h i)

/-- The height of a border-strip tableau: the sum of the heights of its rim hooks (§2.2). -/
def BorderStripTableau.height {μ lam : YoungDiagram} {a : List ℕ}
    (T : BorderStripTableau μ lam a) : ℕ :=
  ∑ i : Fin a.length, (T.1 i.succ).rimHookHeight (T.1 i.castSucc)

/-- **The skew character** `χ^(λ/μ)(a)`, the signed count of border-strip tableaux (§2.2). -/
def skewCharacter (μ lam : YoungDiagram) (a : List ℕ) : ℤ :=
  ∑ᶠ T : BorderStripTableau μ lam a, (-1) ^ T.height

/-- **The skew characters as coefficients** (§2.2, item 1), in finitely many variables:
`s_μ p_a = Σ_λ χ^(λ/μ)(a) s_λ` for a list `a` of positive integers. A zero in `a` is excluded: `p_0`
is the number of variables, and no rim hook is empty. -/
theorem schurPoly_mul_prod_psum (R : Type*) [CommRing R] (σ : Type*) [Fintype σ] {n : ℕ}
    (μ : n.Partition) (a : List ℕ) (ha : ∀ x ∈ a, 0 < x) :
    schurPoly σ R μ * (a.map (MvPolynomial.psum σ R)).prod =
      ∑ lam : (n + a.sum).Partition,
        (skewCharacter (YoungDiagram.ofPartition μ) (YoungDiagram.ofPartition lam) a : R) •
          schurPoly σ R lam := by
  sorry

/-- The skew character does not depend on the order of the type (§2.2, item 2). -/
theorem skewCharacter_perm (μ lam : YoungDiagram) {a b : List ℕ} (h : a.Perm b) :
    skewCharacter μ lam a = skewCharacter μ lam b := by
  sorry

/-- For `μ = ∅` the signed count is the Specht character value, for every order of the cycle type
(§2.2, item 3). -/
theorem skewCharacter_bot_eq_spechtCharValue {n : ℕ} (lam ρ : n.Partition) (a : List ℕ)
    (ha : (a : Multiset ℕ) = ρ.parts) :
    skewCharacter ⊥ (YoungDiagram.ofPartition lam) a = spechtCharValue lam ρ := by
  sorry

/-- The skew characters in terms of the Specht characters, the coefficients being those of
Littlewood and Richardson (§2.2, item 2). -/
theorem skewCharacter_eq_sum_natCard_lrTableau_mul {n : ℕ} (μ lam : YoungDiagram)
    (hn : lam.card = μ.card + n) (ρ : n.Partition) (a : List ℕ)
    (ha : (a : Multiset ℕ) = ρ.parts) :
    skewCharacter μ lam a =
      ∑ ν : n.Partition,
        (Nat.card (LRTableau μ lam (YoungDiagram.ofPartition ν)) : ℤ) * spechtCharValue ν ρ := by
  sorry

/-! ## Layer 3: Littlewood–Richardson coefficients by rectification -/

/-- **The rectification count** (§3.1, item 5): for every standard tableau `U` of shape `ν`, the
number of standard skew tableaux of shape `λ/μ` rectifying to `U` is `c^λ_{μν}`. Rectification is read
as insertion of the Knuth reading word (TableauAlgorithms §2.1). -/
theorem natCard_rectify_eq_natCard_lrTableau (μ lam ν : YoungDiagram)
    (U : StandardYoungTableau ν) :
    Nat.card {T : SkewStandardYoungTableau μ lam //
        (robinsonSchensted (knuthReadingWord T.toSemistandard)).1 =
          U.toRows.map (List.map Fin.val)} =
      Nat.card (LRTableau μ lam ν) := by
  sorry

/-- Counting the standard tableaux of a skew shape by the shape of their rectifications (§3.1,
item 6). -/
theorem card_skewStandard_eq_sum (μ lam : YoungDiagram) (h : μ ≤ lam) :
    Fintype.card (SkewStandardYoungTableau μ lam) =
      ∑ ν : (lam.card - μ.card).Partition,
        Nat.card (LRTableau μ lam (YoungDiagram.ofPartition ν)) *
          standardCount (YoungDiagram.ofPartition ν) := by
  sorry

/-- Weakly southwest: `a` lies in the row of `b` or below, and in the column of `b` or to its
left (§3.2). Weakly northwest is the product order `a ≤ b` on `ℕ × ℕ`. -/
def WeaklySW (a b : ℕ × ℕ) : Prop :=
  b.1 ≤ a.1 ∧ a.2 ≤ b.2

/-- **Intertwining numbers as counts of bijections** (§3.2, item 3), with
`⟨s_θ, s_σ⟩ = ∑_ν c^θ_ν c^σ_ν`. -/
theorem sum_lr_mul_lr_eq_card_bijections (μ lam ρ κ : YoungDiagram) (hμ : μ ≤ lam)
    (hρ : ρ ≤ κ) :
    ∑ ν : (lam.card - μ.card).Partition,
        Nat.card (LRTableau μ lam (YoungDiagram.ofPartition ν)) *
          Nat.card (LRTableau ρ κ (YoungDiagram.ofPartition ν)) =
      Nat.card {f : ↥(lam.cells \ μ.cells) ≃ ↥(κ.cells \ ρ.cells) //
        (∀ a b : ↥(lam.cells \ μ.cells), (a : ℕ × ℕ) ≤ b → WeaklySW (f a) (f b)) ∧
          ∀ a b : ↥(lam.cells \ μ.cells), (f a : ℕ × ℕ) ≤ f b → WeaklySW a b} := by
  sorry

/-- **Intertwining numbers as counts of pairs** (§3.2, item 2): pairs of standard skew
tableaux whose reading words (Tau Ceti's `readingWord`, rows top down, each right to left) are
mutually inverse permutations. -/
theorem sum_lr_mul_lr_eq_card_inversePairs (μ lam ρ κ : YoungDiagram) :
    ∑ ν : (lam.card - μ.card).Partition,
        Nat.card (LRTableau μ lam (YoungDiagram.ofPartition ν)) *
          Nat.card (LRTableau ρ κ (YoungDiagram.ofPartition ν)) =
      Nat.card {PQ : SkewStandardYoungTableau μ lam × SkewStandardYoungTableau ρ κ //
        lam.card - μ.card = κ.card - ρ.card ∧
          ∀ i < lam.card - μ.card,
            PQ.2.toSemistandard.readingWord.getD
              (PQ.1.toSemistandard.readingWord.getD i 0) 0 = i} := by
  sorry

/-- The index set `I_r = {(i, j, k) : i, j, k < r, i + j + k = r}` of a BZ pattern (§3.3). -/
def bzIndex (r : ℕ) : Set (ℕ × ℕ × ℕ) :=
  {x | x.1 < r ∧ x.2.1 < r ∧ x.2.2 < r ∧ x.1 + x.2.1 + x.2.2 = r}

/-- **Berenstein–Zelevinsky patterns** of type `(r, l, m, n)` (§3.3): integer functions on `I_r`
(zero off it) whose sums along the lines `i = c`, `j = c`, `k = c` (`1 ≤ c < r`) are
`l (r - c)`, `m (r - c)`, `n (r - c)`, with nonnegative partial sums in the orders
`k = 0, 1, …`, `i = 0, 1, …`, `j = 0, 1, …` respectively. -/
def IsBZPattern (r : ℕ) (l m n : ℕ → ℕ) (y : ℕ × ℕ × ℕ → ℤ) : Prop :=
  (∀ x ∉ bzIndex r, y x = 0) ∧
  ∀ c, 1 ≤ c → c < r →
    (∑ t ∈ range (r - c + 1), y (c, r - c - t, t) = l (r - c) ∧
      ∀ s ≤ r - c, 0 ≤ ∑ t ∈ range (s + 1), y (c, r - c - t, t)) ∧
    (∑ t ∈ range (r - c + 1), y (t, c, r - c - t) = m (r - c) ∧
      ∀ s ≤ r - c, 0 ≤ ∑ t ∈ range (s + 1), y (t, c, r - c - t)) ∧
    (∑ t ∈ range (r - c + 1), y (r - c - t, t, c) = n (r - c) ∧
      ∀ s ≤ r - c, 0 ≤ ∑ t ∈ range (s + 1), y (r - c - t, t, c))

/-- **The Berenstein–Zelevinsky form of the rule** (§3.3): for diagrams with at
most `r` rows and `|λ| = |μ| + |ν|`, the BZ patterns of type `(l, m, n)` with
`l i = λ_(r-i-1) - λ_(r-i)`, `m i = μ_(i-1) - μ_i`, `n i = ν_(i-1) - ν_i` (row lengths,
zero-indexed) are finite in number and counted by `c^λ_{μν}`. -/
theorem finite_bzPattern_and_natCard_eq (r : ℕ) (lam μ ν : YoungDiagram)
    (hl : lam.colLen 0 ≤ r) (hm : μ.colLen 0 ≤ r) (hn : ν.colLen 0 ≤ r)
    (h : lam.card = μ.card + ν.card) :
    let l := fun i => lam.rowLen (r - i - 1) - lam.rowLen (r - i)
    let m := fun i => μ.rowLen (i - 1) - μ.rowLen i
    let n := fun i => ν.rowLen (i - 1) - ν.rowLen i
    Finite {y // IsBZPattern r l m n y} ∧
      Nat.card {y // IsBZPattern r l m n y} = Nat.card (LRTableau μ lam ν) := by
  sorry

end TauCetiRoadmap.TableauEnumeration
