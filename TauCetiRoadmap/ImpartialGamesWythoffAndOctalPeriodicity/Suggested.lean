import Mathlib

/-!
# Impartial games: Wythoff's game, Nim variants and octal periodicity

Suggested statements for the roadmap `ImpartialGamesWythoffAndOctalPeriodicity`. Section numbers
refer to its README.
-/

namespace TauCetiRoadmap.ImpartialGamesWythoffAndOctalPeriodicity

/-- Conventions. An impartial game on the positions `α`, played under the normal or misère rule:
`Move y x` says that one move leads from `x` to `y`. The game is progressively bounded: some
height function `α → ℕ` drops strictly along every move, so from every position the lengths of
all plays are bounded. -/
structure ImpartialGame (α : Type*) where
  /-- `Move y x`: one move leads from `x` to `y`. -/
  Move : α → α → Prop
  /-- Progressive boundedness, witnessed by a height that drops along every move. -/
  bounded : ∃ h : α → ℕ, ∀ x y, Move y x → h y < h x

namespace ImpartialGame

variable {α : Type*}

/-- Conventions. The Sprague–Grundy function: `grundy x` is the least natural number that is not
the Grundy value of a position reachable from `x` in one move (the mex of the options' values),
defined by well-founded recursion along moves. -/
noncomputable def grundy (G : ImpartialGame α) : α → ℕ :=
  (G.bounded.elim fun h hh =>
      Subrelation.wf (fun {y x} hyx => hh x y hyx) (InvImage.wf h wellFounded_lt) :
      WellFounded G.Move).fix
    fun x ih => sInf {v | ∀ y (hy : G.Move y x), ih y hy ≠ v}

/-- Conventions. Misère play: `IsMisereP x` says that the player to move from `x` loses when
the player who makes the last move loses. Recursively, `x` has at least one move and no move
from `x` leads to such a position. -/
noncomputable def IsMisereP (G : ImpartialGame α) : α → Prop :=
  (G.bounded.elim fun h hh =>
      Subrelation.wf (fun {y x} hyx => hh x y hyx) (InvImage.wf h wellFounded_lt) :
      WellFounded G.Move).fix
    fun x ih => (∃ y, G.Move y x) ∧ ∀ y (hy : G.Move y x), ¬ ih y hy

end ImpartialGame

open ImpartialGame

/-- Conventions. The nim-sum (bitwise exclusive or) of a finite multiset of natural numbers. -/
def nimSum (m : Multiset ℕ) : ℕ :=
  m.foldr (· ^^^ ·) 0

/-- Conventions. The heap game of a rule `R`: a position is a finite multiset of heap sizes, and
a move replaces one heap `n` by two heaps `a`, `b` with `R n a b`, where a heap of size `0`
stands for no heap. The rule only produces smaller heaps, so the height `∑ 3 ^ a` drops along
moves. -/
def heapGame (R : ℕ → ℕ → ℕ → Prop) (hR : ∀ n a b, R n a b → a < n ∧ b < n) :
    ImpartialGame (Multiset ℕ) where
  Move m' m := ∃ n ∈ m, ∃ a b, R n a b ∧ m' = m.erase n + {a, b}
  bounded := by
    refine ⟨fun m => (m.map (3 ^ ·)).sum, ?_⟩
    rintro m m' ⟨n, hn, a, b, hR', rfl⟩
    obtain ⟨ha, hb⟩ := hR n a b hR'
    have hsplit := Multiset.cons_erase hn
    conv_rhs => rw [← hsplit]
    have h1 : 3 ^ a ≤ 3 ^ (n - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 3 ^ b ≤ 3 ^ (n - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h3 : 3 ^ n = 3 * 3 ^ (n - 1) := by
      rw [← pow_succ']; congr 1; omega
    have h4 : 0 < 3 ^ (n - 1) := by positivity
    simp only [Multiset.map_add, Multiset.sum_add, Multiset.map_cons, Multiset.sum_cons,
      Multiset.insert_eq_cons, Multiset.map_singleton, Multiset.sum_singleton]
    omega

/-- Conventions. Nim: a move lowers one heap. -/
def nim : ImpartialGame (Multiset ℕ) :=
  heapGame (fun n a b => a < n ∧ b = 0) fun _ _ _ h => ⟨h.1, h.2 ▸ by omega⟩

/-- Conventions. Lasker's Nim: a move lowers one heap, or splits a heap into two nonempty heaps. -/
def lasker : ImpartialGame (Multiset ℕ) :=
  heapGame (fun n a b => (a < n ∧ b = 0) ∨ (0 < a ∧ 0 < b ∧ a + b = n))
    fun _ _ _ h => by omega

/-- Conventions. The octal game of the code `0.d₁d₂…d_k`, given as the list `[d₁, …, d_k]` of octal
digits. With `j ≤ k` and `d_j = ε₀ + 2 ε₁ + 4 ε₂`, a move removes `j` tokens from one heap:
the whole heap if `ε₀ = 1`, leaving one nonempty heap if `ε₁ = 1`, leaving two nonempty heaps if
`ε₂ = 1`. -/
def octal (d : List (Fin 8)) : ImpartialGame (Multiset ℕ) :=
  heapGame
    (fun n a b => ∃ j, 1 ≤ j ∧ j ≤ d.length ∧ a + b + j = n ∧
      ((a = 0 ∧ b = 0 ∧ (d.getD (j - 1) 0).val.testBit 0) ∨
        (0 < a ∧ b = 0 ∧ (d.getD (j - 1) 0).val.testBit 1) ∨
        (0 < a ∧ 0 < b ∧ (d.getD (j - 1) 0).val.testBit 2)))
    fun _ _ _ ⟨_, hj, _, hsum, _⟩ => by omega

/-- Conventions. Moore's `Nim_k` on heaps indexed by `ι`: a move lowers at least one and at most `k`
heaps. -/
def mooreNim (ι : Type*) [Fintype ι] (k : ℕ) : ImpartialGame (ι → ℕ) where
  Move y x := y ≤ x ∧ y ≠ x ∧ (Finset.univ.filter fun i => y i ≠ x i).card ≤ k
  bounded := ⟨fun x => ∑ i, x i, fun _ _ h =>
    Finset.sum_lt_sum (fun i _ => h.1 i) <|
      let ⟨i, hi⟩ := (Pi.lt_def.mp (lt_of_le_of_ne h.1 h.2.1)).2
      ⟨i, Finset.mem_univ _, hi⟩⟩

/-- Conventions. Wythoff's game on two heaps: a move lowers one heap, or lowers both heaps by the
same positive amount. -/
def wythoff : ImpartialGame (ℕ × ℕ) where
  Move q p := (q.1 < p.1 ∧ q.2 = p.2) ∨ (q.1 = p.1 ∧ q.2 < p.2) ∨
    (q.1 < p.1 ∧ q.2 < p.2 ∧ q.1 + p.2 = q.2 + p.1)
  bounded := ⟨fun p => p.1 + p.2, fun _ _ h => by dsimp only; omega⟩

/-! ## Layer 1: the Grundy function and the Sprague–Grundy theorem for heap games -/

/-- 1.1. The Grundy function is the unique function `f : α → ℕ` with the mex property (no option
of `x` has the value `f x`, and every smaller value is the value of some option), and its zero
set, the set of normal-play P-positions, is the unique set that no move stays inside and that
some move enters from every position outside it. -/
theorem ImpartialGame.grundy_characterization {α : Type*} (G : ImpartialGame α) :
    (∀ f : α → ℕ, f = G.grundy ↔
      ∀ x, (∀ y, G.Move y x → f y ≠ f x) ∧ ∀ v < f x, ∃ y, G.Move y x ∧ f y = v) ∧
    ∀ P : Set α, P = {x | G.grundy x = 0} ↔
      (∀ x ∈ P, ∀ y, G.Move y x → y ∉ P) ∧ ∀ x ∉ P, ∃ y, G.Move y x ∧ y ∈ P := by
  sorry

/-- 1.2. Sprague–Grundy theorem for heap games: the Grundy value of a position is the nim-sum
of the Grundy values of its single heaps. -/
theorem grundy_heapGame (R : ℕ → ℕ → ℕ → Prop) (hR : ∀ n a b, R n a b → a < n ∧ b < n)
    (m : Multiset ℕ) :
    (heapGame R hR).grundy m = nimSum (m.map fun n => (heapGame R hR).grundy {n}) := by
  sorry

/-! ## Layer 2: Nim under misère play, Moore's Nim and Lasker's Nim -/

/-- 2.1. Bouton's theorem for misère Nim: the player to move loses exactly when some heap has at
least two tokens and the nim-sum is zero, or every heap has at most one token and the number of
one-token heaps is odd. -/
theorem nim_isMisereP_iff (m : Multiset ℕ) :
    nim.IsMisereP m ↔
      ((∃ a ∈ m, 2 ≤ a) ∧ nimSum m = 0) ∨ ((∀ a ∈ m, a ≤ 1) ∧ Odd (m.count 1)) := by
  sorry

/-- 2.2. Moore's theorem: a position of `Nim_k` is a P-position exactly when, for every binary
digit, the number of heaps with that digit equal to `1` is divisible by `k + 1`. -/
theorem mooreNim_grundy_eq_zero_iff (ι : Type*) [Fintype ι] (k : ℕ) (x : ι → ℕ) :
    (mooreNim ι k).grundy x = 0 ↔
      ∀ j, k + 1 ∣ (Finset.univ.filter fun i => (x i).testBit j).card := by
  sorry

/-- 2.3. The Grundy values of a single heap in Lasker's Nim. -/
theorem lasker_grundy (k : ℕ) :
    lasker.grundy {4 * k + 1} = 4 * k + 1 ∧ lasker.grundy {4 * k + 2} = 4 * k + 2 ∧
      lasker.grundy {4 * k + 3} = 4 * k + 4 ∧ lasker.grundy {4 * k + 4} = 4 * k + 3 := by
  sorry

/-! ## Layer 3: Wythoff's game -/

/-- 3.1. Wythoff's theorem: the P-positions of Wythoff's game are the pairs
`(⌊n φ⌋, ⌊n φ²⌋)` and `(⌊n φ²⌋, ⌊n φ⌋)`, `n ∈ ℕ`, with `φ` the golden ratio. -/
theorem wythoff_grundy_eq_zero_iff (x y : ℕ) :
    wythoff.grundy (x, y) = 0 ↔ ∃ n : ℕ,
      (x = ⌊(n : ℝ) * Real.goldenRatio⌋₊ ∧ y = ⌊(n : ℝ) * Real.goldenRatio ^ 2⌋₊) ∨
      (x = ⌊(n : ℝ) * Real.goldenRatio ^ 2⌋₊ ∧ y = ⌊(n : ℝ) * Real.goldenRatio⌋₊) := by
  sorry

/-- 3.2. Row bounds for Wythoff's game: `x ≤ G(x, y) + 2y` and `G(x, y) ≤ x + y`. -/
theorem wythoff_grundy_bounds (x y : ℕ) :
    x ≤ wythoff.grundy (x, y) + 2 * y ∧ wythoff.grundy (x, y) ≤ x + y := by
  sorry

/-- 3.3. Additive periodicity of the rows of Wythoff's game: along each row `y`, the Grundy
values satisfy `G(x + p, y) = G(x, y) + p` for some `p > 0` and all large `x`. -/
theorem wythoff_row_additivelyPeriodic (y : ℕ) :
    ∃ x₀ p, 0 < p ∧ ∀ x ≥ x₀, wythoff.grundy (x + p, y) = wythoff.grundy (x, y) + p := by
  sorry

/-! ## Layer 4: octal games -/

/-- 4.1. The Guy–Smith periodicity theorem: for a code with `k` digits, if
`G(n + p) = G(n)` for `n₀ ≤ n < 2 n₀ + p + k`, with `n₀ > 0`, then it holds for all `n ≥ n₀`. -/
theorem octal_periodicity (d : List (Fin 8)) (n₀ p : ℕ) (hn₀ : 0 < n₀)
    (h : ∀ n, n₀ ≤ n → n < 2 * n₀ + p + d.length →
      (octal d).grundy {n + p} = (octal d).grundy {n}) :
    ∀ n, n₀ ≤ n → (octal d).grundy {n + p} = (octal d).grundy {n} := by
  sorry

/-- 4.2. Octal games without splitting (every digit below `4`, which includes the subtraction
games) have ultimately periodic Grundy sequences, with preperiod plus period at most
`(k + 1) ^ k + 1` for a code with `k` digits. -/
theorem octal_eventuallyPeriodic_of_lt_four (d : List (Fin 8)) (hd : ∀ c ∈ d, c.val < 4) :
    ∃ n₀ p, 0 < p ∧ n₀ + p ≤ (d.length + 1) ^ d.length + 1 ∧
      ∀ n ≥ n₀, (octal d).grundy {n + p} = (octal d).grundy {n} := by
  sorry

/-- 4.3. Kayles (`0.77`) has period `12` from `n = 71` on; `71` is the least such start, and
every eventual period is a multiple of `12`. -/
theorem kayles_periodic :
    (∀ n ≥ 71, (octal [7, 7]).grundy {n + 12} = (octal [7, 7]).grundy {n}) ∧
      (octal [7, 7]).grundy {82} ≠ (octal [7, 7]).grundy {70} ∧
      ∀ n₀ p, 0 < p → (∀ n ≥ n₀, (octal [7, 7]).grundy {n + p} = (octal [7, 7]).grundy {n}) →
        12 ∣ p := by
  sorry

/-- 4.4. Dawson's Kayles (`0.07`) has period `34` from `n = 53` on; `53` is the least such
start, and every eventual period is a multiple of `34`. -/
theorem dawsonKayles_periodic :
    (∀ n ≥ 53, (octal [0, 7]).grundy {n + 34} = (octal [0, 7]).grundy {n}) ∧
      (octal [0, 7]).grundy {86} ≠ (octal [0, 7]).grundy {52} ∧
      ∀ n₀ p, 0 < p → (∀ n ≥ n₀, (octal [0, 7]).grundy {n + p} = (octal [0, 7]).grundy {n}) →
        34 ∣ p := by
  sorry

end TauCetiRoadmap.ImpartialGamesWythoffAndOctalPeriodicity
