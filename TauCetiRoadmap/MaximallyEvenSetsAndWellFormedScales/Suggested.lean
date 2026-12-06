import Mathlib

/-!
# Maximally even sets and well-formed scales: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the few definitions
they need, each with a real body. Every headline theorem of the README is statable at the pins and
is stated here.

A subset of `ZMod c` is listed from its smallest residue upwards and continued periodically,
`noteSeq A (i + |A|) = noteSeq A i + c`; its step word is the sequence of differences. The
definitions `lowerMechanical` and `IsBalanced` are copied verbatim from SturmianWordsAndThreeDistances
1.1 and 4.1, `complexity` from SubspaceTheorem 7.3, `IsLyndon` from CombinatoricsOfWords 2.1, and
`orbitFract`, `gaps` and `convDen` from Equidistribution 4.1 and 3.1.
-/

noncomputable section

namespace TauCetiRoadmap.MaximallyEvenSetsAndWellFormedScales

open Finset

/-! ## Layer 1: maximally even sets -/

section Sets

variable {c : ℕ}

/-- 1.1 The elements of `A ⊆ ZMod c`, listed from the smallest residue upwards and continued
periodically: for `i = q |A| + r` with `r < |A|`, the `r`-th smallest residue of `A` (as an
integer in `[0, c)`) plus `q c`. It is `0` for the empty set. -/
def noteSeq (A : Finset (ZMod c)) (i : ℕ) : ℤ :=
  (((A.image ZMod.val).sort (· ≤ ·)).getD (i % A.card) 0 : ℤ) + ((i / A.card : ℕ) : ℤ) * c

/-- 1.1 The step word of `A`: the differences of consecutive elements of `noteSeq A`. -/
def stepWord (A : Finset (ZMod c)) (i : ℕ) : ℤ :=
  noteSeq A (i + 1) - noteSeq A i

/-- 1.1 Clough–Douthett maximal evenness: for every position `i` and every generic span `ℓ`, the
specific span `noteSeq A (i + ℓ) − noteSeq A i` is `⌊ℓ c / |A|⌋` or `⌈ℓ c / |A|⌉`. -/
def IsMaximallyEven (A : Finset (ZMod c)) : Prop :=
  ∀ i ℓ : ℕ,
    noteSeq A (i + ℓ) - noteSeq A i = ⌊((ℓ * c : ℕ) : ℚ) / A.card⌋ ∨
      noteSeq A (i + ℓ) - noteSeq A i = ⌈((ℓ * c : ℕ) : ℚ) / A.card⌉

/-- 1.1 The Clough–Douthett set `J(c, d, m) = {⌊(c k + m) / d⌋ : 0 ≤ k < d}`, reduced mod `c`. -/
def jSet (c d : ℕ) (m : ℤ) : Finset (ZMod c) :=
  (range d).image fun k : ℕ => ((⌊(((c * k : ℕ) : ℤ) + m : ℚ) / d⌋ : ℤ) : ZMod c)

variable [NeZero c]

/-- 1.2 **The J-representation** (Clough–Douthett). A subset of `ZMod c` is maximally even if and
only if it is a set `J(c, |A|, m)` for some integer `m`. -/
theorem isMaximallyEven_iff_exists_jSet (A : Finset (ZMod c)) :
    IsMaximallyEven A ↔ ∃ m : ℤ, A = jSet c A.card m := by
  sorry

/-- 1.3 **Uniqueness up to rotation.** Two maximally even subsets of `ZMod c` of the same
cardinality are rotations of each other. -/
theorem exists_eq_image_add_of_isMaximallyEven {A B : Finset (ZMod c)}
    (hA : IsMaximallyEven A) (hB : IsMaximallyEven B) (hAB : A.card = B.card) :
    ∃ r : ZMod c, B = A.image (r + ·) := by
  sorry

/-- 1.3 **The number of maximally even sets.** For `d ≤ c` there are exactly `c / gcd(c, d)`
maximally even `d`-subsets of `ZMod c`. -/
theorem ncard_isMaximallyEven {d : ℕ} (hd : d ≤ c) :
    {A : Finset (ZMod c) | A.card = d ∧ IsMaximallyEven A}.ncard = c / Nat.gcd c d := by
  sorry

end Sets

/-! ## Layer 2: maximally even sets as words -/

section Copied

/-- 2.1 The lower mechanical word of slope `α` and intercept `ρ`:
`n ↦ ⌊(n + 1) α + ρ⌋ − ⌊n α + ρ⌋` (copied verbatim from SturmianWordsAndThreeDistances 1.1). -/
noncomputable def lowerMechanical (α ρ : ℝ) (n : ℕ) : ℤ :=
  ⌊((n : ℝ) + 1) * α + ρ⌋ - ⌊(n : ℝ) * α + ρ⌋

/-- 2.1 A word over `ℤ` is balanced when any two factors of the same length have sums that differ
by at most `1` (copied verbatim from SturmianWordsAndThreeDistances 4.1). -/
def IsBalanced (u : ℕ → ℤ) : Prop :=
  ∀ i j n : ℕ,
    |∑ k ∈ Finset.range n, u (i + k) - ∑ k ∈ Finset.range n, u (j + k)| ≤ 1

/-- 2.4 The number of distinct factors of length `n` (copied verbatim from SubspaceTheorem 7.3). -/
def complexity {α : Type*} (a : ℕ → α) (n : ℕ) : ℕ :=
  Set.ncard (Set.range fun i : ℕ ↦ (List.range n).map fun k ↦ a (i + k))

/-- 2.5 A Lyndon word: a nonempty word strictly smaller than each of its nonempty proper
suffixes (copied verbatim from CombinatoricsOfWords 2.1). -/
def IsLyndon {α : Type*} [LinearOrder α] (w : List α) : Prop :=
  w ≠ [] ∧ ∀ i, 0 < i → i < w.length → w < w.drop i

end Copied

section Words

variable {c : ℕ} [NeZero c]

/-- 2.2 The indicator word of `A ⊆ ZMod c`: the letter at `n` is `1` if the residue of `n` lies in
`A` and `0` otherwise. -/
def indicatorWord (A : Finset (ZMod c)) (n : ℕ) : ℤ :=
  if (n : ZMod c) ∈ A then 1 else 0

/-- 2.1 **Maximally even sets and their step words.** For `A ⊆ ZMod c`, maximal evenness, balance
of the step word, and the step word being a lower mechanical word of slope `c / |A|` are
equivalent. -/
theorem tfae_isMaximallyEven_stepWord (A : Finset (ZMod c)) :
    [IsMaximallyEven A, IsBalanced (stepWord A),
      ∃ ρ : ℝ, stepWord A = lowerMechanical ((c : ℝ) / A.card) ρ].TFAE := by
  sorry

/-- 2.2 **Maximally even sets and their indicator words.** For `A ⊆ ZMod c`, maximal evenness,
balance of the indicator word, and the indicator word being a lower mechanical word of slope
`|A| / c` are equivalent. -/
theorem tfae_isMaximallyEven_indicatorWord (A : Finset (ZMod c)) :
    [IsMaximallyEven A, IsBalanced (indicatorWord A),
      ∃ ρ : ℝ, indicatorWord A = lowerMechanical ((A.card : ℝ) / c) ρ].TFAE := by
  sorry

/-- 2.3 **Complements and nesting** (Clough–Douthett; Amiot). The complement of a maximally even
set is maximally even; and if `1 ≤ |A|` and `2 |A| ≤ c`, the maximally even sets of cardinality
`c − |A|` that contain `A` number exactly `(c − 2 |A|) / gcd(c, |A|) + 1`. -/
theorem isMaximallyEven_compl_and_ncard_superset {A : Finset (ZMod c)} (hA : IsMaximallyEven A) :
    IsMaximallyEven Aᶜ ∧
      (1 ≤ A.card → 2 * A.card ≤ c →
        {B : Finset (ZMod c) | B.card = c - A.card ∧ IsMaximallyEven B ∧ A ⊆ B}.ncard =
          (c - 2 * A.card) / Nat.gcd c A.card + 1) := by
  sorry

/-- 2.4 **Cardinality equals variety** (Clough–Myerson). For a nonempty maximally even `A` with
`d = |A|`, the step word has exactly `min (n + 1) (d / gcd(c, d))` distinct factors of length `n`:
the runs of `n + 1` consecutive notes fall into that many classes under transposition. -/
theorem complexity_stepWord {A : Finset (ZMod c)} (hA : IsMaximallyEven A) (hne : A.Nonempty)
    (n : ℕ) : complexity (stepWord A) n = min (n + 1) (A.card / Nat.gcd c A.card) := by
  sorry

end Words

/-- 2.5 **Christoffel words are Lyndon words.** For coprime integers `p` and `q ≥ 1`, the first
`q` letters of the lower mechanical word of slope `p / q` and intercept `0` form a Lyndon word.
The route ends with `isLyndon_iff_lt_rotate` of CombinatoricsOfWords 2.1. -/
theorem isLyndon_christoffel {p : ℤ} {q : ℕ} (hq : 0 < q) (hpq : IsCoprime p (q : ℤ)) :
    IsLyndon ((List.range q).map (lowerMechanical ((p : ℝ) / q) 0)) := by
  sorry

/-! ## Layer 3: multiplication by the size and the Fourier characterisation -/

section Fourier

variable {c : ℕ} [NeZero c]

/-- 3.1 **Maximally even sets through multiplication by their size** (Clough–Douthett; Amiot).
Write `d = |A|` and `g = gcd(c, d)`. Then `A` is maximally even if and only if it is the set of
all `x` with `d x ∈ {g t, g (t + 1), …, g (t + d / g − 1)}` for some integer `t`: the preimage,
under multiplication by `d`, of `d / g` consecutive points of the subgroup `g ℤ / c ℤ`. For
`g = 1` and `d f = 1` this says that `A` is a translate of `{0, f, 2 f, …, (d − 1) f}`. -/
theorem isMaximallyEven_iff_exists_preimage (A : Finset (ZMod c)) :
    IsMaximallyEven A ↔
      ∃ t : ℤ, A = univ.filter fun x : ZMod c =>
        ∃ s < A.card / Nat.gcd c A.card,
          (A.card : ZMod c) * x = (((Nat.gcd c A.card : ℤ) * (t + s) : ℤ) : ZMod c) := by
  sorry

open ZMod in
/-- 3.2 **Maximal evenness is maximal Fourier modulus** (Quinn; Amiot). Among the subsets of
`ZMod c` of cardinality `d = |A|`, `A` is maximally even if and only if it maximises the modulus
of the discrete Fourier coefficient of its indicator function at the frequency `d`. -/
theorem isMaximallyEven_iff_forall_norm_dft_le (A : Finset (ZMod c)) :
    IsMaximallyEven A ↔
      ∀ B : Finset (ZMod c), B.card = A.card →
        ‖𝓕 ((B : Set (ZMod c)).indicator fun _ => (1 : ℂ)) (A.card : ZMod c)‖ ≤
          ‖𝓕 ((A : Set (ZMod c)).indicator fun _ => (1 : ℂ)) (A.card : ZMod c)‖ := by
  sorry

end Fourier

/-! ## Layer 4: generated scales with an irrational generator -/

section Copied

open Finset

/-- 4.1 The first `N` points of the rotation by `α`, as fractional parts in `[0, 1)` (copied
verbatim from Equidistribution 4.1). -/
noncomputable def orbitFract (α : ℝ) (N : ℕ) : Finset ℝ :=
  (range N).image fun n : ℕ => Int.fract (n * α)

/-- 4.1 The multiset of gaps between consecutive points of `orbitFract α N`, including the
wrap-around gap from the largest point to `1` (copied verbatim from Equidistribution 4.1). -/
noncomputable def gaps (α : ℝ) (N : ℕ) : Multiset ℝ :=
  let s := (orbitFract α N).sort (· ≤ ·)
  ((List.zipWith (· - ·) (s.tail ++ [1]) s : List ℝ) : Multiset ℝ)

/-- 4.1 The natural-number denominator `qₙ` of the `n`-th convergent of a real number (copied
verbatim from Equidistribution 3.1). -/
noncomputable def convDen (ξ : ℝ) (n : ℕ) : ℕ :=
  (Real.convergent ξ n).den

end Copied

/-- 4.2 **Two step sizes exactly at the semiconvergent denominators** (Carey–Clampitt). For
irrational `α`, the `N` points `{k α}`, `0 ≤ k < N`, cut the circle into arcs of exactly two
lengths if and only if, for some `k`, `qₖ < N ≤ qₖ₊₁` and `N ≡ qₖ₋₁ (mod qₖ)`, that is, `N ≥ 2`
is a denominator `qₖ₋₁ + j qₖ` (`1 ≤ j ≤ aₖ₊₁`) of a convergent or semiconvergent of `α` (with
`q₋₁ = 0`; at `k = 0` the congruence modulo `q₀ = 1` is no condition). -/
theorem card_toFinset_gaps_eq_two_iff {α : ℝ} (hα : Irrational α) (N : ℕ) :
    (gaps α N).toFinset.card = 2 ↔
      ∃ k : ℕ, convDen α k < N ∧ N ≤ convDen α (k + 1) ∧
        N % convDen α k = convDen α (k - 1) % convDen α k := by
  sorry

end TauCetiRoadmap.MaximallyEvenSetsAndWellFormedScales

end
