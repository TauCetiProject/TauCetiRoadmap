module

public import Mathlib

/-!
# Schnirelmann density, additive bases and sums of boundedly many primes: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`, which numbers its sections `n.m`. The declarations below state the milestones against
the pinned Mathlib, so that contributors and reviewers converge on names and signatures. Every
headline theorem of the README is statable at the pins and is stated here. Discharging all of them
finishes neither a layer nor the roadmap. `sorry` marks goals, not results.

Design choices made explicit here:

* the density is Mathlib's `schnirelmannDensity`, the infimum over `n ≥ 1` of
  `#{a ∈ Ioc 0 n | a ∈ A} / n`; the element `0` is never counted;
* `A + B`, `h • A` and `∑ i ∈ s, A i` are Mathlib's pointwise operations on `Set ℕ`, so `h • A` is
  the set of sums of `h` elements of `A`, not the set of multiples of `h`;
* a summand that may be omitted is expressed by `0 ∈ A` or by `insert 0 A`, never built into `+`;
* "`A` is a basis of order `h`" is written `h • A = Set.univ`, with no new predicate;
* decidability of membership is classical throughout.
-/

@[expose] public section

noncomputable section

open Finset
open scoped Classical Pointwise

namespace TauCetiRoadmap.SchnirelmannDensityAndAdditiveBases

/-! ## Layer 0: sumsets and counting on the natural numbers -/

section Layer0

/-- **0.1** Sums of `h` elements of `A ∪ {0}` are the sums of at most `h` elements of `A`. -/
theorem mem_nsmul_insert_zero_iff (A : Set ℕ) (h n : ℕ) :
    n ∈ h • (insert 0 A : Set ℕ) ↔
      ∃ s : Multiset ℕ, (∀ a ∈ s, a ∈ A) ∧ s.card ≤ h ∧ s.sum = n := by
  sorry

/-- **0.1** A basis of some order contains `0` and `1`. -/
theorem zero_mem_and_one_mem_of_nsmul_eq_univ {A : Set ℕ} {h : ℕ} (hA : h • A = Set.univ) :
    0 ∈ A ∧ 1 ∈ A := by
  sorry

/-- **0.1** A basis of order `h` is a basis of every larger order. -/
theorem nsmul_eq_univ_of_le {A : Set ℕ} {h k : ℕ} (hA : h • A = Set.univ) (hk : h ≤ k) :
    k • A = Set.univ := by
  sorry

/-- **0.2** The Schnirelmann density is positive exactly when `1 ∈ A` and `A` has positive lower
asymptotic density. -/
theorem schnirelmannDensity_pos_iff (A : Set ℕ) :
    0 < schnirelmannDensity A ↔
      1 ∈ A ∧ ∃ c : ℝ, 0 < c ∧ ∃ N₀ : ℕ, ∀ n : ℕ, N₀ ≤ n →
        c * n ≤ (#{a ∈ Ioc 0 n | a ∈ A} : ℝ) := by
  sorry

end Layer0

/-! ## Layer 1: Schnirelmann's inequality and Schnirelmann's basis theorem -/

section Layer1

/-- **1.1** The gap count: `(A + B)(n) ≥ A(n) + σ(B) (n - A(n))`. -/
theorem card_add_density_mul_gaps_le (A B : Set ℕ) (hA : 0 ∈ A) (hB : 0 ∈ B) (n : ℕ) :
    (#{a ∈ Ioc 0 n | a ∈ A} : ℝ) +
        schnirelmannDensity B * ((n : ℝ) - (#{a ∈ Ioc 0 n | a ∈ A} : ℝ)) ≤
      (#{c ∈ Ioc 0 n | c ∈ A + B} : ℝ) := by
  sorry

/-- **1.2** Schnirelmann's inequality. -/
theorem schnirelmannDensity_add_sub_mul_le (A B : Set ℕ) (hA : 0 ∈ A) (hB : 0 ∈ B) :
    schnirelmannDensity A + schnirelmannDensity B - schnirelmannDensity A * schnirelmannDensity B ≤
      schnirelmannDensity (A + B) := by
  sorry

/-- **1.2** Schnirelmann's inequality for a finite family, in product form. -/
theorem one_sub_schnirelmannDensity_sum_le {ι : Type*} (s : Finset ι) (A : ι → Set ℕ)
    (hA : ∀ i ∈ s, 0 ∈ A i) :
    1 - schnirelmannDensity (∑ i ∈ s, A i) ≤ ∏ i ∈ s, (1 - schnirelmannDensity (A i)) := by
  sorry

/-- **1.3** Density at least `1/2` gives a basis of order `2`. This is Mathlib's
`add_eq_univ_of_one_le_schirelmannDensity_add_schnirelmannDensity` at `B = A`, stated as a check
that `2 • A` is `A + A`. -/
theorem two_nsmul_eq_univ_of_half_le (A : Set ℕ) (hA : 0 ∈ A)
    (h : 1 / 2 ≤ schnirelmannDensity A) : 2 • A = Set.univ := by
  sorry

/-- **1.3** Schnirelmann's basis theorem with the order its proof gives. -/
theorem nsmul_eq_univ_of_one_sub_pow_le (A : Set ℕ) (hA : 0 ∈ A) (k : ℕ)
    (hk : (1 - schnirelmannDensity A) ^ k ≤ 1 / 2) : (2 * k) • A = Set.univ := by
  sorry

/-- **1.3** **Schnirelmann's basis theorem.** A set containing `0` with positive Schnirelmann
density is a basis of finite order. -/
theorem exists_nsmul_eq_univ (A : Set ℕ) (hA : 0 ∈ A) (hpos : 0 < schnirelmannDensity A) :
    ∃ h : ℕ, h • A = Set.univ := by
  sorry

end Layer1

/-! ## Layer 2: lower density and asymptotic bases -/

section Layer2

/-- **2.1** For `0 ∈ A` with no common divisor above `1`, some `h • A` contains two consecutive
integers. -/
theorem exists_consecutive_mem_nsmul (A : Set ℕ) (hA : 0 ∈ A)
    (hgcd : ∀ d : ℕ, (∀ a ∈ A, d ∣ a) → d = 1) :
    ∃ h v : ℕ, v ∈ h • A ∧ v + 1 ∈ h • A := by
  sorry

/-- **2.2** If `0 ∈ A`, the elements of `A` have no common divisor above `1`, and some `k • A` has
positive lower asymptotic density, then some `h • A` contains every large integer. -/
theorem exists_forall_ge_mem_nsmul (A : Set ℕ) (hA : 0 ∈ A)
    (hgcd : ∀ d : ℕ, (∀ a ∈ A, d ∣ a) → d = 1) (k : ℕ) (c : ℝ) (hc : 0 < c) (N₀ : ℕ)
    (hdens : ∀ n : ℕ, N₀ ≤ n → c * n ≤ (#{a ∈ Ioc 0 n | a ∈ k • A} : ℝ)) :
    ∃ h N₁ : ℕ, ∀ n : ℕ, N₁ ≤ n → n ∈ h • A := by
  sorry

end Layer2

/-! ## Layer 3: Mann's theorem -/

section Layer3

/-- **3.1** Dyson's counting theorem, at full rank. -/
theorem mul_le_card_sum_of_forall_le {ι : Type*} (s : Finset ι) (A : ι → Set ℕ)
    (hA : ∀ i ∈ s, 0 ∈ A i) (n : ℕ) (γ : ℝ) (hγ : γ ≤ 1)
    (h : ∀ m ∈ Icc 1 n, γ * m ≤ ∑ i ∈ s, (#{a ∈ Ioc 0 m | a ∈ A i} : ℝ)) :
    γ * n ≤ (#{c ∈ Ioc 0 n | c ∈ ∑ i ∈ s, A i} : ℝ) := by
  sorry

/-- **3.2** **Mann's `α + β` theorem.** -/
theorem min_one_schnirelmannDensity_add_le (A B : Set ℕ) (hA : 0 ∈ A) (hB : 0 ∈ B) :
    min 1 (schnirelmannDensity A + schnirelmannDensity B) ≤ schnirelmannDensity (A + B) := by
  sorry

/-- **3.2** Mann's theorem for a finite family. -/
theorem min_one_sum_schnirelmannDensity_le {ι : Type*} (s : Finset ι) (A : ι → Set ℕ)
    (hA : ∀ i ∈ s, 0 ∈ A i) :
    min 1 (∑ i ∈ s, schnirelmannDensity (A i)) ≤ schnirelmannDensity (∑ i ∈ s, A i) := by
  sorry

/-- **3.3** The order of a basis from its density. -/
theorem nsmul_eq_univ_of_one_le_mul (A : Set ℕ) (hA : 0 ∈ A) (h : ℕ)
    (hh : 1 ≤ h * schnirelmannDensity A) : h • A = Set.univ := by
  sorry

/-- **3.3** The order in `nsmul_eq_univ_of_one_le_mul` is best possible for every density `1/m`. -/
theorem modEq_one_basis_sharp (m : ℕ) (hm : 1 ≤ m) :
    schnirelmannDensity (insert 0 {n : ℕ | n ≡ 1 [MOD m]}) = (m : ℝ)⁻¹ ∧
      m • (insert 0 {n : ℕ | n ≡ 1 [MOD m]} : Set ℕ) = Set.univ ∧
      ∀ h < m, m ∉ h • (insert 0 {n : ℕ | n ≡ 1 [MOD m]} : Set ℕ) := by
  sorry

/-- **3.4** Mann's fundamental theorem: only the integers missing from `A + B` are tested. -/
theorem mul_le_card_add_of_forall_notMem (A B : Set ℕ) (hA : 0 ∈ A) (hB : 0 ∈ B) (n : ℕ)
    (γ : ℝ) (hγ : γ ≤ 1)
    (h : ∀ m ∈ Icc 1 n, m ∉ A + B →
      γ * m ≤ (#{a ∈ Ioc 0 m | a ∈ A} : ℝ) + (#{b ∈ Ioc 0 m | b ∈ B} : ℝ)) :
    γ * n ≤ (#{c ∈ Ioc 0 n | c ∈ A + B} : ℝ) := by
  sorry

end Layer3

/-! ## Layer 4: sums of boundedly many primes -/

section Layer4

/-- **4.1** `r(n)`, the number of primes `p` with `n - p` prime, in the range used by
`SieveApplications.twin_goldbach_upper` of SieveMethodsAndPrimePatterns. -/
def primePairCount (n : ℕ) : ℕ :=
  #{p ∈ Icc 2 (n - 2) | p.Prime ∧ (n - p).Prime}

/-- **4.1** The sieve bound for `r(n)`, uniform over `n ≤ N`, from
`SieveApplications.twin_goldbach_upper`. -/
theorem primePairCount_le : ∃ C : ℝ, ∀ N n : ℕ, 2 ≤ N → n ≤ N →
    (primePairCount n : ℝ) ≤ C * N / Real.log N ^ 2 *
      ∏ p ∈ n.primeFactors with p ≠ 2, ((p : ℝ) - 1) / ((p : ℝ) - 2) := by
  sorry

/-- **4.2** The mean value of `∏_{p ∣ n} (1 + a(p))` is bounded when `∑ a(p)/p` converges. -/
theorem sum_prod_primeFactors_one_add_le (a : ℕ → ℝ) (ha : ∀ p : ℕ, p.Prime → 0 ≤ a p)
    (hs : Summable fun p : Nat.Primes => a p / (p : ℕ)) (N : ℕ) :
    ∑ n ∈ Icc 1 N, ∏ p ∈ n.primeFactors, (1 + a p) ≤
      N * Real.exp (∑' p : Nat.Primes, a p / (p : ℕ)) := by
  sorry

/-- **4.3** The second moment of `r`. -/
theorem sum_primePairCount_sq_le : ∃ C : ℝ, ∀ N : ℕ, 2 ≤ N →
    ∑ n ∈ Icc 1 N, (primePairCount n : ℝ) ^ 2 ≤ C * N ^ 3 / Real.log N ^ 4 := by
  sorry

/-- **4.4** If a set `Q` of primes has at least `c x / log x` elements up to every large `x`, then
`Q + Q` has positive lower asymptotic density. -/
theorem exists_mul_le_card_add_self (Q : Set ℕ) (hQ : ∀ q ∈ Q, q.Prime) (c : ℝ) (hc : 0 < c)
    (N₀ : ℕ) (hdens : ∀ x : ℕ, N₀ ≤ x → c * x / Real.log x ≤ (#{q ∈ Ioc 0 x | q ∈ Q} : ℝ)) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ N₁ : ℕ, ∀ N : ℕ, N₁ ≤ N →
      δ * N ≤ (#{n ∈ Ioc 0 N | n ∈ Q + Q} : ℝ) := by
  sorry

/-- **4.5** For a set `Q` of primes as in 4.4, every large integer is a sum of at most
`h` elements of `Q`. -/
theorem exists_forall_ge_mem_nsmul_insert_zero (Q : Set ℕ) (hQ : ∀ q ∈ Q, q.Prime) (c : ℝ)
    (hc : 0 < c) (N₀ : ℕ)
    (hdens : ∀ x : ℕ, N₀ ≤ x → c * x / Real.log x ≤ (#{q ∈ Ioc 0 x | q ∈ Q} : ℝ)) :
    ∃ h N₁ : ℕ, ∀ n : ℕ, N₁ ≤ n → n ∈ h • (insert 0 Q : Set ℕ) := by
  sorry

/-- **4.6** The set of `0`, `1` and the sums of two primes has positive Schnirelmann density. -/
theorem schnirelmannDensity_zero_one_primes_add_primes_pos :
    0 < schnirelmannDensity
      ({0, 1} ∪ ({p : ℕ | p.Prime} + {p : ℕ | p.Prime}) : Set ℕ) := by
  sorry

/-- **4.6** **Schnirelmann's theorem.** There is an `H` such that every integer `n ≥ 2` is a sum of
at most `H` primes. -/
theorem exists_card_primes_sum_eq :
    ∃ H : ℕ, ∀ n : ℕ, 2 ≤ n →
      ∃ s : Multiset ℕ, (∀ p ∈ s, p.Prime) ∧ s.card ≤ H ∧ s.sum = n := by
  sorry

end Layer4

end TauCetiRoadmap.SchnirelmannDensityAndAdditiveBases
