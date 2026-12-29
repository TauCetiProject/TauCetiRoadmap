import Mathlib
import TauCeti.Combinatorics.Tree.Plane.Address

/-!
# Plane trees and dissections: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the identification of
products of tree words with forest codes, their prefix characterization, unique decoding and the
first letter of a tree word (§1.1); the cyclic cut lemma, unique circular factorization and very
purity over `ℕ` and over the finite alphabets `Fin M` (§1.2); rotations of words of negative
height and the conjugates of the products of `k` tree words (§1.3); finiteness and the coding of
plane `S`-trees by their Łukasiewicz words (§2.1), by step sequences and by paths below the
diagonal (§2.2); unique readability of bracketings and the bracketing bijection (§2.3); the vertex
series of trees with prescribed outdegrees, its uniqueness, its powers and the Lagrange counts
(§3.1); the bivariate series and the series by leaves (§3.2); the fixed-arity counts (§3.3); the
bridge with Mathlib's binary trees (§4.1); the side count and the count of `S`-dissections
(§4.2); triangulations as `{2}`-dissections and their equivalence with binary trees (§4.3); and
the count of all dissections (§4.4).

Not stated here: the inverse maps of §§2.1–2.3 and the dissection tree of §4.2, which the README
specifies (for §4.2 this file states the equality of cardinalities they induce); the API lemmas
(`wordHeight_append`, `wordHeight_rotate`).

Copies: `PlaneTree.degrees`, `PlaneForest.degrees`, `lukasiewiczPath` and `IsForestCode` copy the
definitions of BienaymeGaltonWatsonTrees §2.1 in the form Tau Ceti implements them; they are the
library's `TauCeti.PlaneTree.degrees`, `TauCeti.PlaneForest.degrees`, `List.lukasiewiczPath` and
`List.IsForestCode` under local names, in a module this file does not import
(`TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.lean`);
`freeHull` and `IsVeryPure`, stated in the README's Conventions and §1.2,
agree with TransferMatrixMethod §§4.1–4.2, without the finiteness of the alphabet that its file
assumes for its series; `Polygon.IsDiagonal`, `Polygon.Crosses` and `Polygon.IsTriangulation` copy
SymbolicMethodAndCombinatorialClasses §6.1; `fussCatalan` copies FormalLagrangeInversion §7.1.
Definitions carry no `sorry`.
-/

noncomputable section

open scoped PowerSeries Polynomial

namespace TauCetiRoadmap.PlaneTreesAndDissections

open Classical

/-! ## Copies of supplier definitions -/

section Copies

variable {α : Type*}

mutual
/-- Copy of BienaymeGaltonWatsonTrees §2.1: the numbers of children in depth-first order. -/
def PlaneTree.degrees : TauCeti.PlaneTree α → List ℕ
  | .node _ ts => ts.length :: PlaneForest.degrees ts
/-- Copy of BienaymeGaltonWatsonTrees §2.1: the depth-first numbers of children of a forest,
tree after tree. -/
def PlaneForest.degrees : List (TauCeti.PlaneTree α) → List ℕ
  | [] => []
  | t :: ts => PlaneTree.degrees t ++ PlaneForest.degrees ts
end

/-- Copy of BienaymeGaltonWatsonTrees §2.1: `W_j = (k_1 - 1) + ⋯ + (k_j - 1)`. -/
def lukasiewiczPath (w : List ℕ) (j : ℕ) : ℤ :=
  ((w.take j).map fun k : ℕ ↦ (k : ℤ) - 1).sum

/-- Copy of BienaymeGaltonWatsonTrees §2.1: the path stays above `-r` before time `|w|` and
equals `-r` at time `|w|`. -/
def IsForestCode (w : List ℕ) (r : ℕ) : Prop :=
  (∀ j < w.length, -(r : ℤ) < lukasiewiczPath w j) ∧ lukasiewiczPath w w.length = -r

/-- 1.1, as in TransferMatrixMethod §4.1: the submonoid `B*` of products of words of `B`. -/
def freeHull (B : Set (List α)) : Set (List α) :=
  {u | ∃ L : List (List α), (∀ b ∈ L, b ∈ B) ∧ L.flatten = u}

/-- 1.2, as in TransferMatrixMethod §4.2: `B` freely generates `B*`, and `B*` has unique circular
factorization. -/
def IsVeryPure (B : Set (List α)) : Prop :=
  InformationTheory.IsUniquelyDecodable B ∧
    ∀ L : List (List α), (∀ b ∈ L, b ∈ B) → ∀ i < L.flatten.length,
      L.flatten.rotate i ∈ freeHull B → ∃ j ≤ L.length, (L.take j).flatten.length = i

/-- Copy of FormalLagrangeInversion §7.1: `C(sn + 1, n)/(sn + 1)`, an exact division. -/
def fussCatalan (s n : ℕ) : ℕ :=
  (s * n + 1).choose n / (s * n + 1)

/-- Copy of SymbolicMethodAndCombinatorialClasses §6.1. -/
def Polygon.IsDiagonal (N : ℕ) (d : Fin N × Fin N) : Prop :=
  d.1.val + 2 ≤ d.2.val ∧ ¬(d.1.val = 0 ∧ d.2.val + 1 = N)

/-- Copy of SymbolicMethodAndCombinatorialClasses §6.1. -/
def Polygon.Crosses {N : ℕ} (d e : Fin N × Fin N) : Prop :=
  (d.1 < e.1 ∧ e.1 < d.2 ∧ d.2 < e.2) ∨ (e.1 < d.1 ∧ d.1 < e.2 ∧ e.2 < d.2)

/-- Copy of SymbolicMethodAndCombinatorialClasses §6.1. -/
def Polygon.IsTriangulation (N : ℕ) (T : Finset (Fin N × Fin N)) : Prop :=
  (∀ d ∈ T, Polygon.IsDiagonal N d) ∧ (∀ d ∈ T, ∀ e ∈ T, ¬Polygon.Crosses d e) ∧
    ∀ d, Polygon.IsDiagonal N d → d ∉ T → ∃ e ∈ T, Polygon.Crosses d e

end Copies

/-! ## Layer 1: forest words and circular decoding -/

section ForestWords

/-- 1.1: the height `h(w) = ∑ (a - 1)` of a word of outdegrees. -/
def wordHeight (w : List ℕ) : ℤ :=
  (w.map fun a : ℕ ↦ (a : ℤ) - 1).sum

/-- 1.1: the tree words: height `-1`, every proper prefix of height `≥ 0`. -/
def treeWords : Set (List ℕ) :=
  {w | wordHeight w = -1 ∧ ∀ j < w.length, 0 ≤ wordHeight (w.take j)}

/-- 1.1: the tree words are the codes of one tree. -/
theorem treeWords_eq : treeWords = {w | IsForestCode w 1} := by
  sorry

/-- 1.1: the products of tree words are the forest codes, the empty word included. -/
theorem mem_freeHull_treeWords_iff {w : List ℕ} :
    w ∈ freeHull treeWords ↔ ∃ k, IsForestCode w k := by
  sorry

/-- 1.1: the number of trees is minus the height. -/
theorem isForestCode_iff {w : List ℕ} {k : ℕ} :
    IsForestCode w k ↔ w ∈ freeHull treeWords ∧ wordHeight w = -k := by
  sorry

/-- 1.1: the prefix characterization (Stanley, EC2, 1st ed. p. 32). -/
theorem mem_freeHull_treeWords_iff_lt {w : List ℕ} :
    w ∈ freeHull treeWords ↔ ∀ j < w.length, wordHeight w < wordHeight (w.take j) := by
  sorry

/-- 1.1: unique decoding: the tree words freely generate their products. -/
theorem isUniquelyDecodable_treeWords : InformationTheory.IsUniquelyDecodable treeWords := by
  sorry

/-- 1.1: the factor boundaries are the first visits of the path to `-1, -2, …`. -/
theorem firstVisit_flatten_take {L : List (List ℕ)} (hL : ∀ b ∈ L, b ∈ treeWords) {i : ℕ}
    (hi : i ≤ L.length) :
    lukasiewiczPath L.flatten (L.take i).flatten.length = -i ∧
      ∀ j < (L.take i).flatten.length, -(i : ℤ) < lukasiewiczPath L.flatten j := by
  sorry

/-- 1.1: `j :: v` is a tree word exactly when `v` is a product of `j` tree words
(Stanley, EC2, 1st ed. p. 34). -/
theorem cons_mem_treeWords_iff {j : ℕ} {v : List ℕ} : j :: v ∈ treeWords ↔ IsForestCode v j := by
  sorry

/-- 1.2: cyclic cuts producing forest words are tree boundaries (Stanley, EC2, Lemma 5.3.6). -/
theorem mem_freeHull_of_append_mem {u v : List ℕ} (huv : u ++ v ∈ freeHull treeWords)
    (hvu : v ++ u ∈ freeHull treeWords) :
    u ∈ freeHull treeWords ∧ v ∈ freeHull treeWords := by
  sorry

/-- 1.2: the products of tree words are very pure. -/
theorem isVeryPure_treeWords : IsVeryPure treeWords := by
  sorry

/-- 1.2: the tree words whose letters are smaller than `M`, as words over `Fin M`. -/
def finTreeWords (M : ℕ) : Set (List (Fin M)) :=
  {w | w.map Fin.val ∈ treeWords}

/-- 1.2: very purity over the finite alphabet `Fin M`, the hypothesis of the counts of
TransferMatrixMethod §§4.3–4.4. -/
theorem isVeryPure_finTreeWords (M : ℕ) : IsVeryPure (finTreeWords M) := by
  sorry

/-- 1.3: a nonempty word has a rotation that is a forest word exactly when its height is
negative (Stanley, EC2, Lemma 5.3.7, for nonempty words). -/
theorem exists_rotate_mem_freeHull_iff {w : List ℕ} (hw : w ≠ []) :
    (∃ i < w.length, w.rotate i ∈ freeHull treeWords) ↔ wordHeight w < 0 := by
  sorry

/-- 1.3: the rotations of the codes of forests of `k ≥ 1` trees are the words of height `-k`. -/
theorem setOf_rotate_isForestCode {k : ℕ} (hk : 1 ≤ k) :
    {w | ∃ u : List ℕ, ∃ i, IsForestCode u k ∧ u.rotate i = w} = {w | wordHeight w = -k} := by
  sorry

end ForestWords

/-! ## Layer 2: plane S-trees and their codings -/

section STrees

variable {α : Type*}

/-- 2.1: the number of leaves. -/
def leafCount (t : TauCeti.PlaneTree α) : ℕ :=
  (PlaneTree.degrees t).count 0

/-- 2.1: a plane `S`-tree: every vertex with children has its number of children in `S`.
Whether `0 ∈ S` is irrelevant. -/
def IsSTree (S : Set ℕ) (t : TauCeti.PlaneTree α) : Prop :=
  ∀ k ∈ PlaneTree.degrees t, k = 0 ∨ k ∈ S

/-- 2.1: the plane `S`-trees with `n` vertices and `m` leaves (Stanley's `T_S(m, n)` counts
them; note the order of the arguments). -/
def sTrees (S : Set ℕ) (n m : ℕ) : Set (TauCeti.PlaneTree Unit) :=
  {t | IsSTree S t ∧ t.size = n ∧ leafCount t = m}

/-- 2.1: finitely many plane trees have `n` vertices. -/
theorem finite_setOf_size_eq (n : ℕ) : {t : TauCeti.PlaneTree Unit | t.size = n}.Finite := by
  sorry

/-- 2.1: the Łukasiewicz words of the `S`-trees with `n` vertices and `m` leaves. -/
def sCodes (S : Set ℕ) (n m : ℕ) : Set (List ℕ) :=
  {w | IsForestCode w 1 ∧ w.length = n ∧ w.count 0 = m ∧ ∀ k ∈ w, k = 0 ∨ k ∈ S}

/-- 2.1, EC2 Proposition 6.2.1 (i): the Łukasiewicz word is a bijection from `S`-trees onto
`S`-codes. -/
theorem bijOn_degrees_sTrees (S : Set ℕ) (n m : ℕ) :
    Set.BijOn PlaneTree.degrees (sTrees S n m) (sCodes S n m) := by
  sorry

/-- 2.2: step sequences: `n - 1` integers, each `-1` or `k - 1` with `k ∈ S`, `m - 1` of them
equal to `-1`, nonnegative partial sums and total `0`. -/
def stepSeqs (S : Set ℕ) (n m : ℕ) : Set (List ℤ) :=
  {l | l.length + 1 = n ∧ (∀ e ∈ l, e = -1 ∨ ∃ k ∈ S, e = (k : ℤ) - 1) ∧
    l.count (-1) + 1 = m ∧ (∀ j ≤ l.length, 0 ≤ (l.take j).sum) ∧ l.sum = 0}

/-- 2.2: the step sequence of a code: drop the last letter, subtract one. -/
def codeToSteps (w : List ℕ) : List ℤ :=
  w.dropLast.map fun k ↦ (k : ℤ) - 1

/-- 2.2, EC2 Proposition 6.2.1 (ii), (iv). -/
theorem bijOn_codeToSteps (S : Set ℕ) (n m : ℕ) :
    Set.BijOn codeToSteps (sCodes S n m) (stepSeqs S n m) := by
  sorry

/-- 2.2: paths from `(0, 0)` to `(m - 1, m - 1)` with `n - 1` steps `(0, 1)` or `(k - 1, 0)`,
`k ∈ S`, `k ≥ 1`, never above the diagonal. -/
def diagPaths (S : Set ℕ) (n m : ℕ) : Set (List (ℕ × ℕ)) :=
  {p | p.length + 1 = n ∧ (∀ s ∈ p, s = (0, 1) ∨ ∃ k ∈ S, 1 ≤ k ∧ s = (k - 1, 0)) ∧
    p.sum.1 + 1 = m ∧ p.sum.2 + 1 = m ∧ ∀ j ≤ p.length, ((p.take j).sum).2 ≤ ((p.take j).sum).1}

/-- 2.2: the step map from codes to paths below the diagonal. -/
def codeToDiagPath (w : List ℕ) : List (ℕ × ℕ) :=
  w.dropLast.map fun k ↦ if k = 0 then (0, 1) else (k - 1, 0)

/-- 2.2, EC2 Proposition 6.2.1 (v). -/
theorem bijOn_codeToDiagPath (S : Set ℕ) (n m : ℕ) :
    Set.BijOn codeToDiagPath (sCodes S n m) (diagPaths S n m) := by
  sorry

/-- 2.3: the three letters of bracketings. -/
inductive Bracket
  | x
  | lp
  | rp
  deriving DecidableEq

/-- 2.3: `S`-bracketings: the letter `x`, and `( W₁ ⋯ W_k )` for `k ∈ S`, `k ≥ 1`. -/
inductive IsSBracketing (S : Set ℕ) : List Bracket → Prop
  | letter : IsSBracketing S [.x]
  | wrap (ws : List (List Bracket)) (hS : ws.length ∈ S) (hpos : 0 < ws.length)
      (h : ∀ w ∈ ws, IsSBracketing S w) : IsSBracketing S (.lp :: ws.flatten ++ [.rp])

mutual
/-- 2.3: the bracketing of a plane tree: `x` at a leaf, parentheses around the bracketings of the
subtrees of the children otherwise. -/
def PlaneTree.bracketing : TauCeti.PlaneTree α → List Bracket
  | .node _ [] => [.x]
  | .node _ (t :: ts) => .lp :: PlaneForest.bracketing (t :: ts) ++ [.rp]
/-- 2.3: the concatenated bracketings of a forest. -/
def PlaneForest.bracketing : List (TauCeti.PlaneTree α) → List Bracket
  | [] => []
  | t :: ts => PlaneTree.bracketing t ++ PlaneForest.bracketing ts
end

/-- 2.3: unique readability of concatenations of `S`-bracketings. -/
theorem eq_of_flatten_eq_of_isSBracketing (S : Set ℕ) {ws ws' : List (List Bracket)}
    (h : ∀ w ∈ ws, IsSBracketing S w) (h' : ∀ w ∈ ws', IsSBracketing S w)
    (heq : ws.flatten = ws'.flatten) : ws = ws' := by
  sorry

/-- 2.3, EC2 Proposition 6.2.1 (iii): bracketing is a bijection from the `S`-trees with `n`
vertices and `m` leaves onto the `S`-bracketings with `m` letters `x` and `n - m` opening
parentheses, the count written without subtraction. -/
theorem bijOn_bracketing_sTrees (S : Set ℕ) (n m : ℕ) :
    Set.BijOn PlaneTree.bracketing (sTrees S n m)
      {w | IsSBracketing S w ∧ w.count .x = m ∧ w.count .lp + m = n} := by
  sorry

end STrees

/-! ## Layer 3: tree series and Lagrange inversion -/

section Series

variable (R : Type*) [CommRing R]

/-- 3.1: the plane trees with `n` vertices whose outdegrees all lie in `D`. -/
def degreeTrees (D : Set ℕ) (n : ℕ) : Set (TauCeti.PlaneTree Unit) :=
  {t | t.size = n ∧ ∀ k ∈ PlaneTree.degrees t, k ∈ D}

/-- 3.1: the plane forests of `k` trees with `n` vertices whose outdegrees all lie in `D`. -/
def degreeForests (D : Set ℕ) (k n : ℕ) : Set (List (TauCeti.PlaneTree Unit)) :=
  {f | f.length = k ∧ (PlaneForest.degrees f).length = n ∧ ∀ d ∈ PlaneForest.degrees f, d ∈ D}

/-- 3.1: the indicator series `∑_{j ∈ D} Xʲ`. -/
def degreeSeries (D : Set ℕ) : R⟦X⟧ :=
  PowerSeries.mk fun j ↦ if j ∈ D then 1 else 0

/-- 3.1: the vertex series `T_D = ∑ₙ #(degreeTrees D n) Xⁿ`. -/
def degreeTreeSeries (D : Set ℕ) : R⟦X⟧ :=
  PowerSeries.mk fun n ↦ (Nat.card (degreeTrees D n) : R)

/-- 3.1: `T = X ∑_{j ∈ D} Tʲ`. -/
theorem degreeTreeSeries_eq (D : Set ℕ) :
    degreeTreeSeries R D = PowerSeries.X * (degreeSeries R D).subst (degreeTreeSeries R D) := by
  sorry

/-- 3.1: uniqueness among series without constant term. -/
theorem eq_degreeTreeSeries (D : Set ℕ) {f : R⟦X⟧} (h0 : PowerSeries.constantCoeff f = 0)
    (h : f = PowerSeries.X * (degreeSeries R D).subst f) : f = degreeTreeSeries R D := by
  sorry

/-- 3.1: the powers of the vertex series count forests. -/
theorem coeff_pow_degreeTreeSeries (D : Set ℕ) (k n : ℕ) :
    PowerSeries.coeff n (degreeTreeSeries R D ^ k) = (Nat.card (degreeForests D k n) : R) := by
  sorry

/-- 3.1: the Lagrange count: `n · #forests = k · #{words of length n in D with sum n - k}`. -/
theorem mul_card_degreeForests (D : Set ℕ) (k n : ℕ) :
    n * Nat.card (degreeForests D k n) =
      k * Nat.card {w : Fin n → ℕ // (∀ i, w i ∈ D) ∧ ∑ i, w i + k = n} := by
  sorry

/-- 3.2: the bivariate series `∑ T_S(m, n) tᵐ xⁿ`, `t` the polynomial variable. -/
def sTreeSeries (S : Set ℕ) : PowerSeries R[X] :=
  PowerSeries.mk fun n ↦
    ∑ m ∈ Finset.range (n + 1), (Nat.card (sTrees S n m) : R[X]) * Polynomial.X ^ m

/-- 3.2: `P_S(y) = ∑_{k ∈ S, k ≥ 1} yᵏ`. -/
def stepPowerSeries (S : Set ℕ) : R⟦X⟧ :=
  PowerSeries.mk fun k ↦ if k ∈ S ∧ k ≠ 0 then 1 else 0

/-- 3.2, EC2 Proposition 6.2.4, (6.15): `u = t x + x P_S(u)`. -/
theorem sTreeSeries_eq (S : Set ℕ) :
    sTreeSeries R S = PowerSeries.X * (PowerSeries.C Polynomial.X +
      (stepPowerSeries R[X] S).subst (sTreeSeries R S)) := by
  sorry

/-- 3.2: uniqueness of `u` among series without constant term. -/
theorem eq_sTreeSeries (S : Set ℕ) {f : PowerSeries R[X]} (h0 : PowerSeries.constantCoeff f = 0)
    (h : f = PowerSeries.X * (PowerSeries.C Polynomial.X + (stepPowerSeries R[X] S).subst f)) :
    f = sTreeSeries R S := by
  sorry

/-- 3.2: the Lagrange count by vertices and leaves. -/
theorem mul_card_sTrees (S : Set ℕ) (n m : ℕ) :
    n * Nat.card (sTrees S n m) =
      Nat.card {w : Fin n → ℕ // (∀ i, w i = 0 ∨ w i ∈ S) ∧
        (Finset.univ.filter fun i ↦ w i = 0).card = m ∧ ∑ i, w i + 1 = n} := by
  sorry

/-- 3.2: for `S ⊆ {2, 3, …}`, the series `∑ₘ #{S-trees with m leaves} tᵐ`. -/
def sTreeLeafSeries (S : Set ℕ) : R⟦X⟧ :=
  PowerSeries.mk fun m ↦
    (Nat.card {t : TauCeti.PlaneTree Unit // IsSTree S t ∧ leafCount t = m} : R)

/-- 3.2: `v = t + P_S(v)` for `S ⊆ {2, 3, …}`. -/
theorem sTreeLeafSeries_eq (S : Set ℕ) (hS : ∀ k ∈ S, 2 ≤ k) :
    sTreeLeafSeries R S = PowerSeries.X + (stepPowerSeries R S).subst (sTreeLeafSeries R S) := by
  sorry

/-- 3.2: uniqueness of `v` among series without constant term. -/
theorem eq_sTreeLeafSeries (S : Set ℕ) (hS : ∀ k ∈ S, 2 ≤ k) {f : R⟦X⟧}
    (h0 : PowerSeries.constantCoeff f = 0)
    (h : f = PowerSeries.X + (stepPowerSeries R S).subst f) : f = sTreeLeafSeries R S := by
  sorry

/-- 3.3, EC2 Proposition 6.2.2: `k`-ary trees with `j` internal vertices. -/
theorem card_sTrees_singleton {k : ℕ} (hk : 1 ≤ k) (j : ℕ) :
    Nat.card (sTrees {k} (k * j + 1) ((k - 1) * j + 1)) = fussCatalan k j := by
  sorry

/-- 3.3, EC2 Proposition 6.2.2: no other numbers of vertices and leaves occur. -/
theorem exists_of_sTrees_singleton_nonempty {k : ℕ} (hk : 1 ≤ k) {n m : ℕ}
    (h : (sTrees {k} n m).Nonempty) : ∃ j, n = k * j + 1 ∧ m + j = n := by
  sorry

end Series

/-! ## Layer 4: binary trees, triangulations and dissections -/

section Dissections

/-- 4.1: a binary tree of Mathlib as a plane tree: `nil` is a leaf, `node _ l r` a root with
the two children `l`, `r`. -/
def binaryToPlaneTree {α : Type*} : BinaryTree α → TauCeti.PlaneTree Unit
  | .nil => .node () []
  | .node _ l r => .node () [binaryToPlaneTree l, binaryToPlaneTree r]

/-- 4.1: binary trees with `n` internal nodes are the `{2}`-trees with `2n + 1` vertices and
`n + 1` leaves. -/
theorem bijOn_binaryToPlaneTree (n : ℕ) :
    Set.BijOn binaryToPlaneTree {t : BinaryTree Unit | t.numNodes = n}
      (sTrees {2} (2 * n + 1) (n + 1)) := by
  sorry

/-- 4.2: a dissection: a set of pairwise noncrossing diagonals. -/
def Polygon.IsDissection (N : ℕ) (D : Finset (Fin N × Fin N)) : Prop :=
  (∀ d ∈ D, Polygon.IsDiagonal N d) ∧ ∀ d ∈ D, ∀ e ∈ D, ¬Polygon.Crosses d e

/-- 4.2: the sides `(i, i + 1)` of the polygon. -/
def Polygon.IsSide (N : ℕ) (c : Fin N × Fin N) : Prop :=
  c.1.val + 1 = c.2.val

/-- 4.2: the root side `(0, N - 1)`. -/
def Polygon.IsRootSide (N : ℕ) (c : Fin N × Fin N) : Prop :=
  c.1.val = 0 ∧ c.2.val + 1 = N

/-- 4.2: the vertices of the region of `D` directly below the chord `c = (a, b)`: those
`v ∈ [a, b]` that no chord `d ≠ c` of `D` spanning a subinterval of `[a, b]` separates from `c`. -/
def Polygon.regionVertices {N : ℕ} (D : Finset (Fin N × Fin N)) (c : Fin N × Fin N) :
    Finset (Fin N) :=
  Finset.univ.filter fun v ↦ v ∈ Set.Icc c.1 c.2 ∧
    ∀ d ∈ D, d ≠ c → c.1 ≤ d.1 → d.2 ≤ c.2 → v ∉ Set.Ioo d.1 d.2

/-- 4.2: an `S`-dissection with digons: `D` a dissection whose regions all have `k + 1` sides
with `k ∈ S`, and `μ c` further copies of the chord `c` (a diagonal of `D`, a side or the root
side) drawn beside it, each bounding a two-sided region, allowed only when `1 ∈ S`. -/
def Polygon.IsSDissection (S : Set ℕ) (N : ℕ) (D : Finset (Fin N × Fin N))
    (μ : Fin N × Fin N →₀ ℕ) : Prop :=
  Polygon.IsDissection N D ∧
    (∀ c ∈ μ.support, c ∈ D ∨ Polygon.IsSide N c ∨ Polygon.IsRootSide N c) ∧
    (∀ c, c ∈ D ∨ Polygon.IsRootSide N c → ∃ k ∈ S, (Polygon.regionVertices D c).card = k + 1) ∧
    (μ ≠ 0 → 1 ∈ S)

/-- 4.2: the number of regions: one below each diagonal of `D`, one below the root side, and one
digon for each extra copy of a chord. -/
def Polygon.regionCount {N : ℕ} (D : Finset (Fin N × Fin N)) (μ : Fin N × Fin N →₀ ℕ) : ℕ :=
  D.card + 1 + μ.sum fun _ j ↦ j

/-- 4.2: the side count `∑_c #(region below c) = N + 2|D|`, the sum over `D` and the root side. -/
theorem sum_card_regionVertices {N : ℕ} (hN : 3 ≤ N) {D : Finset (Fin N × Fin N)}
    (hD : Polygon.IsDissection N D) :
    ∑ c ∈ Finset.univ.filter (fun c ↦ c ∈ D ∨ Polygon.IsRootSide N c),
      (Polygon.regionVertices D c).card = N + 2 * D.card := by
  sorry

/-- 4.2, EC2 Proposition 6.2.1 (vi): `S`-dissections of the `(m + 1)`-gon into `r` regions and
`S`-trees with `m` leaves and `r` internal vertices. -/
theorem card_sDissections (S : Set ℕ) {m : ℕ} (hm : 2 ≤ m) (r : ℕ) :
    Nat.card {p : Finset (Fin (m + 1) × Fin (m + 1)) × (Fin (m + 1) × Fin (m + 1) →₀ ℕ) //
        Polygon.IsSDissection S (m + 1) p.1 p.2 ∧ Polygon.regionCount p.1 p.2 = r} =
      Nat.card (sTrees S (m + r) m) := by
  sorry

/-- 4.3: a triangulation is a dissection into triangles. -/
theorem isTriangulation_iff_isSDissection {N : ℕ} (hN : 3 ≤ N) (D : Finset (Fin N × Fin N)) :
    Polygon.IsTriangulation N D ↔ Polygon.IsSDissection {2} N D 0 := by
  sorry

/-- 4.3: triangulations of the `(n + 2)`-gon and binary trees with `n` internal nodes. -/
theorem nonempty_equiv_triangulation_binaryTree (n : ℕ) :
    Nonempty ({T : Finset (Fin (n + 2) × Fin (n + 2)) // Polygon.IsTriangulation (n + 2) T} ≃
      {t : BinaryTree Unit // t.numNodes = n}) := by
  sorry

/-- 4.4: the convex `(n + 3)`-gon has `smallSchroder (n + 2)` dissections. -/
theorem card_dissections (n : ℕ) :
    Nat.card {D // Polygon.IsDissection (n + 3) D} = Nat.smallSchroder (n + 2) := by
  sorry

end Dissections

end TauCetiRoadmap.PlaneTreesAndDissections
