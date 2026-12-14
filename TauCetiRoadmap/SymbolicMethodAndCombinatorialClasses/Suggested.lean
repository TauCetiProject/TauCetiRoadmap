import Mathlib
import TauCeti.Algebra.LinearRecurrence.ClosedForm
import TauCeti.Combinatorics.Enumerative.IncidenceAlgebra
import TauCeti.Combinatorics.NoncrossingPartition.Narayana
import TauCeti.Combinatorics.Young.HookLength.Formula
import TauCeti.RingTheory.LaurentSeries.RamificationIndex
import TauCeti.RingTheory.PowerSeries.Expand
import TauCeti.RingTheory.PowerSeries.Log.Basic

/-!
# Symbolic method and combinatorial classes: suggested forms

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it,
together with the definitions their statements need. The headline theorems are:
- Layer 1: `Finset.sum_subset_eq_iff`, `Finset.sum_superset_eq_iff`, `sum_choose_eq_iff`,
  `egf_mul_egf`, `IncidenceAlgebra.sum_Iic_eq_iff`, `TauCeti.RamificationIndex.mu_apply`;
- Layer 2: `PowerSeries.exists_mul_mk_eq_iff`, `PowerSeries.exists_eq_eval_iff`,
  `PowerSeries.eval_one_eq_factorial_mul_leadingCoeff`;
- Layer 3: `CombinatorialClass.ogf_sum_and_ogf_prod`, `ogf_seq`, `hasProd_ogf_mset`, `ogf_mset`,
  `hasProd_ogf_pset`, `ogf_pset`, `two_mul_ogf_sym2`, `ogf_cyc`, and `card_cycle_length_mul`;
- Layer 4: `LabelledClass.egf_sum_and_egf_prod`, `egf_seq`, `count_set`, `egf_set`, `egf_cyc`;
- Layer 5: `ogf_rootedTrees`, `count_rootedTrees_add_count_edgeRootedTrees`,
  `two_mul_ogf_freeTrees`;
- Layer 6: `card_triangulations`, `card_avoids_231`, `standardCount_rect_two`,
  `card_dyckWord_numPeaks`, `narayana_genFun`.

The one proved declaration is the helper `TauCeti.RamificationIndex.mem_divisors`. The README's
other headlines are targets of the same standing, stated there in prose with their locators or
proof routes:
- the exponential form `B(x) = eˣ A(x)` of binomial inversion (1.2), one instance of
  `egf_mul_egf` with `a = 1`;
- the classification by fixed points `n! = ∑ C(n, k) D_k` (1.3), from the count of permutations
  by fixed points of PoissonApproximation 4.2 (the series `(1 - x) D(x) = e^{-x}` is only a
  Check of 1.3 here, as the derangement case of ExponentialFormulaAndLabelledStructures 2.3,
  which owns it);
- the dual form of Möbius inversion with finite principal filters (1.4), the order dual of
  `IncidenceAlgebra.sum_Iic_eq_iff`;
- arithmetic Möbius inversion as Möbius inversion on the divisor poset (1.5),
  `TauCeti.RamificationIndex.mu_apply` with `IncidenceAlgebra.sum_Iic_eq_iff`;
- the quotient form `∑ f(n) xⁿ = P(x)/Q(x)` over a field (2.1), `exists_mul_mk_eq_iff` with the
  inverse of `Q`;
- the exponential-polynomial closed form over a field of characteristic `0` in which `Q` splits
  (2.2), `exists_mul_mk_eq_iff` with Tau Ceti's closed form for linear recurrences;
- the exact-degree criterion `deg f = d ↔ P(1) ≠ 0` (2.3), from
  `eval_one_eq_factorial_mul_leadingCoeff` and `P = (1 - x)^{d-e} P_e` when `deg f = e < d`;
- the length-restricted sequences SEQₖ(A) with generating function `A(x)^k` (3.2), the product
  rule iterated;
- the restricted constructions SETₖ and CYCₖ (4.3, 4.4), from the `k`-block form of the
  exponential formula of ExponentialFormulaAndLabelledStructures 1.1;
- the compositional formula (4.5), one summation over the `k`-block exponential formula of
  ExponentialFormulaAndLabelledStructures 1.1;
- Pólya's equation in product form and the equality of the rooted-tree counts with those of
  RungeKuttaOrderTheoryAndBSeries 2.3 (5.2), by uniqueness of the solution of the product form;
- the counts of the patterns `132`, `213` and `312` (6.2), the reverse, complement and inverse
  symmetries applied to `card_avoids_231`;
- the sum `∑_k N(n, k) = C_n` and the symmetry `N(n, k) = N(n, n + 1 - k)` (6.4), from
  `card_dyckWord_numPeaks` with Mathlib's count of Dyck words and from the closed form.

Conventions: formal power series are Mathlib's `PowerSeries`; the exponential of a series `C` with
constant coefficient `0` is the substitution `(PowerSeries.exp R).subst C`, and the logarithm of
a series with constant coefficient `1` is Mathlib's `PowerSeries.logOf`. Infinite sums and
products of power series are taken in Mathlib's coefficientwise topology
`PowerSeries.WithPiTopology`. Counts are `Nat.card` of types, which is `0` for an infinite type;
every statement about a count assumes the finiteness it needs. The exponential generating function
`egf` and the block-product sum `blockProductSum` are verbatim copies of
ExponentialFormulaAndLabelledStructures 1.1, and `LinearRecurrence.ofMonic` is a local copy of
the definition stated in ClassicalArithmeticCompletion 2.27. The divisor poset of 1.5 is Tau Ceti's
`TauCeti.RamificationIndex`. The definitions and instances carry no `sorry`.
-/

noncomputable section

open Finset
open scoped PowerSeries.WithPiTopology

namespace TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

/-! ## Local copies of supplier definitions -/

section Suppliers

/-- Verbatim copy of ExponentialFormulaAndLabelledStructures 1.1: the exponential generating
function `∑ aₙ Xⁿ / n!` of a sequence `a` with values in a `ℚ`-algebra. -/
noncomputable def egf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => algebraMap ℚ R (1 / (n.factorial : ℚ)) * a n

/-- Verbatim copy of ExponentialFormulaAndLabelledStructures 1.1: the sum, over all set partitions
`P` of `Fin n`, of the product over the blocks `B` of `P` of `c (#B)`. -/
def blockProductSum {R : Type*} [CommSemiring R] (c : ℕ → R) (n : ℕ) : R :=
  ∑ P : Finpartition (univ : Finset (Fin n)), ∏ B ∈ P.parts, c B.card

/-- Local copy of the definition stated in ClassicalArithmeticCompletion 2.27,
`ofMonic p := ⟨p.natDegree, fun i ↦ −p.coeff i⟩`: the linear recurrence of a polynomial `p`, of
order `p.natDegree`, whose solutions satisfy `u (n + d) = -∑_{i<d} p.coeff i * u (n + i)`. -/
def LinearRecurrence.ofMonic {R : Type*} [CommRing R] (p : Polynomial R) :
    _root_.LinearRecurrence R :=
  ⟨p.natDegree, fun i ↦ -p.coeff i⟩

end Suppliers

/-! ## Layer 1: inversion formulas -/

section Inversion

/-- 1.1 Subset inversion, lower form (Stanley EC1, (2.8), p. 197, the subset form of
Theorem 2.1.1; Aigner, Theorem 5.3, p. 185): `g T = ∑_{U ⊆ T} f U` for all `T` if and only if
`f T = ∑_{U ⊆ T} (-1)^{|T \ U|} g U` for all `T`. -/
theorem Finset.sum_subset_eq_iff {α M : Type*} [DecidableEq α] [AddCommGroup M]
    (f g : Finset α → M) :
    (∀ T, g T = ∑ U ∈ T.powerset, f U) ↔
      ∀ T, f T = ∑ U ∈ T.powerset, ((-1 : ℤ) ^ #(T \ U)) • g U := by
  sorry

/-- 1.1 Subset inversion, upper form (Stanley EC1, Theorem 2.1.1, p. 195; Aigner, Theorem 5.1,
p. 184): on a finite type, `g T = ∑_{U ⊇ T} f U` for all `T` if and only if
`f T = ∑_{U ⊇ T} (-1)^{|U \ T|} g U` for all `T`. -/
theorem Finset.sum_superset_eq_iff {α M : Type*} [Fintype α] [DecidableEq α] [AddCommGroup M]
    (f g : Finset α → M) :
    (∀ T, g T = ∑ U with T ⊆ U, f U) ↔
      ∀ T, f T = ∑ U with T ⊆ U, ((-1 : ℤ) ^ #(U \ T)) • g U := by
  sorry

/-- 1.2 Binomial inversion (Stanley EC1, (2.9)–(2.10), p. 198; Aigner, (12), p. 64). -/
theorem sum_choose_eq_iff {M : Type*} [AddCommGroup M] (a b : ℕ → M) :
    (∀ n, b n = ∑ k ∈ range (n + 1), n.choose k • a k) ↔
      ∀ n, a n = ∑ k ∈ range (n + 1), ((-1 : ℤ) ^ (n - k) * n.choose k) • b k := by
  sorry

/-- 1.2 The product of exponential generating functions is the exponential generating function of
the binomial convolution (Graham–Knuth–Patashnik, (7.75), p. 366; Stanley EC2, Proposition 5.1.1,
pp. 1–2). -/
theorem egf_mul_egf {R : Type*} [CommRing R] [Algebra ℚ R] (a b : ℕ → R) :
    egf a * egf b = egf fun n => ∑ k ∈ range (n + 1), (n.choose k : R) * a k * b (n - k) := by
  sorry

/-- 1.4 Möbius inversion when every principal order ideal is finite (Stanley EC1,
Proposition 3.7.1, p. 264): no bottom element is assumed. -/
theorem IncidenceAlgebra.sum_Iic_eq_iff {𝕜 α : Type*} [Ring 𝕜] [PartialOrder α]
    [LocallyFiniteOrder α] [LocallyFiniteOrderBot α] [DecidableEq α] (f g : α → 𝕜) :
    (∀ x, g x = ∑ y ∈ Iic x, f y) ↔
      ∀ x, f x = ∑ y ∈ Iic x, _root_.IncidenceAlgebra.mu 𝕜 y x * g y := by
  sorry

/-! ### 1.5 The divisor poset

The positive integers ordered by divisibility are Tau Ceti's `TauCeti.RamificationIndex`
(`TauCeti/RingTheory/LaurentSeries/RamificationIndex.lean`), a structure wrapping `ℕ+` with
`PartialOrder` (`TauCeti.RamificationIndex.le_iff_dvd`) and `OrderBot` instances. The
declarations below add decidability, the intervals and the Möbius function. -/

namespace TauCeti.RamificationIndex

open _root_.TauCeti.RamificationIndex

instance : DecidableEq _root_.TauCeti.RamificationIndex := fun a b =>
  decidable_of_iff (a.toPNat = b.toPNat) _root_.TauCeti.RamificationIndex.ext_iff.symm

instance : DecidableLE _root_.TauCeti.RamificationIndex := fun a b =>
  decidable_of_iff ((a.toPNat : ℕ) ∣ b.toPNat) (by rw [le_iff_dvd, PNat.dvd_iff])

/-- 1.5 The divisors of `n`, as elements of the divisor poset. -/
def divisors (n : _root_.TauCeti.RamificationIndex) : Finset _root_.TauCeti.RamificationIndex :=
  (n.toPNat : ℕ).divisors.attach.map
    ⟨fun d => ⟨⟨d.1, Nat.pos_of_mem_divisors d.2⟩⟩, fun d d' h =>
      Subtype.ext (by injection h with h; exact congrArg PNat.val h)⟩

/-- 1.5 The divisors of `n` are the elements below `n` (proved). -/
theorem mem_divisors {a n : _root_.TauCeti.RamificationIndex} : a ∈ divisors n ↔ a ≤ n := by
  rw [le_iff_dvd, PNat.dvd_iff, divisors, Finset.mem_map]
  constructor
  · rintro ⟨d, -, rfl⟩
    exact Nat.dvd_of_mem_divisors d.2
  · intro h
    exact ⟨⟨a.toPNat, Nat.mem_divisors.2 ⟨h, n.toPNat.ne_zero⟩⟩, Finset.mem_attach _ _, rfl⟩

/-- 1.5 The intervals of the divisor poset: `[a, b]` is the set of the divisors of `b` that are
multiples of `a`. -/
instance : LocallyFiniteOrder _root_.TauCeti.RamificationIndex :=
  LocallyFiniteOrder.ofIcc _root_.TauCeti.RamificationIndex
    (fun a b => (divisors b).filter (a ≤ ·)) fun a b x => by
      rw [Finset.mem_filter, mem_divisors, and_comm]

/-- 1.5 The Möbius function of the divisor poset is the number-theoretic Möbius function of the
quotient (Stanley EC1, Example 3.8.4, pp. 267–268). -/
theorem mu_apply {𝕜 : Type*} [Ring 𝕜] (m n : ℕ+) :
    _root_.IncidenceAlgebra.mu 𝕜 (⟨m⟩ : _root_.TauCeti.RamificationIndex) ⟨n⟩ =
      if (m : ℕ) ∣ n then (ArithmeticFunction.moebius ((n : ℕ) / m) : 𝕜) else 0 := by
  sorry

end TauCeti.RamificationIndex

#check @_root_.TauCeti.RamificationIndex
#check @_root_.TauCeti.RamificationIndex.le_iff_dvd
#check @IncidenceAlgebra.moebius_inversion_bot
#check @IncidenceAlgebra.mu_toDual
#check @IncidenceAlgebra.sum_Icc_mu_left
#check @IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul
#check @ArithmeticFunction.coe_moebius_mul_coe_zeta
#check @ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq
#check @Finset.sum_powerset_neg_one_pow_card
#check @fwdDiff_iter_eq_sum_shift
#check @shift_eq_sum_fwdDiff_iter
#check @Nat.add_choose_mul_factorial_mul_factorial
#check @PowerSeries.coeff_mul
#check @numDerangements

end Inversion

/-! ## Layer 2: rational generating functions -/

section Rational

open Polynomial

/-- 2.1 Rational generating functions over a commutative ring (Stanley EC1, Theorem 4.1.1,
(i) ⇔ (ii), pp. 464–465, there over `ℂ`): for `Q` with `Q(0) = 1`, `Q · ∑ f(n) xⁿ` is a polynomial
of degree less than `deg Q` if and only if `f` solves the recurrence whose characteristic
polynomial is the reversal of `Q`. -/
theorem PowerSeries.exists_mul_mk_eq_iff {R : Type*} [CommRing R] [Nontrivial R] (Q : R[X])
    (hQ : Q.coeff 0 = 1) (f : ℕ → R) :
    (∃ P : R[X], P.degree < Q.degree ∧ (Q : PowerSeries R) * PowerSeries.mk f = P) ↔
      (LinearRecurrence.ofMonic Q.reverse).IsSolution f := by
  sorry

/-- 2.1 The general form (Stanley EC1, recurrence (4.2)): over every commutative ring and for
every `Q`, the coefficients of `xᵐ`, `m ≥ deg Q`, of `Q · ∑ f(n) xⁿ` all vanish if and only if
`Q₀ f(n + d) + Q₁ f(n + d − 1) + ⋯ + Q_d f(n) = 0` for all `n`, `d = natDegree Q`. -/
theorem PowerSeries.coeff_mul_mk_eq_zero_iff {R : Type*} [CommRing R] (Q : R[X]) (f : ℕ → R) :
    (∀ m, Q.natDegree ≤ m →
        PowerSeries.coeff m ((Q : PowerSeries R) * PowerSeries.mk f) = 0) ↔
      ∀ n, ∑ i ∈ Finset.range (Q.natDegree + 1), Q.coeff i * f (n + Q.natDegree - i) = 0 := by
  sorry

/-- 2.3 The polynomial case (Stanley EC1, Corollary 4.3.1, p. 472): over a field of characteristic
`0`, `f` agrees with a polynomial of degree at most `d` if and only if
`(1 - x)^{d+1} ∑ f(n) xⁿ` is a polynomial of degree at most `d`, if and only if the `(d+1)`-st
forward difference of `f` vanishes. -/
theorem PowerSeries.exists_eq_eval_iff {K : Type*} [Field K] [CharZero K] (f : ℕ → K) (d : ℕ) :
    ((∃ p : K[X], p.natDegree ≤ d ∧ ∀ n, f n = p.eval (n : K)) ↔
      ∃ P : K[X], P.natDegree ≤ d ∧
        (1 - PowerSeries.X : PowerSeries K) ^ (d + 1) * PowerSeries.mk f = P) ∧
    ((∃ p : K[X], p.natDegree ≤ d ∧ ∀ n, f n = p.eval (n : K)) ↔
      ∀ n, (fwdDiff 1)^[d + 1] f n = 0) := by
  sorry

/-- 2.3 The numerator at `1` (Stanley EC1, the remark after Corollary 4.3.1, p. 472): if `p` has
degree exactly `d`, the numerator `P` of `∑ p(n) xⁿ = P(x)/(1 - x)^{d+1}` satisfies
`P(1) = d! · lead p`. -/
theorem PowerSeries.eval_one_eq_factorial_mul_leadingCoeff {K : Type*} [Field K] [CharZero K]
    (p P : K[X]) (h : (1 - PowerSeries.X : PowerSeries K) ^ (p.natDegree + 1) *
      PowerSeries.mk (fun n => p.eval (n : K)) = P) :
    P.eval 1 = p.natDegree.factorial * p.leadingCoeff := by
  sorry

#check @Polynomial.reverse
#check @LinearRecurrence.IsSolution
#check @LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow
#check @Polynomial.fwdDiff_iter_eq_zero_of_degree_lt
#check @Polynomial.fwdDiff_iter_degree_eq_factorial

end Rational

/-! ## Layer 3: unlabelled combinatorial classes -/

section Unlabelled

/-- 3.1 A combinatorial class: a type of objects with a size function. -/
structure CombinatorialClass where
  /-- The objects of the class. -/
  Carrier : Type*
  /-- The size of an object. -/
  size : Carrier → ℕ

namespace CombinatorialClass

variable (A B : CombinatorialClass)

/-- 3.1 The number of objects of size `n` (`0` when there are infinitely many). -/
def count (n : ℕ) : ℕ := Nat.card {a : A.Carrier // A.size a = n}

/-- 3.1 A class has finite sizes when it has finitely many objects of each size. -/
def FiniteSizes : Prop := ∀ n, Finite {a : A.Carrier // A.size a = n}

/-- 3.1 The ordinary generating function `∑ Aₙ xⁿ` of a class. -/
def ogf (R : Type*) [Semiring R] : PowerSeries R := PowerSeries.mk fun n => (A.count n : R)

/-- 3.1 The atomic class: one object, of size `1`. -/
def atom : CombinatorialClass := ⟨PUnit, fun _ => 1⟩

/-- 3.1 The disjoint union of two classes. -/
def sum : CombinatorialClass := ⟨A.Carrier ⊕ B.Carrier, Sum.elim A.size B.size⟩

/-- 3.1 The Cartesian product of two classes; sizes add. -/
def prod : CombinatorialClass := ⟨A.Carrier × B.Carrier, fun p => A.size p.1 + B.size p.2⟩

/-- 3.2 The sequence construction `SEQ(A)`: finite lists of objects; sizes add. -/
def seq : CombinatorialClass := ⟨List A.Carrier, fun l => (l.map A.size).sum⟩

/-- 3.3 The multiset construction `MSET(A)`. -/
def mset : CombinatorialClass := ⟨Multiset A.Carrier, fun s => (s.map A.size).sum⟩

/-- 3.3 The powerset construction `PSET(A)`: finite sets of distinct objects. -/
def pset : CombinatorialClass := ⟨Finset A.Carrier, fun s => ∑ a ∈ s, A.size a⟩

/-- 3.4 The construction `MSET₂(A)`: unordered pairs of objects, repetition allowed. -/
def sym2 : CombinatorialClass :=
  ⟨Sym2 A.Carrier, Sym2.lift ⟨fun a b => A.size a + A.size b, fun _ _ => Nat.add_comm _ _⟩⟩

/-- 3.5 The cycle construction `CYC(A)`: nonempty sequences up to rotation. -/
def cyc : CombinatorialClass :=
  ⟨{c : Cycle A.Carrier // c ≠ Cycle.nil}, fun c => (c.1.toMultiset.map A.size).sum⟩

end CombinatorialClass

/-- 3.3 The dilation sum `∑_{k ≥ 1} w(k) f(x^k)`, written by coefficients: its `n`-th coefficient
is `∑_{k ∣ n} w(k) [x^{n/k}] f` for `n ≥ 1`, and its constant coefficient is `0`. -/
def PowerSeries.dilationSum {R : Type*} [Semiring R] (w : ℕ → R) (f : PowerSeries R) :
    PowerSeries R :=
  PowerSeries.mk fun n => ∑ k ∈ n.divisors, w k * PowerSeries.coeff (n / k) f

/-- 3.3 Pólya's exponent `∑_{k ≥ 1} f(x^k)/k` of the multiset construction. -/
def PowerSeries.polyaExponent {R : Type*} [CommRing R] [Algebra ℚ R] (f : PowerSeries R) :
    PowerSeries R :=
  PowerSeries.dilationSum (fun k => algebraMap ℚ R (1 / (k : ℚ))) f

/-- 3.3 The signed exponent `∑_{k ≥ 1} (-1)^{k-1} f(x^k)/k` of the powerset construction. -/
def PowerSeries.signedPolyaExponent {R : Type*} [CommRing R] [Algebra ℚ R] (f : PowerSeries R) :
    PowerSeries R :=
  PowerSeries.dilationSum (fun k => algebraMap ℚ R ((-1) ^ (k + 1) / (k : ℚ))) f

namespace CombinatorialClass

variable {A B : CombinatorialClass}

/-- 3.1 The sum and product rules (Flajolet–Sedgewick, Theorem I.1, p. 27). -/
theorem ogf_sum_and_ogf_prod (R : Type*) [CommSemiring R] (hA : A.FiniteSizes)
    (hB : B.FiniteSizes) :
    (A.sum B).FiniteSizes ∧ (A.sum B).ogf R = A.ogf R + B.ogf R ∧
      (A.prod B).FiniteSizes ∧ (A.prod B).ogf R = A.ogf R * B.ogf R := by
  sorry

/-- 3.2 The sequence construction (Flajolet–Sedgewick, Theorem I.1, p. 27): if `A` has no object
of size `0`, then `SEQ(A)` has finite sizes and `SEQ(A)(x) · (1 - A(x)) = 1`. -/
theorem ogf_seq (R : Type*) [CommRing R] (hA : A.FiniteSizes) (h0 : A.count 0 = 0) :
    A.seq.FiniteSizes ∧ (1 - A.ogf R) * A.seq.ogf R = 1 := by
  sorry

/-- 3.3 The multiset construction in product form (Flajolet–Sedgewick, Theorem I.1, p. 27):
`MSET(A)(x) = ∏_{n ≥ 1} (1 - xⁿ)^{-Aₙ}`, the product converging coefficientwise. The factor
`(1 - xⁿ)^{-c} = ∑_j multichoose c j · x^{nj}` is written by coefficients, so that the statement
holds over every commutative semiring. -/
theorem hasProd_ogf_mset (R : Type*) [CommSemiring R] [TopologicalSpace R] [T2Space R]
    (hA : A.FiniteSizes) (h0 : A.count 0 = 0) :
    A.mset.FiniteSizes ∧
      HasProd (fun n : ℕ => PowerSeries.mk fun m =>
          if (n + 1) ∣ m then (Nat.multichoose (A.count (n + 1)) (m / (n + 1)) : R) else 0)
        (A.mset.ogf R) := by
  sorry

/-- 3.3 The multiset construction in exponential form (Flajolet–Sedgewick, Theorem I.1, p. 27):
`MSET(A)(x) = exp (∑_{k ≥ 1} A(x^k)/k)`. -/
theorem ogf_mset (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (h0 : A.count 0 = 0) :
    A.mset.ogf R = (PowerSeries.exp R).subst (PowerSeries.polyaExponent (A.ogf R)) := by
  sorry

/-- 3.3 The powerset construction in product form (Flajolet–Sedgewick, Theorem I.1, p. 27):
`PSET(A)(x) = ∏_{n ≥ 1} (1 + xⁿ)^{Aₙ}`, over every commutative semiring. -/
theorem hasProd_ogf_pset (R : Type*) [CommSemiring R] [TopologicalSpace R] [T2Space R]
    (hA : A.FiniteSizes) (h0 : A.count 0 = 0) :
    A.pset.FiniteSizes ∧
      HasProd (fun n : ℕ => (1 + PowerSeries.X ^ (n + 1) : PowerSeries R) ^ A.count (n + 1))
        (A.pset.ogf R) := by
  sorry

/-- 3.3 The powerset construction in exponential form (Flajolet–Sedgewick, Theorem I.1, p. 27):
`PSET(A)(x) = exp (∑_{k ≥ 1} (-1)^{k-1} A(x^k)/k)`. -/
theorem ogf_pset (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (h0 : A.count 0 = 0) :
    A.pset.ogf R = (PowerSeries.exp R).subst (PowerSeries.signedPolyaExponent (A.ogf R)) := by
  sorry

/-- 3.4 Unordered pairs (Flajolet–Sedgewick, the display for `MSET₂` on p. 83, before
Theorem I.3, and Note I.44, (76), p. 72):
`2 · MSET₂(A)(x) = A(x)² + A(x²)`. -/
theorem two_mul_ogf_sym2 (R : Type*) [CommRing R] (hA : A.FiniteSizes) :
    A.sym2.FiniteSizes ∧
      2 * A.sym2.ogf R = A.ogf R ^ 2 + (A.ogf R).subst (PowerSeries.X ^ 2 : PowerSeries R) := by
  sorry

/-- 3.5 The cycle construction (Flajolet–Sedgewick, Theorem I.1, p. 27):
`CYC(A)(x) = ∑_{k ≥ 1} (φ(k)/k) log (1/(1 - A(x^k)))`. -/
theorem ogf_cyc (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes) (h0 : A.count 0 = 0) :
    A.cyc.FiniteSizes ∧
      A.cyc.ogf R = PowerSeries.dilationSum (fun k => algebraMap ℚ R (k.totient / (k : ℚ)))
        (-PowerSeries.logOf (1 - A.ogf R)) := by
  sorry

end CombinatorialClass

/-- 3.5 Necklaces by Burnside's lemma: `n` times the number of `n`-bead necklaces over a
`k`-letter alphabet, a necklace being a cycle of length `n` (words up to rotation), is
`∑_{d ∣ n} φ(d) k^{n/d}` (Flajolet–Sedgewick, (64)–(65), p. 64, stated for `k = 2`, with `2`
replaced by `m` for an `m`-ary alphabet on the same page). -/
theorem card_cycle_length_mul (k n : ℕ) :
    n * Nat.card {c : Cycle (Fin k) // c.length = n} =
      ∑ d ∈ n.divisors, d.totient * k ^ (n / d) := by
  sorry

#check @PowerSeries.expand
#check @PowerSeries.expand_apply
#check @PowerSeries.coeff_expand
#check @PowerSeries.subst
#check @PowerSeries.HasSubst.X_pow
#check @PowerSeries.logOf
#check @Nat.multichoose
#check @Nat.Partition.hasProd_genFun
#check @PowerSeries.logOf_mul
#check @PowerSeries.subst_exp_logOf
#check @PowerSeries.logOf_one_sub_C_mul_X
#check @PowerSeries.hasProd_expand
#check @PowerSeries.coeff_tprod_expand
#check @MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group
#check @Nat.sum_totient

end Unlabelled

/-! ## Layer 4: labelled combinatorial classes -/

section Labelled

/-- 4.1 A labelled class: for each `n`, the type of its objects on the labels `Fin n`. -/
structure LabelledClass where
  /-- The objects with label set `Fin n`. -/
  obj : ℕ → Type*

namespace LabelledClass

variable (A B : LabelledClass)

/-- 4.1 The number of objects on `n` labels (`0` when there are infinitely many). -/
def count (n : ℕ) : ℕ := Nat.card (A.obj n)

/-- 4.1 A labelled class has finite sizes when it has finitely many objects on each label set. -/
def FiniteSizes : Prop := ∀ n, Finite (A.obj n)

/-- 4.1 The exponential generating function `∑ Aₙ xⁿ / n!` of a labelled class. -/
def egf (R : Type*) [CommRing R] [Algebra ℚ R] : PowerSeries R :=
  TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses.egf fun n => (A.count n : R)

/-- 4.1 The disjoint union of two labelled classes. -/
def sum : LabelledClass := ⟨fun n => A.obj n ⊕ B.obj n⟩

/-- 4.1 The labelled product: a subset `S` of the labels carries an `A`-object on `#S` labels
(relabelled in increasing order) and its complement a `B`-object. -/
def prod : LabelledClass :=
  ⟨fun n => Σ S : Finset (Fin n), A.obj S.card × B.obj (n - S.card)⟩

/-- 4.2 The labelled sequence construction: an ordered partition of the labels into `k` nonempty
blocks, given by a surjection onto `Fin k`, with an `A`-object on each block. -/
def seq : LabelledClass :=
  ⟨fun n => Σ k : ℕ, Σ f : {f : Fin n → Fin k // Function.Surjective f},
    (i : Fin k) → A.obj (univ.filter fun j => f.1 j = i).card⟩

/-- 4.3 The labelled set construction: a set partition of the labels with an `A`-object on each
block. -/
def set : LabelledClass :=
  ⟨fun n => Σ π : Finpartition (univ : Finset (Fin n)), (B : π.parts) → A.obj B.1.card⟩

/-- 4.4 The labelled cycle construction: a set partition of the labels into at least one block,
a cyclic order of its blocks, and an `A`-object on each block. -/
def cyc : LabelledClass :=
  ⟨fun n => Σ π : Finpartition (univ : Finset (Fin n)),
    {σ : Equiv.Perm π.parts // σ.IsCycleOn Set.univ ∧ π.parts.Nonempty} ×
      ((B : π.parts) → A.obj B.1.card)⟩

variable {A B}

/-- 4.1 The sum and labelled product rules (Flajolet–Sedgewick, Theorem II.1, pp. 103–104;
Stanley EC2, Proposition 5.1.1, pp. 1–2). -/
theorem egf_sum_and_egf_prod (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (hB : B.FiniteSizes) :
    (A.sum B).FiniteSizes ∧ (A.sum B).egf R = A.egf R + B.egf R ∧
      (A.prod B).FiniteSizes ∧ (A.prod B).egf R = A.egf R * B.egf R := by
  sorry

/-- 4.2 The labelled sequence construction (Flajolet–Sedgewick, Theorem II.1, pp. 103–104):
if `A` has no object on the empty label set, `SEQ(A)(x) · (1 - A(x)) = 1`. -/
theorem egf_seq (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (h0 : A.count 0 = 0) :
    A.seq.FiniteSizes ∧ (1 - A.egf R) * A.seq.egf R = 1 := by
  sorry

/-- 4.3 The labelled set construction counted by block products (Flajolet–Sedgewick,
Theorem II.1, pp. 103–104): the objects of `SET(A)` on `n` labels are counted by the
block-product sum of the counts of `A`. -/
theorem count_set (hA : A.FiniteSizes) (n : ℕ) :
    A.set.FiniteSizes ∧ A.set.count n = blockProductSum A.count n := by
  sorry

/-- 4.3 The labelled set construction (Flajolet–Sedgewick, Theorem II.1, pp. 103–104): if `A`
has no object on the empty label set, `SET(A)(x) = exp (A(x))`. -/
theorem egf_set (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (h0 : A.count 0 = 0) :
    A.set.FiniteSizes ∧ A.set.egf R = (PowerSeries.exp R).subst (A.egf R) := by
  sorry

/-- 4.4 The labelled cycle construction (Flajolet–Sedgewick, Theorem II.1, pp. 103–104):
if `A` has no object on the empty label set, `CYC(A)(x) = log (1/(1 - A(x)))`. -/
theorem egf_cyc (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (h0 : A.count 0 = 0) :
    A.cyc.FiniteSizes ∧ A.cyc.egf R = -PowerSeries.logOf (1 - A.egf R) := by
  sorry

end LabelledClass

#check @PowerSeries.logOf_eq
#check @PowerSeries.coeff_log
#check @PowerSeries.coeff_subst'
#check @Equiv.Perm.card_of_cycleType_singleton
#check @Equiv.Perm.isCycle_iff_exists_isCycleOn
#check @Equiv.Perm.IsCycle.cycleType
#check @Equiv.Perm.card_cycleType_eq_one
#check @Equiv.Perm.sum_cycleType

end Labelled

/-! ## Layer 5: unlabelled trees -/

section Trees

/-- 5.1 Root-preserving isomorphism of rooted trees on `Fin n`. -/
def RootedTreeRel (n : ℕ) (p q : {p : SimpleGraph (Fin n) × Fin n // p.1.IsTree}) : Prop :=
  ∃ e : p.1.1 ≃g q.1.1, e p.1.2 = q.1.2

/-- 5.1 Isomorphism of trees on `Fin n`. -/
def FreeTreeRel (n : ℕ) (G H : {G : SimpleGraph (Fin n) // G.IsTree}) : Prop :=
  Nonempty (G.1 ≃g H.1)

/-- 5.1 Isomorphism of trees on `Fin n` with a distinguished edge. -/
def EdgeRootedTreeRel (n : ℕ)
    (p q : {p : SimpleGraph (Fin n) × Sym2 (Fin n) // p.1.IsTree ∧ p.2 ∈ p.1.edgeSet}) : Prop :=
  ∃ e : p.1.1 ≃g q.1.1, Sym2.map e p.1.2 = q.1.2

/-- 5.1 Isomorphism of trees on `Fin n` with a distinguished oriented edge. -/
def ArcRootedTreeRel (n : ℕ)
    (p q : {p : SimpleGraph (Fin n) × (Fin n × Fin n) // p.1.IsTree ∧ p.1.Adj p.2.1 p.2.2}) :
    Prop :=
  ∃ e : p.1.1 ≃g q.1.1, e p.1.2.1 = q.1.2.1 ∧ e p.1.2.2 = q.1.2.2

/-- 5.1 The class of unlabelled rooted trees, sized by the number of vertices. -/
def rootedTrees : CombinatorialClass :=
  ⟨Σ n : ℕ, Quot (RootedTreeRel n), fun t => t.1⟩

/-- 5.1 The class of unlabelled (free) trees, sized by the number of vertices. -/
def freeTrees : CombinatorialClass :=
  ⟨Σ n : ℕ, Quot (FreeTreeRel n), fun t => t.1⟩

/-- 5.1 The class of unlabelled trees with a distinguished edge. -/
def edgeRootedTrees : CombinatorialClass :=
  ⟨Σ n : ℕ, Quot (EdgeRootedTreeRel n), fun t => t.1⟩

/-- 5.1 The class of unlabelled trees with a distinguished oriented edge. -/
def arcRootedTrees : CombinatorialClass :=
  ⟨Σ n : ℕ, Quot (ArcRootedTreeRel n), fun t => t.1⟩

/-- 5.2 Pólya's equation for rooted trees (Flajolet–Sedgewick, (73), p. 71; Bergeron–Labelle–
Leroux, §4.1, (3b), p. 278): `T(x) = x exp (∑_{k ≥ 1} T(x^k)/k)`. -/
theorem ogf_rootedTrees (R : Type*) [CommRing R] [Algebra ℚ R] :
    rootedTrees.FiniteSizes ∧
      rootedTrees.ogf R = PowerSeries.X *
        (PowerSeries.exp R).subst (PowerSeries.polyaExponent (rootedTrees.ogf R)) := by
  sorry

/-- 5.3 The dissymmetry theorem for trees, counted (Bergeron–Labelle–Leroux, §4.1, Theorem 1,
(7), p. 280; Flajolet–Sedgewick, Note VII.26, (59), pp. 481–482): rooted plus edge-rooted trees
are equinumerous with free plus arc-rooted trees in every size. -/
theorem count_rootedTrees_add_count_edgeRootedTrees (n : ℕ) :
    rootedTrees.count n + edgeRootedTrees.count n = freeTrees.count n + arcRootedTrees.count n := by
  sorry

/-- 5.4 Otter's formula (Flajolet–Sedgewick, (57), p. 481; Bergeron–Labelle–Leroux, §4.1, (5),
p. 279): `2 t(x) = 2 T(x) - T(x)² + T(x²)`. -/
theorem two_mul_ogf_freeTrees (R : Type*) [CommRing R] :
    freeTrees.FiniteSizes ∧
      2 * freeTrees.ogf R = 2 * rootedTrees.ogf R - rootedTrees.ogf R ^ 2 +
        (rootedTrees.ogf R).subst (PowerSeries.X ^ 2 : PowerSeries R) := by
  sorry

#check @SimpleGraph.IsTree
#check @SimpleGraph.Iso

end Trees

/-! ## Layer 6: Catalan families and Narayana numbers -/

section Catalan

/-- 6.1 A diagonal of the convex polygon with vertices `0, …, N - 1` in cyclic order: a pair
`i < j` of vertices that are not adjacent. -/
def Polygon.IsDiagonal (N : ℕ) (d : Fin N × Fin N) : Prop :=
  d.1.val + 2 ≤ d.2.val ∧ ¬(d.1.val = 0 ∧ d.2.val + 1 = N)

/-- 6.1 Two diagonals cross when their endpoints interleave. -/
def Polygon.Crosses {N : ℕ} (d e : Fin N × Fin N) : Prop :=
  (d.1 < e.1 ∧ e.1 < d.2 ∧ d.2 < e.2) ∨ (e.1 < d.1 ∧ d.1 < e.2 ∧ e.2 < d.2)

/-- 6.1 A triangulation of the polygon: a maximal set of pairwise noncrossing diagonals. -/
def Polygon.IsTriangulation (N : ℕ) (T : Finset (Fin N × Fin N)) : Prop :=
  (∀ d ∈ T, Polygon.IsDiagonal N d) ∧ (∀ d ∈ T, ∀ e ∈ T, ¬Polygon.Crosses d e) ∧
    ∀ d, Polygon.IsDiagonal N d → d ∉ T → ∃ e ∈ T, Polygon.Crosses d e

/-- 6.1 Triangulations of a convex `(n + 2)`-gon (Stanley, Catalan Numbers, Theorem 1.5.1, p. 8,
and item 1, p. 15). -/
theorem card_triangulations (n : ℕ) :
    Nat.card {T : Finset (Fin (n + 2) × Fin (n + 2)) // Polygon.IsTriangulation (n + 2) T} =
      catalan n := by
  sorry

/-- 6.2 A permutation `σ` of `Fin n` contains the pattern `π` of `Fin k` when some `k` positions
`f 0 < ⋯ < f (k - 1)` carry values of `σ` in the relative order of `π`. -/
def Equiv.Perm.ContainsPattern {n k : ℕ} (σ : Equiv.Perm (Fin n)) (π : Equiv.Perm (Fin k)) :
    Prop :=
  ∃ f : Fin k ↪o Fin n, ∀ i j, σ (f i) < σ (f j) ↔ π i < π j

/-- 6.2 The permutations of `Fin n` avoiding `231` (in one-line notation `2 3 1`, the rotation
`finRotate 3`) are counted by the Catalan number (Stanley, Catalan Numbers, item 116, p. 37, for
`312`, with the bijection to `231` in the solution on p. 79). -/
theorem card_avoids_231 (n : ℕ) :
    Nat.card {σ : Equiv.Perm (Fin n) // ¬Equiv.Perm.ContainsPattern σ (finRotate 3)} =
      catalan n := by
  sorry

/-- 6.3 The rectangular Young diagram with `d` rows and `m` columns, whose cells are the pairs
`(i, j)` with `i < d` and `j < m`. -/
def YoungDiagram.rect (d m : ℕ) : _root_.YoungDiagram where
  cells := range d ×ˢ range m
  isLowerSet := by
    rintro ⟨i₂, j₂⟩ ⟨i₁, j₁⟩ ⟨hi : i₁ ≤ i₂, hj : j₁ ≤ j₂⟩ hcell
    simp only [Finset.mem_coe, Finset.mem_product, Finset.mem_range] at hcell ⊢
    exact ⟨hi.trans_lt hcell.1, hj.trans_lt hcell.2⟩

/-- 6.3 Standard Young tableaux of shape `(n, n)` (Stanley, Catalan Numbers, item 168, p. 44). -/
theorem standardCount_rect_two (n : ℕ) :
    TauCeti.standardCount (YoungDiagram.rect 2 n) = catalan n := by
  sorry

/-- 6.4 The Narayana number `N(n, k) = C(n, k) C(n, k - 1) / n` for `n, k ≥ 1`, with
`N(0, k) = 0` for `k ≥ 1`, `N(0, 0) = 1` and `N(n, 0) = 0` for `n ≥ 1`. -/
def narayana (n k : ℕ) : ℕ :=
  if k = 0 then (if n = 0 then 1 else 0) else n.choose k * n.choose (k - 1) / n

/-- 6.4 The number of peaks (occurrences of `U` immediately followed by `D`) of a Dyck word. -/
def DyckWord.numPeaks (p : DyckWord) : ℕ :=
  (p.toList.zip p.toList.tail).count (DyckStep.U, DyckStep.D)

/-- 6.4 Dyck paths of semilength `n` with `k` peaks are counted by the Narayana number, and
`n · N(n, k) = C(n, k) C(n, k - 1)` for `k ≥ 1` (Stanley, Catalan Numbers, A46(a),
pp. 124–125). -/
theorem card_dyckWord_numPeaks (n k : ℕ) :
    Nat.card {p : DyckWord // p.semilength = n ∧ DyckWord.numPeaks p = k} = narayana n k ∧
      (1 ≤ k → n * narayana n k = n.choose k * n.choose (k - 1)) := by
  sorry

/-- 6.4 The Narayana generating function `G(x, t) = ∑_{n, k} N(n, k) xⁿ tᵏ` satisfies, with
`F = G - 1`, the quadratic `x F² + (x t + x - 1) F + x t = 0` (Stanley, Catalan Numbers, A46(b),
(4.16), p. 125). -/
theorem narayana_genFun {G : PowerSeries (Polynomial ℤ)}
    (hG : G = PowerSeries.mk fun n =>
      ∑ k ∈ range (n + 1), (narayana n k : Polynomial ℤ) * Polynomial.X ^ k) :
    PowerSeries.X * (G - 1) ^ 2 +
        (PowerSeries.X * PowerSeries.C Polynomial.X + PowerSeries.X - 1) * (G - 1) +
          PowerSeries.X * PowerSeries.C Polynomial.X = 0 := by
  sorry

#check @catalan_succ
#check @DyckWord.card_dyckWord_semilength_eq_catalan
#check @YoungDiagram.ofRowLens
#check @YoungDiagram.hookLength
#check @TauCeti.standardCount
#check @TauCeti.standardCount_mul_prod_hookLength
#check @TauCeti.NoncrossingPartition.card_fin_mul_card_parts_eq

end Catalan

end TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses
