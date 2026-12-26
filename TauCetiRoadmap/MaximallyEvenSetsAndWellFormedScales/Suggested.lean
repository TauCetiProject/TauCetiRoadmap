import Mathlib
import TauCeti.Combinatorics.Words.Lyndon.Basic
import TauCeti.Dynamics.Rotation.ThreeGap.ContFract

/-!
# Maximally even sets and well-formed scales: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need, each with a real body. Every headline theorem of the README is statable at
the pins and is stated here. The two-gap theorem 4.2 is a consequence of Tau Ceti and not a target:
it is proved here in full, through five private steps.

A subset of `ZMod c` is listed from its smallest residue upwards and continued periodically,
`noteSeq A (i + |A|) = noteSeq A i + c`; its step word is the sequence of differences. The
definitions `lowerMechanical` and `IsBalanced` are copied verbatim from
SturmianWordsAndThreeDistances 1.1 and 4.1, and `complexity` from SubspaceTheorem 7.3. Lyndon words
are Tau Ceti's `List.IsLyndon`; the points and gaps of a rotation are Tau Ceti's
`TauCeti.Rotation.orbitFract` and `TauCeti.Rotation.gaps`, and the convergent denominators are Tau
Ceti's `Real.convDen`.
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
The route ends with Tau Ceti's `List.isLyndon_iff_lt_rotate`. -/
theorem isLyndon_christoffel {p : ℤ} {q : ℕ} (hq : 0 < q) (hpq : IsCoprime p (q : ℤ)) :
    List.IsLyndon ((List.range q).map (lowerMechanical ((p : ℝ) / q) 0)) := by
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

section TwoGap

open TauCeti.Rotation

variable {α : ℝ} {N : ℕ}

/-- 4.2, step 1: for irrational `α` and `N ≥ 2`, two gap lengths exactly when `r⁺ + r⁻ = N`. -/
private theorem card_toFinset_gaps_eq_two_iff_add (hα : Irrational α) (hN : 2 ≤ N) :
    (gaps α N).toFinset.card = 2 ↔ returnPos α N + returnNeg α N = N := by
  have hc := card_orbitFract_of_irrational hα N
  have h1 := returnPos_lt α (N := N) (by omega)
  have h2 := returnNeg_lt α (N := N) (by omega)
  have h3 := le_returnPos_add_returnNeg (α := α) (N := N) (by omega)
  have hp := etaPos_pos (α := α) (N := N) (by omega)
  have hn := etaNeg_pos α N
  have hne := etaPos_ne_etaNeg hα N
  rw [hc] at h3
  rw [gaps_eq_replicate_add (by omega), hc, Multiset.toFinset_add, Multiset.toFinset_add,
    Multiset.toFinset_replicate, Multiset.toFinset_replicate, Multiset.toFinset_replicate,
    ite_eq_right_of_eq_false _ _ (by simp; omega),
    ite_eq_right_of_eq_false _ _ (by simp; omega)]
  split_ifs with h0
  · simp [card_pair hne]; omega
  · have h4 : etaPos α N + etaNeg α N ∉ ({etaPos α N} ∪ {etaNeg α N} : Finset ℝ) := by
      simp only [mem_union, mem_singleton, not_or]; constructor <;> intro h <;> linarith
    rw [card_union_of_disjoint (disjoint_singleton_right.2 h4), union_comm, card_singleton,
      ← insert_eq, card_pair hne.symm]
    omega

/-- 4.2, step 2: for irrational `α` and `2 ≤ N ≤ q₁`, the return indices add up to `N`. -/
private theorem returnPos_add_returnNeg_of_le_convDen_one (hα : Irrational α) (h2 : 2 ≤ N)
    (hN : N ≤ α.convDen 1) : returnPos α N + returnNeg α N = N := by
  have h := Real.not_terminatedAt_of_convDen_lt (n := 0) (ξ := α)
    (by rw [Real.convDen_zero, zero_add]; omega)
  have hf := Real.abs_convErr_pos h
  have hq := Real.abs_convErr_mul_convDen_succ_add_abs_convErr_succ_mul_convDen h
  rw [Real.convErr_zero, abs_of_nonneg (Int.fract_nonneg α)] at hf hq
  have hf1 : Int.fract α * α.convDen 1 ≤ 1 := by
    nlinarith [abs_nonneg (α.convErr 1), Real.cast_convDen_pos α 0]
  have hpt : ∀ n < N, Int.fract (n * α) = n * Int.fract α := fun n hn => by
    refine Int.fract_eq_iff.2 ⟨by positivity, ?_, n * ⌊α⌋, ?_⟩
    · have : (n : ℝ) + 1 ≤ α.convDen 1 := by exact_mod_cast (show n + 1 ≤ α.convDen 1 by omega)
      nlinarith
    · push_cast
      rw [← mul_sub, Int.self_sub_fract]
  have hpos := etaPos_eq_of_forall_le (α := α) (N := N) (n₀ := 1) (by omega) (by simp)
    hf.ne' fun n hn hnN => by
      rw [hpt n hnN]
      have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      nlinarith
  have hr : returnPos α N = 1 :=
    ((eq_returnPos_iff (by rw [card_orbitFract_of_irrational hα]; omega)).2
      (by simpa using hpos.symm)).symm
  have := returnNeg_lt α (N := N) (by omega)
  have := le_returnPos_add_returnNeg (α := α) (N := N)
    (by rw [card_orbitFract_of_irrational hα]; omega)
  rw [card_orbitFract_of_irrational hα] at this
  omega

/-- 4.2, step 3: for `qₖ₊₁ < N ≤ qₖ₊₂`, the return indices add up to `qₖ + (m + 1) qₖ₊₁`. -/
private theorem returnPos_add_returnNeg_of_convDen_lt {k : ℕ} (hk : α.convDen (k + 1) < N)
    (hN : N ≤ α.convDen (k + 2)) :
    returnPos α N + returnNeg α N = α.convDen k +
      ((N - 1 - α.convDen k) / α.convDen (k + 1) + 1) * α.convDen (k + 1) := by
  rcases k.even_or_odd with he | ho
  · rw [returnPos_eq_convDen_add_mul_of_even hk hN he, returnNeg_eq_convDen_succ_of_even hk hN he]
    ring
  · rw [returnPos_eq_convDen_succ_of_odd hk hN ho, returnNeg_eq_convDen_add_mul_of_odd hk hN ho]
    ring

/-- 4.2, step 4: for `P ≤ Q < N`, `N = P + (⌊(N − 1 − P)/Q⌋ + 1) Q` iff `N ≡ P (mod Q)`. -/
private theorem add_succ_div_mul_eq_iff_mod_eq {P Q N : ℕ} (hPQ : P ≤ Q) (hQ : Q < N)
    (hQ0 : 0 < Q) : P + ((N - 1 - P) / Q + 1) * Q = N ↔ N % Q = P % Q := by
  constructor
  · intro h; rw [← h, Nat.add_mul_mod_self_right]
  · intro h
    obtain ⟨j, hj⟩ : Q ∣ N - P := (Nat.modEq_iff_dvd' (by omega)).1 h.symm
    obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by rcases j with _ | j <;> simp_all; omega⟩
    have hj' : N - P = i * Q + Q := by rw [hj]; ring
    have hm : (N - 1 - P) / Q = i :=
      Nat.div_eq_of_lt_le (by omega) (by rw [add_one_mul]; omega)
    rw [hm, add_one_mul]
    omega

/-- 4.2, step 5: for irrational `α` and `N ≥ 2` there is `k` with `qₖ < N ≤ qₖ₊₁`. -/
private theorem exists_convDen_lt_and_le_convDen_succ (hα : Irrational α) (hN : 2 ≤ N) :
    ∃ k, α.convDen k < N ∧ N ≤ α.convDen (k + 1) := by
  have hex : ∃ n, N ≤ α.convDen (n + 1) :=
    ⟨N, (Real.strictMono_convDen_succ hα).le_apply.trans' (by omega)⟩
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
  rcases h : Nat.find hex with _ | k
  · rw [Real.convDen_zero]; omega
  · exact not_le.1 (Nat.find_min hex (by omega))

/-- 4.2 **Two step sizes exactly at the semiconvergent denominators** (Carey–Clampitt). For
irrational `α`, the `N` points `{k α}`, `0 ≤ k < N`, cut the circle into arcs of exactly two
lengths if and only if, for some `k`, `qₖ < N ≤ qₖ₊₁` and `N ≡ qₖ₋₁ (mod qₖ)`, that is, `N ≥ 2`
is a denominator `qₖ₋₁ + j qₖ` (`1 ≤ j ≤ aₖ₊₁`) of a convergent or semiconvergent of `α` (with
`q₋₁ = 0`; at `k = 0` the congruence modulo `q₀ = 1` is no condition). A consequence of Tau Ceti,
proved here. -/
theorem card_toFinset_gaps_eq_two_iff (hα : Irrational α) (N : ℕ) :
    (TauCeti.Rotation.gaps α N).toFinset.card = 2 ↔
      ∃ k : ℕ, α.convDen k < N ∧ N ≤ α.convDen (k + 1) ∧
        N % α.convDen k = α.convDen (k - 1) % α.convDen k := by
  rcases lt_or_ge N 2 with hN | hN
  · interval_cases N
    · simp [gaps_zero]
    · simp only [gaps_one, Multiset.toFinset_singleton, card_singleton, OfNat.one_ne_ofNat,
        false_iff, not_exists, not_and]
      intro k hk; have := Real.convDen_pos α k; omega
  rw [card_toFinset_gaps_eq_two_iff_add hα hN]
  constructor
  · intro h
    obtain ⟨k, hk1, hk2⟩ := exists_convDen_lt_and_le_convDen_succ hα hN
    refine ⟨k, hk1, hk2, ?_⟩
    rcases k with _ | k
    · simp [Real.convDen_zero, Nat.mod_one]
    · rw [returnPos_add_returnNeg_of_convDen_lt hk1 hk2] at h
      simpa using (add_succ_div_mul_eq_iff_mod_eq (Real.monotone_convDen α k.le_succ) hk1
        (Real.convDen_pos α _)).1 h
  · rintro ⟨k, hk1, hk2, hmod⟩
    rcases k with _ | k
    · exact returnPos_add_returnNeg_of_le_convDen_one hα hN hk2
    · rw [returnPos_add_returnNeg_of_convDen_lt hk1 hk2]
      exact (add_succ_div_mul_eq_iff_mod_eq (Real.monotone_convDen α k.le_succ) hk1
        (Real.convDen_pos α _)).2 (by simpa using hmod)

end TwoGap

end TauCetiRoadmap.MaximallyEvenSetsAndWellFormedScales

end
