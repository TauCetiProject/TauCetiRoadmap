module

public import Mathlib
public import TauCeti.NumberTheory.CircleMethod.AdditiveCharacter
public import TauCeti.NumberTheory.CircleMethod.Arcs
public import TauCeti.NumberTheory.CircleMethod.PrimeExpSum
public import TauCeti.NumberTheory.CircleMethod.RamanujanSum

/-!
# Primes and powers of two: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`, which numbers its sections `n.m`. The declarations below state the milestones against
the pinned Mathlib and Tau Ceti, so that contributors and reviewers converge on names and
signatures. Every headline theorem of the README is statable at the pins and is stated here.
Discharging all of them finishes neither a layer nor the roadmap. `sorry` marks goals, not results.

Design choices made explicit here:

* the order of a base modulo `d` is Mathlib's `orderOf (a : ZMod d)`;
* exponents of powers start at `1`; the statements of Layer 2 that exclude representations also
  exclude the exponent `0`;
* `L` is `Nat.log 2 N`, the integer part of the logarithm of `N` to the base `2`;
* representations are counted as ordered tuples, through `powTuples` and `powTwoSum`;
* a constant that is uniform in a variable is quantified before it: in Layer 5 the constant `C` is
  chosen before the number `k` of powers of two, and the threshold `N₀` after `k`;
* the arcs are Tau Ceti's `majorArcs N P` and `minorArcs N P`, of half-width `P / N`;
* `S(α)` is Tau Ceti's `primeExpSum`, the sum of `Λ(n) e(n α)` over `1 ≤ n ≤ N`.
-/

@[expose] public section

noncomputable section

open Finset MeasureTheory Filter
open scoped Classical Topology ArithmeticFunction.Moebius ArithmeticFunction.vonMangoldt

namespace TauCetiRoadmap.PrimesAndPowersOfTwo

open TauCeti (primeExpSum)

/-! ## Layer 0: the order of a base modulo `d`, and Romanov's series -/

section Layer0

/-- **0.1** `d` divides `a ^ k - 1` exactly when the order of `a` modulo `d` divides `k`. This is a
sanity check: it is Mathlib's `orderOf_dvd_iff_pow_eq_one`, rewritten for natural numbers. -/
theorem dvd_pow_sub_one_iff_orderOf_dvd {a : ℕ} (ha : 1 ≤ a) (d k : ℕ) :
    d ∣ a ^ k - 1 ↔ orderOf (a : ZMod d) ∣ k := by
  sorry

/-- **0.1** The order of `a` modulo `d` is more than `log d / log a`. -/
theorem lt_pow_orderOf {a d : ℕ} (ha : 2 ≤ a) (hd : 1 ≤ d) (had : a.Coprime d) :
    d < a ^ orderOf (a : ZMod d) := by
  sorry

/-- **0.1** Among `K` consecutive exponents from `1` on, at most `K / e + 1` give a prescribed
residue modulo `d`, where `e` is the order of `a` modulo `d`. -/
theorem card_filter_pow_modEq_le {a d : ℕ} (hd : 1 ≤ d) (had : a.Coprime d) (b K : ℕ) :
    (#{k ∈ Icc 1 K | a ^ k ≡ b [MOD d]} : ℝ) ≤ K / orderOf (a : ZMod d) + 1 := by
  sorry

/-- **0.2** The squarefree `q` prime to `a` for which the order of `a` is at most `x` have
`∑ q / φ(q)² ≤ C log x`. -/
theorem sum_div_totient_sq_le (a : ℕ) (ha : 2 ≤ a) :
    ∃ C : ℝ, ∀ x : ℝ, 2 ≤ x → ∀ s : Finset ℕ,
      (∀ q ∈ s, Squarefree q ∧ a.Coprime q ∧ (orderOf (a : ZMod q) : ℝ) ≤ x) →
        ∑ q ∈ s, (q : ℝ) / (q.totient : ℝ) ^ 2 ≤ C * Real.log x := by
  sorry

/-- **0.2** Romanov's series, with any positive power of the order in the denominator. -/
theorem summable_div_totient_sq_mul_orderOf_rpow (a : ℕ) (ha : 2 ≤ a) (s : ℝ) (hs : 0 < s) :
    Summable fun q : ℕ => if Squarefree q ∧ a.Coprime q then
      (q : ℝ) / ((q.totient : ℝ) ^ 2 * (orderOf (a : ZMod q) : ℝ) ^ s) else 0 := by
  sorry

end Layer0

/-! ## Layer 1: Romanov's theorem -/

section Layer1

/-- **1.1** The number of representations `n = p + a ^ k` with `p` prime and `k ≥ 1`, for
`a ≥ 2`. The subtraction is that of natural numbers; when `a ^ k ≥ n` the difference is `0`. -/
def primeAddPowCount (a n : ℕ) : ℕ :=
  #{k ∈ Icc 1 n | (n - a ^ k).Prime}

/-- **1.1** The number of solutions of `p + a ^ k = q + a ^ l` in primes `p, q ≤ X` and exponents
`1 ≤ k, l ≤ K`. -/
theorem card_prime_add_pow_eq_le (a : ℕ) (ha : 2 ≤ a) :
    ∃ C : ℝ, ∀ X K : ℕ, 2 ≤ X →
      (#{x ∈ (Icc 1 X ×ˢ Icc 1 X) ×ˢ (Icc 1 K ×ˢ Icc 1 K) |
          x.1.1.Prime ∧ x.1.2.Prime ∧ x.1.1 + a ^ x.2.1 = x.1.2 + a ^ x.2.2} : ℝ) ≤
        C * (X * K / Real.log X + X * K ^ 2 / Real.log X ^ 2) := by
  sorry

/-- **1.1** The second moment of the number of representations. -/
theorem sum_primeAddPowCount_sq_le (a : ℕ) (ha : 2 ≤ a) :
    ∃ C : ℝ, ∀ N : ℕ, ∑ n ∈ Icc 1 N, (primeAddPowCount a n : ℝ) ^ 2 ≤ C * N := by
  sorry

/-- **1.2** The first moment of the number of representations. -/
theorem exists_mul_le_sum_primeAddPowCount (a : ℕ) (ha : 2 ≤ a) :
    ∃ c : ℝ, 0 < c ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      c * N ≤ ∑ n ∈ Icc 1 N, (primeAddPowCount a n : ℝ) := by
  sorry

/-- **1.3** **Romanov's theorem.** For every `a ≥ 2` the integers `p + a ^ k`, with `p` prime and
`k ≥ 1`, have positive lower asymptotic density. -/
theorem romanov (a : ℕ) (ha : 2 ≤ a) :
    ∃ c : ℝ, 0 < c ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      c * N ≤ (#{n ∈ Icc 1 N | ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ n = p + a ^ k} : ℝ) := by
  sorry

end Layer1

/-! ## Layer 2: covering congruences and Erdős's progression -/

section Layer2

/-- **2.1** The residue classes `r i` modulo `m i`, for `i ∈ s`, form a system of covering
congruences: the moduli are greater than `1` and distinct, and every integer lies in a class. -/
def IsCoveringSystem {ι : Type*} (s : Finset ι) (r m : ι → ℕ) : Prop :=
  (∀ i ∈ s, 1 < m i) ∧ Set.InjOn m s ∧ ∀ k : ℤ, ∃ i ∈ s, k ≡ r i [ZMOD m i]

/-- **2.1** Covering is decided on the integers from `0` up to a common multiple of the moduli. -/
theorem isCoveringSystem_iff_forall_lt {ι : Type*} (s : Finset ι) (r m : ι → ℕ) (M : ℕ)
    (hM : 0 < M) (hm : ∀ i ∈ s, m i ∣ M) :
    IsCoveringSystem s r m ↔ (∀ i ∈ s, 1 < m i) ∧ Set.InjOn m s ∧
      ∀ k < M, ∃ i ∈ s, k ≡ r i [MOD m i] := by
  sorry

/-- **2.1** The reciprocals of the moduli of a covering system add up to at least `1`. -/
theorem IsCoveringSystem.one_le_sum_inv {ι : Type*} {s : Finset ι} {r m : ι → ℕ}
    (h : IsCoveringSystem s r m) : 1 ≤ ∑ i ∈ s, (m i : ℝ)⁻¹ := by
  sorry

/-- **2.1** Erdős's covering system: `0 mod 2`, `0 mod 3`, `1 mod 4`, `3 mod 8`, `7 mod 12`,
`23 mod 24`. -/
theorem isCoveringSystem_erdos :
    IsCoveringSystem (univ : Finset (Fin 6)) ![0, 0, 1, 3, 7, 23] ![2, 3, 4, 8, 12, 24] := by
  sorry

/-- **2.2** If `p i` divides `a ^ m i - 1` for a covering system `r i mod m i`, and
`n ≡ a ^ r i` modulo `p i` for every `i`, then every `n - a ^ k` is divisible by some `p i`. -/
theorem IsCoveringSystem.exists_dvd_sub_pow {ι : Type*} {s : Finset ι} {r m : ι → ℕ}
    (h : IsCoveringSystem s r m) (a : ℕ) (p : ι → ℕ) (hp : ∀ i ∈ s, a ^ m i ≡ 1 [MOD p i])
    (n : ℤ) (hn : ∀ i ∈ s, n ≡ (a : ℤ) ^ r i [ZMOD p i]) (k : ℕ) :
    ∃ i ∈ s, (p i : ℤ) ∣ n - (a : ℤ) ^ k := by
  sorry

/-- **2.2** A covering system together with distinct primes `p i ∣ 2 ^ m i - 1` gives a
progression of odd numbers, none of which is a prime plus a power of two. -/
theorem IsCoveringSystem.exists_progression {ι : Type*} {s : Finset ι} {r m : ι → ℕ}
    (h : IsCoveringSystem s r m) (p : ι → ℕ) (hp : ∀ i ∈ s, (p i).Prime) (hinj : Set.InjOn p s)
    (hdvd : ∀ i ∈ s, p i ∣ 2 ^ m i - 1) :
    ∃ b M : ℕ, 0 < M ∧ Even M ∧ Odd b ∧
      ∀ t q k : ℕ, q.Prime → b + M * t ≠ q + 2 ^ k := by
  sorry

/-- **2.3** **Erdős's progression.** Every `7629217 + 11184810 t` is odd and is not the sum of a
prime and a power of two, the power `1` included. -/
theorem erdos_progression (t : ℕ) :
    Odd (7629217 + 11184810 * t) ∧
      ∀ p k : ℕ, p.Prime → 7629217 + 11184810 * t ≠ p + 2 ^ k := by
  sorry

/-- **2.4** The odd integers that are not a prime plus a power of two have lower asymptotic
density at least `1 / 11184810`. -/
theorem div_sub_one_le_card_odd_ne_prime_add_two_pow (N : ℕ) :
    (N : ℝ) / 11184810 - 1 ≤
      (#{n ∈ Icc 1 N | Odd n ∧ ∀ p k : ℕ, p.Prime → n ≠ p + 2 ^ k} : ℝ) := by
  sorry

/-- **2.4** The integers `p + 2 ^ k`, with `p` prime and `k ≥ 1`, have upper asymptotic density
at most `1 / 2 - 1 / 11184810`. -/
theorem card_prime_add_two_pow_le (ε : ℝ) (hε : 0 < ε) :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (#{n ∈ Icc 1 N | ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ n = p + 2 ^ k} : ℝ) ≤
        (1 / 2 - 1 / 11184810 + ε) * N := by
  sorry

end Layer2

/-! ## Layer 3: sums of powers of two -/

section Layer3

/-- **3.1** `G(α) = ∑_{ν = 1}^{L} e(2 ^ ν α)`. -/
def powTwoExpSum (L : ℕ) (α : ℝ) : ℂ :=
  ∑ ν ∈ Icc 1 L, TauCeti.expTwoPiI ((2 : ℝ) ^ ν * α)

/-- **3.1** If `|G(α)| ≥ (1 - η) L`, the binary digits `⌊2 ^ ν α⌋ mod 2` of `α` change at most
`C η L` times for `ν` between `2` and `L`. -/
theorem card_digit_changes_le :
    ∃ C : ℝ, ∀ (L : ℕ) (η α : ℝ), 0 ≤ η → η ≤ 1 → (1 - η) * L ≤ ‖powTwoExpSum L α‖ →
      (#{ν ∈ Icc 2 L | ⌊(2 : ℝ) ^ ν * α⌋ % 2 ≠ ⌊(2 : ℝ) ^ (ν + 1) * α⌋ % 2} : ℝ) ≤ C * η * L := by
  sorry

/-- **3.1** The set where `|G(α)| ≥ (1 - η) L` has measure at most
`C 2 ^ ((C η log (e / η) - 1) L)`. -/
theorem volume_large_powTwoExpSum_le :
    ∃ C : ℝ, 0 < C ∧ ∀ (L : ℕ) (η : ℝ), 0 ≤ η → η ≤ 1 →
      volume.real {α : ℝ | α ∈ Set.Icc 0 1 ∧ (1 - η) * L ≤ ‖powTwoExpSum L α‖} ≤
        C * (2 : ℝ) ^ ((C * η * Real.log (Real.exp 1 / η) - 1) * L) := by
  sorry

/-- **3.2** At a reduced fraction with odd denominator `q > 1`, `G` is smaller than `L` by a
factor `1 - c / e(q)`, provided that `L` is at least the order `e(q)` of `2` modulo `q`. -/
theorem norm_powTwoExpSum_div_le :
    ∃ c : ℝ, 0 < c ∧ ∀ (q L : ℕ) (b : ℤ), 1 < q → Odd q → Int.gcd b q = 1 →
      orderOf (2 : ZMod q) ≤ L →
        ‖powTwoExpSum L (b / q)‖ ≤ (1 - c / orderOf (2 : ZMod q)) * L := by
  sorry

/-- **3.3** The `k`-tuples of exponents between `1` and `L`. -/
def powTuples (k L : ℕ) : Finset (Fin k → ℕ) :=
  Fintype.piFinset fun _ => Icc 1 L

/-- **3.3** The sum `2 ^ ν₁ + ⋯ + 2 ^ νₖ`. -/
def powTwoSum {k : ℕ} (ν : Fin k → ℕ) : ℕ :=
  ∑ i, 2 ^ ν i

/-- **3.3** `r_{k,k}(n)`: the number of pairs of `k`-tuples of exponents between `1` and `L` whose
sums of powers of two differ by `n`. -/
def powTwoDiffCount (k L : ℕ) (n : ℤ) : ℕ :=
  #{x ∈ powTuples k L ×ˢ powTuples k L | (powTwoSum x.1 : ℤ) - powTwoSum x.2 = n}

/-- **3.3** The finite Fourier expansion of `|G| ^ (2k)`. -/
theorem norm_powTwoExpSum_pow_eq_sum (k L : ℕ) (α : ℝ) :
    ((‖powTwoExpSum L α‖ ^ (2 * k) : ℝ) : ℂ) =
      ∑ x ∈ powTuples k L ×ˢ powTuples k L,
        TauCeti.expTwoPiI ((((powTwoSum x.1 : ℤ) - powTwoSum x.2 : ℤ) : ℝ) * α) := by
  sorry

/-- **3.3** The diagonal count, with a constant independent of `k`. -/
theorem powTwoDiffCount_zero_le (k L : ℕ) (hk : 2 ≤ k) :
    powTwoDiffCount k L 0 ≤ 2 * L ^ (2 * k - 2) := by
  sorry

/-- **3.3** The number of differences divisible by an odd `q`. -/
theorem card_dvd_powTwoSum_sub_le (k L q : ℕ) (hk : 1 ≤ k) (hq : Odd q) :
    (#{x ∈ powTuples k L ×ˢ powTuples k L |
        (q : ℤ) ∣ (powTwoSum x.1 : ℤ) - powTwoSum x.2} : ℝ) ≤
      (L : ℝ) ^ (2 * k) / orderOf (2 : ZMod q) + (L : ℝ) ^ (2 * k - 1) := by
  sorry

/-- **3.4** The mean value of `|n| / φ(|n|)` over the nonzero differences, uniform in `k`. -/
theorem sum_natAbs_div_totient_le :
    ∃ C : ℝ, ∀ k L : ℕ, 1 ≤ k → k ≤ 2 ^ L →
      ∑ x ∈ powTuples k L ×ˢ powTuples k L with powTwoSum x.1 ≠ powTwoSum x.2,
        (((powTwoSum x.1 : ℤ) - powTwoSum x.2).natAbs : ℝ) /
          ((powTwoSum x.1 : ℤ) - powTwoSum x.2).natAbs.totient ≤ C * (L : ℝ) ^ (2 * k) := by
  sorry

/-- **3.4** The same mean value with the weight of an exceptional conductor
`r = r₀`, `4 r₀` or `8 r₀`, `r₀` odd and squarefree. -/
theorem sum_natAbs_div_totient_mul_gcd_le :
    ∃ C : ℝ, ∀ k L r r₀ : ℕ, 1 ≤ k → k ≤ 2 ^ L → 1 < r → r ≤ 2 ^ L → Odd r₀ → Squarefree r₀ →
      (r = r₀ ∨ r = 4 * r₀ ∨ r = 8 * r₀) →
      ∑ x ∈ powTuples k L ×ˢ powTuples k L with powTwoSum x.1 ≠ powTwoSum x.2,
        (((powTwoSum x.1 : ℤ) - powTwoSum x.2).natAbs : ℝ) /
            ((powTwoSum x.1 : ℤ) - powTwoSum x.2).natAbs.totient *
          (r * (Nat.gcd r ((powTwoSum x.1 : ℤ) - powTwoSum x.2).natAbs).totient /
            (r.totient : ℝ) ^ 2) ≤
        C * (L : ℝ) ^ (2 * k) / Real.log r ^ (1 / 3 : ℝ) := by
  sorry

/-- **3.5** The singular series `𝔖₂(n) = ∑_q μ(q)² c_q(n) / φ(q)²` of the problem of two primes
with difference `n`. The term at `q = 0` is `0`. -/
def twinSingularSeries (n : ℤ) : ℝ :=
  ∑' q : ℕ, (μ q : ℝ) ^ 2 / (q.totient : ℝ) ^ 2 * (TauCeti.ramanujanSum q n).re

/-- **3.5** The series converges absolutely for `n ≠ 0`. -/
theorem summable_twinSingularSeries {n : ℤ} (hn : n ≠ 0) :
    Summable fun q : ℕ =>
      (μ q : ℝ) ^ 2 / (q.totient : ℝ) ^ 2 * (TauCeti.ramanujanSum q n).re := by
  sorry

/-- **3.5** The Euler product. -/
theorem hasProd_twinSingularSeries {n : ℤ} (hn : n ≠ 0) :
    HasProd (fun p : Nat.Primes => if ((p : ℕ) : ℤ) ∣ n then 1 + 1 / (((p : ℕ) : ℝ) - 1)
      else 1 - 1 / (((p : ℕ) : ℝ) - 1) ^ 2) (twinSingularSeries n) := by
  sorry

/-- **3.5** `𝔖₂(n)` vanishes at the odd integers. -/
theorem twinSingularSeries_eq_zero_of_odd {n : ℤ} (hn : Odd n) : twinSingularSeries n = 0 := by
  sorry

/-- **3.5** `0 ≤ 𝔖₂(n) ≤ |n| / φ(|n|)`. -/
theorem twinSingularSeries_nonneg_and_le {n : ℤ} (hn : n ≠ 0) :
    0 ≤ twinSingularSeries n ∧
      twinSingularSeries n ≤ (n.natAbs : ℝ) / n.natAbs.totient := by
  sorry

/-- **3.5** Truncation of the singular series. -/
theorem abs_sum_sub_twinSingularSeries_le :
    ∃ C : ℝ, ∀ (n : ℤ) (R : ℕ), n ≠ 0 → 1 ≤ R →
      |∑ q ∈ Icc 1 R, (μ q : ℝ) ^ 2 / (q.totient : ℝ) ^ 2 * (TauCeti.ramanujanSum q n).re -
          twinSingularSeries n| ≤
        C * ((n.natAbs : ℝ) / n.natAbs.totient) * #n.natAbs.divisors * (1 + Real.log R) / R := by
  sorry

/-- **3.6** The mean value of `𝔖₂` over the nonzero differences is `2`, up to a relative error
`O((log k)² / k)` with an absolute constant. -/
theorem abs_sum_twinSingularSeries_sub_le :
    ∃ C : ℝ, ∀ k : ℕ, 2 ≤ k → ∃ L₀ : ℕ, ∀ L : ℕ, L₀ ≤ L →
      |∑ x ∈ powTuples k L ×ˢ powTuples k L with powTwoSum x.1 ≠ powTwoSum x.2,
          twinSingularSeries ((powTwoSum x.1 : ℤ) - powTwoSum x.2) - 2 * (L : ℝ) ^ (2 * k)| ≤
        C * (Real.log k ^ 2 / k) * (L : ℝ) ^ (2 * k) := by
  sorry

end Layer3

/-! ## Layer 4: major arcs for the square of the prime sum -/

section Layer4

/-- **4.1** `β` is an exceptional zero of the primitive real nonprincipal character `χ` modulo
`q ≤ P`, at width `κ`. -/
def IsExceptionalAt (κ P : ℝ) {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ) : Prop :=
  χ.IsPrimitive ∧ χ ≠ 1 ∧ χ ^ 2 = 1 ∧ (q : ℝ) ≤ P ∧ 1 - κ / Real.log P ≤ β ∧ β < 1 ∧
    χ.LFunction (β : ℂ) = 0

/-- **4.1** For small `κ` there is at most one exceptional zero among all characters of conductor
at most `P`: any two have the same modulus, the same values and the same zero. -/
theorem exists_isExceptionalAt_unique :
    ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ : ℝ, 0 < κ → κ ≤ κ₀ → ∀ P : ℝ, 2 ≤ P →
      ∀ (q q' : ℕ) [NeZero q] [NeZero q'] (χ : DirichletCharacter ℂ q)
        (χ' : DirichletCharacter ℂ q') (β β' : ℝ),
        IsExceptionalAt κ P χ β → IsExceptionalAt κ P χ' β' →
          q = q' ∧ β = β' ∧ ∀ n : ℕ, χ (n : ZMod q) = χ' (n : ZMod q') := by
  sorry

/-- **4.1** The exceptional conductor tends to infinity with `P`. -/
theorem exists_lt_of_isExceptionalAt (κ : ℝ) (R : ℕ) :
    ∃ P₀ : ℝ, ∀ P : ℝ, P₀ ≤ P → ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (β : ℝ),
      IsExceptionalAt κ P χ β → R < q := by
  sorry

/-- **4.1** The conductor of a real primitive character is `r₀`, `4 r₀` or `8 r₀` with `r₀` odd
and squarefree. -/
theorem exists_eq_mul_squarefree_of_isPrimitive {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    (hχ : χ.IsPrimitive) (hreal : χ ^ 2 = 1) :
    ∃ r₀ : ℕ, Odd r₀ ∧ Squarefree r₀ ∧ (q = r₀ ∨ q = 4 * r₀ ∨ q = 8 * r₀) := by
  sorry

/-- **4.2** The expected value of `χ(n) Λ(n)` for a primitive character `χ`: it is `1` for the
character modulo `1`, `-n ^ (β - 1)` when `β` is the largest exceptional zero of `χ`, and `0` when
there is none. It is used only for `κ` so small that the exceptional zero is unique. -/
def mainCoeff (κ P : ℝ) {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (n : ℕ) : ℝ :=
  if χ = 1 then 1
  else if ∃ β : ℝ, IsExceptionalAt κ P χ β then
    -(n : ℝ) ^ (sSup {β : ℝ | IsExceptionalAt κ P χ β} - 1)
  else 0

/-- **4.2** Gallagher's prime number theorem on average over all primitive characters, with the
interval `(y - h, y]` allowed to depend on the character. The moduli are `q + 1` for `q < P`. -/
theorem sum_primitive_shortInterval_le :
    ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ : ℝ, 0 < κ → κ ≤ κ₀ → ∃ b c C : ℝ, 0 < b ∧ 0 < c ∧
      ∀ N P : ℕ, Real.exp √(Real.log N) ≤ P → (P : ℝ) ≤ (N : ℝ) ^ b →
        ∀ y h : (q : ℕ) → DirichletCharacter ℂ (q + 1) → ℕ,
          (∀ q χ, y q χ ≤ N ∧ h q χ ≤ N) →
          ∑ q ∈ range P, ∑ χ : DirichletCharacter ℂ (q + 1) with χ.IsPrimitive,
              ((h q χ : ℝ) + N / P)⁻¹ *
                ‖∑ n ∈ Ioc (y q χ - h q χ) (y q χ),
                  (χ (n : ZMod (q + 1)) * (Λ n : ℂ) - (mainCoeff κ P χ n : ℂ))‖ ≤
            C * Real.exp (-c * Real.log N / Real.log P) := by
  sorry

/-- **4.3** The sum `c_χ(m) = ∑_{h mod q} χ(h) e(h m / q)`. -/
def charSum {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (m : ℤ) : ℂ :=
  gaussSum χ (ZMod.stdAddChar.mulShift (m : ZMod q))

/-- **4.3** `c_χ(m)` vanishes unless the conductor `r` of `χ` divides `q₁ = q / (q, m)` and
`q₁ / r` is squarefree and prime to `r`. -/
theorem charSum_eq_zero {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (m : ℤ)
    (h : ¬(χ.conductor ∣ q / Nat.gcd q m.natAbs ∧
      Squarefree (q / Nat.gcd q m.natAbs / χ.conductor) ∧
      (q / Nat.gcd q m.natAbs / χ.conductor).Coprime χ.conductor)) :
    charSum χ m = 0 := by
  sorry

/-- **4.3** In the remaining case the absolute value of `c_χ(m)` is known. -/
theorem norm_charSum {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (m : ℤ)
    (h₁ : χ.conductor ∣ q / Nat.gcd q m.natAbs)
    (h₂ : Squarefree (q / Nat.gcd q m.natAbs / χ.conductor))
    (h₃ : (q / Nat.gcd q m.natAbs / χ.conductor).Coprime χ.conductor) :
    ‖charSum χ m‖ = √χ.conductor * q.totient / (q / Nat.gcd q m.natAbs).totient := by
  sorry

/-- **4.3** The weight `φ(q)⁻² |c_{χ₁χ₂}(m) c_{χ₁⁻¹}(1) c_{χ₂⁻¹}(1)|` of a pair of primitive
characters at a common multiple `q` of their moduli; it is `0` at the other `q`. -/
def pairWeight {r₁ r₂ : ℕ} (χ₁ : DirichletCharacter ℂ r₁) (χ₂ : DirichletCharacter ℂ r₂)
    (m : ℤ) (q : ℕ+) : ℝ :=
  if h : r₁ ∣ q ∧ r₂ ∣ q then
    ‖charSum (DirichletCharacter.changeLevel h.1 χ₁ * DirichletCharacter.changeLevel h.2 χ₂) m‖ *
      ‖charSum (DirichletCharacter.changeLevel h.1 χ₁)⁻¹ 1‖ *
      ‖charSum (DirichletCharacter.changeLevel h.2 χ₂)⁻¹ 1‖ / ((q : ℕ).totient : ℝ) ^ 2
  else 0

/-- **4.3** The sum of the weights over all `q`, uniformly in the two characters. -/
theorem sum_pairWeight_le :
    ∃ C : ℝ, ∀ (r₁ r₂ : ℕ) (χ₁ : DirichletCharacter ℂ r₁) (χ₂ : DirichletCharacter ℂ r₂),
      χ₁.IsPrimitive → χ₂.IsPrimitive → ∀ (m : ℤ) (s : Finset ℕ+), m ≠ 0 →
        ∑ q ∈ s, pairWeight χ₁ χ₂ m q ≤ C * ((m.natAbs : ℝ) / m.natAbs.totient) := by
  sorry

/-- **4.3** The sharper bound for a real primitive character paired with the character modulo `1`
or with itself. -/
theorem sum_pairWeight_real_le :
    ∃ C : ℝ, ∀ (r : ℕ) (χ : DirichletCharacter ℂ r), 0 < r → χ.IsPrimitive → χ ^ 2 = 1 →
      ∀ (m : ℤ) (s : Finset ℕ+), m ≠ 0 →
        ∑ q ∈ s, (pairWeight χ (1 : DirichletCharacter ℂ 1) m q + pairWeight χ χ m q) ≤
          C * ((m.natAbs : ℝ) / m.natAbs.totient) *
            (r * (Nat.gcd r m.natAbs).totient / (r.totient : ℝ) ^ 2) := by
  sorry

/-- **4.4** The major arcs for two primes with difference `n`, with arcs up to a fixed power
`P = N ^ θ`. The last term is present only when there is an exceptional character of conductor at
most `P`. -/
theorem norm_integral_majorArcs_sub_le :
    ∃ κ c θ₀ C : ℝ, 0 < κ ∧ 0 < c ∧ 0 < θ₀ ∧ ∀ θ : ℝ, 0 < θ → θ ≤ θ₀ → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∀ n : ℤ, n ≠ 0 → ∃ E : ℝ,
        (E = 0 ∨ ∃ (r : ℕ) (_ : NeZero r) (χ : DirichletCharacter ℂ r) (β : ℝ),
          IsExceptionalAt κ ((N : ℝ) ^ θ) χ β ∧
            E = r * (Nat.gcd r n.natAbs).totient / (r.totient : ℝ) ^ 2) ∧
        ‖(∫ α in TauCeti.majorArcs N ((N : ℝ) ^ θ),
              ((‖primeExpSum N α‖ ^ 2 : ℝ) : ℂ) * TauCeti.expTwoPiI (n * α)) -
            ((max ((N : ℝ) - |(n : ℝ)|) 0 * twinSingularSeries n : ℝ) : ℂ)‖ ≤
          C * N * ((n.natAbs : ℝ) / n.natAbs.totient) *
            (#n.natAbs.divisors * Real.log N / (N : ℝ) ^ θ + Real.exp (-c / θ) + E) := by
  sorry

end Layer4

/-! ## Layer 5: Gallagher's theorems and Linnik's theorem -/

section Layer5

/-- **5.1** The case `k = 1`: the mean square of `S G`. -/
theorem integral_norm_primeExpSum_mul_powTwoExpSum_sq_le :
    ∃ C : ℝ, ∀ N : ℕ,
      ∫ α in (0 : ℝ)..1, ‖primeExpSum N α * powTwoExpSum (Nat.log 2 N) α‖ ^ 2 ≤
        C * N * (Nat.log 2 N : ℝ) ^ 2 := by
  sorry

/-- **5.1** The mean square of `S G ^ k`, with a relative error `O((log 2k)² / k)`. -/
theorem integral_norm_primeExpSum_mul_powTwoExpSum_pow_sq_le :
    ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∫ α in (0 : ℝ)..1, ‖primeExpSum N α * powTwoExpSum (Nat.log 2 N) α ^ k‖ ^ 2 ≤
        2 * N * (Nat.log 2 N : ℝ) ^ (2 * k) * (1 + C * (Real.log (2 * k) ^ 2 / k)) := by
  sorry

/-- **5.2** `r'_k(n)`: the number of representations `n = p + 2 ^ ν₁ + ⋯ + 2 ^ νₖ` with `p` prime
and `1 ≤ νᵢ ≤ L`, as ordered tuples. -/
def primePowCount (k L n : ℕ) : ℕ :=
  #{x ∈ range (n + 1) ×ˢ powTuples k L | x.1.Prime ∧ n = x.1 + powTwoSum x.2}

/-- **5.2** The first moment of `r'_k`. -/
theorem tendsto_sum_primePowCount (k : ℕ) :
    Tendsto (fun N : ℕ => (∑ n ∈ Icc 1 N, (primePowCount k (Nat.log 2 N) n : ℝ)) * Real.log N /
      (N * (Nat.log 2 N : ℝ) ^ k)) atTop (𝓝 1) := by
  sorry

/-- **5.2** The second moment of `r'_k`. -/
theorem sum_primePowCount_sq_le :
    ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∑ n ∈ Icc 1 N, (primePowCount k (Nat.log 2 N) n : ℝ) ^ 2 ≤
        2 * N * (Nat.log 2 N : ℝ) ^ (2 * k) / Real.log N ^ 2 *
          (1 + C * (Real.log (2 * k) ^ 2 / k)) := by
  sorry

/-- **5.3** **Gallagher's mean square theorem.** -/
theorem sum_odd_primePowCount_sub_sq_le :
    ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∑ n ∈ Icc 1 N with Odd n,
          ((primePowCount k (Nat.log 2 N) n : ℝ) -
            2 * (Nat.log 2 N : ℝ) ^ k / Real.log N) ^ 2 ≤
        C * (Real.log (2 * k) ^ 2 / k) * N * (Nat.log 2 N : ℝ) ^ (2 * k - 2) := by
  sorry

/-- **5.4** The odd integers that are not a prime plus `k` powers of two have upper density
`O((log 2k)² / k)`. -/
theorem card_odd_ne_prime_add_powTwoSum_le :
    ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (#{n ∈ Icc 1 N | Odd n ∧ ∀ (p : ℕ) (ν : Fin k → ℕ), p.Prime → (∀ i, 1 ≤ ν i) →
          n ≠ p + powTwoSum ν} : ℝ) ≤ C * (Real.log (2 * k) ^ 2 / k) * N := by
  sorry

/-- **5.5** `r''_k(N)`: the number of representations `N = p₁ + p₂ + 2 ^ ν₁ + ⋯ + 2 ^ νₖ` with
`p₁`, `p₂` prime and `1 ≤ νᵢ ≤ L`, `L = ⌊log₂ N⌋`, as ordered tuples. -/
def twoPrimesPowCount (k N : ℕ) : ℕ :=
  #{x ∈ (range (N + 1) ×ˢ range (N + 1)) ×ˢ powTuples k (Nat.log 2 N) |
    x.1.1.Prime ∧ x.1.2.Prime ∧ N = x.1.1 + x.1.2 + powTwoSum x.2}

/-- **5.5** **Gallagher's asymptotic formula for two primes and `k` powers of two.** -/
theorem abs_twoPrimesPowCount_sub_le :
    ∃ C : ℝ, ∀ k : ℕ, 2 ≤ k → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → Even N →
      |(twoPrimesPowCount k N : ℝ) - 2 * N * (Nat.log 2 N : ℝ) ^ k / Real.log N ^ 2| ≤
        C * (Real.log k ^ 2 / k) * (2 * N * (Nat.log 2 N : ℝ) ^ k / Real.log N ^ 2) := by
  sorry

/-- **5.6** **Linnik's theorem.** There is a `K` such that, for every `k ≥ K`, every large even
integer is the sum of two primes and exactly `k` powers of two. -/
theorem linnik_two_primes_powTwo :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → Even N →
      ∃ (p q : ℕ) (ν : Fin k → ℕ), p.Prime ∧ q.Prime ∧ (∀ i, 1 ≤ ν i) ∧
        N = p + q + powTwoSum ν := by
  sorry

end Layer5

end TauCetiRoadmap.PrimesAndPowersOfTwo
