module

public import Mathlib.Algebra.Group.Even
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Tactic.Ring.Basic

/-!
# Squares in arithmetic progressions

The accompanying README.md is the definitive roadmap. This file suggests signatures
for selected milestones. The three proof goals concern the reference progression,
the reduction to a block of twenty-one squares and the exclusion of such a block.
The deductions of the two main results use those goals.

The Strong and Super-Strong Forms of Rudin's Conjecture, Theorems A and B,
https://zenodo.org/records/25376544.
-/

@[expose] public section

namespace TauCetiRoadmap.StrongRudin

/-- The square indices in an initial segment. The start can be any integer. -/
noncomputable def hits (N : ℕ) (q a : ℤ) : Finset ℕ := by
  classical
  exact (Finset.range N).filter fun j : ℕ => IsSquare (q * (j : ℤ) + a)

/-- Number of square terms, including zero when present. -/
noncomputable def count (N : ℕ) (q a : ℤ) : ℕ := (hits N q a).card

@[simp] theorem mem_hits {j N : ℕ} {q a : ℤ} :
    j ∈ hits N q a ↔ j < N ∧ IsSquare (q * (j : ℤ) + a) := by
  classical
  simp [hits]

/-- Index of the (n + 1)-st square in the reference progression, starting at index zero. -/
def position (n : ℕ) : ℕ := (3 * n + 1 + n % 2)^2 / 24

/-- The last term of the reference progression is a square. -/
def Jump (N : ℕ) : Prop := IsSquare (24 * (N : ℤ) - 23)

/-- The positive square multiples of the reference progression. -/
def IsScale (q a : ℤ) : Prop :=
  ∃ b : ℕ, 0 < b ∧ q = 24 * (b : ℤ)^2 ∧ a = (b : ℤ)^2

/-- A translated block in the strict window of the revised paper, §§6–7. -/
structure Window (q a : ℕ) (z : Fin 21 → ℕ) : Prop where
  multiple : 24 ∣ q
  lower : 469153525437627883933080 ≤ q
  upper : q < 2^3089
  positive : 0 < a
  primitive : q.Coprime a
  ordered : StrictMono z
  first : z 0 = 0
  short : ∀ i, 0 < i.val → z i < 73 * i.val
  squares : ∀ i, IsSquare (q * z i + a)
  size : Real.log ((q * z 20 + a : ℕ) : ℝ) < 2274

/-- §0.2. The count crosses n exactly when the position lies in the segment. -/
theorem reference_threshold (N n : ℕ) :
    n < count N 24 1 ↔ position n < N := by
  sorry

/-- §3.3. A failure of sharp rigidity produces a block, possibly in a different
primitive progression after minimizing the number of hits. -/
theorem rigidity_or_window {n N : ℕ} {q a : ℤ} (hn : 4 ≤ n) (hq : 0 < q)
    (hN : N ≤ position n + 1) (hc : n < count N q a) :
    (N = position n + 1 ∧ IsScale q a) ∨ ∃ s A z, Window s A z := by
  sorry

/-- §5.3. Arithmetic exclusions and exhaustive traversal use the same table. -/
theorem no_window {q a : ℕ} {z : Fin 21 → ℕ} (h : Window q a z) : False := by
  sorry

/-- A sharp segment containing n + 1 hits has no slack at either end. -/
theorem rigidity {n N : ℕ} {q a : ℤ} (hn : 4 ≤ n) (hq : 0 < q)
    (hN : N ≤ position n + 1) (hc : n < count N q a) :
    N = position n + 1 ∧ IsScale q a := by
  rcases rigidity_or_window hn hq hN hc with h | ⟨_, _, _, h⟩
  · exact h
  · exact (no_window h).elim

/-- Theorem A. The reference progression attains the largest square count. -/
theorem strong (N : ℕ) (q a : ℤ) (hN : 6 ≤ N) (hq : 0 < q) :
    count N q a ≤ count N 24 1 := by
  let k := count N 24 1
  have hk : 4 ≤ k := (reference_threshold N 3).mpr (by
    rw [show position 3 = 5 by decide]
    omega)
  have hpos : N ≤ position k := le_of_not_gt fun h =>
    (lt_irrefl k) ((reference_threshold N k).mpr h)
  by_contra! h
  have e := (rigidity hk hq (by omega : N ≤ position k + 1) h).1
  omega

theorem count_succ_of_jump {N : ℕ} (h : Jump (N+1)) :
    count (N+1) 24 1 = count N 24 1 + 1 := by
  classical
  have hs : IsSquare (24 * (N : ℤ) + 1) := by
    rw [show 24 * (N : ℤ) + 1 = 24 * ((N + 1 : ℕ) : ℤ) - 23 by omega]
    exact h
  have he : hits (N+1) 24 1 = insert N (hits N 24 1) := by
    ext j
    by_cases hj : j = N
    · simp [hj, hs]
    · simp [hj, le_iff_lt_or_eq]
  unfold count
  rw [he, Finset.card_insert_of_notMem (by simp)]

/-- Theorem B. All maximizers at jumps, before removing a common square. -/
theorem superStrong (N : ℕ) (q a : ℤ) (hN : 8 ≤ N) (hj : Jump N) (hq : 0 < q) :
    count N q a = count N 24 1 ↔ IsScale q a := by
  constructor
  · intro he
    cases N with
    | zero => omega
    | succ M =>
      let k := count M 24 1
      have hk : 4 ≤ k := (reference_threshold M 3).mpr (by
        rw [show position 3 = 5 by decide]
        omega)
      have hpos : M ≤ position k := le_of_not_gt fun h =>
        (lt_irrefl k) ((reference_threshold M k).mpr h)
      have hc : k < count (M+1) q a := by
        rw [he, count_succ_of_jump hj]
        exact Nat.lt_succ_self _
      exact (rigidity hk hq (by omega : M+1 ≤ position k + 1) hc).2
  · rintro ⟨b, _, rfl, rfl⟩
    refine le_antisymm (strong N _ _ (by omega) hq) (Finset.card_le_card ?_)
    intro j h
    obtain ⟨hlt, x, hx⟩ := mem_hits.mp h
    refine mem_hits.mpr ⟨hlt, (b : ℤ) * x, ?_⟩
    calc
      _ = (b : ℤ)^2 * (24 * (j : ℤ) + 1) := by ring
      _ = _ := by rw [hx]; ring

/-- The normalized pair at a jump is unique. -/
theorem unique (N : ℕ) (q a : ℤ) (hN : 8 ≤ N) (hj : Jump N) (hq : 0 < q)
    (hs : Squarefree (Int.gcd a q)) :
    count N q a = count N 24 1 ↔ q = 24 ∧ a = 1 := by
  rw [superStrong N q a hN hj hq]
  constructor
  · rintro ⟨b, _, rfl, rfl⟩
    have d : b*b ∣ Int.gcd ((b : ℤ)^2) (24*(b : ℤ)^2) := by
      rw [Int.gcd_def, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast, pow_two]
      exact Nat.dvd_gcd dvd_rfl (dvd_mul_left _ _)
    simp [Nat.isUnit_iff.mp (hs b d)]
  · rintro ⟨rfl, rfl⟩
    exact ⟨1, by decide, by simp, by simp⟩

end TauCetiRoadmap.StrongRudin
