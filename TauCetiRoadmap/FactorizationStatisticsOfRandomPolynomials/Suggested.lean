import Mathlib
import TauCeti.Analysis.SpecialFunctions.Dickman
import TauCeti.RingTheory.Polynomial.Monic.Irreducible
import TauCeti.RingTheory.Polynomial.Monic.OfCoeff.Basic

/-!
# Factorization statistics of random polynomials: suggested statements

This file is not the roadmap: the roadmap is `README.md`. It states the theorems of the README
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the four definitions
their statements need, each with a real body.

A uniformly random monic polynomial of degree `n` over a finite field `F` is a uniformly chosen
element of Tau Ceti's `TauCeti.Polynomial.monicsOfDegree F n`, the finite set of the `qⁿ` monic
polynomials of degree `n`, `q = Nat.card F`. Probabilities are counts in that set divided by
`qⁿ`, and means are Mathlib's `Finset.expect` over it. The monic irreducible factors of `f` are
its normalized factors `UniqueFactorizationMonoid.normalizedFactors f`, a multiset; the number of
monic irreducible polynomials of degree `d` is the `ncard` of Tau Ceti's
`Polynomial.monicIrreduciblesOfDegree F d`.

The headlines are the count of polynomials of a given factorization type
`card_filter_map_natDegree_normalizedFactors_eq`, the exact independence of divisibility by
distinct irreducibles `card_filter_dvd_iff_mem` and of their multiplicities
`card_filter_count_normalizedFactors_eq`, the mean and variance of the number of distinct
irreducible factors with explicit bounds uniform in `q` (`expect_numDistinctFactors` and
`variance_numDistinctFactors`), the law of the largest factor degree on `[n/2, n]`
`card_filter_natDegree_le_div` with the Dickman function, and the convergence, as `q → ∞`, of the
factorization type to the cycle type of a uniform permutation
`tendsto_card_filter_map_natDegree_normalizedFactors_eq`.
-/

noncomputable section

open Polynomial UniqueFactorizationMonoid Filter Topology Finset
open scoped BigOperators

namespace TauCetiRoadmap.FactorizationStatisticsOfRandomPolynomials

section Definitions

variable {F : Type*} [Field F] [DecidableEq F]

/-- Conventions: the number `ω_d(f)` of distinct monic irreducible factors of degree `d` of `f`. -/
def numFactorsOfDegree (d : ℕ) (f : F[X]) : ℕ :=
  #{P ∈ (normalizedFactors f).toFinset | P.natDegree = d}

/-- Conventions: the number `ω(f)` of distinct monic irreducible factors of `f`. -/
def numDistinctFactors (f : F[X]) : ℕ :=
  #(normalizedFactors f).toFinset

/-- Conventions: the number `Ω(f)` of monic irreducible factors of `f`, counted with
multiplicity. -/
def numFactors (f : F[X]) : ℕ :=
  Multiset.card (normalizedFactors f)

end Definitions

/-- Conventions: the density `N_q(d) / q^d` of the monic irreducible polynomials of degree `d`
among the monic polynomials of degree `d`; it is `0` at `d = 0`. -/
def irreducibleDensity (F : Type*) [Field F] (d : ℕ) : ℝ :=
  ((monicIrreduciblesOfDegree F d).ncard : ℝ) / (Nat.card F : ℝ) ^ d

variable {F : Type*} [Field F] [Finite F] [DecidableEq F]

/-! ## Layer 1: exact counts -/

/-- 1.1 **Factorization types.** For a multiset `μ` with sum `n`, the number of monic polynomials
of degree `n` whose factor degrees, with multiplicity, are `μ` is
`∏_d multichoose(N_q(d), m_d(μ))`. -/
theorem card_filter_map_natDegree_normalizedFactors_eq (n : ℕ) (μ : Multiset ℕ)
    (hμ : μ.sum = n) :
    #{f ∈ TauCeti.Polynomial.monicsOfDegree F n | (normalizedFactors f).map natDegree = μ} =
      ∏ d ∈ μ.toFinset, Nat.multichoose (monicIrreduciblesOfDegree F d).ncard (μ.count d) := by
  sorry

open Classical in
/-- 1.2 **Divisibility by distinct irreducibles.** For a finite set `T` of monic irreducible
polynomials of total degree `k`, exactly `q^(n − k)` monic polynomials of degree `n` are divisible
by every member of `T` if `k ≤ n`, and none if `k > n`. -/
theorem card_filter_forall_dvd (n : ℕ) (T : Finset F[X])
    (hT : ∀ P ∈ T, P.Monic ∧ Irreducible P) :
    #{f ∈ TauCeti.Polynomial.monicsOfDegree F n | ∀ P ∈ T, P ∣ f} =
      if ∑ P ∈ T, P.natDegree ≤ n then Nat.card F ^ (n - ∑ P ∈ T, P.natDegree) else 0 := by
  sorry

/-- 1.3 **Factorial moments.** For a finite set `D` of degrees and exponents `k` with
`∑_{d ∈ D} d k_d ≤ n`, the sum over the monic polynomials of degree `n` of
`∏_{d ∈ D} (ω_d(f))_{k_d}` is `q^(n − ∑ d k_d) ∏_{d ∈ D} (N_q(d))_{k_d}`; it is at most
`qⁿ / ∏_{d ∈ D} d^{k_d}`. -/
theorem sum_prod_descFactorial_numFactorsOfDegree (n : ℕ) (D : Finset ℕ) (k : ℕ → ℕ)
    (hk : ∑ d ∈ D, d * k d ≤ n) :
    ∑ f ∈ TauCeti.Polynomial.monicsOfDegree F n,
        ∏ d ∈ D, (numFactorsOfDegree d f).descFactorial (k d) =
      Nat.card F ^ (n - ∑ d ∈ D, d * k d) *
        ∏ d ∈ D, (monicIrreduciblesOfDegree F d).ncard.descFactorial (k d) ∧
    (∏ d ∈ D, d ^ k d) * ∑ f ∈ TauCeti.Polynomial.monicsOfDegree F n,
        ∏ d ∈ D, (numFactorsOfDegree d f).descFactorial (k d) ≤ Nat.card F ^ n := by
  sorry

open Classical in
/-- 1.4 **Divisibility patterns and the sieve.** For a finite set `S` of monic irreducible
polynomials of total degree at most `n`, the divisibility of a random monic polynomial of degree
`n` by the members of `S` are independent events: for every `T ⊆ S`, exactly
`q^(n − deg S) ∏_{P ∈ S \ T} (q^(deg P) − 1)` monic polynomials of degree `n` are divisible by the
members of `T` and by no other member of `S`. For every `n`, the number divisible by no member of
`S` is `∑_{T ⊆ S, deg T ≤ n} (−1)^{#T} q^(n − deg T)`. -/
theorem card_filter_dvd_iff_mem (n : ℕ) (S : Finset F[X])
    (hS : ∀ P ∈ S, P.Monic ∧ Irreducible P) :
    (∑ P ∈ S, P.natDegree ≤ n → ∀ T ⊆ S,
      #{f ∈ TauCeti.Polynomial.monicsOfDegree F n | ∀ P ∈ S, (P ∣ f ↔ P ∈ T)} =
        Nat.card F ^ (n - ∑ P ∈ S, P.natDegree) *
          ∏ P ∈ S \ T, (Nat.card F ^ P.natDegree - 1)) ∧
    (#{f ∈ TauCeti.Polynomial.monicsOfDegree F n | ∀ P ∈ S, ¬P ∣ f} : ℤ) =
      ∑ T ∈ S.powerset with ∑ P ∈ T, P.natDegree ≤ n,
        (-1) ^ #T * (Nat.card F : ℤ) ^ (n - ∑ P ∈ T, P.natDegree) := by
  sorry

/-- 1.5 **Multiplicities.** For a finite set `S` of monic irreducible polynomials and
multiplicities `k` with `∑_{P ∈ S} (k_P + 1) deg P ≤ n`, exactly
`q^(n − ∑ (k_P + 1) deg P) ∏_{P ∈ S} (q^(deg P) − 1)` monic polynomials of degree `n` contain each
`P ∈ S` with multiplicity exactly `k_P`: the multiplicities are independent and geometric. -/
theorem card_filter_count_normalizedFactors_eq (n : ℕ) (S : Finset F[X])
    (hS : ∀ P ∈ S, P.Monic ∧ Irreducible P) (k : F[X] → ℕ)
    (hk : ∑ P ∈ S, (k P + 1) * P.natDegree ≤ n) :
    #{f ∈ TauCeti.Polynomial.monicsOfDegree F n |
        ∀ P ∈ S, (normalizedFactors f).count P = k P} =
      Nat.card F ^ (n - ∑ P ∈ S, (k P + 1) * P.natDegree) *
        ∏ P ∈ S, (Nat.card F ^ P.natDegree - 1) := by
  sorry

/-! ## Layer 2: the number of irreducible factors and the largest factor -/

/-- 2.1 **Means.** The mean of `ω` over the monic polynomials of degree `n` is
`∑_{d=1}^n N_q(d) q^(−d)`, the mean of `Ω` is `∑_{d=1}^n ∑_{j=1}^{⌊n/d⌋} N_q(d) q^(−jd)`, and
`H_n − 1 ≤ E ω ≤ H_n` and `E ω ≤ E Ω ≤ E ω + 2/(q − 1)`, with `H_n` the harmonic number. -/
theorem expect_numDistinctFactors (n : ℕ) :
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) =
        ∑ d ∈ Icc 1 n, irreducibleDensity F d ∧
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numFactors f : ℝ)) =
        ∑ d ∈ Icc 1 n, ∑ j ∈ Icc 1 (n / d),
          ((monicIrreduciblesOfDegree F d).ncard : ℝ) / (Nat.card F : ℝ) ^ (j * d) ∧
    (harmonic n : ℝ) - 1 ≤ 𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ) ∧
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) ≤ harmonic n ∧
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) ≤
        𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numFactors f : ℝ) ∧
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numFactors f : ℝ)) ≤
        (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) +
          2 / ((Nat.card F : ℝ) - 1) := by
  sorry

/-- 2.2 **Variance.** The variance of `ω` over the monic polynomials of degree `n` is
`E ω − ∑_{d, e ≤ n, d + e > n} a_d a_e − ∑_{1 ≤ d ≤ n/2} N_q(d) q^(−2d)` with `a_d = N_q(d) q^(−d)`,
and `H_n − 4 ≤ Var ω ≤ H_n`. -/
theorem variance_numDistinctFactors (n : ℕ) :
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ) ^ 2) -
        (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) ^ 2 =
      (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) -
        (∑ d ∈ Icc 1 n, ∑ e ∈ Icc (n + 1 - d) n, irreducibleDensity F d * irreducibleDensity F e) -
        ∑ d ∈ Icc 1 (n / 2),
          ((monicIrreduciblesOfDegree F d).ncard : ℝ) / (Nat.card F : ℝ) ^ (2 * d) ∧
    (harmonic n : ℝ) - 4 ≤
      (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ) ^ 2) -
        (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) ^ 2 ∧
    (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ) ^ 2) -
        (𝔼 f ∈ TauCeti.Polynomial.monicsOfDegree F n, (numDistinctFactors f : ℝ)) ^ 2 ≤
      harmonic n := by
  sorry

/-- 2.3 **The largest factor in the Dickman range `1 ≤ u ≤ 2`.** For `n ≥ 1` and `u ∈ [1, 2]`, the
probability that every irreducible factor of a random monic polynomial of degree `n` has degree at
most `n/u` is `1 − ∑_{n/u < d ≤ n} N_q(d) q^(−d)`, and it differs from the Dickman function `ρ(u)`
by at most `10/n`. -/
theorem card_filter_natDegree_le_div (n : ℕ) (hn : 1 ≤ n) {u : ℝ} (hu : u ∈ Set.Icc (1 : ℝ) 2) :
    (#{f ∈ TauCeti.Polynomial.monicsOfDegree F n |
          ∀ P ∈ normalizedFactors f, (P.natDegree : ℝ) ≤ n / u} : ℝ) / (Nat.card F : ℝ) ^ n =
        1 - ∑ d ∈ (Icc 1 n).filter (fun d : ℕ ↦ (n : ℝ) / u < d), irreducibleDensity F d ∧
    |(#{f ∈ TauCeti.Polynomial.monicsOfDegree F n |
          ∀ P ∈ normalizedFactors f, (P.natDegree : ℝ) ≤ n / u} : ℝ) / (Nat.card F : ℝ) ^ n -
        TauCeti.dickman u| ≤ 10 / n := by
  sorry

/-! ## Layer 3: large fields and random permutations -/

/-- 3.1 **Large fields.** Along a sequence of finite fields `Gᵢ` with `qᵢ → ∞`, for fixed `n` the
probability that a random monic polynomial of degree `n` over `Gᵢ` has factor degrees `μ` tends to
the probability that a uniform permutation of `Fin n` has cycle type `μ`, fixed points included;
the total variation distance between the two laws on the partitions of `n` tends to `0`. -/
theorem tendsto_card_filter_map_natDegree_normalizedFactors_eq (G : ℕ → Type*)
    [∀ i, Field (G i)] [∀ i, Finite (G i)] [∀ i, DecidableEq (G i)]
    (hG : Tendsto (fun i ↦ Nat.card (G i)) atTop atTop) (n : ℕ) :
    (∀ μ : Multiset ℕ, Tendsto (fun i ↦
        (#{f ∈ TauCeti.Polynomial.monicsOfDegree (G i) n |
            (normalizedFactors f).map natDegree = μ} : ℝ) / (Nat.card (G i) : ℝ) ^ n) atTop
      (𝓝 ((Nat.card {σ : Equiv.Perm (Fin n) // σ.partition.parts = μ} : ℝ) / n.factorial))) ∧
    Tendsto (fun i ↦ ∑ p : n.Partition,
        |(#{f ∈ TauCeti.Polynomial.monicsOfDegree (G i) n |
            (normalizedFactors f).map natDegree = p.parts} : ℝ) / (Nat.card (G i) : ℝ) ^ n -
          (Nat.card {σ : Equiv.Perm (Fin n) // σ.partition.parts = p.parts} : ℝ) / n.factorial|)
      atTop (𝓝 0) := by
  sorry

open Classical in
/-- 3.2 **Restricted factor degrees.** Along a sequence of finite fields `Gᵢ` with `qᵢ → ∞`, for
fixed `n` and every predicate `p` on degrees, the probability that every irreducible factor of a
random monic polynomial of degree `n` has a degree satisfying `p` tends to the coefficient of `Xⁿ`
in `exp (∑_{m ≥ 1, p m} Xᵐ / m)`. -/
theorem tendsto_card_filter_forall_natDegree (G : ℕ → Type*)
    [∀ i, Field (G i)] [∀ i, Finite (G i)] [∀ i, DecidableEq (G i)]
    (hG : Tendsto (fun i ↦ Nat.card (G i)) atTop atTop) (n : ℕ) (p : ℕ → Prop)
    [DecidablePred p] :
    Tendsto (fun i ↦
        (#{f ∈ TauCeti.Polynomial.monicsOfDegree (G i) n |
            ∀ P ∈ normalizedFactors f, p P.natDegree} : ℝ) / (Nat.card (G i) : ℝ) ^ n) atTop
      (𝓝 ((PowerSeries.coeff n ((PowerSeries.exp ℚ).subst
        (PowerSeries.mk fun m ↦ if m ≠ 0 ∧ p m then (1 / (m : ℚ)) else 0)) : ℚ) : ℝ)) := by
  sorry

end TauCetiRoadmap.FactorizationStatisticsOfRandomPolynomials
