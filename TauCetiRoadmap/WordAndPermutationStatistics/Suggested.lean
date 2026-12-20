import Mathlib
import TauCeti.Data.Finset.Inversions
import TauCeti.Combinatorics.Enumerative.Eulerian
import TauCeti.Algebra.Ring.QPochhammer.Basic
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic
import TauCeti.RingTheory.Polynomial.Eulerian
import TauCeti.GroupTheory.Perm.OrbitCount.Basic

/-!
# Word and permutation statistics: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the descent set, descent
subset, major index and standardization of words, with the comparison with Tau Ceti's descent
count and the invariance of the descent set (§1.1); the code and inversion table with their
bijectivity (§1.2); q-multinomial coefficients, their factorial form, and MacMahon's inversion
distribution on words of given content (§1.3); the Rothe diagram (§1.4); records, excedances,
the fundamental bijection and the record count (§1.5); `α_n(S)`, `β_n(S)` with subset inversion
and the multinomial formula in cleared form (§2.1); the excedance distribution and the Eulerian
exponential generating function (§2.2); the Foata step, Foata's bijection on permutations and on
words of given content, and the major-index distributions (§2.3); compatible functions with
Stanley's Lemma 1.4.11 and the bounded count (§2.4); the exponential generating function of
periodic descent classes (§2.5); the `0 2 1`-avoiding inversion identity (§3.1); increasing trees
by parent functions (§4.2); the ab-index, the substitution and the cd-index of `S_n` (§4.4).

The binary-tree constructions of §§4.1, 4.3 and 4.4 (`T(w)`, flips, min-max trees and the
operators `ψ_i`) are statable at the pins but are given in prose only. The Euler numbers of
ClassicalArithmeticCompletion 2.4 are not implemented at the pins; the statements below that
involve `E_n` use the number of alternating permutations instead, which is that roadmap's 2.29.
Two objects of other roadmaps are written out here, because a roadmap's file cannot import
another roadmap's module: `ContainsPattern` (copied verbatim from
SymbolicMethodAndCombinatorialClasses 6.2) and `wordsOfContent`, which stands for the words of
given content of StirlingLahAndBellNumbers §3.3.
-/

noncomputable section

open Finset
open scoped Polynomial

namespace TauCetiRoadmap.WordAndPermutationStatistics

/-! ## Objects of other roadmaps -/

/-- 3.1 (copied verbatim from SymbolicMethodAndCombinatorialClasses 6.2): `σ ∈ S_n` contains
`π ∈ S_k` if some increasing `f : Fin k ↪o Fin n` has `σ(f i) < σ(f j) ↔ π(i) < π(j)`. -/
def ContainsPattern {n k : ℕ} (σ : Equiv.Perm (Fin n)) (π : Equiv.Perm (Fin k)) : Prop :=
  ∃ f : Fin k ↪o Fin n, ∀ i j, σ (f i) < σ (f j) ↔ π i < π j

/-- The words of length `n` with content `M` (StirlingLahAndBellNumbers §3.3, written out here):
the `w : Fin n → α` whose multiset of letters is `M`. Empty unless `Multiset.card M = n`. -/
def wordsOfContent {α : Type*} [DecidableEq α] (n : ℕ) (M : Multiset α) : Finset (Fin n → α) :=
  (Fintype.piFinset fun _ : Fin n ↦ M.toFinset).filter fun w ↦ univ.val.map w = M

/-! ## Layer 1: descents, inversions and records of words -/

/-- §1.1: the standardization of a word: position `j` goes to the rank of `(w j, j)` in the
lexicographic order; equal letters are ranked from left to right. -/
def standardize {n : ℕ} {α : Type*} [LinearOrder α] (w : Fin n → α) : Equiv.Perm (Fin n) :=
  (Tuple.sort w)⁻¹

/-- §1.1: the zero-indexed descent set of a word: the `j` with `j + 1 < n` and
`w (j + 1) < w j`. A permutation `u` is read as the word `⇑u`. -/
def descentSet {n : ℕ} {α : Type*} [LinearOrder α] (w : Fin n → α) : Finset ℕ :=
  (range n).filter fun j ↦ ∃ h : j + 1 < n, w ⟨j + 1, h⟩ < w ⟨j, by omega⟩

section Words

variable {n : ℕ} {α : Type*} [LinearOrder α]

/-- §1.1: Stanley's descent set `D(w) ⊆ {1, …, n − 1}`, the image of `descentSet w` under
`j ↦ j + 1`. -/
def descentSubset (w : Fin n → α) : Finset ℕ :=
  (descentSet w).map (addRightEmbedding 1)

/-- §1.1: the major index: the zero-indexed descent `j` contributes `j + 1`. -/
def majorIndex (w : Fin n → α) : ℕ :=
  ∑ j ∈ descentSet w, (j + 1)

/-- §1.1: on permutations the number of descents is Tau Ceti's `descentCount`. -/
theorem card_descentSet_perm (σ : Equiv.Perm (Fin n)) :
    #(descentSet ⇑σ) = σ.descentCount := by
  sorry

/-- §1.1: standardization preserves the descent set. -/
theorem descentSet_standardize (w : Fin n → α) :
    descentSet ⇑(standardize w) = descentSet w := by
  sorry

/-- §1.1: standardization depends only on the relative order of the letters. -/
theorem standardize_comp_strictMono {β : Type*} [LinearOrder β] {f : α → β} (hf : StrictMono f)
    (w : Fin n → α) : standardize (f ∘ w) = standardize w := by
  sorry

/-- §1.1: complementing an injective word complements its descent set. -/
theorem descentSet_toDual_comp {w : Fin n → α} (hw : Function.Injective w) :
    descentSet (OrderDual.toDual ∘ w) = range (n - 1) \ descentSet w := by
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

/-- §1.2: standardization preserves the number of inversions. -/
theorem card_inversions_standardize (w : Fin n → α) :
    #(univ.inversions ⇑(standardize w)) = #(univ.inversions w) := by
  sorry

/-- §1.2: complementing an injective word complements its inversions. -/
theorem card_inversions_toDual_comp {w : Fin n → α} (hw : Function.Injective w) :
    #(univ.inversions (OrderDual.toDual ∘ w)) = n.choose 2 - #(univ.inversions w) := by
  sorry

end Words

/-! ### §1.3 q-multinomial coefficients -/

/-- §1.3: the q-multinomial coefficient of a list of parts. -/
def _root_.List.qMultinomial {R : Type*} [Semiring R] (q : R) : List ℕ → R
  | [] => 1
  | a :: l => TauCeti.gaussianBinomial q (a + l.sum) a * List.qMultinomial q l

/-- §1.3: `List.qMultinomial q` does not depend on the order of the parts (the exchange law of
Gaussian binomials). -/
theorem _root_.List.qMultinomial_perm {R : Type*} [Semiring R] (q : R) {l l' : List ℕ}
    (h : l.Perm l') : List.qMultinomial q l = List.qMultinomial q l' := by
  sorry

/-- §1.3: the q-multinomial coefficient on `Multiset ℕ`, evaluated on the sorted list of parts. -/
def _root_.Multiset.qMultinomial {R : Type*} [Semiring R] (q : R) (m : Multiset ℕ) : R :=
  List.qMultinomial q m.sort

/-- §1.3: the insertion recursion of Mathlib's `Multiset.multinomial_cons`. -/
theorem _root_.Multiset.qMultinomial_cons {R : Type*} [Semiring R] (q : R) (a : ℕ)
    (m : Multiset ℕ) :
    Multiset.qMultinomial q (a ::ₘ m) =
      TauCeti.gaussianBinomial q (a + m.sum) a * Multiset.qMultinomial q m := by
  sorry

/-- §1.3: the q-multinomial coefficient of a finitely supported family. -/
def _root_.Finsupp.qMultinomial {α R : Type*} [Semiring R] (q : R) (f : α →₀ ℕ) : R :=
  Multiset.qMultinomial q (f.support.val.map f)

/-- §1.3, Stanley's factorial form, without division. -/
theorem qFactorial_sum_eq {R : Type*} [CommSemiring R] (q : R) (m : Multiset ℕ) :
    TauCeti.qFactorial q m.sum =
      Multiset.qMultinomial q m * (m.map (TauCeti.qFactorial q)).prod := by
  sorry

/-- §1.3: at `q = 1` the q-multinomial coefficient is the multinomial coefficient. -/
theorem qMultinomial_one {R : Type*} [CommSemiring R] (m : Multiset ℕ) :
    Multiset.qMultinomial (1 : R) m = (m.multinomial : R) := by
  sorry

/-- §1.3: standardization identifies the words of content `M` with the permutations whose inverse
descent set lies in `B_M`, the positions where consecutive sorted letters of `M` differ. -/
theorem standardize_bijOn_wordsOfContent {α : Type*} [LinearOrder α] (M : Multiset α) :
    Set.BijOn standardize (wordsOfContent (Multiset.card M) M : Set (Fin (Multiset.card M) → α))
      {σ | descentSet ⇑σ⁻¹ ⊆
        (range (Multiset.card M - 1)).filter fun j ↦ M.sort[j]? ≠ M.sort[j + 1]?} := by
  sorry

/-- **Stanley's Proposition 1.7.1** (§1.3, MacMahon). -/
theorem sum_wordsOfContent_pow_card_inversions {α R : Type*} [LinearOrder α] [CommSemiring R]
    (q : R) (M : Multiset α) :
    ∑ w ∈ wordsOfContent (Multiset.card M) M, q ^ #(univ.inversions w) =
      Finsupp.qMultinomial q M.toFinsupp := by
  sorry

/-! ### §§1.4–1.5 -/

section Perm

variable {n : ℕ}

/-- §1.4: the Rothe diagram: the cells `(i, σ j)` for the inversions `(i, j)` of `⇑σ`. -/
def rotheDiagram (σ : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
  (univ.inversions ⇑σ).image fun p ↦ (p.1, σ p.2)

/-- §1.4: the cells of row `i` are counted by the code. -/
theorem card_rotheDiagram_row (σ : Equiv.Perm (Fin n)) (i : Fin n) :
    #{p ∈ rotheDiagram σ | p.1 = i} = lehmerCode ⇑σ i := by
  sorry

/-- §1.4: the cells of column `c` are counted by the inversion table. -/
theorem card_rotheDiagram_col (σ : Equiv.Perm (Fin n)) (c : Fin n) :
    #{p ∈ rotheDiagram σ | p.2 = c} = inversionTable σ c := by
  sorry

/-- §1.4: the diagram determines the permutation. -/
theorem rotheDiagram_injective : Function.Injective (rotheDiagram (n := n)) := by
  sorry

/-- §1.5: the records (left-to-right maxima) of a word, as positions. -/
def ltrMaxima {α : Type*} [LinearOrder α] (w : Fin n → α) : Finset (Fin n) :=
  univ.filter fun i ↦ ∀ j < i, w j < w i

/-- §1.5: the left-to-right minima of a word, as positions. -/
def ltrMinima {α : Type*} [LinearOrder α] (w : Fin n → α) : Finset (Fin n) :=
  univ.filter fun i ↦ ∀ j < i, w i < w j

/-- §1.5: the number of excedances `i < σ i`. -/
def excedanceCount (σ : Equiv.Perm (Fin n)) : ℕ :=
  #{i | i < σ i}

/-- §1.5: the number of weak excedances `i ≤ σ i`. -/
def weakExcedanceCount (σ : Equiv.Perm (Fin n)) : ℕ :=
  #{i | i ≤ σ i}

end Perm

/-- **Stanley's Proposition 1.3.1 and p. 40** (§1.5), in existential form; the README fixes the
map `σ ↦ σ̂` (cycles written from their largest element, in increasing order of largest elements). -/
theorem exists_fundamentalBijection (n : ℕ) :
    ∃ e : Equiv.Perm (Fin n) ≃ Equiv.Perm (Fin n), ∀ σ,
      TauCeti.orbitCount σ = #(ltrMaxima ⇑(e σ)) ∧
        n - #(descentSet ⇑(e σ)) = weakExcedanceCount σ := by
  sorry

/-- **Stanley's Corollary 1.3.11** (§1.5). -/
theorem card_ltrMaxima_eq_stirlingFirst (n k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | #(ltrMaxima ⇑σ) = k} = Nat.stirlingFirst n k := by
  sorry

/-- **Stanley's Proposition 1.3.10** (§1.5). -/
theorem card_zeros_eq_stirlingFirst (n k : ℕ) :
    #{a : (i : Fin n) → Fin (n - i) | #{i | (a i : ℕ) = 0} = k} = Nat.stirlingFirst n k := by
  sorry

/-! ## Layer 2: descent classes and Mahonian statistics -/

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

/-- §2.1: complementation of descent classes. -/
theorem betaDescent_compl {n : ℕ} {S : Finset ℕ} (hS : S ⊆ Icc 1 (n - 1)) :
    betaDescent n (Icc 1 (n - 1) \ S) = betaDescent n S := by
  sorry

/-- **Stanley's Proposition 1.4.3** (§2.2), excedance form, for every `n`. -/
theorem card_excedanceCount_eq_eulerianNumber (n k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | excedanceCount σ = k} = TauCeti.eulerianNumber n k := by
  sorry

/-- **Stanley's Proposition 1.4.3** (§2.2), weak excedance form; `n ≥ 1` is needed. -/
theorem card_weakExcedanceCount_eq_eulerianNumber {n : ℕ} (hn : 1 ≤ n) (k : ℕ) :
    #{σ : Equiv.Perm (Fin n) | weakExcedanceCount σ = k + 1} = TauCeti.eulerianNumber n k := by
  sorry

section EGF

open PowerSeries

/-- **Stanley's Proposition 1.4.5** (§2.2), unshifted and with the denominator cleared, in
`A[x]⟦t⟧` for a commutative `ℚ`-algebra `A`: `(Σ G_n(x) tⁿ/n!) (x − e^{(x−1)t}) = x − 1`. -/
theorem eulerianEGF_mul (A : Type*) [CommRing A] [Algebra ℚ A] :
    PowerSeries.mk (fun d ↦ Polynomial.C (algebraMap ℚ A (d.factorial : ℚ)⁻¹) *
          (TauCeti.eulerianPolynomial d).map (Int.castRingHom A)) *
        (PowerSeries.C (Polynomial.X : A[X]) - rescale (Polynomial.X - 1) (exp A[X])) =
      PowerSeries.C (Polynomial.X - 1 : A[X]) := by
  sorry

/-- **Stanley's (1.59)** (§2.5): the exponential generating function of the permutations of
`{1, …, km}` with descent set `{k, 2k, …}` is `(Σ (−1)ⁿ x^{kn}/(kn)!)⁻¹`, with the inverse
cleared. -/
theorem egf_betaDescent_periodic (A : Type*) [CommRing A] [Algebra ℚ A] {k : ℕ} (hk : 1 ≤ k) :
    PowerSeries.mk (fun m ↦ if k ∣ m then algebraMap ℚ A
        ((betaDescent m ((Finset.Icc 1 (m - 1)).filter (k ∣ ·)) : ℚ) / m.factorial) else 0) *
      PowerSeries.mk (fun m ↦ if k ∣ m then algebraMap ℚ A
        ((-1 : ℚ) ^ (m / k) / m.factorial) else 0) = (1 : PowerSeries A) := by
  sorry

end EGF

/-- §2.3: the Foata step `F(γ, a)` on lists: if `γ` is nonempty and its last letter exceeds `a`,
cut after every letter `> a`, otherwise after every letter `≤ a`; shift each compartment
cyclically and append `a`. -/
def foataStep {α : Type*} [LinearOrder α] (γ : List α) (a : α) : List α :=
  let P : α → Bool := match γ.getLast? with
    | some c => if a < c then fun x ↦ decide (a < x) else fun x ↦ decide (x ≤ a)
    | none => fun _ ↦ false
  -- compartments: cut after every letter satisfying `P` (the last letter always does)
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

/-- **Foata (1968)** (§2.3): on the words of content `M`, Foata's map is a bijection carrying the
major index to the inversion number. -/
theorem exists_foata_wordsOfContent {α : Type*} [LinearOrder α] (M : Multiset α) :
    ∃ φ : wordsOfContent (Multiset.card M) M ≃ wordsOfContent (Multiset.card M) M, ∀ w,
      List.ofFn (φ w : Fin (Multiset.card M) → α) = foataList (List.ofFn (w : Fin (Multiset.card M) → α)) ∧
        majorIndex (w : Fin (Multiset.card M) → α) = #(univ.inversions (φ w : Fin (Multiset.card M) → α)) := by
  sorry

/-- **MacMahon's equidistribution** (§2.3): the major index on words of content `M` has the
q-multinomial distribution. -/
theorem sum_wordsOfContent_pow_majorIndex {α R : Type*} [LinearOrder α] [CommSemiring R]
    (q : R) (M : Multiset α) :
    ∑ w ∈ wordsOfContent (Multiset.card M) M, q ^ majorIndex w =
      Finsupp.qMultinomial q M.toFinsupp := by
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

/-! ## Layer 3: pattern avoidance -/

open Classical in
/-- **Stanley's Proposition 1.5.1** (§3.1): `0 2 1`-avoiders by inversions and `Λ_n` by size. -/
theorem sum_avoids_pow_card_inversions (n : ℕ) :
    ∑ σ ∈ univ.filter (fun σ : Equiv.Perm (Fin n) ↦
        ¬ ContainsPattern σ (Equiv.swap (1 : Fin 3) 2)),
        (Polynomial.X : ℤ[X]) ^ #(univ.inversions ⇑σ) =
      ∑ l ∈ (Fintype.piFinset fun i : Fin n ↦ range (n - i)).filter (fun l ↦ Antitone l),
        Polynomial.X ^ (∑ i, l i) := by
  sorry

open Classical in
/-- §3.1: the `2 1 0`-avoiders are counted by the Catalan numbers. -/
theorem card_avoids_210 (n : ℕ) :
    #{σ : Equiv.Perm (Fin n) | ¬ ContainsPattern σ (Fin.revPerm : Equiv.Perm (Fin 3))} =
      catalan n := by
  sorry

/-! ## Layer 4: increasing trees and the cd-index of the symmetric group -/

/-- §4.2: increasing trees on `0, …, n` with root `0`, as parent functions (`p i` is the parent of
the vertex `i + 1`). -/
def increasingTrees (n : ℕ) : Finset (Fin n → Fin (n + 1)) :=
  univ.filter fun p ↦ ∀ i, (p i : ℕ) ≤ i

/-- **Stanley's Proposition 1.5.5(b)** (§4.2). -/
theorem card_increasingTrees_root (n k : ℕ) :
    #{p ∈ increasingTrees n | #{i | p i = 0} = k} = Nat.stirlingFirst n k := by
  sorry

/-- **Stanley's Proposition 1.5.5(c)** (§4.2), unshifted: `k + 1` endpoints, `n ≥ 1`. -/
theorem card_increasingTrees_endpoints {n : ℕ} (hn : 1 ≤ n) (k : ℕ) :
    #{p ∈ increasingTrees n | #{i : Fin n | ∀ j, (p j : ℕ) ≠ i + 1} = k + 1} =
      TauCeti.eulerianNumber n k := by
  sorry

section CDIndex

open FreeAlgebra

/-- §4.4: Stanley's characteristic monomial `u_S = e_1 ⋯ e_{n−1}` (`e_i = b = ι 1` if `i ∈ S`). -/
def uWord (n : ℕ) (S : Finset ℕ) : FreeAlgebra ℚ (Fin 2) :=
  (List.ofFn fun q : Fin (n - 1) ↦ if (q : ℕ) + 1 ∈ S then ι ℚ 1 else ι ℚ 0).prod

/-- §4.4: the ab-index of `S_n`. -/
def abIndex (n : ℕ) : FreeAlgebra ℚ (Fin 2) :=
  ∑ σ : Equiv.Perm (Fin n), uWord n (descentSubset ⇑σ)

/-- §4.4 (EulerianPosetsAndCdIndex's substitution): `c ↦ a + b`, `d ↦ ab + ba`. -/
def cdSubst : FreeAlgebra ℚ (Fin 2) →ₐ[ℚ] FreeAlgebra ℚ (Fin 2) :=
  lift ℚ fun i ↦ if i = 0 then ι ℚ 0 + ι ℚ 1 else ι ℚ 0 * ι ℚ 1 + ι ℚ 1 * ι ℚ 0

/-- §4.4: alternating words: the descents are exactly the even positions. -/
def IsAlternating {n : ℕ} (σ : Equiv.Perm (Fin n)) : Prop :=
  descentSet ⇑σ = (range (n - 1)).filter Even

/-- **Stanley's Theorem 1.6.3** (§4.4): the ab-index of `S_n` is the substitution of a unique
cd-polynomial. -/
theorem existsUnique_cdSubst_eq_abIndex (n : ℕ) :
    ∃! Φ, cdSubst Φ = abIndex n := by
  sorry

/-- **Stanley's Theorem 1.6.3, second part** (§4.4): the cd-index is a sum of `E_n` cd-words, each
of degree `n − 1` (`c` of degree 1, `d` of degree 2). -/
theorem exists_cdIndex_eq_sum_words (n : ℕ) (Φ : FreeAlgebra ℚ (Fin 2))
    (hΦ : cdSubst Φ = abIndex n) :
    ∃ m : Fin (Nat.card {σ : Equiv.Perm (Fin n) // IsAlternating σ}) → FreeMonoid (Fin 2),
      (∀ t, ((m t).toList.map fun i : Fin 2 ↦ (i : ℕ) + 1).sum = n - 1) ∧
      Φ = ∑ t, ((m t).toList.map (ι ℚ)).prod := by
  sorry

/-- **Stanley's Corollary 1.6.5** (§4.4). -/
theorem betaDescent_le_card_alternating (n : ℕ) (S : Finset ℕ) :
    betaDescent n S ≤ Nat.card {σ : Equiv.Perm (Fin n) // IsAlternating σ} := by
  sorry

end CDIndex

end TauCetiRoadmap.WordAndPermutationStatistics
