module

public import Mathlib
public import TauCeti.NumberTheory.CircleMethod.AdditiveCharacter
public import TauCetiRoadmap.PrimeDetectingSieves.Suggested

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
* uniform bounds quantify their constants before the uniform parameters;
* the comparison family of the base-10 layers is the `ComparisonFamily` of the suggested
  signatures of PrimeDetectingSieves, imported from that roadmap's `Suggested.lean`; the digit
  family is indexed by `k : ℕ` with `X = 10^(k+1)`, so that index `k` is the README's `k + 1`.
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

/-- Gelfond's theorem on the sum of digits in arithmetic progressions (2.3). -/
theorem gelfond_digitSum (b m : ℕ) (hb : 2 ≤ b) (hm : 2 ≤ m) (h : Nat.Coprime m (b - 1)) :
    ∃ lam < (1 : ℝ), ∃ C : ℝ, ∀ (N k : ℕ) (l a : ℤ), 1 ≤ N → 1 ≤ k →
      |(((Finset.range N).filter fun n : ℕ =>
            (n : ℤ) ≡ l [ZMOD k] ∧ (digitSum b n : ℤ) ≡ a [ZMOD m]).card : ℝ)
          - (N : ℝ) / (k * m)| ≤ C * (N : ℝ) ^ lam := by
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

/-! ## Layers 4 to 6: base 10 -/

section BaseTen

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

/-- The constant `κ_𝒜`: `10/9` if `gcd(a₀, 10) ≠ 1` and `5/6` otherwise (Convention 8). -/
def kappaTen (a₀ : ℕ) : ℝ := if Nat.Coprime a₀ 10 then 5 / 6 else 10 / 9

/-- The digit family (5.6): index `k`, scale `X = 10^(k+1)`, modulus `P = 10`, `a` the indicator
of the elements of `𝒜_{k+1}` coprime to `10`, and `ρ = κ_𝒜 9^(k+1) / 10^(k+1)`. -/
def digitFamily (a₀ : ℕ) : TauCetiRoadmap.PrimeDetectingSieves.ComparisonFamily ℕ where
  l := atTop
  X k := 10 ^ (k + 1)
  P := 10
  a k n := if n ∈ restrictedDigits 10 (missingDigitSet 10 a₀) (k + 1) ∧ 1 ≤ n ∧ n.Coprime 10
    then 1 else 0
  ρ k := kappaTen a₀ * 9 ^ (k + 1) / 10 ^ (k + 1)
  three_le_X := sorry
  tendsto_X := sorry
  one_le_P := by norm_num
  a_nonneg := sorry
  a_le_one := sorry
  a_support := sorry
  ρ_pos := sorry
  tendsto_mass := sorry

/-- Sparsity (S) for the digit family (5.6). -/
theorem digitFamily_sparse (a₀ : ℕ) (ha : a₀ < 10) : (digitFamily a₀).Sparse := by
  sorry

/-- Type I information of level `50/77` for the digit family (4.4, 5.6). -/
theorem digitFamily_typeI (a₀ : ℕ) (ha : a₀ < 10) : (digitFamily a₀).TypeI (50 / 77) := by
  sorry

/-- Type II information on `[α₁, α₂]` for the digit family, for `9/25 < α₁ < α₂ < 17/40` (5.6). -/
theorem digitFamily_typeII (a₀ : ℕ) (ha : a₀ < 10) {α₁ α₂ : ℝ} (h₁ : 9 / 25 < α₁)
    (h₁₂ : α₁ < α₂) (h₂ : α₂ < 17 / 40) : (digitFamily a₀).TypeII α₁ α₂ := by
  sorry

/-- `x ∉ [a, b]`, written so that the regions of 6.2 are defined by strict inequalities. -/
def Avoids (a b x : ℝ) : Prop := x < a ∨ b < x

/-- The integrand `ω((1 − u − v)/v)/(u v²)` of `I₁, I₇, I₈` (6.2), with `(u, v) = (x 0, x 1)`. -/
def buchstabKernelTwo (x : Fin 2 → ℝ) : ℝ :=
  TauCetiRoadmap.PrimeDetectingSieves.buchstab ((1 - x 0 - x 1) / x 1) / (x 0 * x 1 ^ 2)

/-- The integrand `1/(u v (1 − u − v))` of `I₂` (6.2). -/
def rationalKernelTwo (x : Fin 2 → ℝ) : ℝ := 1 / (x 0 * x 1 * (1 - x 0 - x 1))

/-- The integrand `ω((1 − u − v − w)/w)/(u v w²)` of `I₃, I₄` (6.2). -/
def buchstabKernelThree (x : Fin 3 → ℝ) : ℝ :=
  TauCetiRoadmap.PrimeDetectingSieves.buchstab ((1 - x 0 - x 1 - x 2) / x 2) /
    (x 0 * x 1 * x 2 ^ 2)

/-- The integrand `ω((1 − u − v − w − t)/t)/(u v w t²)` of `I₅, I₆, I₉` (6.2). -/
def buchstabKernelFour (x : Fin 4 → ℝ) : ℝ :=
  TauCetiRoadmap.PrimeDetectingSieves.buchstab ((1 - x 0 - x 1 - x 2 - x 3) / x 3) /
    (x 0 * x 1 * x 2 * x 3 ^ 2)

/-- The region of `I₁` (6.2), with `(u, v) = (x 0, x 1)`. -/
def regionOne (θ₁ θ₂ : ℝ) : Set (Fin 2 → ℝ) :=
  {x | θ₂ - θ₁ < x 1 ∧ x 1 < x 0 ∧ x 0 < θ₁ ∧ x 1 < (1 - x 0) / 2 ∧ 1 - θ₁ < x 0 + x 1}

/-- The region of `I₂` (6.2). -/
def regionTwo (θ₁ θ₂ : ℝ) : Set (Fin 2 → ℝ) :=
  {x | θ₂ - θ₁ < x 1 ∧ x 1 < x 0 ∧ x 0 < θ₁ ∧ θ₂ < x 0 + x 1 ∧ x 0 + x 1 < 1 - θ₂ ∧
    1 - θ₁ < x 0 + 2 * x 1 ∧ x 0 + 2 * x 1 < 1}

/-- The regions `ℛ₁` (`small = true`, `v + w < θ₁`) and `ℛ₂` (`small = false`, `v + w > θ₂`) of
`I₃, I₄` (6.2), with `(u, v, w) = (x 0, x 1, x 2)`; here `w > v`. -/
def regionThree (small : Bool) (θ₁ θ₂ : ℝ) : Set (Fin 3 → ℝ) :=
  {x | θ₂ - θ₁ < x 1 ∧ x 1 < x 0 ∧ x 0 < θ₁ ∧ θ₂ < x 0 + x 1 ∧ x 0 + x 1 < 1 - θ₂ ∧
    1 - θ₁ < x 0 + 2 * x 1 ∧ x 0 + 2 * x 1 < 1 ∧ x 1 < x 2 ∧ x 2 < (1 - x 0 - x 1) / 2 ∧
    if small then x 1 + x 2 < θ₁ else θ₂ < x 1 + x 2}

/-- The conditions shared by `ℛ₃` and `ℛ₅` (6.2), with `(u, v, w, t) = (x 0, x 1, x 2, x 3)`:
`θ < t < w < v < u`, the three upper bounds, `θ₂ < u + v < 1 − θ₂` and no pair sum in
`[θ₁, θ₂]`. -/
def regionFourCommon (θ₁ θ₂ : ℝ) : Set (Fin 4 → ℝ) :=
  {x | θ₂ - θ₁ < x 3 ∧ x 3 < x 2 ∧ x 2 < x 1 ∧ x 1 < x 0 ∧ x 0 + 2 * x 1 < 1 - θ₁ ∧
    x 0 + x 1 + 2 * x 2 < 1 ∧ x 0 + x 1 + x 2 + 2 * x 3 < 1 ∧ θ₂ < x 0 + x 1 ∧
    x 0 + x 1 < 1 - θ₂ ∧ ∀ i j : Fin 4, i < j → Avoids θ₁ θ₂ (x i + x j)}

/-- The region `ℛ₃` of `I₅` (6.2). -/
def regionFive (θ₁ θ₂ : ℝ) : Set (Fin 4 → ℝ) := regionFourCommon θ₁ θ₂ ∩ {x | x 0 < θ₁}

/-- The region `ℛ₄` of `I₆` (6.2). -/
def regionSix (θ₁ θ₂ : ℝ) : Set (Fin 4 → ℝ) :=
  {x | θ₂ - θ₁ < x 3 ∧ x 3 < x 2 ∧ x 2 < x 1 ∧ x 1 < x 0 ∧ x 0 + x 1 < θ₁ ∧
    Avoids θ₁ θ₂ (∑ i, x i) ∧ Avoids (1 - θ₂) (1 - θ₁) (∑ i, x i) ∧
    ∀ j : Fin 4, Avoids θ₁ θ₂ (∑ i, x i - x j)}

/-- The region of `I₇` (6.2). -/
def regionSeven (θ₁ θ₂ : ℝ) : Set (Fin 2 → ℝ) :=
  {x | θ₂ < x 0 ∧ x 0 < 1 / 2 ∧ θ₂ - θ₁ < x 1 ∧ x 1 < (1 - x 0) / 2 ∧ 1 - θ₁ < x 0 + x 1}

/-- The region of `I₈` (6.2). -/
def regionEight (θ₁ θ₂ : ℝ) : Set (Fin 2 → ℝ) :=
  {x | θ₂ < x 0 ∧ x 0 < 1 / 2 ∧ θ₂ - θ₁ < x 1 ∧ x 1 < (1 - x 0) / 2 ∧ θ₂ < x 0 + x 1 ∧
    x 0 + x 1 < 1 - θ₂ ∧ 1 - θ₁ < x 0 + 2 * x 1}

/-- The region `ℛ₅` of `I₉` (6.2). -/
def regionNine (θ₁ θ₂ : ℝ) : Set (Fin 4 → ℝ) :=
  regionFourCommon θ₁ θ₂ ∩ {x | θ₂ < x 0 ∧ x 0 < 1 / 2}

/-- The nine integrals `I₁, …, I₉` of 6.2, indexed by `Fin 9`. -/
def buchstabIntegral (θ₁ θ₂ : ℝ) : Fin 9 → ℝ
  | 0 => ∫ x in regionOne θ₁ θ₂, buchstabKernelTwo x
  | 1 => ∫ x in regionTwo θ₁ θ₂, rationalKernelTwo x
  | 2 => ∫ x in regionThree true θ₁ θ₂, buchstabKernelThree x
  | 3 => ∫ x in regionThree false θ₁ θ₂, buchstabKernelThree x
  | 4 => ∫ x in regionFive θ₁ θ₂, buchstabKernelFour x
  | 5 => ∫ x in regionSix θ₁ θ₂, buchstabKernelFour x
  | 6 => ∫ x in regionSeven θ₁ θ₂, buchstabKernelTwo x
  | 7 => ∫ x in regionEight θ₁ θ₂, buchstabKernelTwo x
  | 8 => ∫ x in regionNine θ₁ θ₂, buchstabKernelFour x

/-- The nine integrands are integrable on their regions, so that the Bochner integrals in
`buchstabIntegral` are the integrals of 6.2 and not the junk value `0`. -/
def BuchstabIntegrable (θ₁ θ₂ : ℝ) : Prop :=
  MeasureTheory.IntegrableOn buchstabKernelTwo (regionOne θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn rationalKernelTwo (regionTwo θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelThree (regionThree true θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelThree (regionThree false θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelFour (regionFive θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelFour (regionSix θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelTwo (regionSeven θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelTwo (regionEight θ₁ θ₂) ∧
    MeasureTheory.IntegrableOn buchstabKernelFour (regionNine θ₁ θ₂)

/-- The certified bound at the base point `(9/25, 17/40)` (6.2). -/
theorem buchstabIntegrals_base :
    BuchstabIntegrable (9 / 25) (17 / 40) ∧
      ∑ j, buchstabIntegral (9 / 25) (17 / 40) j ≤ 998 / 1000 := by
  sorry

/-- The bound at the perturbed parameters `(9/25 + ε, 17/40 − ε)` (6.2). -/
theorem buchstabIntegrals_lt_one :
    ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ →
      BuchstabIntegrable (9 / 25 + ε) (17 / 40 - ε) ∧
        ∑ j, buchstabIntegral (9 / 25 + ε) (17 / 40 - ε) j ≤ 999 / 1000 := by
  sorry

/-- The lower bound for the primes of the digit family (6.3): at least `(1/1000 + o(1)) M/log X`.
-/
theorem digitFamily_primes_ge (a₀ : ℕ) (ha : a₀ < 10) :
    ∀ ε > 0, ∀ᶠ k in atTop,
      (1 / 1000 - ε) * (digitFamily a₀).mass k / Real.log ((digitFamily a₀).X k)
        ≤ ∑ p ∈ Finset.range ⌈(digitFamily a₀).X k⌉₊ with p.Prime, (digitFamily a₀).a k p := by
  sorry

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

end BaseTen

end TauCetiRoadmap.DigitalFunctionsAndPrimes
