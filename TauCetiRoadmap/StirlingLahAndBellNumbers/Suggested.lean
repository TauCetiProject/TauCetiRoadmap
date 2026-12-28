import Mathlib
import TauCeti.GroupTheory.Perm.OrbitCount.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Complete.Basic
import TauCeti.RingTheory.Polynomial.Pochhammer
import TauCeti.RingTheory.PowerSeries.Log.Basic

/-!
# Stirling, Lah and Bell numbers: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the headlines of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The targets are stated with `sorry`. The headline theorems are the coefficients of the factorial
powers (`coeff_ascPochhammer`, `coeff_descPochhammer`), the expansions of powers in factorial powers
(`X_pow_eq_sum_stirlingSecond_mul_descPochhammer`, `X_pow_eq_sum_stirlingSecond_mul_ascPochhammer`),
orthogonality and inversion (`sum_stirlingSecond_mul_signedStirlingFirst`,
`forall_eq_sum_stirlingSecond_iff`), the counts `card_orbitCount_eq_stirlingFirst` and
`card_surjective_eq_factorial_mul_stirlingSecond`, the multinomial counts `card_wordsOfContent`,
`card_fibres_eq_multinomial` and `card_unitStepPaths`, the compositions `card_composition_length`,
the twelvefold way in all its nine orbit entries (`orbitsMeeting_source`, `orbitsMeeting_target`,
`orbitsMeeting_both`) with the three bijections behind it, the profile refinement
`exists_equiv_fibreSizes`, the count `card_ncard_range_eq_descFactorial_mul_stirlingSecond`, the
generating functions
`egf_sum_mul_pow_eq_exp`, `egf_stirlingFirst`, `mk_stirlingSecond_mul_prod` and `egf_lah`,
Dobiński's formula `hasSum_pow_mul_pow_div_factorial`, Touchard's congruence for prime powers
`bell_add_prime_pow_modEq`, and for the Lah numbers `Nat.lah_succ_succ_mul_factorial`,
`Complex.lah_eq_natCast`, `card_withBlockOrders_eq_lah` and `sum_neg_one_pow_mul_lah_mul_lah`.

The API of the two recursive definitions is proved here, without `sorry`, and is not a target: for
`signedStirlingFirst` the statements `signedStirlingFirst_zero`, `signedStirlingFirst_zero_succ`,
`signedStirlingFirst_succ_zero`, `signedStirlingFirst_succ_succ`,
`signedStirlingFirst_eq_zero_of_lt`, `signedStirlingFirst_self` and `natAbs_signedStirlingFirst`;
for `Nat.lah` the statements `Nat.lah_zero`, `Nat.lah_zero_succ`, `Nat.lah_succ_zero`,
`Nat.lah_succ_succ`, `Nat.lah_succ_left`, `Nat.lah_eq_zero_of_lt`, `Nat.lah_self`,
`Nat.lah_one_right` and `Nat.lah_succ_self_left`. So is `mem_wordsOfContent`, the membership
criterion of `wordsOfContent`.

The README's other targets are stated there in prose with their locators or proof routes and are
not stated here, one clause per item saying why: the expansions of the rising and falling
factorials in powers (read off from `coeff_ascPochhammer` and `coeff_descPochhammer`); the
expansion of powers in falling factorials evaluated at an element of a ring
(`X_pow_eq_sum_stirlingSecond_mul_descPochhammer` evaluated); the matrix forms of orthogonality (a
restatement of the two sums); the power-sum formula (the evaluated expansion composed with a Tau
Ceti lemma); the counting forms of the permutations by cycles, with a weight `y` per cycle and with
signs (one-step corollaries of `card_orbitCount_eq_stirlingFirst`, the second with Tau Ceti's sign
formula `Equiv.Perm.sign_eq_neg_one_pow_card_sub_orbitCount`); the explicit formula for `S(n, k)`
(Mathlib's forward-difference lemmas applied to the expansion of `jⁿ` in binomial coefficients);
the bivariate generating functions of the first kind and of the Lah numbers, with the
rising-factorial form `(1 - X)^(-y)` (one-step corollaries of `egf_sum_mul_pow_eq_exp`);
Worpitzky's identity as a polynomial identity (a corollary of ClassicalArithmeticCompletion 2.39);
the series `∑ₘ mᵈ Xᵐ` (ClassicalArithmeticCompletion 2.39(d) with one Mathlib lemma); the count of
all set partitions and the identity `∑ⱼ s(n, j) ϖⱼ = 1` (one-step corollaries of
`bell_eq_sum_stirlingSecond`); the `tsum` form of Dobiński's formula (a one-step corollary of
`hasSum_pow_mul_pow_div_factorial`); Touchard's congruence (the case `m = 1` of
`bell_add_prime_pow_modEq`); the Lah expansions as polynomial identities over every commutative
ring (SpecialFunctionsGamma 4.3 with `Complex.lah_eq_natCast`); the Lah involution (a rewriting of
`sum_neg_one_pow_mul_lah_mul_lah`); and the division form of the closed formula of the Lah numbers
(a one-step corollary of `Nat.lah_succ_succ_mul_factorial`). Of the twelvefold way, the numbers of
all maps and of injections are Mathlib's and are not restated, and the description of the orbits of
injections and surjections under the three bijections of 3.5 is in prose, because it is read off
from the value of each bijection at a map.

Conventions (README, Conventions). Stirling numbers are Mathlib's `Nat.stirlingFirst` (unsigned)
and `Nat.stirlingSecond`; the signed numbers are `signedStirlingFirst n k = (-1)^(n-k) [n k]` in
`ℤ`. Rising and falling factorials are Mathlib's `ascPochhammer` and `descPochhammer`. Bell
numbers are Mathlib's `Nat.bell`, Lah numbers `Nat.lah` (defined here). The number of cycles of a
permutation is Tau Ceti's `TauCeti.orbitCount` (BelyiMaps 0.5), which counts fixed points as cycles
of length one; it is not defined again here. Counts are `Nat.card` of subtypes.
Exponential generating functions are formal power series over a commutative `ℚ`-algebra; the
exponential of a series `C` with constant coefficient `0` is `(PowerSeries.exp A).subst C`,
`log (1 / (1 - X))` is `PowerSeries.logOf (PowerSeries.mk 1)` and `log (1 + X)` is Mathlib's
`PowerSeries.log A`.

The definitions of other roadmaps that the statements need are local copies, each in a section
labelled with its owner and section: the exponential generating function `egf` of
ExponentialFormulaAndLabelledStructures 1.1 (verbatim), the Lah numbers `Complex.lah` of
SpecialFunctionsGamma 4.3 (verbatim), and the descent count and the Eulerian numbers of
ClassicalArithmeticCompletion 2.18 (written from its prose definition). The definitions owned
here have real bodies and do not depend on `sorry`. Section numbers in docstrings are those of the
README. Each layer ends with a `#check` of the supplier declarations that the README names in that
layer and that no statement of this file uses. In Tau Ceti the definitions and theorems live in the
namespace `TauCeti`; here they live in `TauCetiRoadmap.StirlingLahAndBellNumbers`.
-/

noncomputable section

open Finset

namespace TauCetiRoadmap.StirlingLahAndBellNumbers

/-! ## Local copies of definitions owned by other roadmaps -/

section ExponentialFormulaAndLabelledStructures

/-- Local copy of the exponential generating function of ExponentialFormulaAndLabelledStructures
1.1 (verbatim): `∑ aₙ Xⁿ / n!` for a sequence `a` with values in a `ℚ`-algebra. -/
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

/-- 1.1: `s(0, 0) = 1`. Proved API. -/
theorem signedStirlingFirst_zero : signedStirlingFirst 0 0 = 1 := by
  simp [signedStirlingFirst]

/-- 1.1: `s(0, k + 1) = 0`. Proved API. -/
theorem signedStirlingFirst_zero_succ (k : ℕ) : signedStirlingFirst 0 (k + 1) = 0 := by
  simp [signedStirlingFirst]

/-- 1.1: `s(n + 1, 0) = 0`. Proved API. -/
theorem signedStirlingFirst_succ_zero (n : ℕ) : signedStirlingFirst (n + 1) 0 = 0 := by
  simp [signedStirlingFirst]

/-- 1.1: the recurrence `s(n + 1, k + 1) = s(n, k) - n s(n, k + 1)` (Charalambides, Theorem 8.7,
(8.26)). Proved API. -/
theorem signedStirlingFirst_succ_succ (n k : ℕ) :
    signedStirlingFirst (n + 1) (k + 1) =
      signedStirlingFirst n k - n * signedStirlingFirst n (k + 1) := by
  rcases lt_or_ge k n with h | h
  · have hnk : n - k = (n - (k + 1)) + 1 := by omega
    simp only [signedStirlingFirst, Nat.stirlingFirst_succ_succ, Nat.add_sub_add_right, hnk]
    push_cast
    ring
  · simp [signedStirlingFirst, Nat.stirlingFirst_succ_succ,
      Nat.stirlingFirst_eq_zero_of_lt (Nat.lt_succ_of_le h), Nat.sub_eq_zero_of_le h]

/-- 1.1: `s(n, k) = 0` for `n < k`. Proved API. -/
theorem signedStirlingFirst_eq_zero_of_lt {n k : ℕ} (h : n < k) :
    signedStirlingFirst n k = 0 := by
  simp [signedStirlingFirst, Nat.stirlingFirst_eq_zero_of_lt h]

/-- 1.1: `s(n, n) = 1`. Proved API. -/
theorem signedStirlingFirst_self (n : ℕ) : signedStirlingFirst n n = 1 := by
  simp [signedStirlingFirst, Nat.stirlingFirst_self]

/-- 1.1: `|s(n, k)| = [n k]`. Proved API. -/
theorem natAbs_signedStirlingFirst (n k : ℕ) :
    (signedStirlingFirst n k).natAbs = Nat.stirlingFirst n k := by
  simp [signedStirlingFirst, Int.natAbs_mul, Int.natAbs_pow]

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

/-- 1.3: powers in rising factorials, `Xⁿ = ∑ₖ (-1)^(n-k) S(n, k) X^(k↑)`, over any ring
(Graham–Knuth–Patashnik (6.12)). -/
theorem X_pow_eq_sum_stirlingSecond_mul_ascPochhammer {R : Type*} [Ring R] (n : ℕ) :
    (Polynomial.X ^ n : Polynomial R) = ∑ k ∈ range (n + 1),
      ((-1) ^ (n - k) * (Nat.stirlingSecond n k : Polynomial R)) * ascPochhammer R k := by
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

-- Supplier declarations named in the README, first used in Layer 1.
#check @Nat.pow_eq_sum_stirlingSecond_mul_descFactorial
#check @ascPochhammer_succ_right
#check @descPochhammer_succ_right
#check @ascPochhammer_eval_neg_eq_descPochhammer
#check @descPochhammer_eval_eq_descFactorial
#check @ascPochhammer_map
#check @descPochhammer_map
#check @Polynomial.as_sum_range'
#check @Polynomial.eq_of_infinite_eval_eq
#check @Polynomial.eval_eq_sum_range
#check @Polynomial.eval_finsetSum
#check @mul_eq_one_comm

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

-- Supplier declarations named in the README, first used in Layer 2.
#check @Nat.stirlingFirst_one_right
#check @Nat.stirlingSecond_one_right
#check @ascPochhammer_succ_left
#check @descPochhammer_succ_left
#check @harmonic_succ
#check @add_pow
#check @TauCeti.sum_Ico_descPochhammer_eval

end Layer2

/-! ## Layer 3: permutations by cycles and maps between finite sets -/

section Layer3

/-- 3.1: the permutations of an `n`-element type with `k` cycles number `[n k]` (Stanley,
Lemma 1.3.6; Graham–Knuth–Patashnik (6.8)). The number of cycles, fixed points counted, is Tau
Ceti's `TauCeti.orbitCount` (BelyiMaps 0.5). -/
theorem card_orbitCount_eq_stirlingFirst {α : Type*} [Fintype α] [DecidableEq α] (k : ℕ) :
    Nat.card {σ : Equiv.Perm α // TauCeti.orbitCount σ = k} =
      Nat.stirlingFirst (Fintype.card α) k := by
  sorry

/-- 3.2: the surjections from an `n`-element type onto a `k`-element type number `k! S(n, k)`
(Stanley, §1.9, the Twelvefold Way, entry 3). -/
theorem card_surjective_eq_factorial_mul_stirlingSecond (α β : Type*) [Fintype α] [Fintype β] :
    Nat.card {f : α → β // Function.Surjective f} =
      (Fintype.card β).factorial * Nat.stirlingSecond (Fintype.card α) (Fintype.card β) := by
  sorry

/-! ### 3.3: words of given content and unit-step paths -/

/-- 3.3: the words of length `n` with content `M`, the `w : Fin n → α` whose multiset of letters is
`M`. Empty unless `Multiset.card M = n`. -/
def wordsOfContent {α : Type*} [DecidableEq α] (n : ℕ) (M : Multiset α) : Finset (Fin n → α) :=
  (Fintype.piFinset fun _ : Fin n ↦ M.toFinset).filter fun w ↦ univ.val.map w = M

/-- 3.3: membership in `wordsOfContent` (proved API). -/
theorem mem_wordsOfContent {α : Type*} [DecidableEq α] {n : ℕ} {M : Multiset α} {w : Fin n → α} :
    w ∈ wordsOfContent n M ↔ univ.val.map w = M := by
  simp only [wordsOfContent, mem_filter, Fintype.mem_piFinset, Multiset.mem_toFinset,
    and_iff_right_iff_imp]
  rintro rfl i
  exact Multiset.mem_map_of_mem _ (Finset.mem_univ i)

/-- 3.3: the words of content `M` number `Multiset.countPerms M` (Stanley, (1.22)). -/
theorem card_wordsOfContent {α : Type*} [DecidableEq α] (M : Multiset α) :
    #(wordsOfContent (Multiset.card M) M) = M.countPerms := by
  sorry

/-- 3.3: the maps `N → X` with `v b` points over each `b` number the multinomial coefficient
`n! / ∏ (v b)!` (Stanley, §1.2). -/
theorem card_fibres_eq_multinomial {N X : Type*} [Fintype N] [Fintype X] [DecidableEq X]
    (v : X → ℕ) (hv : ∑ b, v b = Fintype.card N) :
    Nat.card {f : N → X // ∀ b, #{a | f a = b} = v b} = Nat.multinomial univ v := by
  sorry

/-- 3.3: the lattice paths in `ℤ^d` of length `L` from `0` to `v` whose steps are unit coordinate
vectors. -/
def unitStepPaths {d : ℕ} (L : ℕ) (v : Fin d → ℕ) : Set (Fin (L + 1) → Fin d → ℤ) :=
  {p | p 0 = 0 ∧ p (Fin.last L) = (fun i ↦ (v i : ℤ)) ∧
    ∀ i : Fin L, ∃ j, p i.succ - p i.castSucc = Pi.single j 1}

/-- 3.3: reading off the direction of each step is a bijection from the unit-step paths of length
`L` from `0` to `v` onto the words of length `L` with `v i` letters `i`. -/
theorem exists_equiv_unitStepPaths {d : ℕ} (L : ℕ) (v : Fin d → ℕ) :
    ∃ e : unitStepPaths L v ≃ wordsOfContent L (∑ i, Multiset.replicate (v i) i),
      ∀ p (i : Fin L), p.1 i.succ - p.1 i.castSucc = Pi.single ((e p).1 i) 1 := by
  sorry

/-- 3.3: the unit-step paths from `0` to `v` number `(∑ v)! / ∏ (v i)!` (Stanley,
Proposition 1.2.1). -/
theorem card_unitStepPaths {d : ℕ} (v : Fin d → ℕ) :
    Nat.card (unitStepPaths (∑ i, v i) v) = Nat.multinomial univ v := by
  sorry

/-! ### 3.4: compositions and their separators -/

/-- 3.4: for `n, k ≥ 1`, the partial sums `a₁, a₁ + a₂, …, a₁ + ⋯ + aₖ₋₁` give a bijection from
the compositions of `n` with `k` parts onto the `(k - 1)`-element subsets of `{1, …, n - 1}`. -/
theorem exists_equiv_composition_powersetCard {n k : ℕ} (hn : 1 ≤ n) (hk : 1 ≤ k) :
    ∃ e : {c : Composition n // c.length = k} ≃ powersetCard (k - 1) (Icc 1 (n - 1)),
      ∀ c, (e c : Finset ℕ) = (Icc 1 (k - 1)).image c.1.sizeUpTo := by
  sorry

/-- 3.4: the compositions of `n ≥ 1` with `k ≥ 1` parts number `C(n - 1, k - 1)`. -/
theorem card_composition_length {n k : ℕ} (hn : 1 ≤ n) (hk : 1 ≤ k) :
    #{c : Composition n | c.length = k} = (n - 1).choose (k - 1) := by
  sorry

/-! ### 3.5: relabelling orbits -/

section Relabelling

/-- 3.5: the number of orbits of `G` on `T` that meet the predicate `P`. -/
def orbitsMeeting (G : Type*) {T : Type*} [Group G] [MulAction G T] (P : T → Prop) : ℕ :=
  (Quotient.mk (MulAction.orbitRel G T) '' {t | P t}).ncard

variable (N X : Type*)

/-- 3.5: relabelling source and target together, `((u, v) • f) a = v (f (u a))`: Mathlib's product
of the two commuting actions. Mathlib makes the general construction no instance; it is one for the
statements of this section only. -/
abbrev relabelAction : MulAction ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (N → X) :=
  MulAction.prodOfSMulCommClass _ _ _

attribute [local instance] relabelAction

variable {N X} [Fintype N] [Fintype X] [DecidableEq N] [DecidableEq X]

/-- 3.5: the partition of the source into the nonempty fibres of `f`. -/
def fibrePartition (f : N → X) : Finpartition (univ : Finset N) :=
  haveI : DecidableRel (Setoid.ker f).r := fun a b ↦ decEq (f a) (f b)
  Finpartition.ofSetoid (Setoid.ker f)

/-- 3.5: the sizes of the nonempty fibres of `f`; the multiplicity of `j` is the number `a_j` of
fibres of size `j`. -/
def fibreSizes (f : N → X) : Multiset ℕ :=
  (univ.val.map fun b ↦ #{a | f a = b}).filter (· ≠ 0)

variable (N X)

/-- 3.5, source relabelled: orbits are multisets of `n` elements of the target, by the multiset of
values. -/
theorem exists_equiv_orbits_source :
    ∃ e : MulAction.orbitRel.Quotient (Equiv.Perm N)ᵈᵐᵃ (N → X) ≃ Sym X (Fintype.card N),
      ∀ f : N → X, (e (Quotient.mk _ f) : Multiset X) = univ.val.map f := by
  sorry

/-- 3.5, target relabelled: orbits are partitions of the source into at most `#X` blocks, by the
fibres. -/
theorem exists_equiv_orbits_target :
    ∃ e : MulAction.orbitRel.Quotient (Equiv.Perm X) (N → X) ≃
        {P : Finpartition (univ : Finset N) // #P.parts ≤ Fintype.card X},
      ∀ f : N → X, (e (Quotient.mk _ f)).1 = fibrePartition f := by
  sorry

/-- 3.5, both relabelled: orbits are integer partitions of `#N` into at most `#X` parts, by the
fibre sizes. -/
theorem exists_equiv_orbits_both :
    ∃ e : MulAction.orbitRel.Quotient ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (N → X) ≃
        {p : Nat.Partition (Fintype.card N) // Multiset.card p.parts ≤ Fintype.card X},
      ∀ f : N → X, (e (Quotient.mk _ f)).1.parts = fibreSizes f := by
  sorry

/-- 3.5, source relabelled (entries 4, 5, 6): all maps, injections, surjections. -/
theorem orbitsMeeting_source :
    orbitsMeeting (Equiv.Perm N)ᵈᵐᵃ (fun _ : N → X ↦ True) =
        (Fintype.card X).multichoose (Fintype.card N) ∧
      orbitsMeeting (Equiv.Perm N)ᵈᵐᵃ (fun f : N → X ↦ f.Injective) =
        (Fintype.card X).choose (Fintype.card N) ∧
      orbitsMeeting (Equiv.Perm N)ᵈᵐᵃ (fun f : N → X ↦ f.Surjective) =
        if Fintype.card X ≤ Fintype.card N then
          (Fintype.card X).multichoose (Fintype.card N - Fintype.card X) else 0 := by
  sorry

/-- 3.5, target relabelled (entries 7, 8, 9): all maps, injections, surjections. -/
theorem orbitsMeeting_target :
    orbitsMeeting (Equiv.Perm X) (fun _ : N → X ↦ True) =
        ∑ k ∈ range (Fintype.card X + 1), Nat.stirlingSecond (Fintype.card N) k ∧
      orbitsMeeting (Equiv.Perm X) (fun f : N → X ↦ f.Injective) =
        (if Fintype.card N ≤ Fintype.card X then 1 else 0) ∧
      orbitsMeeting (Equiv.Perm X) (fun f : N → X ↦ f.Surjective) =
        Nat.stirlingSecond (Fintype.card N) (Fintype.card X) := by
  sorry

/-- 3.5, both relabelled (entries 10, 11, 12): all maps, injections, surjections. -/
theorem orbitsMeeting_both :
    orbitsMeeting ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (fun _ : N → X ↦ True) =
        #{p : Nat.Partition (Fintype.card N) | Multiset.card p.parts ≤ Fintype.card X} ∧
      orbitsMeeting ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (fun f : N → X ↦ f.Injective) =
        (if Fintype.card N ≤ Fintype.card X then 1 else 0) ∧
      orbitsMeeting ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (fun f : N → X ↦ f.Surjective) =
        #{p : Nat.Partition (Fintype.card N) | Multiset.card p.parts = Fintype.card X} := by
  sorry

/-- 3.5: `S(n + 2, n) = C(n + 2, 3) + 3 C(n + 2, 4)` (Stanley, §1.9). -/
theorem Nat.stirlingSecond_add_two_left (n : ℕ) :
    Nat.stirlingSecond (n + 2) n = (n + 2).choose 3 + 3 * (n + 2).choose 4 := by
  sorry

/-! ### 3.6: fibre profiles -/

variable {N X}

/-- 3.6: the fibre sizes of `f` are the block sizes of its fibre partition. -/
theorem map_card_parts_fibrePartition (f : N → X) :
    (fibrePartition f).parts.val.map card = fibreSizes f := by
  sorry

variable (N X)

/-- 3.6, the **fibre decomposition**: a map is a partition of the source together with an injection
of its blocks into the target. The partition is the fibre partition, and the injection sends a
block to the common value on it. -/
theorem exists_equiv_finpartition_embedding :
    ∃ e : (N → X) ≃ Σ P : Finpartition (univ : Finset N), (P.parts ↪ X),
      ∀ f : N → X, (e f).1 = fibrePartition f ∧
        ∀ B : (e f).1.parts, ∀ a ∈ (B : Finset N), (e f).2 B = f a := by
  sorry

/-- 3.6, the **profile refinement**: for every multiset `μ`, the maps with fibre sizes `μ`
correspond to the pairs of a partition of the source with block sizes `μ` and an injection of its
blocks into the target. -/
theorem exists_equiv_fibreSizes (μ : Multiset ℕ) :
    ∃ e : {f : N → X // fibreSizes f = μ} ≃
        Σ P : {P : Finpartition (univ : Finset N) // P.parts.val.map card = μ}, (P.1.parts ↪ X),
      ∀ f, (e f).1.1 = fibrePartition f.1 ∧
        ∀ B : (e f).1.1.parts, ∀ a ∈ (B : Finset N), (e f).2 B = f.1 a := by
  sorry

/-- 3.6: the maps with exactly `k` values number `m(m - 1)⋯(m - k + 1) S(n, k)`. At `k = m` this is
`card_surjective_eq_factorial_mul_stirlingSecond`. -/
theorem card_ncard_range_eq_descFactorial_mul_stirlingSecond (k : ℕ) :
    Nat.card {f : N → X // (Set.range f).ncard = k} =
      (Fintype.card X).descFactorial k * Nat.stirlingSecond (Fintype.card N) k := by
  sorry

end Relabelling

-- Supplier declarations named in the README, first used in Layer 3.
#check @Nat.stirlingSecond_succ_succ
#check @Nat.descFactorial_eq_factorial_mul_choose
#check @fwdDiff_iter_eq_sum_shift
#check @fwdDiff_iter_choose_zero
#check @Finset.sum_comm
#check @Equiv.Perm.partition
#check @Equiv.Perm.cycleType
#check @Equiv.Perm.decomposeOption
#check @Fintype.equivFin
#check @Equiv.Perm.orbitCount_eq_card_parts_partition
#check @TauCeti.orbitCount_one
#check @TauCeti.orbitCount_conj
#check @Equiv.orbitCount_permCongr
#check @Equiv.Perm.orbitCount_le_card
#check @Equiv.Perm.orbitCount_pos
#check @TauCeti.orbitCount_mul_comm
#check @TauCeti.orbitCount_add_one_eq_of_semiconj
#check @TauCeti.orbitCount_mul_swap_add_one
#check @Equiv.Perm.sign_eq_neg_one_pow_card_sub_orbitCount
#check @Equiv.Perm.decomposeOption_symm_apply
#check @Equiv.Perm.SameCycle
#check @Multiset.countPerms_filter_ne
#check @Nat.multinomial_spec
#check @Nat.multinomial_insert
#check @Multiset.card_Iic
#check @Composition.card_boundaries_eq_succ_length
#check @compositionEquiv
#check @compositionAsSetEquiv
#check @Finset.card_powersetCard
#check @Finset.card_finsuppAntidiag_nat_eq_multichoose
#check @Sym.card_sym_eq_multichoose
#check @Fintype.card_fun
#check @Fintype.card_embedding_eq
#check @MulAction.prodOfSMulCommClass
#check @Finpartition.mem_part_ofSetoid_iff_rel
#check @Nat.stirlingSecond_succ_self_left
#check @Finset.card_eq_of_equiv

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

-- Supplier declarations named in the README, first used in Layer 4.
#check @Nat.add_choose_eq
#check @MvPolynomial.aeval_esymm_eq_multiset_esymm
#check @Multiset.prod_X_add_C_coeff
#check @PowerSeries.coeff_exp
#check @PowerSeries.derivative_log
#check @PowerSeries.derivative_pow
#check @PowerSeries.derivative.ext
#check @HasUniqueDiv.of_module_rat
#check @PowerSeries.subst
#check @PowerSeries.coeff_subst'
#check @PowerSeries.HasSubst.of_constantCoeff_zero'
#check @PowerSeries.mk_one_pow_eq_mk_choose_add
#check @PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one
#check @TauCeti.mk_aeval_hsymm_eq_prod_mk_pow
#check @PowerSeries.logOf_eq_mk_iff
#check @PowerSeries.derivative_mk_inv_smul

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

-- Supplier declarations named in the README, first used in Layer 5.
#check @Nat.bell_succ
#check @descPochhammer_mul
#check @Polynomial.lsum
#check @Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero
#check @monic_descPochhammer
#check @descPochhammer_natDegree
#check @NormedSpace.expSeries_div_hasSum_exp
#check @Real.exp_eq_exp_ℝ
#check @hasSum_nat_add_iff'
#check @hasSum_sum
#check @add_pow_char_pow
#check @ZMod.pow_card
#check @ZMod.natCast_eq_natCast_iff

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

/-- 6.1: `L(0, 0) = 1`. Proved API. -/
theorem Nat.lah_zero : Nat.lah 0 0 = 1 :=
  rfl

/-- 6.1: `L(0, k + 1) = 0`. Proved API. -/
theorem Nat.lah_zero_succ (k : ℕ) : Nat.lah 0 (k + 1) = 0 :=
  rfl

/-- 6.1: `L(n + 1, 0) = 0`. Proved API. -/
theorem Nat.lah_succ_zero (n : ℕ) : Nat.lah (n + 1) 0 = 0 :=
  rfl

/-- 6.1: the defining recurrence. Proved API. -/
theorem Nat.lah_succ_succ (n k : ℕ) :
    Nat.lah (n + 1) (k + 1) = (n + k + 1) * Nat.lah n (k + 1) + Nat.lah n k :=
  rfl

/-- 6.1: `L(n + 1, k) = (n + k) L(n, k) + L(n, k - 1)` for `k ≥ 1` (Charalambides, Theorem 8.19,
(8.54), at `s = -1`; Aigner, Exercise 2.41). Proved API. -/
theorem Nat.lah_succ_left (n k : ℕ) (hk : k ≠ 0) :
    Nat.lah (n + 1) k = (n + k) * Nat.lah n k + Nat.lah n (k - 1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
  simp [Nat.lah_succ_succ, Nat.add_assoc]

/-- 6.1: `L(n, k) = 0` for `n < k`. Proved API. -/
theorem Nat.lah_eq_zero_of_lt : ∀ {n k : ℕ}, n < k → Nat.lah n k = 0
  | 0, _ + 1, _ => rfl
  | n + 1, k + 1, h => by
    simp [Nat.lah_succ_succ, Nat.lah_eq_zero_of_lt (by omega : n < k + 1),
      Nat.lah_eq_zero_of_lt (by omega : n < k)]

/-- 6.1: `L(n, n) = 1`. Proved API. -/
theorem Nat.lah_self (n : ℕ) : Nat.lah n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [Nat.lah_succ_succ, Nat.lah_eq_zero_of_lt (Nat.lt_succ_self n), ih]

/-- 6.1: `L(n + 1, 1) = (n + 1)!`. Proved API. -/
theorem Nat.lah_one_right (n : ℕ) : Nat.lah (n + 1) 1 = (n + 1).factorial := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.lah_succ_succ, ih, Nat.lah_succ_zero, Nat.factorial_succ (n + 1)]
    ring

/-- 6.1: `L(n + 1, n) = n (n + 1)`. Proved API. -/
theorem Nat.lah_succ_self_left (n : ℕ) : Nat.lah (n + 1) n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.lah_succ_succ, ih, Nat.lah_self]
    ring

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

end TauCetiRoadmap.StirlingLahAndBellNumbers
