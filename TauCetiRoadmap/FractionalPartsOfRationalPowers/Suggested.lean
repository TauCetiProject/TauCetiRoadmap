module

public import Mathlib

/-!
# Fractional parts of rational powers, Mahler's 3/2 problem, and the p-adic Mahler method:
target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, each with `sorry`. Every
definition has a real body. Every other target, with its API and its Checks, is specified in
`README.md` only.
-/

@[expose] public section

namespace TauCetiRoadmap.FractionalPartsOfRationalPowers

open Filter Cardinal MeasureTheory

/-! ## Layer 0: rational-base integer orbits, two-sided expansions, and base-`p/q` numeration -/

/-- The ceiling integer orbit `G(n + 1) = ⌈p G(n) / q⌉` for coprime `p > q ≥ 2` (README 0.1). -/
def ratOrbit (p q : ℕ) (a : ℤ) : ℕ → ℤ
  | 0 => a
  | n + 1 => ((p : ℤ) * ratOrbit p q a n + ((q : ℤ) - 1)) / (q : ℤ)

/-- The `n`-th residue digit `q G(n + 1) − p G(n) ∈ {0, …, q − 1}` (README 0.1). -/
def ratDigit (p q : ℕ) (a : ℤ) (n : ℕ) : ℤ :=
  (q : ℤ) * ratOrbit p q a (n + 1) - (p : ℤ) * ratOrbit p q a n

/-- The real tail series `(1 / p) ∑_{k ≥ 0} ratDigit(n + k) (q / p)^k` (README 0.1). -/
noncomputable def ratTail (p q : ℕ) (a : ℤ) (n : ℕ) : ℝ :=
  (1 / (p : ℝ)) * ∑' k : ℕ, (ratDigit p q a (n + k) : ℝ) * ((q : ℝ) / p) ^ k

/-- Two-sided identity linking `ratOrbit` and `ratDigit` (README 0.1). -/
theorem q_pow_mul_ratOrbit {p q : ℕ} (hq : 2 ≤ q) (a : ℤ) (n : ℕ) :
    (q : ℤ) ^ n * ratOrbit p q a n =
      (p : ℤ) ^ n * a +
        ∑ k ∈ Finset.range n, (p : ℤ) ^ (n - 1 - k) * (q : ℤ) ^ k * ratDigit p q a k :=
  sorry

/-- `q`-adic determinism: the first `k` digits agree iff `a ≡ b (mod q^k)` (README 0.1). -/
theorem ratDigit_eq_iff_modEq {p q : ℕ} (hq : 2 ≤ q) (hcop : Nat.Coprime p q)
    (k : ℕ) (a b : ℤ) :
    (∀ n < k, ratDigit p q a n = ratDigit p q b n) ↔ a ≡ b [ZMOD (q : ℤ) ^ k] :=
  sorry

/-- Unconditional aperiodicity of integer-orbit digit words for `a ≥ 1` (README 0.2). -/
theorem ratDigit_not_eventuallyPeriodic {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p)
    (hcop : Nat.Coprime p q) {a : ℤ} (ha : 1 ≤ a) :
    ¬ ∃ m T : ℕ, 0 < T ∧ ∀ n ≥ m, ratDigit p q a (n + T) = ratDigit p q a n :=
  sorry

/-- Rational value of a base-`p / q` digit list (least-significant digit first) in the
Akiyama–Frougny–Sakarovitch numeration system (README 0.3). -/
def ratBaseVal (p q : ℕ) (ds : List ℕ) : ℚ :=
  (1 / (q : ℚ)) *
    ∑ i ∈ Finset.range ds.length, (ds[i]?.getD 0 : ℚ) * ((p : ℚ) / q) ^ i

/-- Auxiliary greedy base-`p / q` expansion starting from `m` (README 0.3). -/
def ratBaseDigitsAux (p q : ℕ) (hpq : q < p) : ℕ → List ℕ
  | 0 => []
  | m + 1 =>
      have hlt : q * ((m + 1) / p) < m + 1 := by
        have h1 : p * ((m + 1) / p) ≤ m + 1 := Nat.mul_div_le (m + 1) p
        by_cases h0 : (m + 1) / p = 0
        · simp [h0]
        · have hpos : 0 < (m + 1) / p := Nat.pos_of_ne_zero h0
          have h2 : q * ((m + 1) / p) < p * ((m + 1) / p) := Nat.mul_lt_mul_of_pos_right hpq hpos
          exact lt_of_lt_of_le h2 h1
      ((m + 1) % p) :: ratBaseDigitsAux p q hpq (q * ((m + 1) / p))
termination_by m => m

/-- Akiyama–Frougny–Sakarovitch base-`p / q` expansion of a natural number `N` (README 0.3). -/
def ratBaseDigits (p q : ℕ) (hpq : q < p) (N : ℕ) : List ℕ :=
  ratBaseDigitsAux p q hpq (q * N)

/-- Exact reconstruction and uniqueness of Akiyama–Frougny–Sakarovitch base-`p / q` expansions
(README 0.3). -/
theorem ratBaseVal_ratBaseDigits {p q : ℕ} (hq : 1 ≤ q) (hpq : q < p) (hcop : Nat.Coprime p q)
    (N : ℕ) :
    ratBaseVal p q (ratBaseDigits p q hpq N) = (N : ℚ) ∧
      (∀ d ∈ ratBaseDigits p q hpq N, d < p) ∧
      (∀ ds : List ℕ, (∀ d ∈ ds, d < p) → ds.getLast? ≠ some 0 →
        ratBaseVal p q ds = (N : ℚ) → ds = ratBaseDigits p q hpq N) :=
  sorry

/-! ## Layer 1: Flatto–Lagarias–Pollington, Dubickas, Vijayaraghavan, and longer windows -/

/-- **Dubickas closed-window exclusion (2009)** for coprime `2 ≤ q < p < q ^ 2` (README 1.1). -/
theorem exists_pow_not_mem_closed_window {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p) (hpq2 : p < q ^ 2)
    (hcop : Nat.Coprime p q) {ξ : ℝ} (hξ : 0 < ξ) (s : ℝ) (N₀ : ℕ) :
    ∃ n ≥ N₀, ∀ k : ℤ,
      ¬ (s ≤ ξ * ((p : ℝ) / q) ^ n - k ∧ ξ * ((p : ℝ) / q) ^ n - k ≤ s + 1 / (p : ℝ)) :=
  sorry

/-- **Flatto–Lagarias–Pollington Theorem 1.4**: `limsup − liminf ≥ 1 / p` for all coprime
`p > q ≥ 2` (README 1.1). -/
theorem inv_p_le_limsup_sub_liminf {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p)
    (hcop : Nat.Coprime p q) {ξ : ℝ} (hξ : 0 < ξ) :
    1 / (p : ℝ) ≤
      limsup (fun n : ℕ ↦ Int.fract (ξ * ((p : ℝ) / q) ^ n)) atTop -
        liminf (fun n : ℕ ↦ Int.fract (ξ * ((p : ℝ) / q) ^ n)) atTop :=
  sorry

/-- Cluster points of `{ξ (p / q)^n}` in `[0, 1]` (README 1.2). -/
def clusterPoints (p q : ℕ) (ξ : ℝ) : Set ℝ :=
  {y : ℝ | MapClusterPt y atTop fun n : ℕ ↦ Int.fract (ξ * ((p : ℝ) / q) ^ n)}

/-- **Vijayaraghavan's theorem (1940)**: `{ξ (p / q)^n}` has infinitely many cluster points
(README 1.2). -/
theorem vijayaraghavan_infinite_clusterPoints {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p)
    (hcop : Nat.Coprime p q) {ξ : ℝ} (hξ : 0 < ξ) :
    (clusterPoints p q ξ).Infinite :=
  sorry

/-- The shifted piecewise-linear `3 / 2`-map on a window starting at `s` (README 1.3). -/
noncomputable def Ts (s r : ℝ) : ℝ :=
  (3 * r - if r < (2 * s + 1) / 3 then 0 else 1) / 2

/-- Strict orbit-exit criterion for excluding windows longer than `1 / 3` (README 1.3). -/
theorem window_of_orbit (s δ : ℝ) (hs0 : 0 ≤ s) (hδ : 0 < δ) (ht : 1 / 3 + δ < 1 / 2)
    (hst : s + 3 * (1 / 3 + δ) ≤ 2) (N : ℕ)
    (hN : s + (1 / 3 + δ) ≤ (Ts s)^[N] s)
    (hdig : ∀ k < N, (Ts s)^[k] s < (2 * s + 1) / 3 →
      (Ts s)^[k] s + (3 / 2 : ℝ) ^ k * δ ≤ (2 * s + 1) / 3)
    {ξ : ℝ} (hξ : 0 < ξ) :
    ∃ n : ℕ, ∀ k : ℤ,
      ¬ (s ≤ ξ * (3 / 2 : ℝ) ^ n - k ∧ ξ * (3 / 2 : ℝ) ^ n - k < s + (1 / 3 + δ)) :=
  sorry

/-! ## Layer 2: Koksma's metric theorem, Pollington's theorem, and the valuation obstruction -/

/-- Uniform distribution modulo `1` via Weyl's exponential-sum criterion (README 2.1). -/
def IsUniformlyDistributedModOne (u : ℕ → ℝ) : Prop :=
  ∀ h : ℤ, h ≠ 0 →
    Tendsto
      (fun N : ℕ ↦ (1 / (N : ℂ)) *
        ∑ n ∈ Finset.range N,
          Complex.exp (2 * Real.pi * Complex.I * (h : ℂ) * (u n : ℂ)))
      atTop (nhds 0)

/-- **Koksma's metric theorem (1935)**: for every real `α > 1`, `{ξ α^n}` is uniformly distributed
modulo `1` for Lebesgue-almost every `ξ : ℝ` (README 2.1). -/
theorem koksma_ae_uniformlyDistributed {α : ℝ} (hα : 1 < α) :
    ∀ᵐ ξ ∂(volume : Measure ℝ), IsUniformlyDistributedModOne (fun n : ℕ ↦ ξ * α ^ n) :=
  sorry

/-- **Pollington's theorem (1981)** for arbitrary coprime `p > q ≥ 2`: continuum many positive
reals have `{ξ (p / q)^n}` avoiding any prescribed open arc of small positive length forever
(README 2.1). -/
theorem card_gapAvoiding_eq_continuum_general {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p)
    (hcop : Nat.Coprime p q) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ s : ℝ,
      #{ξ : ℝ | 0 < ξ ∧ ∀ n : ℕ, ∀ k : ℤ,
        ¬ (s < ξ * ((p : ℝ) / q) ^ n - k ∧ ξ * ((p : ℝ) / q) ^ n - k < s + ε)} = 𝔠 :=
  sorry

/-- Explicit 20%-gap avoiding real orbit `{ξ (3 / 2)^n} ≤ 4 / 5` (README 2.1). -/
theorem exists_orbit_le_four_fifths :
    ∃ ξ : ℝ, 0 < ξ ∧ ∀ n : ℕ, Int.fract (ξ * (3 / 2 : ℝ) ^ n) ≤ 4 / 5 :=
  sorry

/-- Collatz-type low-valuation predicate: every orbit of `g ↦ ⌈3g/2⌉` contains an odd term `O` with
`2^(K + 1) ∤ 3O + 1` (README 2.2). -/
def HitsLowValuation (K : ℕ) : Prop :=
  ∀ a : ℤ, 1 ≤ a → ∃ n : ℕ,
    ratOrbit 3 2 a n % 2 = 1 ∧ ¬ ((2 : ℤ) ^ (K + 1) ∣ 3 * ratOrbit 3 2 a n + 1)

/-- Exact equivalence between uniformly improving `1 / 3` at `s = 0` and `∃ K, HitsLowValuation K`
(README 2.2). -/
theorem improvement_at_zero_iff :
    (∃ δ : ℝ, 0 < δ ∧ ∀ ξ : ℝ, 0 < ξ →
      ∃ n : ℕ, ∀ k : ℤ,
        ¬ (0 ≤ ξ * (3 / 2 : ℝ) ^ n - k ∧ ξ * (3 / 2 : ℝ) ^ n - k < 1 / 3 + δ)) ↔
      ∃ K : ℕ, HitsLowValuation K :=
  sorry

/-! ## Layer 3: generalized Mahler `Z`-sets and `3 / 2` Z-number theory -/

/-- Generalized Mahler `Z`-set for base `p / q` and upper bound `s` (README 3.1). -/
def ZSet (p q : ℕ) (s : ℝ) : Set ℝ :=
  {x : ℝ | 0 < x ∧ ∀ n : ℕ, Int.fract (x * ((p : ℝ) / q) ^ n) < s}

/-- Countability of `ZSet p q s` in the uniqueness regime `q s ≤ 1` and `p s ≤ q` (README 3.1). -/
theorem countable_zSet {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p) (hcop : Nat.Coprime p q)
    {s : ℝ} (hs : 0 < s) (hqs : (q : ℝ) * s ≤ 1) (hps : (p : ℝ) * s ≤ q) :
    (ZSet p q s).Countable :=
  sorry

/-- Unconditional infinitude of `ZSet p q s` above the sharp threshold `q − 1 ≤ s (p − q)`
(in particular `p ≥ 3 q − 2` at `s = 1 / 2`) (README 3.1). -/
theorem infinite_zSet_of_threshold {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p) (hcop : Nat.Coprime p q)
    {s : ℝ} (hthresh : ((q : ℝ) - 1) ≤ s * ((p : ℝ) - q)) :
    (ZSet p q s).Infinite :=
  sorry

/-- Mahler's Z-condition `{x (3 / 2)^n} < 1 / 2` for all `n` (README 3.2). -/
def ZCond (x : ℝ) : Prop :=
  ∀ n : ℕ, Int.fract (x * (3 / 2 : ℝ) ^ n) < 1 / 2

/-- Closed-window Z-condition `{x (3 / 2)^n} ≤ 1 / 2` for all `n` (README 3.2). -/
def ZCondClosed (x : ℝ) : Prop :=
  ∀ n : ℕ, Int.fract (x * (3 / 2 : ℝ) ^ n) ≤ 1 / 2

/-- A Mahler Z-number: a positive real satisfying `ZCond` (README 3.2). -/
def IsZNumber (x : ℝ) : Prop :=
  x ∈ ZSet 3 2 (1 / 2)

/-- **Mahler's 3/2 conjecture (1968, open)**: no Z-number exists (README 3.2). -/
def MahlerConjecture : Prop :=
  ∀ x : ℝ, ¬ IsZNumber x

/-- Block sparsity of Z-number floors: at most `3^m` in any block of `4^m` consecutive integers
(README 3.2). -/
theorem card_zNumber_floors_le (m t : ℕ) :
    Set.ncard {a : ℕ | t * 4 ^ m ≤ a ∧ a < (t + 1) * 4 ^ m ∧
      ∃ x : ℝ, IsZNumber x ∧ ⌊x⌋ = (a : ℤ)} ≤ 3 ^ m :=
  sorry

/-- Closed-window equivalence of Mahler's conjecture (README 3.2). -/
theorem mahlerConjecture_iff_closed :
    MahlerConjecture ↔ ∀ y : ℝ, 0 < y → ¬ ZCondClosed y :=
  sorry

/-- Sharp odd-density bound on Z-number integer parts (README 3.2). -/
theorem IsZNumber.three_mul_sum_parity_le {x : ℝ} (hx : IsZNumber x) (N : ℕ) :
    3 * (∑ n ∈ Finset.range N, ⌊x * (3 / 2 : ℝ) ^ n⌋ % 2) ≤ (N : ℤ) + 3 :=
  sorry

/-- Mahler's conjecture implies `HitsLowValuation K` for every `K ≥ 2` (README 3.2). -/
theorem hitsLowValuation_of_mahler (hM : MahlerConjecture) {K : ℕ} (hK : 2 ≤ K) :
    HitsLowValuation K :=
  sorry

/-- Explicit 3-cycle of `Ts 0` strictly inside `[0, 1 / 2)` (refuting Strauch 2021 Thm. 9)
(README 3.2). -/
theorem cycle_9_19 :
    Ts 0 (9 / 19) = 4 / 19 ∧ Ts 0 (4 / 19) = 6 / 19 ∧ Ts 0 (6 / 19) = 9 / 19 ∧
      (0 : ℝ) ≤ 4 / 19 ∧ (9 / 19 : ℝ) < 1 / 2 :=
  sorry

/-! ## Layer 4: the general `ℓ`-adic Mahler method -/

/-- Evaluation of an integer-coefficient power series in `ℚ_[ℓ]` (README 4.1). -/
noncomputable def evalSeries (ℓ : ℕ) [Fact ℓ.Prime] (ε : ℕ → ℤ) (z : ℚ_[ℓ]) : ℚ_[ℓ] :=
  ∑' n : ℕ, (ε n : ℚ_[ℓ]) * z ^ n

/-- **General `ℓ`-adic Mahler irrationality theorem**: for any prime `ℓ` and any nonzero rational
`w` with `‖(w : ℚ_[ℓ])‖ < 1`, an aperiodic bounded integer sequence satisfying a first-order
Mahler functional equation has irrational `ℓ`-adic value at `w` (README 4.1). -/
theorem irrational_of_mahler_eq_padic (ℓ : ℕ) [Fact ℓ.Prime] {w : ℚ} (hw0 : w ≠ 0)
    (hw : ‖(w : ℚ_[ℓ])‖ < 1) (ε : ℕ → ℤ) (hbd : ∃ B : ℤ, ∀ n, |ε n| ≤ B)
    (hnp : ¬ ∃ m T : ℕ, 0 < T ∧ ∀ n ≥ m, ε (n + T) = ε n)
    (M : ℕ) (hM : 2 ≤ M) (c : ℤ) (hc : c ≠ 0) (p_poly : ℕ → ℤ) (d : ℕ)
    (hp : ∀ n, d < n → p_poly n = 0)
    (hfe : ∀ n, ε n = p_poly n + if M ∣ n then c * ε (n / M) else 0)
    (r : ℚ) :
    evalSeries ℓ ε (w : ℚ_[ℓ]) ≠ (r : ℚ_[ℓ]) :=
  sorry

/-- For every coprime `p > q ≥ 2`, no positive integer `p / q`-orbit has a digit word of
first-order Mahler type (README 4.2). -/
theorem ratDigit_ne_of_mahler_eq {p q : ℕ} (hq : 2 ≤ q) (hpq : q < p) (hcop : Nat.Coprime p q)
    (M : ℕ) (hM : 2 ≤ M) (c : ℤ) (hc : c ≠ 0) (p_poly : ℕ → ℤ) (d : ℕ)
    (hp : ∀ n, d < n → p_poly n = 0) {a : ℤ} (ha : 1 ≤ a) :
    ¬ ∀ n, ratDigit p q a n = p_poly n + if M ∣ n then c * ratDigit p q a (n / M) else 0 :=
  sorry

/-- No Z-number has a parity word of first-order Mahler type (README 4.2). -/
theorem IsZNumber.parity_ne_of_mahler_eq {x : ℝ} (hx : IsZNumber x) (M : ℕ) (hM : 2 ≤ M)
    (c : ℤ) (hc : c ≠ 0) (p_poly : ℕ → ℤ) (d : ℕ) (hp : ∀ n, d < n → p_poly n = 0) :
    ¬ ∀ n, ⌊x * (3 / 2 : ℝ) ^ n⌋ % 2 =
      p_poly n + if M ∣ n then c * (⌊x * (3 / 2 : ℝ) ^ (n / M)⌋ % 2) else 0 :=
  sorry

end TauCetiRoadmap.FractionalPartsOfRationalPowers
