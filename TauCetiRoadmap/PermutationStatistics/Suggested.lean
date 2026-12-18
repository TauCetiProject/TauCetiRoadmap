import Mathlib
import TauCeti.Data.Finset.Inversions
import TauCeti.Combinatorics.Enumerative.Eulerian
import TauCeti.Algebra.Ring.QPochhammer.Basic
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic
import TauCeti.RingTheory.Polynomial.Eulerian
import TauCeti.GroupTheory.Perm.Coxeter
import TauCeti.GroupTheory.Perm.OrbitCount.Basic
import TauCeti.Combinatorics.Enumerative.Partition.WeightedGenFun

/-!
# Permutation statistics, the twelvefold way and q-counting: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the necessity half of
the convergence criterion for sums of power series (§0.1); the count of compositions with a given
number of parts and of words with given content (§§0.2–0.3); the descent set, descent subset,
major index and standardization of words, with the comparison with Tau Ceti's descent count
(§1.1); the code and inversion table with their bijectivity, and `Σ q^inv = [n]_q!` (§1.2); the
Rothe diagram (§1.3); records, excedances, the fundamental bijection and the record count (§1.4);
`α_n(S)`, `β_n(S)` with subset inversion and the multinomial formula in cleared form (§2.1); the
excedance distribution and the Eulerian exponential generating function (§2.2); the Foata step,
Foata's bijection and the major-index distribution (§2.3); compatible functions with Stanley's
Lemma 1.4.11 and the bounded count (§2.4); increasing trees by parent functions (§3.2); the
`0 2 1`-avoiding inversion identity (§3.3); the ab-index, the substitution and the cd-index of
`S_n` (§4.2); q-multinomial coefficients and Stanley's Proposition 1.7.1 (§5.1); Euler's
recurrence for `p(n)` (§5.2); the first partition generating function of §5.3; the product action
of the twelvefold way with entries 9 and 12 (§6.1); the finite-difference criterion on ℤ (§6.2).

The binary-tree constructions of §§3.1, 4.1 and 4.2 (`T(w)`, flips, min-max trees and the
operators `ψ_i`) and the multivariate product of §5.3 are statable at the pins but are given in
prose only. The Euler numbers of ClassicalArithmeticCompletion 2.4 are not implemented at the pins;
the statements below that involve `E_n` use the number of alternating permutations instead, which
is that roadmap's 2.29. `Equiv.Perm.ContainsPattern` is copied verbatim from
SymbolicMethodAndCombinatorialClasses 6.2, because a roadmap's file cannot import another
roadmap's module.
-/

noncomputable section

open Finset
open scoped Polynomial

namespace TauCetiRoadmap.PermutationStatistics

/-! ## Copied definitions -/

/-- 3.3 (copied verbatim from SymbolicMethodAndCombinatorialClasses 6.2): `σ ∈ S_n` contains
`π ∈ S_k` if some increasing `f : Fin k ↪o Fin n` has `σ(f i) < σ(f j) ↔ π(i) < π(j)`. -/
def ContainsPattern {n k : ℕ} (σ : Equiv.Perm (Fin n)) (π : Equiv.Perm (Fin k)) : Prop :=
  ∃ f : Fin k ↪o Fin n, ∀ i j, σ (f i) < σ (f j) ↔ π i < π j

/-! ## Layer 0: counting foundations -/

section Layer0

open PowerSeries Filter Topology
open scoped PowerSeries.WithPiTopology

/-- **Necessity in Stanley's Proposition 1.1.8** (§0.1): over a discrete ring, a summable family
of power series has orders tending to `⊤`. -/
theorem tendsto_order_of_summable (R : Type*) [Ring R] [TopologicalSpace R] [DiscreteTopology R]
    {F : ℕ → R⟦X⟧} (hF : Summable F) : Tendsto (fun j ↦ (F j).order) atTop (𝓝 ⊤) := by
  sorry

/-- **Necessity in Stanley's Proposition 1.1.9** (§0.1). -/
theorem tendsto_order_of_multipliable (R : Type*) [CommRing R] [TopologicalSpace R]
    [DiscreteTopology R] {G : ℕ → R⟦X⟧} (hG : ∀ j, constantCoeff (G j) = 0)
    (h : Multipliable (1 + G ·)) : Tendsto (fun j ↦ (G j).order) atTop (𝓝 ⊤) := by
  sorry

end Layer0

/-- §0.2: the compositions of `n ≥ 1` with `k ≥ 1` parts number `C(n − 1, k − 1)`. -/
theorem card_composition_length {n k : ℕ} (hn : 1 ≤ n) (hk : 1 ≤ k) :
    #{c : Composition n | c.length = k} = (n - 1).choose (k - 1) := by
  sorry

/-- §0.3: the words of length `n` with content `M`: the `w : Fin n → α` whose multiset of letters
is `M`. Empty unless `Multiset.card M = n`. -/
def wordsOfContent {α : Type*} [DecidableEq α] (n : ℕ) (M : Multiset α) : Finset (Fin n → α) :=
  (Fintype.piFinset fun _ : Fin n ↦ M.toFinset).filter fun w ↦ univ.val.map w = M

/-- §0.3, Stanley's (1.22): the words of content `M` number `Multiset.countPerms M`. -/
theorem card_wordsOfContent {α : Type*} [DecidableEq α] (M : Multiset α) :
    #(wordsOfContent (Multiset.card M) M) = M.countPerms := by
  sorry

/-! ## Layer 1: statistics of words and permutations -/

section Words

variable {α : Type*} [LinearOrder α] {n : ℕ}

/-- §1.1: the zero-indexed descent set of a word: the `j` with `j + 1 < n` and
`w (j + 1) < w j`. On a permutation (as `⇑σ`) it is RiffleShufflesAndFiniteFieldPolynomials'
`descentSet`. -/
def descentSet (w : Fin n → α) : Finset ℕ :=
  (range n).filter fun j ↦ ∃ h : j + 1 < n, w ⟨j + 1, h⟩ < w ⟨j, by omega⟩

/-- §1.1: Stanley's descent set `D(w) ⊆ {1, …, n − 1}`, the image of `descentSet w` under
`j ↦ j + 1`. -/
def descentSubset (w : Fin n → α) : Finset ℕ :=
  (descentSet w).map (addRightEmbedding 1)

/-- §1.1: the major index: the zero-indexed descent `j` contributes `j + 1`. -/
def majorIndex (w : Fin n → α) : ℕ :=
  ∑ j ∈ descentSet w, (j + 1)

/-- §1.1: the standardization of a word: position `j` goes to the rank of `(w j, j)` in the
lexicographic order; equal letters are ranked from left to right. -/
def standardize (w : Fin n → α) : Equiv.Perm (Fin n) :=
  (Tuple.sort w)⁻¹

/-- §1.1: the major index is the sum of the descent subset. -/
theorem majorIndex_eq_sum_descentSubset (w : Fin n → α) :
    majorIndex w = ∑ s ∈ descentSubset w, s := by
  sorry

/-- §1.1: on permutations the number of descents is Tau Ceti's `descentCount`. -/
theorem card_descentSet_perm (σ : Equiv.Perm (Fin n)) :
    #(descentSet ⇑σ) = σ.descentCount := by
  sorry

/-- §1.1: a permutation is its own standardization. -/
theorem standardize_perm (σ : Equiv.Perm (Fin n)) : standardize ⇑σ = σ := by
  sorry

/-- §1.1: standardization preserves the descent set. -/
theorem descentSet_standardize (w : Fin n → α) :
    descentSet ⇑(standardize w) = descentSet w := by
  sorry

/-- §1.2: the code of a word: `lehmerCode w i = #{j | i < j ∧ w j < w i}`. -/
def lehmerCode (w : Fin n → α) (i : Fin n) : ℕ :=
  #{j | i < j ∧ w j < w i}

/-- §1.2: the inversion table of a permutation: entry `i` counts the letters `j > i` to the left of
the letter `i`. -/
def inversionTable (σ : Equiv.Perm (Fin n)) : Fin n → ℕ :=
  lehmerCode ⇑σ⁻¹

/-- §1.2: the number of inversions is the sum of the code. -/
theorem card_inversions_eq_sum_lehmerCode (w : Fin n → α) :
    #(univ.inversions w) = ∑ i, lehmerCode w i := by
  sorry

/-- **Stanley's Proposition 1.3.12** (§1.2): the inversion table is a bijection from `S_n` onto
`Π i : Fin n, Fin (n − i)`. -/
theorem exists_equiv_inversionTable (n : ℕ) :
    ∃ e : Equiv.Perm (Fin n) ≃ ((i : Fin n) → Fin (n - i)),
      ∀ σ (i : Fin n), ((e σ i : Fin (n - i)) : ℕ) = inversionTable σ i := by
  sorry

/-- §1.2: inversion counts of permutations are Coxeter lengths. -/
theorem card_inversions_eq_length (σ : Equiv.Perm (Fin n)) :
    #(univ.inversions ⇑σ) = (TauCeti.permCoxeterSystem n).length σ := by
  sorry

/-- **Stanley's Corollary 1.3.13** (§1.2). -/
theorem sum_pow_card_inversions {R : Type*} [CommSemiring R] (q : R) (n : ℕ) :
    ∑ σ : Equiv.Perm (Fin n), q ^ #(univ.inversions ⇑σ) = TauCeti.qFactorial q n := by
  sorry

/-- §1.3: the Rothe diagram `{(i, j) | j < σ i ∧ i < σ⁻¹ j}`. -/
def rotheDiagram (σ : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
  univ.filter fun p ↦ p.2 < σ p.1 ∧ p.1 < σ⁻¹ p.2

/-- §1.3: the Rothe diagram has `inv σ` cells. -/
theorem card_rotheDiagram (σ : Equiv.Perm (Fin n)) :
    #(rotheDiagram σ) = #(univ.inversions ⇑σ) := by
  sorry

/-- §1.4: the records (left-to-right maxima) of a word, as positions. -/
def ltrMaxima (w : Fin n → α) : Finset (Fin n) :=
  univ.filter fun i ↦ ∀ j < i, w j < w i

/-- §1.4: the left-to-right minima of a word, as positions. -/
def ltrMinima (w : Fin n → α) : Finset (Fin n) :=
  univ.filter fun i ↦ ∀ j < i, w i < w j

end Words

/-- §1.4: the number of excedances `i < σ i`. -/
def excedanceCount {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  #{i | i < σ i}

/-- §1.4: the number of weak excedances `i ≤ σ i`. -/
def weakExcedanceCount {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  #{i | i ≤ σ i}

/-- **Stanley's Proposition 1.3.1 and p. 40** (§1.4), in existential form; the README fixes the
map `σ ↦ σ̂` (cycles written from their largest element, in increasing order of largest elements). -/
theorem exists_fundamentalBijection (n : ℕ) :
    ∃ e : Equiv.Perm (Fin n) ≃ Equiv.Perm (Fin n), ∀ σ,
      TauCeti.orbitCount σ = #(ltrMaxima ⇑(e σ)) ∧
        n - #(descentSet ⇑(e σ)) = weakExcedanceCount σ := by
  sorry

/-- **Stanley's Corollary 1.3.11** (§1.4). -/
theorem card_ltrMaxima_eq_stirlingFirst (n k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | #(ltrMaxima ⇑σ) = k} = Nat.stirlingFirst n k := by
  sorry

/-- **Stanley's Proposition 1.3.10** (§1.4). -/
theorem card_zeros_eq_stirlingFirst (n k : ℕ) :
    #{a : (i : Fin n) → Fin (n - i) | #{i | (a i : ℕ) = 0} = k} = Nat.stirlingFirst n k := by
  sorry

/-! ## Layer 2: descent classes, excedances, the major index and compatible functions -/

/-- §2.1: Stanley's `α_n(S)`, `S` read as a set of positive integers. -/
def alphaDescent (n : ℕ) (S : Finset ℕ) : ℕ :=
  #{σ : Equiv.Perm (Fin n) | descentSubset ⇑σ ⊆ S}

/-- §2.1: Stanley's `β_n(S)`. -/
def betaDescent (n : ℕ) (S : Finset ℕ) : ℕ :=
  #{σ : Equiv.Perm (Fin n) | descentSubset ⇑σ = S}

/-- §2.1, Stanley's (1.33). -/
theorem alphaDescent_eq_sum_betaDescent (n : ℕ) (S : Finset ℕ) :
    alphaDescent n S = ∑ T ∈ S.powerset, betaDescent n T := by
  sorry

/-- **Stanley's Proposition 1.4.1** (§2.1), with the factorials cleared: for a composition `c` of
`n`, whose subset is the interior of its boundaries, `α_n(S) ∏ (parts)! = n!`. -/
theorem alphaDescent_mul_prod_factorial {n : ℕ} (c : Composition n) :
    alphaDescent n (((c.boundaries.map Fin.valEmbedding).erase 0).erase n) *
        (c.blocks.map Nat.factorial).prod = n.factorial := by
  sorry

/-- **Stanley's Proposition 1.4.3** (§2.2), excedance form, for every `n`. -/
theorem card_excedanceCount_eq_eulerianNumber (n k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | excedanceCount σ = k} = TauCeti.eulerianNumber n k := by
  sorry

/-- **Stanley's Proposition 1.4.3** (§2.2), weak excedance form; `n ≥ 1` is needed. -/
theorem card_weakExcedanceCount_eq_eulerianNumber {n : ℕ} (hn : 1 ≤ n) (k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | weakExcedanceCount σ = k + 1} = TauCeti.eulerianNumber n k := by
  sorry

section EulerianEGF

open PowerSeries

/-- **Stanley's Proposition 1.4.5** (§2.2), unshifted and with the denominator cleared, in
`A[x]⟦t⟧` for a commutative `ℚ`-algebra `A`: `(Σ G_n(x) tⁿ/n!) (x − e^{(x−1)t}) = x − 1`. -/
theorem eulerianEGF_mul (A : Type*) [CommRing A] [Algebra ℚ A] :
    PowerSeries.mk (fun d ↦ Polynomial.C (algebraMap ℚ A (d.factorial : ℚ)⁻¹) *
          (TauCeti.eulerianPolynomial d).map (Int.castRingHom A)) *
        (PowerSeries.C (Polynomial.X : A[X]) - rescale (Polynomial.X - 1) (exp A[X])) =
      PowerSeries.C (Polynomial.X - 1 : A[X]) := by
  sorry

end EulerianEGF

/-- §2.3: the Foata step `F(γ, a)` on lists. -/
def foataStep {α : Type*} [LinearOrder α] (γ : List α) (a : α) : List α :=
  let P : α → Bool := match γ.getLast? with
    | some c => if a < c then fun x ↦ decide (a < x) else fun x ↦ decide (x < a)
    | none => fun _ ↦ false
  -- compartments: cut after every letter satisfying `P` (and after the last letter)
  let comps : List (List α) := γ.foldr
    (fun x acc ↦ if P x then [x] :: acc else match acc with
      | [] => [[x]]
      | c :: cs => (x :: c) :: cs) []
  (comps.map fun c ↦ (c.getLast?.toList ++ c.dropLast)).flatten ++ [a]

/-- §2.3: the Foata map on lists. -/
def foataList {α : Type*} [LinearOrder α] (w : List α) : List α :=
  w.foldl foataStep []

/-- **Stanley's (1.43) and Theorem 1.4.8** (§2.3): Foata's map is a bijection of `S_n` carrying
`maj` to `inv` and preserving the inverse descent set. -/
theorem exists_foata (n : ℕ) :
    ∃ φ : Equiv.Perm (Fin n) ≃ Equiv.Perm (Fin n), ∀ σ,
      List.ofFn ⇑(φ σ) = foataList (List.ofFn ⇑σ) ∧
        majorIndex ⇑σ = #(univ.inversions ⇑(φ σ)) ∧
        descentSet ⇑(φ σ)⁻¹ = descentSet ⇑σ⁻¹ := by
  sorry

/-- **Stanley's Proposition 1.4.6** (§2.3). -/
theorem sum_pow_majorIndex {R : Type*} [CommSemiring R] (q : R) (n : ℕ) :
    ∑ σ : Equiv.Perm (Fin n), q ^ majorIndex ⇑σ = TauCeti.qFactorial q n := by
  sorry

/-- **Stanley's Corollary 1.4.9** (§2.3), the pair (inv, maj). -/
theorem card_inversions_majorIndex_symm (n j k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | #(univ.inversions ⇑σ) = j ∧ majorIndex ⇑σ = k} =
      #{σ : Equiv.Perm (Fin n) | #(univ.inversions ⇑σ) = k ∧ majorIndex ⇑σ = j} := by
  sorry

/-- §2.4, Stanley's Definition 1.4.10: `f` is `σ`-compatible. -/
def IsCompatible {n : ℕ} {T : Type*} [LinearOrder T] (σ : Equiv.Perm (Fin n)) (f : Fin n → T) :
    Prop :=
  ∀ (j : ℕ) (h : j + 1 < n),
    f (σ ⟨j + 1, h⟩) ≤ f (σ ⟨j, by omega⟩) ∧
      (σ ⟨j + 1, h⟩ < σ ⟨j, by omega⟩ → f (σ ⟨j + 1, h⟩) < f (σ ⟨j, by omega⟩))

/-- **Stanley's Lemma 1.4.11** (§2.4), through the stable sort. -/
theorem isCompatible_iff {n : ℕ} {T : Type*} [LinearOrder T] (σ : Equiv.Perm (Fin n))
    (f : Fin n → T) : IsCompatible σ f ↔ σ = Tuple.sort (OrderDual.toDual ∘ f) := by
  sorry

open Classical in
/-- **Stanley's Lemma 1.4.12(a), (1.45)** (§2.4), with natural subtraction. -/
theorem card_isCompatible_fin {d : ℕ} (σ : Equiv.Perm (Fin d)) (m : ℕ) :
    #{f : Fin d → Fin m | IsCompatible σ f} = Nat.multichoose (m - #(descentSet ⇑σ)) d := by
  sorry

/-! ## Layer 3: trees and pattern avoidance -/

/-- §3.2: increasing trees on `0, …, n` with root `0`, as parent functions (`p i` is the parent of
the vertex `i + 1`). -/
def increasingTrees (n : ℕ) : Finset (Fin n → Fin (n + 1)) :=
  univ.filter fun p ↦ ∀ i, (p i : ℕ) ≤ i

/-- **Stanley's Proposition 1.5.5(b)** (§3.2). -/
theorem card_increasingTrees_root (n k : ℕ) :
    #{p ∈ increasingTrees n | #{i | p i = 0} = k} = Nat.stirlingFirst n k := by
  sorry

/-- **Stanley's Proposition 1.5.5(c)** (§3.2), unshifted: `k + 1` endpoints, `n ≥ 1`. -/
theorem card_increasingTrees_endpoints {n : ℕ} (hn : 1 ≤ n) (k : ℕ) :
    #{p ∈ increasingTrees n | #{i : Fin n | ∀ j, (p j : ℕ) ≠ i + 1} = k + 1} =
      TauCeti.eulerianNumber n k := by
  sorry

open Classical in
/-- **Stanley's Proposition 1.5.1** (§3.3): `0 2 1`-avoiders by inversions and `Λ_n` by size. -/
theorem sum_avoids_pow_card_inversions (n : ℕ) :
    ∑ σ ∈ univ.filter (fun σ : Equiv.Perm (Fin n) ↦
        ¬ ContainsPattern σ (Equiv.swap (1 : Fin 3) 2)),
        (Polynomial.X : ℤ[X]) ^ #(univ.inversions ⇑σ) =
      ∑ l ∈ (Fintype.piFinset fun i : Fin n ↦ range (n - i)).filter (fun l ↦ Antitone l),
        Polynomial.X ^ (∑ i, l i) := by
  sorry

/-! ## Layer 4: the cd-index of the symmetric group -/

section CDIndex

open FreeAlgebra

/-- §4.2: Stanley's characteristic monomial `u_S = e_1 ⋯ e_{n−1}` (`e_i = b = ι 1` if `i ∈ S`). -/
def uWord (n : ℕ) (S : Finset ℕ) : FreeAlgebra ℚ (Fin 2) :=
  (List.ofFn fun q : Fin (n - 1) ↦ if (q : ℕ) + 1 ∈ S then ι ℚ 1 else ι ℚ 0).prod

/-- §4.2: the ab-index of `S_n`. -/
def abIndex (n : ℕ) : FreeAlgebra ℚ (Fin 2) :=
  ∑ σ : Equiv.Perm (Fin n), uWord n (descentSubset ⇑σ)

/-- §4.2 (EulerianPosetsAndCdIndex's substitution): `c ↦ a + b`, `d ↦ ab + ba`. -/
def cdSubst : FreeAlgebra ℚ (Fin 2) →ₐ[ℚ] FreeAlgebra ℚ (Fin 2) :=
  lift ℚ fun i ↦ if i = 0 then ι ℚ 0 + ι ℚ 1 else ι ℚ 0 * ι ℚ 1 + ι ℚ 1 * ι ℚ 0

/-- §4.2: alternating words: the descents are exactly the even positions. -/
def IsAlternating {n : ℕ} (σ : Equiv.Perm (Fin n)) : Prop :=
  descentSet ⇑σ = (range (n - 1)).filter Even

/-- **Stanley's Theorem 1.6.3** (§4.2): the ab-index of `S_n` is the substitution of a unique
cd-polynomial, which is a sum of `E_n` cd-words. -/
theorem existsUnique_cdSubst_eq_abIndex (n : ℕ) :
    ∃! Φ, cdSubst Φ = abIndex n := by
  sorry

/-- **Stanley's Theorem 1.6.3, second part** (§4.2). -/
theorem exists_cdIndex_eq_sum_words (n : ℕ) (Φ : FreeAlgebra ℚ (Fin 2))
    (hΦ : cdSubst Φ = abIndex n) :
    ∃ m : Fin (Nat.card {σ : Equiv.Perm (Fin n) // IsAlternating σ}) → FreeMonoid (Fin 2),
      Φ = ∑ t, ((m t).toList.map (ι ℚ)).prod := by
  sorry

/-- **Stanley's Corollary 1.6.5** (§4.2). -/
theorem betaDescent_le_card_alternating (n : ℕ) (S : Finset ℕ) :
    betaDescent n S ≤ Nat.card {σ : Equiv.Perm (Fin n) // IsAlternating σ} := by
  sorry

end CDIndex

/-! ## Layer 5: q-multinomial coefficients and partitions -/

/-- §5.1: the q-multinomial coefficient of a list of parts. -/
def _root_.List.qMultinomial {R : Type*} [Semiring R] (q : R) : List ℕ → R
  | [] => 1
  | a :: l => TauCeti.gaussianBinomial q (a + l.sum) a * List.qMultinomial q l

/-- §5.1: `List.qMultinomial q` does not depend on the order of the parts (the exchange law of
Gaussian binomials). -/
theorem _root_.List.qMultinomial_perm {R : Type*} [Semiring R] (q : R) {l l' : List ℕ}
    (h : l.Perm l') : List.qMultinomial q l = List.qMultinomial q l' := by
  sorry

/-- §5.1: the q-multinomial coefficient on `Multiset ℕ`, evaluated on the sorted list of parts. -/
def _root_.Multiset.qMultinomial {R : Type*} [Semiring R] (q : R) (m : Multiset ℕ) : R :=
  List.qMultinomial q (m.sort (· ≤ ·))

/-- §5.1: the insertion recursion by which Mathlib defines `Multiset.multinomial`. -/
theorem _root_.Multiset.qMultinomial_cons {R : Type*} [Semiring R] (q : R) (a : ℕ)
    (m : Multiset ℕ) :
    Multiset.qMultinomial q (a ::ₘ m) =
      TauCeti.gaussianBinomial q (a + m.sum) a * Multiset.qMultinomial q m := by
  sorry

/-- §5.1: the q-multinomial coefficient of a finitely supported family. -/
def _root_.Finsupp.qMultinomial {α R : Type*} [Semiring R] (q : R) (f : α →₀ ℕ) : R :=
  Multiset.qMultinomial q (f.support.val.map f)

/-- §5.1, Stanley's factorial form. -/
theorem qFactorial_sum_eq {R : Type*} [CommSemiring R] (q : R) (m : Multiset ℕ) :
    TauCeti.qFactorial q m.sum =
      Multiset.qMultinomial q m * (m.map (TauCeti.qFactorial q)).prod := by
  sorry

/-- §5.1: at `q = 1` the q-multinomial coefficient is the multinomial coefficient. -/
theorem qMultinomial_one {R : Type*} [CommSemiring R] (m : Multiset ℕ) :
    Multiset.qMultinomial (1 : R) m = (m.multinomial : R) := by
  sorry

/-- **Stanley's Proposition 1.7.1** (§5.1). -/
theorem sum_wordsOfContent_pow_card_inversions {α R : Type*} [LinearOrder α] [CommSemiring R]
    (q : R) (M : Multiset α) :
    ∑ w ∈ wordsOfContent (Multiset.card M) M, q ^ #(univ.inversions w) =
      Finsupp.qMultinomial q M.toFinsupp := by
  sorry

/-- **Euler's recurrence** (§5.2, Stanley's (1.91)), in ℤ with `p(m) = 0` for `m < 0`. -/
theorem card_partition_eq_sum_pentagonal {n : ℕ} (hn : 1 ≤ n) :
    (Fintype.card (Nat.Partition n) : ℤ) =
      ∑ k ∈ Icc 1 n, (-1 : ℤ) ^ (k + 1) *
        ((if k * (3 * k - 1) / 2 ≤ n then
            (Fintype.card (Nat.Partition (n - k * (3 * k - 1) / 2)) : ℤ) else 0) +
          (if k * (3 * k + 1) / 2 ≤ n then
            (Fintype.card (Nat.Partition (n - k * (3 * k + 1) / 2)) : ℤ) else 0)) := by
  sorry

section PartitionGF

open PowerSeries

/-- **Stanley's Proposition 1.8.6(a)** (§5.3), second form, over every commutative ring: the
weight `a^ℓ(λ) q^|λ|` summed over partitions is `Σ_k a^k q^k / (q; q)_k`, each coefficient a
finite sum. -/
theorem partCountGenFun_eq_sum {R : Type*} [CommRing R] (a : R) :
    Nat.Partition.partCountGenFun a = PowerSeries.mk fun n ↦
      ∑ k ∈ range (n + 1),
        coeff n (C (a ^ k) * X ^ k * (TauCeti.qPochhammer (X : R⟦X⟧) X k).invOfUnit 1) := by
  sorry

end PartitionGF

/-! ## Layer 6: the twelvefold way and finite differences -/

section Twelvefold

variable (N X : Type*)

/-- §6.1: the product action of `(Perm N)ᵈᵐᵃ × Perm X` on `N → X`: permute the domain and the
codomain. -/
@[instance_reducible]
def bothAction : MulAction ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (N → X) where
  smul g f := g.2 • (g.1 • f)
  one_smul f := by
    change (1 : Equiv.Perm X) • ((1 : (Equiv.Perm N)ᵈᵐᵃ) • f) = f
    rw [one_smul, one_smul]
  mul_smul g h f := by
    change (g.2 * h.2) • ((g.1 * h.1) • f) = g.2 • (g.1 • (h.2 • (h.1 • f)))
    rw [mul_smul, mul_smul, smul_comm g.1 h.2]

/-- **Twelvefold way, entry 9** (§6.1): orbits of surjections under `Perm X`. -/
theorem card_orbits_surjective_perm_codomain [Fintype N] [Fintype X] [DecidableEq X] :
    Nat.card {o : MulAction.orbitRel.Quotient (Equiv.Perm X) (N → X) //
        ∃ f : N → X, Function.Surjective f ∧ Quotient.mk _ f = o} =
      Nat.stirlingSecond (Fintype.card N) (Fintype.card X) := by
  sorry

/-- **Twelvefold way, entry 12** (§6.1): orbits of surjections under both permutation groups. -/
theorem card_orbits_surjective_both [Fintype N] [Fintype X] [DecidableEq X] :
    letI := bothAction N X
    Nat.card {o : MulAction.orbitRel.Quotient ((Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X) (N → X) //
        ∃ f : N → X, Function.Surjective f ∧ Quotient.mk _ f = o} =
      #{p : Nat.Partition (Fintype.card N) | p.parts.card = Fintype.card X} := by
  sorry

end Twelvefold

/-- **Stanley's Proposition 1.9.2(a)** (§6.2), on ℤ. -/
theorem exists_polynomial_iff_fwdDiff_iter_eq_zero {K : Type*} [Field K] [CharZero K]
    (f : ℤ → K) (d : ℕ) :
    (∃ P : K[X], P.natDegree ≤ d ∧ ∀ n : ℤ, f n = P.eval (n : K)) ↔
      (fwdDiff 1)^[d + 1] f = 0 := by
  sorry

end TauCetiRoadmap.PermutationStatistics
