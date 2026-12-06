module

public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.Group.ForwardDiff
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Algebra.Exponential
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Combinatorics.Enumerative.Bell
public import Mathlib.Combinatorics.Enumerative.Stirling
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Choose.Vandermonde
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Option
public import Mathlib.NumberTheory.Harmonic.Defs
public import Mathlib.Order.Partition.Finpartition
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.Polynomial.Pochhammer
public import Mathlib.RingTheory.Polynomial.Vieta
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Exp
public import Mathlib.RingTheory.PowerSeries.Log
public import Mathlib.RingTheory.PowerSeries.Substitution
public import Mathlib.RingTheory.PowerSeries.WellKnown
public import TauCeti.NumberTheory.Padics.MahlerBasis.Polynomial
public import TauCeti.Probability.Distributions.Poisson.Basic
public import TauCeti.RingTheory.MvPolynomial.Symmetric.Complete.Basic
public import TauCeti.RingTheory.Polynomial.Pochhammer
public import TauCeti.RingTheory.PowerSeries.Log

/-!
# Stirling, Lah and Bell numbers: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The one exception is the API lemma
`Equiv.Perm.numCycles_permCongr`, a short composition of Mathlib lemmas, which is proved here. The
README's other targets are stated there in prose with their locators or proof routes and are not
stated here, one clause per item saying why: the expansions of the rising and falling factorials in
powers (read off from `coeff_ascPochhammer` and `coeff_descPochhammer`); the expansion of powers in
falling factorials evaluated at an element of a ring
(`X_pow_eq_sum_stirlingSecond_mul_descPochhammer` evaluated); the expansion of powers in rising
factorials (`X_pow_eq_sum_stirlingSecond_mul_descPochhammer` with `X` negated); the matrix forms of
orthogonality (a restatement of the two sums); the power-sum formula (the evaluated expansion
composed with a Tau Ceti lemma); the counting forms `∑_σ y^(numCycles σ)` and `∑ sign σ` (one-step
corollaries of `card_numCycles_eq_stirlingFirst` and `Equiv.Perm.sign_eq_neg_one_pow_numCycles`);
the explicit formula for `S(n, k)` (Mathlib's forward-difference lemmas applied to the expansion of
`jⁿ` in binomial coefficients); the bivariate generating functions of the first kind and of the Lah
numbers, with the rising-factorial form `(1 - X)^(-y)` (one-step corollaries of
`egf_sum_mul_pow_eq_exp`); Worpitzky's identity as a polynomial identity (a corollary of
ClassicalArithmeticCompletion 2.39); the series `∑ₘ mᵈ Xᵐ` (ClassicalArithmeticCompletion 2.39(d)
with one Mathlib lemma); the count of all set partitions and the identity `∑ⱼ s(n, j) ϖⱼ = 1`
(one-step corollaries of `bell_eq_sum_stirlingSecond`); the `tsum` form of Dobiński's formula (a
one-step corollary of `hasSum_pow_mul_pow_div_factorial`); Touchard's congruence (the case `m = 1`
of `bell_add_prime_pow_modEq`); the Lah expansions as polynomial identities over every commutative
ring (SpecialFunctionsGamma 4.3 with `Complex.lah_eq_natCast`); the Lah involution (a rewriting of
`sum_neg_one_pow_mul_lah_mul_lah`); and the division form of the closed formula of the Lah numbers
(a one-step corollary of `Nat.lah_succ_succ_mul_factorial`).

Conventions (README, Conventions). Stirling numbers are Mathlib's `Nat.stirlingFirst` (unsigned)
and `Nat.stirlingSecond`; the signed numbers are `signedStirlingFirst n k = (-1)^(n-k) [n k]` in
`ℤ`. Rising and falling factorials are Mathlib's `ascPochhammer` and `descPochhammer`. Bell
numbers are Mathlib's `Nat.bell`, Lah numbers `Nat.lah` (defined here). The number of cycles of a
permutation counts fixed points as cycles of length one. Counts are `Nat.card` of subtypes.
Exponential generating functions are formal power series over a commutative `ℚ`-algebra; the
exponential of a series `C` with constant coefficient `0` is `(PowerSeries.exp A).subst C`,
`log (1 / (1 - X))` is `PowerSeries.logOf (PowerSeries.mk 1)` and `log (1 + X)` is Mathlib's
`PowerSeries.log A`.

The definitions of other roadmaps that the statements need are local copies, each in a section
labelled with its owner and section: the exponential generating function `egf` of the roadmap on
the exponential formula and labelled structures, 1.1 (verbatim), the Lah numbers `Complex.lah` of
SpecialFunctionsGamma 4.3 (verbatim), and the descent count and the Eulerian numbers of
ClassicalArithmeticCompletion 2.18 (written from its prose definition). The definitions owned
here have real bodies and do not depend on `sorry`. Section numbers in docstrings are those of the
README. In Tau Ceti the definitions and theorems live in the namespace `TauCeti`; here they live in
`TauCetiRoadmap.StirlingLahAndBellNumbers`.
-/

@[expose] public section

noncomputable section

open Finset

namespace TauCetiRoadmap.StirlingLahAndBellNumbers

/-! ## Local copies of definitions owned by other roadmaps -/

section ExponentialFormulaAndLabelledStructures

/-- Local copy of the exponential generating function of the roadmap on the exponential formula
and labelled structures, 1.1 (verbatim): `∑ aₙ Xⁿ / n!` for a sequence `a` with values in a
`ℚ`-algebra. -/
noncomputable def egf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => algebraMap ℚ R (1 / (n.factorial : ℚ)) * a n

end ExponentialFormulaAndLabelledStructures

section SpecialFunctionsGamma

/-- Local copy of the Lah numbers of SpecialFunctionsGamma 4.3 (verbatim):
`L(n, k) = C(n − 1, k − 1) n!/k!` for `1 ≤ k ≤ n`, with `L(0, 0) = 1` and `L(n, k) = 0`
otherwise. -/
def Complex.lah (n k : ℕ) : ℂ :=
  if k = 0 then (if n = 0 then 1 else 0)
  else if n < k then 0
  else ((n - 1).choose (k - 1) : ℂ) * (n.factorial : ℂ) / (k.factorial : ℂ)

end SpecialFunctionsGamma

section ClassicalArithmeticCompletion

/-- Local copy of the descent count of ClassicalArithmeticCompletion 2.18, written from its prose
definition: the number of positions `i : Fin n` with `i + 1 < n` and `σ (i + 1) < σ i`. -/
def descentCount {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  #{i : Fin n | ∃ h : i.val + 1 < n, σ ⟨i.val + 1, h⟩ < σ i}

/-- Local copy of the Eulerian numbers of ClassicalArithmeticCompletion 2.18, written from its
prose definition: `A(n, q)` is the number of permutations of `Fin n` with exactly `q` descents. -/
def eulerianNumber (n q : ℕ) : ℕ :=
  #{σ : Equiv.Perm (Fin n) | descentCount σ = q}

end ClassicalArithmeticCompletion

/-! ## Layer 1: signed Stirling numbers and factorial powers -/

section Layer1

/-- 1.1: the signed Stirling numbers of the first kind `s(n, k) = (-1)^(n-k) [n k]`. The
truncated exponent `n - k` matters only for `k > n`, where `[n k] = 0`. -/
def signedStirlingFirst (n k : ℕ) : ℤ :=
  (-1) ^ (n - k) * Nat.stirlingFirst n k

/-- 1.1: `s(0, 0) = 1`. -/
theorem signedStirlingFirst_zero : signedStirlingFirst 0 0 = 1 := by
  sorry

/-- 1.1: `s(0, k + 1) = 0`. -/
theorem signedStirlingFirst_zero_succ (k : ℕ) : signedStirlingFirst 0 (k + 1) = 0 := by
  sorry

/-- 1.1: `s(n + 1, 0) = 0`. -/
theorem signedStirlingFirst_succ_zero (n : ℕ) : signedStirlingFirst (n + 1) 0 = 0 := by
  sorry

/-- 1.1: the recurrence `s(n + 1, k + 1) = s(n, k) - n s(n, k + 1)` (Charalambides, Theorem 8.7,
(8.26)). -/
theorem signedStirlingFirst_succ_succ (n k : ℕ) :
    signedStirlingFirst (n + 1) (k + 1) =
      signedStirlingFirst n k - n * signedStirlingFirst n (k + 1) := by
  sorry

/-- 1.1: `s(n, k) = 0` for `n < k`. -/
theorem signedStirlingFirst_eq_zero_of_lt {n k : ℕ} (h : n < k) :
    signedStirlingFirst n k = 0 := by
  sorry

/-- 1.1: `s(n, n) = 1`. -/
theorem signedStirlingFirst_self (n : ℕ) : signedStirlingFirst n n = 1 := by
  sorry

/-- 1.1: `|s(n, k)| = [n k]`. -/
theorem natAbs_signedStirlingFirst (n k : ℕ) :
    (signedStirlingFirst n k).natAbs = Nat.stirlingFirst n k := by
  sorry

/-- 1.2: the coefficients of the rising factorial are the unsigned Stirling numbers of the first
kind, over any semiring (Graham–Knuth–Patashnik (6.11); Stanley, Proposition 1.3.7). -/
theorem coeff_ascPochhammer {R : Type*} [Semiring R] (n k : ℕ) :
    (ascPochhammer R n).coeff k = Nat.stirlingFirst n k := by
  sorry

/-- 1.2: the coefficients of the falling factorial are the signed Stirling numbers of the first
kind, over any ring (Graham–Knuth–Patashnik (6.13); Stanley, p. 76). -/
theorem coeff_descPochhammer {R : Type*} [Ring R] (n k : ℕ) :
    (descPochhammer R n).coeff k = signedStirlingFirst n k := by
  sorry

/-- 1.3: powers in falling factorials, `Xⁿ = ∑ₖ S(n, k) X^(k↓)`, over any ring
(Graham–Knuth–Patashnik (6.10); Stanley (1.94d)). -/
theorem X_pow_eq_sum_stirlingSecond_mul_descPochhammer {R : Type*} [Ring R] (n : ℕ) :
    (Polynomial.X ^ n : Polynomial R) =
      ∑ k ∈ range (n + 1), (Nat.stirlingSecond n k : Polynomial R) * descPochhammer R k := by
  sorry

/-- 1.4: orthogonality, `∑ₖ S(n, k) s(k, m) = δₙₘ` (Stanley, Proposition 1.9.1(a);
Graham–Knuth–Patashnik (6.31)). -/
theorem sum_stirlingSecond_mul_signedStirlingFirst (n m : ℕ) :
    ∑ k ∈ range (n + 1), (Nat.stirlingSecond n k : ℤ) * signedStirlingFirst k m =
      if n = m then 1 else 0 := by
  sorry

/-- 1.4: orthogonality, `∑ₖ s(n, k) S(k, m) = δₙₘ` (Graham–Knuth–Patashnik (6.31)). -/
theorem sum_signedStirlingFirst_mul_stirlingSecond (n m : ℕ) :
    ∑ k ∈ range (n + 1), signedStirlingFirst n k * Nat.stirlingSecond k m =
      if n = m then 1 else 0 := by
  sorry

/-- 1.4: the falling-factorial coordinates of a polynomial: if
`f = ∑_{k ≤ N} c k · X^(k↓)`, then `c m = ∑_{j ≤ N} [Xʲ] f · S(j, m)` for `m ≤ N`. -/
theorem eq_sum_coeff_mul_stirlingSecond {R : Type*} [CommRing R] {N : ℕ} {c : ℕ → R}
    {f : Polynomial R}
    (hf : f = ∑ k ∈ range (N + 1), Polynomial.C (c k) * descPochhammer R k) {m : ℕ}
    (hm : m ≤ N) :
    c m = ∑ j ∈ range (N + 1), f.coeff j * Nat.stirlingSecond j m := by
  sorry

/-- 1.4: Stirling inversion over a commutative ring (Stanley, Proposition 1.9.1(b), there over a
field). -/
theorem forall_eq_sum_stirlingSecond_iff {R : Type*} [CommRing R] (a b : ℕ → R) :
    (∀ n, b n = ∑ k ∈ range (n + 1), (Nat.stirlingSecond n k : R) * a k) ↔
      ∀ n, a n = ∑ k ∈ range (n + 1), (signedStirlingFirst n k : R) * b k := by
  sorry

end Layer1

/-! ## Layer 2: further identities of Stirling numbers -/

section Layer2

/-- 2.1: `S(n + 1, m + 1) = ∑ₖ C(n, k) S(k, m)` (Graham–Knuth–Patashnik (6.15)). -/
theorem stirlingSecond_succ_succ_eq_sum_choose (n m : ℕ) :
    Nat.stirlingSecond (n + 1) (m + 1) =
      ∑ k ∈ range (n + 1), n.choose k * Nat.stirlingSecond k m := by
  sorry

/-- 2.1: `[n + 1, m + 1] = ∑ₖ [n k] C(k, m)` (Graham–Knuth–Patashnik (6.16)). -/
theorem stirlingFirst_succ_succ_eq_sum_choose (n m : ℕ) :
    Nat.stirlingFirst (n + 1) (m + 1) =
      ∑ k ∈ range (n + 1), Nat.stirlingFirst n k * k.choose m := by
  sorry

/-- 2.2: `S(n + 1, 2) = 2ⁿ - 1` (Graham–Knuth–Patashnik, Table 264). -/
theorem Nat.stirlingSecond_succ_two (n : ℕ) : Nat.stirlingSecond (n + 1) 2 = 2 ^ n - 1 := by
  sorry

/-- 2.2: `[n + 1, 2] = n! Hₙ` (Graham–Knuth–Patashnik, Table 264). -/
theorem Nat.stirlingFirst_succ_two (n : ℕ) :
    (Nat.stirlingFirst (n + 1) 2 : ℚ) = n.factorial * harmonic n := by
  sorry

end Layer2

/-! ## Layer 3: permutations by cycles and surjections -/

section Layer3

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- 3.1: the number of cycles of a permutation, fixed points counted as cycles of length one: the
number of parts of Mathlib's `Equiv.Perm.partition`. -/
def Equiv.Perm.numCycles (σ : _root_.Equiv.Perm α) : ℕ :=
  Multiset.card σ.partition.parts

/-- 3.1: the cycles of length at least two and the fixed points. -/
theorem Equiv.Perm.numCycles_eq_card_cycleType_add (σ : _root_.Equiv.Perm α) :
    Equiv.Perm.numCycles σ = Multiset.card σ.cycleType + (Fintype.card α - #σ.support) := by
  sorry

/-- 3.1: the identity has `card α` cycles. -/
theorem Equiv.Perm.numCycles_one :
    Equiv.Perm.numCycles (1 : _root_.Equiv.Perm α) = Fintype.card α := by
  sorry

/-- 3.1: the number of cycles is invariant under conjugation. -/
theorem Equiv.Perm.numCycles_conj (σ τ : _root_.Equiv.Perm α) :
    Equiv.Perm.numCycles (τ * σ * τ⁻¹) = Equiv.Perm.numCycles σ := by
  sorry

/-- 3.1: a permutation has at most `card α` cycles. -/
theorem Equiv.Perm.numCycles_le_card (σ : _root_.Equiv.Perm α) :
    Equiv.Perm.numCycles σ ≤ Fintype.card α := by
  sorry

/-- 3.1: relabelling along `e : α ≃ β` preserves the number of cycles. Proved API: the cycle
type is transported by Mathlib's `Equiv.Perm.cycleType_extendDomain`. -/
theorem Equiv.Perm.numCycles_permCongr {β : Type*} [Fintype β] [DecidableEq β] (e : α ≃ β)
    (σ : _root_.Equiv.Perm α) :
    Equiv.Perm.numCycles (e.permCongr σ) = Equiv.Perm.numCycles σ := by
  have hc : (e.permCongr σ).cycleType = σ.cycleType := by
    have h : e.permCongr σ =
        σ.extendDomain (e.trans (_root_.Equiv.subtypeUnivEquiv fun _ => trivial).symm) := by
      ext b
      simp [_root_.Equiv.Perm.extendDomain_apply_subtype, _root_.Equiv.permCongr_apply]
    rw [h, _root_.Equiv.Perm.cycleType_extendDomain]
  have hs : #(e.permCongr σ).support = #σ.support := by
    rw [← _root_.Equiv.Perm.sum_cycleType, ← _root_.Equiv.Perm.sum_cycleType, hc]
  simp only [Equiv.Perm.numCycles, _root_.Equiv.Perm.parts_partition, Multiset.card_add,
    Multiset.card_replicate, hc, hs, Fintype.card_congr e]

/-- 3.1: the sign of a permutation of an `n`-element type with `c` cycles is `(-1)^(n - c)`. -/
theorem Equiv.Perm.sign_eq_neg_one_pow_numCycles (σ : _root_.Equiv.Perm α) :
    _root_.Equiv.Perm.sign σ = (-1) ^ (Fintype.card α - Equiv.Perm.numCycles σ) := by
  sorry

/-- 3.1: the permutations of an `n`-element type with `k` cycles number `[n k]` (Stanley,
Lemma 1.3.6; Graham–Knuth–Patashnik (6.8)). -/
theorem card_numCycles_eq_stirlingFirst (k : ℕ) :
    Nat.card {σ : _root_.Equiv.Perm α // Equiv.Perm.numCycles σ = k} =
      Nat.stirlingFirst (Fintype.card α) k := by
  sorry

/-- 3.2: the surjections from an `n`-element type onto a `k`-element type number `k! S(n, k)`
(Stanley, §1.9, the Twelvefold Way, entry 3). -/
theorem card_surjective_eq_factorial_mul_stirlingSecond (α β : Type*) [Fintype α] [Fintype β] :
    Nat.card {f : α → β // Function.Surjective f} =
      (Fintype.card β).factorial * Nat.stirlingSecond (Fintype.card α) (Fintype.card β) := by
  sorry

end Layer3

/-! ## Layer 4: generating functions -/

section Layer4

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 4.1: from column generating functions to the bivariate one. If `L` has constant coefficient
`0` and `k! ∑ₙ a(n, k) Xⁿ/n! = Lᵏ` for every `k`, then for every `y`,
`∑ₙ (∑_{k ≤ n} a(n, k) yᵏ) Xⁿ/n! = exp (y L)`. -/
theorem egf_sum_mul_pow_eq_exp (a : ℕ → ℕ → A) (L : PowerSeries A)
    (hL : PowerSeries.constantCoeff L = 0)
    (h : ∀ k, (k.factorial : ℚ) • egf (fun n => a n k) = L ^ k) (y : A) :
    egf (fun n => ∑ k ∈ range (n + 1), a n k * y ^ k) = (PowerSeries.exp A).subst (y • L) := by
  sorry

/-- 4.2: the exponential generating functions of the Stirling numbers of the first kind:
`k! ∑ₙ [n k] Xⁿ/n! = (log (1/(1 - X)))ᵏ` and `k! ∑ₙ s(n, k) Xⁿ/n! = (log (1 + X))ᵏ`
(Graham–Knuth–Patashnik (7.50); Charalambides, Corollary 8.1, (8.18), and Theorem 8.3, (8.16)). -/
theorem egf_stirlingFirst (k : ℕ) :
    (k.factorial : ℚ) • egf (fun n => (Nat.stirlingFirst n k : A)) =
        PowerSeries.logOf (PowerSeries.mk 1 : PowerSeries A) ^ k ∧
      (k.factorial : ℚ) • egf (fun n => (signedStirlingFirst n k : A)) =
        PowerSeries.log A ^ k := by
  sorry

/-- 4.3: the ordinary generating function of the Stirling numbers of the second kind,
`(∑ₙ S(n, k) Xⁿ) (1 - X)(1 - 2X) ⋯ (1 - kX) = Xᵏ`, over any commutative ring (Stanley (1.94c);
Comtet, Theorem 5.2C, [2d]; Graham–Knuth–Patashnik (7.47)). -/
theorem mk_stirlingSecond_mul_prod {R : Type*} [CommRing R] (k : ℕ) :
    PowerSeries.mk (fun n => (Nat.stirlingSecond n k : R)) *
        ∏ j ∈ Icc 1 k, (1 - (j : PowerSeries R) * PowerSeries.X) = PowerSeries.X ^ k := by
  sorry

/-- 4.4: `[n, n - j] = e_j(0, 1, …, n - 1)` for `j ≤ n` (Stanley, (1.29); Charalambides,
Theorem 8.1, (8.11)). -/
theorem stirlingFirst_eq_aeval_esymm {R : Type*} [CommSemiring R] {n j : ℕ} (hj : j ≤ n) :
    (Nat.stirlingFirst n (n - j) : R) =
      MvPolynomial.aeval (fun i : Fin n => ((i : ℕ) : R)) (MvPolynomial.esymm (Fin n) R j) := by
  sorry

/-- 4.4: `S(n + k, k) = h_n(1, 2, …, k)` (Comtet, Theorem 5.2D, [2e]; Charalambides,
Theorem 8.11). -/
theorem stirlingSecond_add_eq_aeval_hsymm {R : Type*} [CommSemiring R] (n k : ℕ) :
    (Nat.stirlingSecond (n + k) k : R) =
      MvPolynomial.aeval (fun i : Fin k => ((i : ℕ) : R) + 1) (MvPolynomial.hsymm (Fin k) R n) := by
  sorry

/-- 4.5: `m! S(n, m) = ∑ₖ A(n, k) C(k, n - m)` for `m ≤ n`, with the Eulerian numbers of
ClassicalArithmeticCompletion 2.18 (Graham–Knuth–Patashnik (6.39)). -/
theorem factorial_mul_stirlingSecond_eq_sum_eulerianNumber {n m : ℕ} (hmn : m ≤ n) :
    m.factorial * Nat.stirlingSecond n m =
      ∑ k ∈ range (n + 1), eulerianNumber n k * k.choose (n - m) := by
  sorry

end Layer4

/-! ## Layer 5: Bell numbers -/

section Layer5

/-- 5.1: `ϖₙ = ∑ₖ S(n, k)` (Comtet, §5.4, [4a]). -/
theorem bell_eq_sum_stirlingSecond (n : ℕ) :
    Nat.bell n = ∑ k ∈ range (n + 1), Nat.stirlingSecond n k := by
  sorry

/-- 5.2: Dobiński's formula and its Touchard-polynomial form: for every real `r`,
`∑ⱼ jⁿ rʲ/j! = eʳ ∑ₖ S(n, k) rᵏ`, and `∑ⱼ jⁿ/j! = e ϖₙ`, with `0⁰ = 1` (Comtet, Theorem 5.4A,
[4d]; Mansour–Schork, Theorem 3.20, (3.19), and Theorem 3.29(4); Comtet and Mansour–Schork
Theorem 3.20 for `n ≥ 1`). -/
theorem hasSum_pow_mul_pow_div_factorial (n : ℕ) :
    (∀ r : ℝ, HasSum (fun j : ℕ => (j : ℝ) ^ n * r ^ j / j.factorial)
        (Real.exp r * ∑ k ∈ range (n + 1), (Nat.stirlingSecond n k : ℝ) * r ^ k)) ∧
      HasSum (fun j : ℕ => (j : ℝ) ^ n / j.factorial) (Real.exp 1 * Nat.bell n) := by
  sorry

/-- 5.3: `ϖ(n + pᵐ) ≡ m ϖ(n) + ϖ(n + 1) (mod p)` for every prime `p` and all `m, n`; the case
`m = 1` is Touchard's congruence (Comtet, Chapter V, Exercise 11). -/
theorem bell_add_prime_pow_modEq {p : ℕ} (hp : p.Prime) (m n : ℕ) :
    Nat.bell (n + p ^ m) ≡ m * Nat.bell n + Nat.bell (n + 1) [MOD p] := by
  sorry

end Layer5

/-! ## Layer 6: Lah numbers -/

section Layer6

/-- 6.1: the Lah numbers, defined by the recurrence
`L(n + 1, k + 1) = (n + k + 1) L(n, k + 1) + L(n, k)` with `L(0, 0) = 1`, `L(0, k + 1) = 0` and
`L(n + 1, 0) = 0`. -/
def Nat.lah : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 0
  | n + 1, k + 1 => (n + k + 1) * lah n (k + 1) + lah n k

/-- 6.1: `L(0, 0) = 1`. -/
theorem Nat.lah_zero : Nat.lah 0 0 = 1 := by
  sorry

/-- 6.1: `L(0, k + 1) = 0`. -/
theorem Nat.lah_zero_succ (k : ℕ) : Nat.lah 0 (k + 1) = 0 := by
  sorry

/-- 6.1: `L(n + 1, 0) = 0`. -/
theorem Nat.lah_succ_zero (n : ℕ) : Nat.lah (n + 1) 0 = 0 := by
  sorry

/-- 6.1: the defining recurrence. -/
theorem Nat.lah_succ_succ (n k : ℕ) :
    Nat.lah (n + 1) (k + 1) = (n + k + 1) * Nat.lah n (k + 1) + Nat.lah n k := by
  sorry

/-- 6.1: `L(n + 1, k) = (n + k) L(n, k) + L(n, k - 1)` for `k ≥ 1` (Charalambides, Theorem 8.19,
(8.54), at `s = -1`; Aigner, Exercise 2.41). -/
theorem Nat.lah_succ_left (n k : ℕ) (hk : k ≠ 0) :
    Nat.lah (n + 1) k = (n + k) * Nat.lah n k + Nat.lah n (k - 1) := by
  sorry

/-- 6.1: `L(n, k) = 0` for `n < k`. -/
theorem Nat.lah_eq_zero_of_lt {n k : ℕ} (h : n < k) : Nat.lah n k = 0 := by
  sorry

/-- 6.1: `L(n, n) = 1`. -/
theorem Nat.lah_self (n : ℕ) : Nat.lah n n = 1 := by
  sorry

/-- 6.1: `L(n + 1, 1) = (n + 1)!`. -/
theorem Nat.lah_one_right (n : ℕ) : Nat.lah (n + 1) 1 = (n + 1).factorial := by
  sorry

/-- 6.1: `L(n + 1, n) = n (n + 1)`. -/
theorem Nat.lah_succ_self_left (n : ℕ) : Nat.lah (n + 1) n = n * (n + 1) := by
  sorry

/-- 6.1: the closed form `L(n + 1, k + 1) (k + 1)! = C(n, k) (n + 1)!` (Charalambides, (8.44);
Graham–Knuth–Patashnik, Exercise 6.31). -/
theorem Nat.lah_succ_succ_mul_factorial (n k : ℕ) :
    Nat.lah (n + 1) (k + 1) * (k + 1).factorial = n.choose k * (n + 1).factorial := by
  sorry

/-- 6.1: the Lah numbers of SpecialFunctionsGamma 4.3 are the casts of `Nat.lah`. -/
theorem Complex.lah_eq_natCast (n k : ℕ) : Complex.lah n k = (Nat.lah n k : ℂ) := by
  sorry

/-- 6.2: a partition of `s` into linearly ordered blocks: a set partition of `s` together with an
enumeration `B ≃ Fin #B` of each block. -/
def Finpartition.WithBlockOrders {α : Type*} [DecidableEq α] (s : Finset α) : Type _ :=
  Σ P : Finpartition s, ∀ B : P.parts, (B : Finset α) ≃ Fin (B : Finset α).card

/-- 6.2: the partitions of an `n`-element set into `k` linearly ordered blocks number `L(n, k)`
(Aigner, Exercise 2.46). -/
theorem card_withBlockOrders_eq_lah {α : Type*} [DecidableEq α] (s : Finset α) (k : ℕ) :
    Nat.card {x : Finpartition.WithBlockOrders s // x.1.parts.card = k} = Nat.lah s.card k := by
  sorry

/-- 6.3: the matrices `((-1)^(n-k) L(n, k))` and `(L(n, k))` are mutually inverse (Comtet,
Chapter III, Exercise 2(3); Charalambides, Theorem 8.18, (8.53), at `s = -1`; Aigner,
Exercise 2.41). -/
theorem sum_neg_one_pow_mul_lah_mul_lah (n m : ℕ) :
    ∑ k ∈ range (n + 1), ((-1) ^ (n - k) * Nat.lah n k : ℤ) * Nat.lah k m =
        (if n = m then 1 else 0) ∧
      ∑ k ∈ range (n + 1), (Nat.lah n k : ℤ) * ((-1) ^ (k - m) * Nat.lah k m) =
        (if n = m then 1 else 0) := by
  sorry

/-- 6.3: `L(n, k) = ∑ⱼ [n j] S(j, k)` (Charalambides, Remark 8.6; Comtet, Chapter III,
Exercise 2(4), in signed form). -/
theorem lah_eq_sum_stirlingFirst_mul_stirlingSecond (n k : ℕ) :
    Nat.lah n k = ∑ j ∈ range (n + 1), Nat.stirlingFirst n j * Nat.stirlingSecond j k := by
  sorry

/-- 6.4: `k! ∑ₙ L(n, k) Xⁿ/n! = (X/(1 - X))ᵏ` (Charalambides, Theorem 8.14, (8.47), at
`s = -1`). -/
theorem egf_lah {A : Type*} [CommRing A] [Algebra ℚ A] (k : ℕ) :
    (k.factorial : ℚ) • egf (fun n => (Nat.lah n k : A)) =
      (PowerSeries.X * PowerSeries.mk 1) ^ k := by
  sorry

end Layer6

/-! ## Supplier contracts: declarations named in the README -/

section Suppliers

-- Mathlib: Stirling, Bell and factorial-power vocabulary
#check @Nat.stirlingFirst
#check @Nat.stirlingSecond
#check @Nat.stirlingFirst_succ_succ
#check @Nat.stirlingSecond_succ_succ
#check @Nat.stirlingFirst_one_right
#check @Nat.stirlingSecond_one_right
#check @Nat.stirlingFirst_eq_zero_of_lt
#check @Nat.stirlingFirst_self
#check @Nat.pow_eq_sum_stirlingSecond_mul_descFactorial
#check @Nat.bell
#check @Nat.bell_succ
#check @ascPochhammer
#check @descPochhammer
#check @ascPochhammer_succ_right
#check @descPochhammer_succ_right
#check @ascPochhammer_succ_left
#check @descPochhammer_succ_left
#check @ascPochhammer_eval_neg_eq_descPochhammer
#check @descPochhammer_mul
#check @descPochhammer_eval_eq_descFactorial
#check @ascPochhammer_map
#check @descPochhammer_map
#check @Polynomial.as_sum_range'
#check @Polynomial.eq_of_infinite_eval_eq
#check @Polynomial.lsum
#check @Nat.add_choose_eq
#check @Nat.descFactorial_eq_factorial_mul_choose
#check @harmonic
#check @harmonic_succ
#check @add_pow
#check @Polynomial.eval_eq_sum_range
#check @Polynomial.eval_finsetSum
#check @Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero
#check @monic_descPochhammer
#check @descPochhammer_natDegree
#check @fwdDiff_iter_eq_sum_shift
#check @fwdDiff_iter_choose_zero
#check @Finset.sum_comm
#check @mul_eq_one_comm
-- Mathlib: permutations and partitions
#check @Equiv.Perm.partition
#check @Equiv.Perm.cycleType
#check @Equiv.Perm.parts_partition
#check @Equiv.Perm.sign_of_cycleType
#check @Equiv.Perm.partition_eq_of_isConj
#check @Equiv.Perm.sum_cycleType
#check @Equiv.Perm.decomposeOption
#check @Equiv.Perm.cycleType_extendDomain
#check @Equiv.permCongr
#check @Equiv.subtypeUnivEquiv
#check @Equiv.Perm.extendDomain_apply_subtype
#check @Fintype.card_congr
#check @Fintype.equivFin
#check @Finpartition
-- Mathlib: symmetric polynomials
#check @MvPolynomial.aeval
#check @MvPolynomial.esymm
#check @MvPolynomial.hsymm
#check @MvPolynomial.aeval_esymm_eq_multiset_esymm
#check @Multiset.prod_X_add_C_coeff
-- Mathlib: formal power series
#check @PowerSeries.exp
#check @PowerSeries.coeff_exp
#check @PowerSeries.log
#check @PowerSeries.derivative_log
#check @PowerSeries.derivative_pow
#check @PowerSeries.derivative.ext
#check @HasUniqueDiv.of_module_rat
#check @PowerSeries.logOf
#check @PowerSeries.subst
#check @PowerSeries.coeff_subst'
#check @PowerSeries.HasSubst.of_constantCoeff_zero'
#check @PowerSeries.mk_one_pow_eq_mk_choose_add
#check @PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one
-- Mathlib: the exponential series, sums and characteristic `p`
#check @NormedSpace.expSeries_div_hasSum_exp
#check @Real.exp_eq_exp_ℝ
#check @hasSum_nat_add_iff'
#check @hasSum_sum
#check @add_pow_char_pow
#check @ZMod.pow_card
#check @ZMod.natCast_eq_natCast_iff
-- Tau Ceti
#check @TauCeti.sum_Ico_descPochhammer_eval
#check @TauCeti.mk_aeval_hsymm_eq_prod_mk_pow
#check @TauCeti.id_pow_eq_sum_stirlingSecond_smul_mahler
#check @TauCeti.Probability.hasSum_descFactorial_poissonMeasure
#check @PowerSeries.logOf_eq_mk_iff
#check @PowerSeries.derivative_mk_inv_smul

end Suppliers

end TauCetiRoadmap.StirlingLahAndBellNumbers
