module

public import Mathlib

/-!
# Deletion-correcting codes: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`, which numbers the milestones as Layer `n.m`. The declarations below state the
headline theorems against the pinned APIs, so that contributors and reviewers converge on names
and signatures. `sorry` marks goals, not results.

Design choices made explicit here:

* a word over an alphabet `α` is a `List α`; the words of length `n` over a finite alphabet are
  the finite set `words n`, the image of `List.ofFn`;
* `deletionBall s x` is the set of subsequences of `x` of length `|x| - s` (empty when `s > |x|`),
  and `insertionBall s x` the set of words of length `|x| + s` containing `x` as a subsequence;
* a code is a set of words; it corrects `s` deletions when the deletion balls of distinct
  codewords are disjoint;
* binary words are `List Bool`, with `Bool.toNat` reading `false, true` as `0, 1`; congruences
  are `Nat.ModEq`, so `a` ranges over all of `ℕ`;
* `expTwoPiI` and `ramanujanSum` are copied verbatim from CircleMethodThreePrimes §§0.1–0.2.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.DeletionCorrectingCodes

/-! ## Layer 1: deletion and insertion balls -/

section Layer1

variable {α : Type*}

/-- **1.0** The number of runs (maximal blocks of equal consecutive letters) of a word. -/
def runs [DecidableEq α] (x : List α) : ℕ :=
  (x.destutter (· ≠ ·)).length

/-- **1.0** The words of length `n` over a finite alphabet. -/
def words [Fintype α] [DecidableEq α] (n : ℕ) : Finset (List α) :=
  Finset.univ.image (List.ofFn : (Fin n → α) → List α)

/-- **1.0** The `s`-deletion ball: the words obtained from `x` by deleting `s` letters. -/
def deletionBall [DecidableEq α] (s : ℕ) (x : List α) : Finset (List α) :=
  x.sublists.toFinset.filter (fun y => y.length + s = x.length)

/-- **1.0** The `s`-insertion ball: the words obtained from `x` by inserting `s` letters. -/
def insertionBall [Fintype α] [DecidableEq α] (s : ℕ) (x : List α) : Finset (List α) :=
  (words (x.length + s)).filter (fun y => x.Sublist y)

/-- **1.0** A code corrects `s` deletions when distinct codewords have disjoint deletion balls. -/
def IsDeletionCorrecting [DecidableEq α] (s : ℕ) (C : Set (List α)) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, x ≠ y → Disjoint (deletionBall s x) (deletionBall s y)

/-- **1.0** A code corrects `s` insertions when distinct codewords have disjoint insertion balls. -/
def IsInsertionCorrecting [Fintype α] [DecidableEq α] (s : ℕ) (C : Set (List α)) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, x ≠ y → Disjoint (insertionBall s x) (insertionBall s y)

/-- **1.1** One deletion: the deletion ball of radius one has as many words as `x` has runs. -/
theorem card_deletionBall_one [DecidableEq α] (x : List α) :
    (deletionBall 1 x).card = runs x := by
  sorry

/-- **1.2** The run bound: at most `C(r + s - 1, s)` words arise from `s` deletions. -/
theorem card_deletionBall_le [DecidableEq α] (s : ℕ) (x : List α) :
    (deletionBall s x).card ≤ (runs x + s - 1).choose s := by
  sorry

/-- **1.3** The largest deletion ball of a binary word of length `n > k` has
`∑_{i ≤ k} C(n - k, i)` words, attained by the alternating word `0101…`. -/
theorem isGreatest_card_deletionBall {n k : ℕ} (hk : k < n) :
    IsGreatest ((fun u : List Bool => (deletionBall k u).card) '' {u | u.length = n})
        (∑ i ∈ Finset.range (k + 1), (n - k).choose i) ∧
      (deletionBall k (List.ofFn fun i : Fin n => decide (i.val % 2 = 1))).card =
        ∑ i ∈ Finset.range (k + 1), (n - k).choose i := by
  sorry

/-- **1.4** The insertion ball has `∑_{i ≤ s} C(n + s, i) (q - 1)^i` words, whatever `x`. -/
theorem card_insertionBall [Fintype α] [DecidableEq α] [Nonempty α] (s : ℕ) (x : List α) :
    (insertionBall s x).card =
      ∑ i ∈ Finset.range (s + 1), (x.length + s).choose i * (Fintype.card α - 1) ^ i := by
  sorry

/-- **1.5** Levenshtein: a code of words of length `n` corrects `s ≤ n` deletions exactly when it
corrects `s` insertions. -/
theorem isDeletionCorrecting_iff_isInsertionCorrecting [Fintype α] [DecidableEq α]
    {n s : ℕ} (hs : s ≤ n) {C : Set (List α)} (hC : ∀ x ∈ C, x.length = n) :
    IsDeletionCorrecting s C ↔ IsInsertionCorrecting s C := by
  sorry

end Layer1

/-! ## Layer 2: Varshamov–Tenengolts codes -/

section Layer2

/-- **2.0** The Varshamov–Tenengolts checksum `∑_i i x_i` of a binary word, positions from `1`. -/
def vtSyndrome (x : List Bool) : ℕ :=
  ∑ i : Fin x.length, (i.val + 1) * (x.get i).toNat

/-- **2.0** The Varshamov–Tenengolts code `VT_a(n)`: binary words of length `n` whose checksum is
`a` modulo `n + 1`. -/
def vtCode (n a : ℕ) : Finset (List Bool) :=
  (words n).filter (fun x => vtSyndrome x ≡ a [MOD n + 1])

/-- **2.0** The additive character `e(α) = exp(2πiα)` (copied verbatim from
CircleMethodThreePrimes 0.1). -/
def expTwoPiI (α : ℝ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I * α)

/-- **2.0** The Ramanujan sum `c_q(n) = ∑_{0 ≤ b < q, gcd(b, q) = 1} e(bn/q)` (copied verbatim
from CircleMethodThreePrimes 0.2). -/
def ramanujanSum (q : ℕ) (n : ℤ) : ℂ :=
  ∑ b ∈ (Finset.range q).filter (fun b => Nat.Coprime b q), expTwoPiI ((b : ℝ) * n / q)

/-- **2.1** Levenshtein: every `VT_a(n)` is a perfect single-deletion-correcting code; each
binary word of length `n - 1` arises by one deletion from exactly one codeword. -/
theorem vtCode_perfect (n a : ℕ) (y : List Bool) (hy : y.length + 1 = n) :
    ∃! x, x ∈ vtCode n a ∧ y ∈ deletionBall 1 x := by
  sorry

/-- **2.2** The size of `VT_a(n)`:
`2(n + 1) |VT_a(n)| = ∑_{d ∣ n + 1, d odd} c_d(a) 2^{(n + 1)/d}`. -/
theorem card_vtCode (n a : ℕ) :
    ((2 * (n + 1) * (vtCode n a).card : ℕ) : ℂ) =
      ∑ d ∈ (n + 1).divisors.filter Odd, ramanujanSum d (a : ℤ) * 2 ^ ((n + 1) / d) := by
  sorry

/-- **2.3** Varshamov: `VT_0(n)` is the largest of the codes `VT_a(n)`, so
`2^n ≤ (n + 1) |VT_0(n)|`. -/
theorem card_vtCode_le_card_vtCode_zero (n a : ℕ) :
    (vtCode n a).card ≤ (vtCode n 0).card ∧ 2 ^ n ≤ (n + 1) * (vtCode n 0).card := by
  sorry

/-- **2.4** Kulkarni–Kiyavash: a single-deletion-correcting code of words of length `n ≥ 2` over an
alphabet of `q ≥ 2` letters has `(q - 1)(n - 1) |C| ≤ q^n - q`. -/
theorem card_mul_le_of_isDeletionCorrecting {α : Type*} [Fintype α] [DecidableEq α] {n : ℕ}
    (hq : 2 ≤ Fintype.card α) (hn : 2 ≤ n) (C : Finset (List α))
    (hC : ∀ x ∈ C, x.length = n) (hcorr : IsDeletionCorrecting 1 (C : Set (List α))) :
    (Fintype.card α - 1) * (n - 1) * C.card ≤ Fintype.card α ^ n - Fintype.card α := by
  sorry

end Layer2

/-! ## Layer 3: Tenengolts' codes over `q` letters -/

section Layer3

/-- **3.0** The ascent word of `x`: its `i`-th letter is `true` when `x_i ≤ x_{i+1}`. -/
def ascents {α : Type*} [LinearOrder α] (x : List α) : List Bool :=
  List.zipWith (fun u v => decide (u ≤ v)) x x.tail

/-- **3.0** Tenengolts' code over `Fin q`: words of length `n` whose ascent word has checksum `a`
modulo `n` and whose letters sum to `b` modulo `q`. -/
def tenengoltsCode (q n a b : ℕ) : Finset (List (Fin q)) :=
  (words n).filter (fun x =>
    vtSyndrome (ascents x) ≡ a [MOD n] ∧ (x.map Fin.val).sum ≡ b [MOD q])

/-- **3.1** Tenengolts: the code corrects one deletion. -/
theorem isDeletionCorrecting_tenengoltsCode (q n a b : ℕ) :
    IsDeletionCorrecting 1 (tenengoltsCode q n a b : Set (List (Fin q))) := by
  sorry

end Layer3

end TauCetiRoadmap.DeletionCorrectingCodes
