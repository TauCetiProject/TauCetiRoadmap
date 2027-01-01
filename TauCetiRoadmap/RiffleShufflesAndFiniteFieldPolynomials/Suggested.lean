import Mathlib
import TauCeti.RingTheory.Polynomial.Monic.Irreducible
import TauCeti.RingTheory.Polynomial.Monic.OfCoeff.Basic

/-!
# Riffle shuffles and finite-field polynomials: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need, each with a real body. Every headline theorem of the README is
statable at the pins and is stated here.

The `q`-shuffle `riffleShuffle q n` is the law of the standardization of a uniform word of length
`n` on `Fin q`; cycle types are `Equiv.Perm.partition`, which counts fixed points.

`IsLyndon` and `IsCFLFactorization` are verbatim copies of the definitions of CombinatoricsOfWords
2.1 and 3.1, `standardize` and `descentSet` of WordAndPermutationStatistics §1.1,
`fundamentalQuasisymmetric` of SymmetricFunctions 5.1, and `convPow` with the two
measurability instances on permutations of RandomWalksOnFiniteGroups 1.1 and its Conventions,
carried here because a roadmap's file cannot import another roadmap's module.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset

namespace TauCetiRoadmap.RiffleShufflesAndFiniteFieldPolynomials

/-! ## Copied definitions -/

section CopiedWords

variable {α : Type*}

/-- 2.1 (copied verbatim from CombinatoricsOfWords 2.1): a Lyndon word: a nonempty word strictly
smaller than each of its nonempty proper suffixes. -/
def IsLyndon [LinearOrder α] (w : List α) : Prop :=
  w ≠ [] ∧ ∀ i, 0 < i → i < w.length → w < w.drop i

/-- 3.2 (copied verbatim from CombinatoricsOfWords 3.1): a Chen–Fox–Lyndon factorization of `w`:
a list of Lyndon words, in nonincreasing order, whose concatenation is `w`. -/
def IsCFLFactorization [LinearOrder α] (w : List α) (l : List (List α)) : Prop :=
  (∀ x ∈ l, IsLyndon x) ∧ l.Pairwise (· ≥ ·) ∧ l.flatten = w

end CopiedWords

section CopiedQuasisymmetric

open MvPolynomial

/-- 1.1 (copied verbatim from SymmetricFunctions 5.1): the fundamental quasisymmetric polynomial
of degree `n` in `d` variables attached to a set `D` of zero-indexed descent positions: the sum of
`x_{f 0} ⋯ x_{f (n-1)}` over the weakly increasing `f` with `f i < f (i + 1)` whenever `i ∈ D`. -/
def fundamentalQuasisymmetric (d n : ℕ) (R : Type*) [CommSemiring R] (D : Finset ℕ) :
    MvPolynomial (Fin d) R :=
  open Classical in
  ∑ f ∈ (univ : Finset (Fin n → Fin d)).filter fun f =>
      Monotone f ∧ ∀ i j : Fin n, (i : ℕ) ∈ D → (j : ℕ) = i + 1 → f i < f j,
    ∏ i, X (f i)

end CopiedQuasisymmetric

section CopiedWalks

variable {G : Type*} [Group G] [Fintype G] [MeasurableSpace G] [MeasurableSingletonClass G]

/-- 4.2 (copied verbatim from RandomWalksOnFiniteGroups 1.1): the convolution powers `μ^{*t}`:
`μ^{*0} = δ₁` and `μ^{*(t+1)} = μ^{*t} ∗ μ`. -/
def convPow (μ : Measure G) : ℕ → Measure G
  | 0 => Measure.dirac 1
  | t + 1 => convPow μ t ∗ₘ μ

end CopiedWalks

/-- 1.2 (copied verbatim from RandomWalksOnFiniteGroups, Conventions): every set of permutations of
`Fin n` is measurable. -/
instance instMeasurableSpacePermFin (n : ℕ) : MeasurableSpace (Equiv.Perm (Fin n)) := ⊤

/-- 1.2 (copied verbatim from RandomWalksOnFiniteGroups, Conventions): singletons of permutations
of `Fin n` are measurable. -/
instance instMeasurableSingletonClassPermFin (n : ℕ) :
    MeasurableSingletonClass (Equiv.Perm (Fin n)) :=
  ⟨fun _ ↦ MeasurableSpace.measurableSet_top⟩

/-! ## Layer 1: standardization and the riffle shuffle -/

/-- 1.1 (copied verbatim from WordAndPermutationStatistics §1.1): the standardization of a word:
position `j` goes to the rank of `(w j, j)` in the lexicographic order; equal letters are ranked
from left to right. -/
def standardize {n : ℕ} {α : Type*} [LinearOrder α] (w : Fin n → α) : Equiv.Perm (Fin n) :=
  (Tuple.sort w)⁻¹

/-- 1.1 (copied verbatim from WordAndPermutationStatistics §1.1): the zero-indexed descent set of a
word: the `j` with `j + 1 < n` and `w (j + 1) < w j`. A permutation `u` is read as the word `⇑u`. -/
def descentSet {n : ℕ} {α : Type*} [LinearOrder α] (w : Fin n → α) : Finset ℕ :=
  (range n).filter fun j ↦ ∃ h : j + 1 < n, w ⟨j + 1, h⟩ < w ⟨j, by omega⟩

/-- 1.2: the `q`-shuffle of `n` cards: the law of the standardization of a uniformly random word of
length `n` on the alphabet `Fin q`. -/
def riffleShuffle (q n : ℕ) : Measure (Equiv.Perm (Fin n)) :=
  (Measure.uniformOfFinset (univ : Finset (Fin n → Fin q))).map standardize

/-- 1.1 **The generating polynomial of a standardization class** (Gessel; Stanley, Theorem 2.1):
the sum of the monomials `x_{i 0} ⋯ x_{i (n-1)}` over the words `i` of length `n` on `Fin d` whose
standardization is `w` is the fundamental quasisymmetric polynomial of the descent set of `w⁻¹`. -/
theorem sum_prod_X_filter_standardize_eq (d n : ℕ) (R : Type*) [CommSemiring R]
    (w : Equiv.Perm (Fin n)) :
    ∑ i ∈ (univ : Finset (Fin n → Fin d)).filter (fun i => standardize i = w),
        ∏ j, MvPolynomial.X (R := R) (i j) =
      fundamentalQuasisymmetric d n R (descentSet ⇑w⁻¹) := by
  sorry

/-- 1.2 **The Bayer–Diaconis formula.** For `q ≥ 1`, the `q`-shuffle gives `w` the mass
`C(q + n − 1 − des(w⁻¹), n) / qⁿ`, where `des` is the number of descents. -/
theorem riffleShuffle_real_singleton (q n : ℕ) (hq : 0 < q) (w : Equiv.Perm (Fin n)) :
    (riffleShuffle q n).real {w} =
      ((q + n - 1 - (descentSet ⇑w⁻¹).card).choose n : ℝ) / (q : ℝ) ^ n := by
  sorry

/-- 1.3 **Shuffles compose by multiplying the number of piles.** For `a, b ≥ 1`, the convolution
of the `a`-shuffle and the `b`-shuffle is the `ab`-shuffle. -/
theorem riffleShuffle_mconv (a b n : ℕ) (ha : 0 < a) (hb : 0 < b) :
    riffleShuffle a n ∗ₘ riffleShuffle b n = riffleShuffle (a * b) n := by
  sorry

/-! ## Layer 2: monic irreducible polynomials and Lyndon words -/

/-- 2.1 **Monic irreducibles and Lyndon words are equinumerous.** Over a finite field with `q`
elements, the number of monic irreducible polynomials of degree `d` equals the number of Lyndon
words of length `d` on `q` letters. -/
theorem ncard_monicIrreduciblesOfDegree_eq_card_isLyndon (F : Type*) [Field F] [Finite F]
    (d : ℕ) :
    (Polynomial.monicIrreduciblesOfDegree F d).ncard =
      Nat.card {w : Fin d → Fin (Nat.card F) // IsLyndon (List.ofFn w)} := by
  sorry

/-! ## Layer 3: the Gessel–Reutenauer bijection and the Diaconis–McGrath–Pitman theorem -/

/-- 3.1 **The Gessel–Reutenauer bijection.** The words of length `n` on `Fin q` are in bijection
with the finite multisets of Lyndon words on `Fin q` of total length `n`, so that the multiset of
lengths of the Lyndon words is the cycle type (fixed points included) of the standardization of
the word, and each letter occurs as often in the word as in the multiset. -/
theorem exists_equiv_lyndonMultiset (q n : ℕ) :
    ∃ e : (Fin n → Fin q) ≃
        {s : Multiset (Σ d, {w : Fin d → Fin q // IsLyndon (List.ofFn w)}) //
          (s.map Sigma.fst).sum = n},
      ∀ i, (e i).1.map Sigma.fst = (standardize i).partition.parts ∧
        ∀ a : Fin q, #{j | i j = a} = ((e i).1.map fun x => #{j | x.2.1 j = a}).sum := by
  sorry

/-- 3.2 **Cycle type of a standardization and Chen–Fox–Lyndon lengths.** For every `q` and `n`,
as many words of length `n` on `Fin q` have a standardization of cycle type `μ` (fixed points
included) as have a Chen–Fox–Lyndon factorization with factor lengths `μ`. -/
theorem card_partition_standardize_eq_card_cflLengths (q n : ℕ) (μ : Multiset ℕ) :
    Nat.card {i : Fin n → Fin q // (standardize i).partition.parts = μ} =
      Nat.card {i : Fin n → Fin q //
        ∃ l, IsCFLFactorization (List.ofFn i) l ∧ (l.map List.length : Multiset ℕ) = μ} := by
  sorry

/-- 3.3 **The Diaconis–McGrath–Pitman theorem.** Over a finite field `F` with `q` elements, the
cycle type (fixed points included) of a `q`-shuffle of `n` cards has the law of the multiset of
degrees of the monic irreducible factors, counted with multiplicity, of a uniformly random monic
polynomial of degree `n` over `F`. -/
theorem riffleShuffle_partition_eq_factorDegrees (F : Type*) [Field F] [Finite F]
    [DecidableEq F] (n : ℕ) (μ : Multiset ℕ) :
    (riffleShuffle (Nat.card F) n).real {σ | σ.partition.parts = μ} =
      (Nat.card {c : Fin n → F //
          (UniqueFactorizationMonoid.normalizedFactors (TauCeti.Polynomial.monicOfCoeff c)).map
            Polynomial.natDegree = μ} : ℝ) / (Nat.card F : ℝ) ^ n := by
  sorry

/-! ## Layer 4: consequences -/

/-- 4.1 **Fixed points.** For `q ≥ 1` the expected number of fixed points of a `q`-shuffle of `n`
cards is `1 + 1/q + ⋯ + 1/q^(n-1)`. -/
theorem sum_riffleShuffle_mul_card_fixed (q n : ℕ) (hq : 0 < q) :
    (∑ w : Equiv.Perm (Fin n), (riffleShuffle q n).real {w} * (#{j | w j = j} : ℝ)) =
      ∑ j ∈ range n, ((q : ℝ)⁻¹) ^ j := by
  sorry

/-- 4.2 **Separation and total variation after `k` shuffles.** For `q ≥ 1`, after `k` `q`-shuffles
of `n` cards every permutation has mass at least `(1/n!) ∏_{i<n} (1 − i/q^k)`, with equality at the
reversal, and the distance to the uniform law is at most `n (n − 1) / (2 q^k)`. -/
theorem convPow_riffleShuffle_bounds (q n k : ℕ) (hq : 0 < q) :
    (∀ w, (∏ i ∈ range n, (1 - (i : ℝ) / (q : ℝ) ^ k)) ≤
        (n.factorial : ℝ) * (convPow (riffleShuffle q n) k).real {w}) ∧
      (n.factorial : ℝ) * (convPow (riffleShuffle q n) k).real {Fin.revPerm} =
        ∏ i ∈ range n, (1 - (i : ℝ) / (q : ℝ) ^ k) ∧
      tvDist (convPow (riffleShuffle q n) k) (Measure.uniformOfFinset univ) / 2 ≤
        (n : ℝ) * (n - 1) / (2 * (q : ℝ) ^ k) := by
  sorry

end TauCetiRoadmap.RiffleShufflesAndFiniteFieldPolynomials
