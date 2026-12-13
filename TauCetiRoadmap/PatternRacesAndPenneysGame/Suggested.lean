module

public import Mathlib

/-!
# Pattern races and Penney's game: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, the targets of the README, together with the definitions their statements
need. The headlines are Li's linear system for the expected time until the first of several
patterns appears and the probability that each pattern comes first, started from any history
(`li_race_system`), Conway's two-pattern formulas for the odds and the expected length of the race
(`conway_brackets_pos`, `two_pattern_race`), the margin of Conway's reply
(`conwayReply_margin`), and Penney's game for a fair coin: the exact best
replies to the patterns of length three (`penney_length_three`) and, for every pattern of length
at least three, a reply that comes first with probability greater than one half
(`penney_nontransitive`).

Letters are drawn i.i.d. from a probability measure `μ` on a measurable space `α` with measurable
singletons, as a sequence `X : ℕ → Ω → α`; patterns and histories are words `List α`. The
correlation of two words weights each overlap of a suffix of the first with a prefix of the second
by the fair payoff of a chain of bets on that prefix, the product of the reciprocal letter
probabilities.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace TauCetiRoadmap.PatternRacesAndPenneysGame

/-! ## Layer 1: correlations of words -/

section Layer1

variable {α : Type*} [MeasurableSpace α]

/-- **1.1** The fair payoff of a chain of bets on the word `w`: the product over the letters of
`w` of the reciprocal letter probabilities `(μ {a})⁻¹` (with Lean's `0⁻¹ = 0`). -/
def chainPayoff (μ : Measure α) (w : List α) : ℝ :=
  (w.map fun a ↦ (μ.real {a})⁻¹).prod

/-- **1.1** The correlation of `u` with `v`: the sum, over the lengths `1 ≤ k ≤ min |u| |v|` for
which the suffix of length `k` of `u` is the prefix of length `k` of `v`, of the fair payoff of
that prefix. -/
def correlation [DecidableEq α] (μ : Measure α) (u v : List α) : ℝ :=
  ∑ k ∈ Finset.Icc 1 (min u.length v.length),
    if u.drop (u.length - k) = v.take k then chainPayoff μ (v.take k) else 0

/-- **1.1** If `u` is a suffix of `s` and either `v` is not longer than `u` or `u` is not a factor
of `v`, then `s` and `u` have the same correlation with `v`. -/
theorem correlation_eq_of_isSuffix [DecidableEq α] (μ : Measure α) {u s v : List α}
    (hus : u <:+ s) (hv : v.length ≤ u.length ∨ ¬ u <:+: v) :
    correlation μ s v = correlation μ u v := by
  sorry

end Layer1

/-! ## Layer 2: the race and the fair-game identity -/

section Layer2

variable {α : Type*} [MeasurableSpace α] {Ω : Type*} [MeasurableSpace Ω]

/-- **2.1** The letters `X 0, X 1, …` are measurable, independent, and each has law `μ`. -/
structure IsIIDLetters (P : Measure Ω) (X : ℕ → Ω → α) (μ : Measure α) : Prop where
  measurable : ∀ n, Measurable (X n)
  indep : iIndepFun X P
  law : ∀ n, P.map (X n) = μ

/-- **2.1** The word seen after `n` draws, started from the history `h`:
`h ++ [X 0 ω, …, X (n - 1) ω]`. -/
def observed (h : List α) (X : ℕ → Ω → α) (ω : Ω) (n : ℕ) : List α :=
  h ++ List.ofFn fun i : Fin n ↦ X i ω

/-- **2.1** The length of the race between the patterns `A i`, started from the history `h`: the
first number `n ≥ 1` of draws after which some `A i` is a suffix of the word seen, and `⊤` if
there is none. -/
def raceTime {ι : Type*} (A : ι → List α) (h : List α) (X : ℕ → Ω → α) (ω : Ω) : ℕ∞ :=
  ⨅ n ∈ {n : ℕ | 1 ≤ n ∧ ∃ i, A i <:+ observed h X ω n}, (n : ℕ∞)

/-- **2.1** The event that the pattern `A i` ends the race: after some `n ≥ 1` draws `A i` is a
suffix of the word seen, and after no earlier `m ≥ 1` draws is any pattern a suffix. -/
def FirstWins {ι : Type*} (A : ι → List α) (h : List α) (X : ℕ → Ω → α) (i : ι) : Set Ω :=
  {ω | ∃ n, 1 ≤ n ∧ A i <:+ observed h X ω n ∧
    ∀ m, 1 ≤ m → m < n → ∀ j, ¬ A j <:+ observed h X ω m}

variable [MeasurableSingletonClass α] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : ℕ → Ω → α} {μ : Measure α}

/-- **2.1** The fair-game identity, for a countable family of patterns: if the letters of `A j`
have positive probability and `A j` is not a suffix of the history, then for every `n` the mean
correlation with `A j` of the word seen at the race length stopped at `n` is the correlation of the
history with `A j` plus the mean of the stopped race length. -/
theorem integral_correlation_stopped [DecidableEq α] {ι : Type*} [Countable ι]
    (hX : IsIIDLetters P X μ) (A : ι → List α) (h : List α) (j : ι)
    (hpos : ∀ a ∈ A j, 0 < μ.real {a}) (hj : ¬ A j <:+ h) (n : ℕ) :
    ∫ ω, correlation μ (observed h X ω (min (raceTime A h X ω) n).toNat) (A j) ∂P =
      correlation μ h (A j) + ∫ ω, ((min (raceTime A h X ω) n).toNat : ℝ) ∂P := by
  sorry

/-- **2.2** Termination, for a countable family of patterns: for a nonempty pattern `A i` of
probability `p = Π μ {a}`, the race lasts more than `j |A i|` draws with probability at most
`(1 - p) ^ j`; if `p > 0`, the race ends almost surely and its mean length is at most
`|A i| / p`. -/
theorem race_terminates {ι : Type*} [Countable ι] (hX : IsIIDLetters P X μ) (A : ι → List α)
    (h : List α) (i : ι) (hne : A i ≠ []) :
    (∀ j : ℕ, P.real {ω | ((j * (A i).length : ℕ) : ℕ∞) < raceTime A h X ω} ≤
        (1 - ((A i).map fun a ↦ μ.real {a}).prod) ^ j) ∧
      ((∀ a ∈ A i, 0 < μ.real {a}) →
        (∀ᵐ ω ∂P, raceTime A h X ω ≠ ⊤) ∧
          ∫⁻ ω, (raceTime A h X ω : ℝ≥0∞) ∂P ≤
            ENNReal.ofReal ((A i).length * chainPayoff μ (A i))) := by
  sorry

end Layer2

/-! ## Layer 3: Li's linear system -/

section Layer3

variable {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α] [DecidableEq α]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : ℕ → Ω → α} {μ : Measure α}

/-- **3.1** Li's theorem, from a history: for finitely many patterns, none a factor of another and
none a suffix of the history `h`, whose letters have positive probability, the winning
probabilities `q i` sum to one and for every `j` the mean race length equals
`Σ_i q i · correlation (A i) (A j) − correlation h (A j)`. -/
theorem li_race_system {ι : Type*} [Fintype ι] [Nonempty ι] (hX : IsIIDLetters P X μ)
    (A : ι → List α) (h : List α) (hpos : ∀ i, ∀ a ∈ A i, 0 < μ.real {a})
    (hfac : ∀ i j, i ≠ j → ¬ A i <:+: A j) (hh : ∀ i, ¬ A i <:+ h) :
    ∑ i, P.real (FirstWins A h X i) = 1 ∧
      ∀ j, (∫⁻ ω, (raceTime A h X ω : ℝ≥0∞) ∂P).toReal =
        ∑ i, P.real (FirstWins A h X i) * correlation μ (A i) (A j) - correlation μ h (A j) := by
  sorry

end Layer3

/-! ## Layer 4: two patterns -/

section Layer4

variable {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α] [DecidableEq α]

/-- **4.1** Conway's brackets: for two words, neither a factor of the other, whose letters have
positive probability under a probability measure `μ`, `AA − BA ≥ 1`, `BB − AB ≥ 1`,
`AA − AB > 0` and `BB − BA > 0`. -/
theorem conway_brackets_pos (μ : Measure α) [IsProbabilityMeasure μ] {A B : List α}
    (hAB : ¬ A <:+: B) (hBA : ¬ B <:+: A) (hA : ∀ a ∈ A, 0 < μ.real {a})
    (hB : ∀ a ∈ B, 0 < μ.real {a}) :
    1 ≤ correlation μ A A - correlation μ B A ∧ 1 ≤ correlation μ B B - correlation μ A B ∧
      0 < correlation μ A A - correlation μ A B ∧ 0 < correlation μ B B - correlation μ B A := by
  sorry

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : ℕ → Ω → α} {μ : Measure α}

/-- **4.2** The race between two patterns from a history `h`: with
`D = AA + BB − AB − BA > 0`, `A` comes first with probability `(BB − BA + hA − hB) / D`, `B` with
probability `(AA − AB + hB − hA) / D`, and the mean race length is
`(AA·BB − AB·BA − hA·(BB − AB) − hB·(AA − BA)) / D`. -/
theorem two_pattern_race (hX : IsIIDLetters P X μ) {A B : List α} (h : List α)
    (hAB : ¬ A <:+: B) (hBA : ¬ B <:+: A) (hAh : ¬ A <:+ h) (hBh : ¬ B <:+ h)
    (hA : ∀ a ∈ A, 0 < μ.real {a}) (hB : ∀ a ∈ B, 0 < μ.real {a}) :
    let AA := correlation μ A A
    let AB := correlation μ A B
    let BA := correlation μ B A
    let BB := correlation μ B B
    let hA := correlation μ h A
    let hB := correlation μ h B
    let D := AA + BB - AB - BA
    0 < D ∧
      P.real (FirstWins ![A, B] h X 0) = (BB - BA + hA - hB) / D ∧
      P.real (FirstWins ![A, B] h X 1) = (AA - AB + hB - hA) / D ∧
      (∫⁻ ω, (raceTime ![A, B] h X ω : ℝ≥0∞) ∂P).toReal =
        (AA * BB - AB * BA - hA * (BB - AB) - hB * (AA - BA)) / D := by
  sorry

end Layer4

/-! ## Layer 5: Penney's game -/

section Layer5

/-- **5.1** The fair coin on `Bool`: half the counting measure. -/
def fairCoin : Measure Bool :=
  (2⁻¹ : ℝ≥0∞) • Measure.count

/-- **5.1** Conway's reply to the binary word `a₁ a₂ … a_m`: the word `ā₂ a₁ a₂ … a_{m-1}`. -/
def conwayReply (A : List Bool) : List Bool :=
  (!(A.getD 1 false)) :: A.dropLast

/-- **5.1** For a binary word `A` of length `m ≥ 3` and its Conway reply `B`, the fair-coin
correlations satisfy `AA + BA − BB − AB ≥ 2 ^ (m - 3)`. -/
theorem conwayReply_margin (A : List Bool) (hA : 3 ≤ A.length) :
    (2 : ℝ) ^ (A.length - 3) ≤
      correlation fairCoin A A + correlation fairCoin (conwayReply A) A -
        correlation fairCoin (conwayReply A) (conwayReply A) -
        correlation fairCoin A (conwayReply A) := by
  sorry

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : ℕ → Ω → Bool}

/-- **5.2** Penney's game with patterns of length three and a fair coin: Conway's reply to `A` is
the unique best reply, and it comes first with probability `7/8` against `HHH` and `TTT`, `3/4`
against `HHT` and `TTH`, and `2/3` against the other four patterns (`true` is heads). -/
theorem penney_length_three (hX : IsIIDLetters P X fairCoin) (A : List Bool) (hA : A.length = 3) :
    (∀ B : List Bool, B.length = 3 → B ≠ A → B ≠ conwayReply A →
        P.real (FirstWins ![A, B] [] X 1) < P.real (FirstWins ![A, conwayReply A] [] X 1)) ∧
      P.real (FirstWins ![A, conwayReply A] [] X 1) =
        if A = [true, true, true] ∨ A = [false, false, false] then 7 / 8
        else if A = [true, true, false] ∨ A = [false, false, true] then 3 / 4
        else 2 / 3 := by
  sorry

/-- **5.3** Nontransitivity of Penney's game: against every binary pattern `A` of length at least
three, Conway's reply comes first with probability greater than `1/2` for a fair coin. -/
theorem penney_nontransitive (hX : IsIIDLetters P X fairCoin) (A : List Bool)
    (hA : 3 ≤ A.length) :
    1 / 2 < P.real (FirstWins ![A, conwayReply A] [] X 1) := by
  sorry

end Layer5

end TauCetiRoadmap.PatternRacesAndPenneysGame
