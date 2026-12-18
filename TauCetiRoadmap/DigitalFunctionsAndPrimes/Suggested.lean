module

public import Mathlib
public import TauCeti.NumberTheory.CircleMethod.AdditiveCharacter

/-!
# Digital functions and primes: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`, which numbers the milestones as Layer `n.m`. The declarations below state the headline
definitions and theorems against the pinned APIs, so that contributors and reviewers converge on
names and signatures. Discharging all of them finishes neither a layer nor the roadmap. `sorry`
marks goals, not results.

Design choices made explicit here:

* a digit set is a `Finset ℕ` with the hypothesis `∀ d ∈ D, d < b` carried by the theorems;
* `restrictedDigits b D k` is the set of integers with exactly `k` digits from `D`, leading zeros
  being allowed exactly when `0 ∈ D`; "no digit `a₀`" in Mathlib's sense is `a₀ ∉ Nat.digits b n`;
* the additive character is Tau Ceti's `TauCeti.expTwoPiI`;
* integers `n < X` for a real `X` are indexed by `Finset.range ⌈X⌉₊`;
* the window supremum is over the one-sided interval `[0, b^{-(J+1)}]`;
* a window certificate records a bound `M` for the ratios of the values of its vector, so that the
  constant of the moment bound is explicit;
* uniform bounds quantify their constants before the uniform parameters.

Not statable at the pins:

* the hypotheses (S), (I_γ) with `γ = 50/77` and (II) on every `[α₁, α₂] ⊂ (9/25, 17/40)` for the
  digit family (5.6), and the lower bound `(1/1000 + o(1)) κ_𝒜 #𝒜 / log X` for its primes (6.3):
  they are statements about a comparison family of PrimeDetectingSieves §3.1, and neither Mathlib
  nor Tau Ceti has comparison families with their hypotheses (S), (I_γ) and (II);
* the bounds `I₁ + ⋯ + I₉ ≤ 998/1000` at `(9/25, 17/40)` and `I₁ + ⋯ + I₉ ≤ 999/1000` at
  `(9/25 + ε, 17/40 − ε)` for small `ε > 0` (6.2): the integrands contain the Buchstab function
  `ω` of PrimeDetectingSieves §1.1, which neither Mathlib nor Tau Ceti has.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped Classical

namespace TauCetiRoadmap.DigitalFunctionsAndPrimes

/-! ## Layer 0: digits and the Fourier transform -/

section Layer0

/-- `𝒜_k(b, D)`: the integers `∑_{i<k} n_i b^i` with every `n_i ∈ D` (0.1). -/
def restrictedDigits (b : ℕ) (D : Finset ℕ) (k : ℕ) : Finset ℕ :=
  (Fintype.piFinset fun _ : Fin k => D).image fun n : Fin k → ℕ => ∑ i : Fin k, n i * b ^ (i : ℕ)

/-- The digit set `{0, …, b − 1} ∖ {a₀}`. -/
def missingDigitSet (b a₀ : ℕ) : Finset ℕ := (Finset.range b).erase a₀

/-- `#𝒜_k = |D|^k` (0.1). -/
theorem card_restrictedDigits {b : ℕ} {D : Finset ℕ} (hD : ∀ d ∈ D, d < b) (k : ℕ) :
    (restrictedDigits b D k).card = D.card ^ k := by
  sorry

/-- Comparison with `Nat.digits` (0.1). -/
theorem mem_restrictedDigits_iff {b : ℕ} (hb : 2 ≤ b) {D : Finset ℕ} (hD : ∀ d ∈ D, d < b)
    {k n : ℕ} (hn : n < b ^ k) :
    n ∈ restrictedDigits b D k ↔
      (∀ d ∈ Nat.digits b n, d ∈ D) ∧ (0 ∈ D ∨ (Nat.digits b n).length = k) := by
  sorry

/-- The number of `n < X` with no digit `a₀` in base `b` is of order `X^{log(b−1)/log b}` (0.1). -/
theorem card_missingDigit_bounds (b a₀ : ℕ) (hb : 3 ≤ b) (ha : a₀ < b) (X : ℝ) (hX : 1 ≤ X) :
    X ^ (Real.log ((b : ℝ) - 1) / Real.log b) / ((b : ℝ) - 1)
        ≤ (((Finset.range ⌈X⌉₊).filter fun n : ℕ => a₀ ∉ Nat.digits b n).card : ℝ) ∧
      (((Finset.range ⌈X⌉₊).filter fun n : ℕ => a₀ ∉ Nat.digits b n).card : ℝ)
        ≤ ((b : ℝ) - 1) ^ 2 / ((b : ℝ) - 2) * X ^ (Real.log ((b : ℝ) - 1) / Real.log b) := by
  sorry

/-- The one-digit polynomial `φ_D(θ) = ∑_{d ∈ D} e(dθ)` (0.2). -/
def digitPoly (D : Finset ℕ) (θ : ℝ) : ℂ :=
  ∑ d ∈ D, TauCeti.expTwoPiI (d * θ)

/-- The Fourier transform `S_k(θ) = ∑_{n ∈ 𝒜_k} e(nθ)` (0.2). -/
def restrictedFourier (b : ℕ) (D : Finset ℕ) (k : ℕ) (θ : ℝ) : ℂ :=
  ∑ n ∈ restrictedDigits b D k, TauCeti.expTwoPiI (n * θ)

/-- The product formula (0.2). -/
theorem restrictedFourier_eq_prod {b : ℕ} {D : Finset ℕ} (hD : ∀ d ∈ D, d < b) (k : ℕ) (θ : ℝ) :
    restrictedFourier b D k θ = ∏ i ∈ Finset.range k, digitPoly D ((b : ℝ) ^ i * θ) := by
  sorry

/-- The normalised modulus `F_k(θ) = |S_k(θ)| / |D|^k` (0.2). -/
def normFourier (b : ℕ) (D : Finset ℕ) (k : ℕ) (θ : ℝ) : ℝ :=
  ‖restrictedFourier b D k θ‖ / (D.card : ℝ) ^ k

/-- An `ℓ¹` bound `(α, C)` for the pair `(b, D)` (Convention 5). -/
def HasL1Bound (b : ℕ) (D : Finset ℕ) (α C : ℝ) : Prop :=
  ∀ (k : ℕ) (β : ℝ),
    ∑ a ∈ Finset.range (b ^ k), normFourier b D k (β + a / (b : ℝ) ^ k) ≤ C * (b : ℝ) ^ (α * k)

/-- The sum of digits `s_b(n)` (0.3). -/
def digitSum (b n : ℕ) : ℕ := (Nat.digits b n).sum

end Layer0

/-! ## Layer 1: Fourier estimates in a general base -/

section Layer1

/-- The sup-norm bound at rationals whose denominator has a prime factor outside `b` (1.1). -/
theorem normFourier_le_exp (b : ℕ) (hb : 2 ≤ b) :
    ∃ c > 0, ∃ C : ℝ, ∀ D : Finset ℕ, (∀ d ∈ D, d < b) → (∃ d, d ∈ D ∧ d + 1 ∈ D) →
      ∀ (k q : ℕ) (a : ℤ) (η : ℝ), 1 ≤ k → 2 ≤ q → (q : ℝ) < (b : ℝ) ^ ((k : ℝ) / 3) →
        (∃ p : ℕ, p.Prime ∧ p ∣ q ∧ ¬ p ∣ b) → IsCoprime a (q : ℤ) →
        |η| ≤ (b : ℝ) ^ (-(2 * (k : ℝ) / 3)) / 2 →
        normFourier b D k (a / q + η) ≤ C * Real.exp (-c * k / Real.log q) := by
  sorry

/-- The one-digit constant `L(D) = sup_θ ∑_{t<b} |φ_D(θ + t/b)|` (1.2). -/
def digitL1 (b : ℕ) (D : Finset ℕ) : ℝ :=
  ⨆ θ : ℝ, ∑ t ∈ Finset.range b, ‖digitPoly D (θ + t / b)‖

/-- The exact `ℓ¹` inequality (1.2). -/
theorem sum_norm_restrictedFourier_le {b : ℕ} {D : Finset ℕ} (hD : ∀ d ∈ D, d < b) (k : ℕ)
    (θ : ℝ) :
    ∑ a ∈ Finset.range (b ^ k), ‖restrictedFourier b D k (θ + a / (b : ℝ) ^ k)‖
      ≤ digitL1 b D ^ k := by
  sorry

/-- `L(D) ≤ b (log b + 2 + s)` for `s = b − |D|` (1.2). -/
theorem digitL1_le {b : ℕ} (hb : 2 ≤ b) {D : Finset ℕ} (hD : ∀ d ∈ D, d < b) :
    digitL1 b D ≤ b * (Real.log b + 2 + ((b : ℝ) - D.card)) := by
  sorry

/-- The window supremum `G(c₀, …, c_J)`, over the one-sided interval `[0, b^{-(J+1)}]` (1.3). -/
def windowSup (b : ℕ) (D : Finset ℕ) (J : ℕ) (c : Fin (J + 1) → Fin b) : ℝ :=
  ⨆ γ : Set.Icc (0 : ℝ) ((b : ℝ)⁻¹ ^ (J + 1)),
    ‖digitPoly D (∑ j, ((c j : ℕ) : ℝ) / (b : ℝ) ^ ((j : ℕ) + 1) + γ)‖ / D.card

/-- A window certificate for `(b, D, J, t)` with value `lam`, whose vector has ratios at most `M`
(1.3). The window `(c, τ₁, …, τ_J)` is `Fin.cons c τ`, and `(c, τ₁, …, τ_{J−1})` is its initial
segment. -/
def WindowCertificate (b : ℕ) (D : Finset ℕ) (J : ℕ) (t lam M : ℝ) : Prop :=
  ∃ v : (Fin J → Fin b) → ℝ, (∀ τ, 0 < v τ) ∧ (∀ τ σ, v τ ≤ M * v σ) ∧
    ∀ τ : Fin J → Fin b,
      ∑ c : Fin b, windowSup b D J (Fin.cons c τ : Fin (J + 1) → Fin b) ^ t *
          v (Fin.init (Fin.cons c τ : Fin (J + 1) → Fin b))
        ≤ lam * v τ

/-- The moment bound from a window certificate (1.3). -/
theorem sum_normFourier_rpow_le_of_certificate {b : ℕ} (hb : 2 ≤ b) {D : Finset ℕ}
    (hD : ∀ d ∈ D, d < b) {J : ℕ} (hJ : 1 ≤ J) {t lam M : ℝ} (ht : 0 < t)
    (h : WindowCertificate b D J t lam M) (k : ℕ) (β : ℝ) :
    ∑ a ∈ Finset.range (b ^ k), normFourier b D k (β + a / (b : ℝ) ^ k) ^ t ≤ M * lam ^ k := by
  sorry

end Layer1

/-! ## Layer 2: residue classes -/

section Layer2

/-- The Type I estimate (2.2): if `D` contains two consecutive integers and `(b, D)` has an `ℓ¹`
bound `(α, C₀)` with `α < 1/2`, then, with `X = b^k`, the elements of `𝒜_k` coprime to `b`, and all
the elements of `𝒜_k`, are equidistributed in the classes `0 mod q` on average over the `q < Q`
coprime to `b`, for every `Q ≤ X^{1−α} (log X)^{−2A−2}` (Maynard 2019, Proposition 7.1, for
`b = 10`). -/
theorem sum_abs_card_dvd_sub_le {b : ℕ} {D : Finset ℕ} (hD : ∀ d ∈ D, d < b)
    (hcons : ∃ d, d ∈ D ∧ d + 1 ∈ D) {α C₀ : ℝ} (hα : α < 1 / 2) (hL1 : HasL1Bound b D α C₀)
    (A : ℝ) (hA : 0 < A) :
    ∃ C : ℝ, ∀ (k : ℕ) (Q : ℝ), 2 ≤ k →
      Q ≤ (b : ℝ) ^ ((1 - α) * k) * Real.log ((b : ℝ) ^ k) ^ (-2 * A - 2) →
      (∑ q ∈ Finset.Ico 1 ⌈Q⌉₊ with q.Coprime b,
          |(((restrictedDigits b D k).filter fun n => q ∣ n ∧ n.Coprime b).card : ℝ)
            - (((restrictedDigits b D k).filter fun n => n.Coprime b).card : ℝ) / q|
        ≤ C * (D.card : ℝ) ^ k * Real.log ((b : ℝ) ^ k) ^ (-A)) ∧
      ∑ q ∈ Finset.Ico 1 ⌈Q⌉₊ with q.Coprime b,
          |(((restrictedDigits b D k).filter fun n => q ∣ n).card : ℝ) - (D.card : ℝ) ^ k / q|
        ≤ C * (D.card : ℝ) ^ k * Real.log ((b : ℝ) ^ k) ^ (-A) := by
  sorry

/-- Gelfond's theorem on the sum of digits in arithmetic progressions (2.3), with Gelfond's
exponent `λ(b, m) = log(b sin(π/(2m)) / sin(π/(2bm))) / (2 log b)` and a constant depending on `b`
and `m` only (Gelfond 1968, Théorème I). -/
theorem gelfond_digitSum (b m : ℕ) (hb : 2 ≤ b) (hm : 2 ≤ m) (h : Nat.Coprime m (b - 1)) :
    ∃ C : ℝ, ∀ (N k : ℕ) (l a : ℤ), 1 ≤ N → 1 ≤ k →
      |(((Finset.range N).filter fun n : ℕ =>
            (n : ℤ) ≡ l [ZMOD k] ∧ (digitSum b n : ℤ) ≡ a [ZMOD m]).card : ℝ)
          - (N : ℝ) / (k * m)|
        ≤ C * (N : ℝ) ^ (Real.log (b * Real.sin (Real.pi / (2 * m)) /
            Real.sin (Real.pi / (2 * b * m))) / (2 * Real.log b)) := by
  sorry

end Layer2

/-! ## Layer 3: primes with restricted digits in large bases -/

section Layer3

/-- The constant `κ_D = (b/|D|) · #{d ∈ D : gcd(d, b) = 1} / φ(b)` (3.3). -/
def kappa (b : ℕ) (D : Finset ℕ) : ℝ :=
  (b : ℝ) / D.card * ((D.filter fun d => Nat.Coprime d b).card : ℝ) / b.totient

/-- Primes with restricted digits when the one-digit exponent is below `1/5` (3.4). -/
theorem sum_vonMangoldt_restrictedDigits (b : ℕ) (hb : 2 ≤ b) (D : Finset ℕ)
    (hD : ∀ d ∈ D, d < b) (hcons : ∃ d, d ∈ D ∧ d + 1 ∈ D)
    (hα : Real.log (digitL1 b D / D.card) / Real.log b < 1 / 5) (A : ℝ) (hA : 0 < A) :
    ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k →
      |∑ n ∈ restrictedDigits b D k, ArithmeticFunction.vonMangoldt n
          - kappa b D * (D.card : ℝ) ^ k| ≤ C * (D.card : ℝ) ^ k * (k : ℝ) ^ (-A) := by
  sorry

/-- Maynard's theorem for one missing digit in a base exceeding two million (3.4). -/
theorem sum_vonMangoldt_missingDigit (b a₀ : ℕ) (hb : 2000000 < b) (ha : a₀ < b) (A : ℝ)
    (hA : 0 < A) :
    ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k →
      |∑ n ∈ restrictedDigits b (missingDigitSet b a₀) k, ArithmeticFunction.vonMangoldt n
          - kappa b (missingDigitSet b a₀) * ((b : ℝ) - 1) ^ k|
        ≤ C * ((b : ℝ) - 1) ^ k * (k : ℝ) ^ (-A) := by
  sorry

end Layer3

/-! ## Layer 4: base 10, the Fourier input -/

section Layer4

/-- The first verified eigenvalue bound (4.1): a window certificate at exponent `1` with value
`224207/100000` and ratio bound `2`, a value below `10^{27/77}`. -/
theorem exists_windowCertificate_one (a₀ : ℕ) (ha : a₀ < 10) :
    ((224207 / 100000 : ℝ) ^ 77 < 10 ^ 27) ∧
      WindowCertificate 10 (missingDigitSet 10 a₀) 4 1 (224207 / 100000) 2 := by
  sorry

/-- The second verified eigenvalue bound (4.1): a window certificate at exponent `235/154` with
value `1368543/1000000` and ratio bound `2`, a value below `10^{59/433}`. -/
theorem exists_windowCertificate_moment (a₀ : ℕ) (ha : a₀ < 10) :
    ((1368543 / 1000000 : ℝ) ^ 433 < 10 ^ 59) ∧
      WindowCertificate 10 (missingDigitSet 10 a₀) 4 (235 / 154) (1368543 / 1000000) 2 := by
  sorry

/-- The `ℓ¹` bound with exponent `27/77` in base 10 (4.2). -/
theorem hasL1Bound_ten (a₀ : ℕ) (ha : a₀ < 10) :
    ∃ C : ℝ, HasL1Bound 10 (missingDigitSet 10 a₀) (27 / 77) C := by
  sorry

end Layer4

/-! ## Layer 6: base 10, the sieve and Maynard's theorem -/

section Layer6

/-- Maynard's theorem: the number of primes below `X` with no decimal digit `a₀` is of order
`X^{log 9/log 10}/log X` (6.3). -/
theorem maynard_missingDigit (a₀ : ℕ) (ha : a₀ < 10) :
    ∃ c₁ > 0, ∃ c₂ : ℝ, ∀ X : ℝ, 4 ≤ X →
      c₁ * X ^ (Real.log 9 / Real.log 10) / Real.log X
          ≤ (((Finset.range ⌈X⌉₊).filter fun p : ℕ => p.Prime ∧ a₀ ∉ Nat.digits 10 p).card : ℝ) ∧
        (((Finset.range ⌈X⌉₊).filter fun p : ℕ => p.Prime ∧ a₀ ∉ Nat.digits 10 p).card : ℝ)
          ≤ c₂ * X ^ (Real.log 9 / Real.log 10) / Real.log X := by
  sorry

/-- There are infinitely many primes with no decimal digit `d` (6.3). For `d ≥ 10` the condition is
empty. -/
theorem infinite_primes_missingDigit (d : ℕ) :
    {p : ℕ | p.Prime ∧ d ∉ Nat.digits 10 p}.Infinite := by
  sorry

end Layer6

end TauCetiRoadmap.DigitalFunctionsAndPrimes
