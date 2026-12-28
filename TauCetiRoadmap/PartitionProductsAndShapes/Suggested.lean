import Mathlib
import TauCeti.Combinatorics.Enumerative.Partition.Conjugate
import TauCeti.Combinatorics.Enumerative.Partition.Multiplicity
import TauCeti.Combinatorics.Enumerative.Partition.BoundedGenFun
import TauCeti.Combinatorics.Enumerative.Partition.WeightedGenFun
import TauCeti.Combinatorics.Young.Durfee
import TauCeti.Combinatorics.Young.Addable
import TauCeti.Combinatorics.Young.Corner
import TauCeti.Combinatorics.Young.OfRowLens
import TauCeti.Combinatorics.Young.Rect.Partitions
import TauCeti.Data.Finset.Inversions
import TauCeti.Algebra.Ring.QPochhammer.Basic

/-!
# Partition products and shapes: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, the definitions and instances complete and the
theorems with `sorry`, except sanity checks that follow from one library lemma: the multiplicities
of the conjugate partition, conjugation as a bijection between bounded length and bounded parts, the
size and length of a multiplicity vector, and the row-index sum `n(λ)` with Stanley's Proposition
1.8.3 (§1.1); the product over part sizes in countably many variables and its one-variable form
(§1.2); the recurrence and the series of partitions with exactly `k` parts, and Euler's recurrence
for `p(n)` (§2.1); the staircase shift for distinct parts (§2.2); the Durfee-square series at a
fixed side with a length marker, its value at marker `1`, and the two-variable Durfee identity
(§2.3); the bridge between the two rectangle carriers, transposition of a rectangle, and the
boundary word with its inversion count (§3.1); the grading instance of Young's lattice, its covers as
taken from DifferentialPosets §4.2, the counts of addable cells and corners by distinct row lengths,
and the cover-pair bijection with its count (§4.1); the unimodality predicates with the
valley criterion, the zero-padding bridge, log-concavity, symmetric rank sequences and the rows of
Pascal's triangle (§5.1); double partitions, V-partitions, the sieve formula and Proposition 2.5.1
(§5.2); Proposition 2.5.2 and Corollary 2.5.3 (§5.3).

The type `BoxPartition k j` below is the order `L(k, j)` of PeckOrdersAndGaussianUnimodality §4.1,
written out because a roadmap's file cannot import another roadmap's module. The maps `Γ_i` of
§5.2 and the bijections of §§2.2, 5.3 are specified in `README.md` and stated here through their
counts.
-/

noncomputable section

open Finset PowerSeries

namespace TauCetiRoadmap.PartitionProductsAndShapes

/-! ## Layer 1: three readings of a partition -/

section Layer1

/-- §1.1: column `j` of a diagram has length `i + 1` for exactly `rowLen i − rowLen (i + 1)`
columns: the multiplicity of `i + 1` among the columns. -/
theorem card_colLen_eq_succ (μ : YoungDiagram) (i : ℕ) :
    #{j ∈ range (μ.rowLen 0) | μ.colLen j = i + 1} = μ.rowLen i - μ.rowLen (i + 1) := by
  sorry

/-- §1.1: the multiplicity of `i + 1` in the conjugate partition (Stanley's `m_i(λ') = λ_i −
λ_{i+1}`, rows counted from `0`). -/
theorem count_conjugate_parts {n : ℕ} (μ : n.Partition) (i : ℕ) :
    μ.conjugate.parts.count (i + 1) =
      (YoungDiagram.ofPartition μ).rowLen i - (YoungDiagram.ofPartition μ).rowLen (i + 1) := by
  sorry

/-- §1.1: conjugation exchanges "at most `k` parts" and "every part at most `k`". Complete: a check
that the carriers fit together. -/
def conjugateBoundedEquiv (n k : ℕ) :
    {μ : n.Partition // μ.parts.card ≤ k} ≃ {μ : n.Partition // ∀ i ∈ μ.parts, i ≤ k} where
  toFun μ := ⟨μ.1.conjugate,
    Multiset.sup_le.mp ((Nat.Partition.sup_conjugate_parts μ.1).trans_le μ.2)⟩
  invFun μ := ⟨μ.1.conjugate,
    (Nat.Partition.card_conjugate_parts μ.1).trans_le (Multiset.sup_le.mpr μ.2)⟩
  left_inv μ := Subtype.ext (Nat.Partition.conjugate_conjugate μ.1)
  right_inv μ := Subtype.ext (Nat.Partition.conjugate_conjugate μ.1)

/-- §1.1: conjugation exchanges "exactly `k` parts" and "largest part `k`". Complete: a check that
the carriers fit together. -/
def conjugateExactEquiv (n k : ℕ) :
    {μ : n.Partition // μ.parts.card = k} ≃ {μ : n.Partition // μ.parts.sup = k} where
  toFun μ := ⟨μ.1.conjugate, (Nat.Partition.sup_conjugate_parts μ.1).trans μ.2⟩
  invFun μ := ⟨μ.1.conjugate, (Nat.Partition.card_conjugate_parts μ.1).trans μ.2⟩
  left_inv μ := Subtype.ext (Nat.Partition.conjugate_conjugate μ.1)
  right_inv μ := Subtype.ext (Nat.Partition.conjugate_conjugate μ.1)

/-- §1.1: the partition with multiplicity vector `s` partitions `Σ_r (r + 1) s(r)`. -/
theorem fst_sigmaPartitionEquivFinsupp_symm (s : ℕ →₀ ℕ) :
    (TauCeti.sigmaPartitionEquivFinsupp.symm s).1 = s.sum fun r k ↦ (r + 1) * k := by
  sorry

/-- §1.1: the partition with multiplicity vector `s` has `Σ_r s(r)` parts. A sanity check of the
dictionary, from Tau Ceti's `TauCeti.parts_sigmaPartitionEquivFinsupp_symm`. -/
theorem card_parts_sigmaPartitionEquivFinsupp_symm (s : ℕ →₀ ℕ) :
    Multiset.card (TauCeti.sigmaPartitionEquivFinsupp.symm s).2.parts = s.sum fun _ k ↦ k := by
  simp
  rfl

/-- §1.1: Stanley's `n(λ)`: the sum of the row indices (counted from `0`) of the cells. -/
def rowIndexSum (μ : YoungDiagram) : ℕ :=
  ∑ c ∈ μ.cells, c.1

/-- §1.1: `n(λ) = Σ_i i · λ_{i+1}`, rows counted from `0`. -/
theorem rowIndexSum_eq_sum_rowLen (μ : YoungDiagram) :
    rowIndexSum μ = ∑ i ∈ range (μ.colLen 0), i * μ.rowLen i := by
  sorry

/-- §1.1, **Stanley's Proposition 1.8.3**: `n(λ) = Σ_j C(λ'_j, 2)`. -/
theorem rowIndexSum_eq_sum_choose (μ : YoungDiagram) :
    rowIndexSum μ = ∑ j ∈ range (μ.rowLen 0), (μ.colLen j).choose 2 := by
  sorry

/-- §1.1: `Σ_j (λ'_j)² = |λ| + 2 n(λ)`. A comparison with the library: it is Tau Ceti's
`Nat.Partition.sum_sq_conjugate_parts_eq_add_two_mul_sum_choose_two` read through
`rowIndexSum_eq_sum_choose`. -/
theorem sum_sq_colLen (μ : YoungDiagram) :
    ∑ j ∈ range (μ.rowLen 0), μ.colLen j ^ 2 = μ.card + 2 * rowIndexSum μ := by
  sorry

section Products

open scoped MvPowerSeries.WithPiTopology PowerSeries.WithPiTopology

open Classical in
/-- §1.2, **Stanley's Proposition 1.8.1**: in countably many variables, `X r` standing for the
part size `r + 1`, the product `Π_r Σ_{j ∈ S (r+1)} (X r)^j` converges to the series whose
coefficient at `c` is `1` if `c r ∈ S (r + 1)` for every `r`, and `0` otherwise. Under Tau Ceti's
`sigmaPartitionEquivFinsupp`, `c` is the multiplicity vector of a partition. -/
theorem hasProd_multiplicity (R : Type*) [CommRing R] [TopologicalSpace R]
    (S : ℕ → Set ℕ) :
    HasProd
      (fun r : ℕ ↦ (fun c : ℕ →₀ ℕ ↦
        if c.support ⊆ {r} ∧ c r ∈ S (r + 1) then (1 : R) else 0 : MvPowerSeries ℕ R))
      (fun c ↦ if ∀ r, c r ∈ S (r + 1) then 1 else 0) := by
  sorry

open Classical in
/-- §1.2, **Stanley's Corollary 1.8.2**: the number of partitions of `n` with every multiplicity
`m_i ∈ S i` has generating function `Π_{i ≥ 1} Σ_{j ∈ S i} q^{ij}`, for arbitrary `S i ⊆ ℕ`. -/
theorem hasProd_card_multiplicity (R : Type*) [CommRing R] [TopologicalSpace R]
    (S : ℕ → Set ℕ) :
    HasProd
      (fun r : ℕ ↦ PowerSeries.mk fun m ↦
        if (r + 1) ∣ m ∧ m / (r + 1) ∈ S (r + 1) then (1 : R) else 0)
      (PowerSeries.mk fun n ↦
        (#{μ : n.Partition | ∀ r, μ.parts.count (r + 1) ∈ S (r + 1)} : R)) := by
  sorry

end Products

end Layer1

/-! ## Layer 2: generating functions by length and the Durfee square -/

section Layer2

/-- §2.1: `p_k(n)`, the number of partitions of `n` with exactly `k` parts. -/
def partsCount (n k : ℕ) : ℕ :=
  #{μ : n.Partition | μ.parts.card = k}

/-- §2.1: `p_{k+1}(n+1) = p_k(n) + p_{k+1}(n − k)`, natural subtraction. -/
theorem partsCount_succ_succ (n k : ℕ) :
    partsCount (n + 1) (k + 1) = partsCount n k + partsCount (n - k) (k + 1) := by
  sorry

/-- §2.1: `(Σ_n p_k(n) qⁿ) · (q; q)_k = q^k` over every commutative ring. -/
theorem partsCount_series_mul_qPochhammer (R : Type*) [CommRing R] (k : ℕ) :
    PowerSeries.mk (fun n ↦ (partsCount n k : R)) * TauCeti.qPochhammer (X : R⟦X⟧) X k =
      X ^ k := by
  sorry

/-- §2.1, **Euler's recurrence** (Stanley's (1.91)), in ℤ with `p(m) = 0` for `m < 0`. -/
theorem card_partition_eq_sum_pentagonal {n : ℕ} (hn : 1 ≤ n) :
    (Fintype.card (Nat.Partition n) : ℤ) =
      ∑ k ∈ Icc 1 n, (-1 : ℤ) ^ (k + 1) *
        ((if k * (3 * k - 1) / 2 ≤ n then
            (Fintype.card (Nat.Partition (n - k * (3 * k - 1) / 2)) : ℤ) else 0) +
          (if k * (3 * k + 1) / 2 ≤ n then
            (Fintype.card (Nat.Partition (n - k * (3 * k + 1) / 2)) : ℤ) else 0)) := by
  sorry

/-- §2.2: partitions of `m + C(k+1, 2)` into `k` distinct parts are equinumerous with partitions
of `m` into at most `k` parts (subtract `k, k − 1, …, 1` from the parts in decreasing order). -/
theorem card_distincts_card_eq (m k : ℕ) :
    #{μ ∈ Nat.Partition.distincts (m + k * (k + 1) / 2) | μ.parts.card = k} =
      #{ν : m.Partition | ν.parts.card ≤ k} := by
  sorry

/-- §2.3: the series of the partitions with Durfee square of side `s`, each weighted by
`a^ℓ(λ)`, is `a^s q^{s²} / ((q; q)_s (a q; q)_s)`, written with Tau Ceti's bounded series. -/
theorem durfeeSeries_eq (R : Type*) [CommRing R] (a : R) (s : ℕ) :
    PowerSeries.mk (fun n ↦ ∑ μ : n.Partition with
        (YoungDiagram.ofPartition μ).durfeeSize = s, a ^ Multiset.card μ.parts) =
      C (a ^ s) * X ^ (s ^ 2) *
        (Nat.Partition.boundedPartGenFun (1 : R) s * Nat.Partition.boundedPartGenFun a s) := by
  sorry

/-- §2.3, **fixed Durfee square**: `Σ_{durfee(λ) = s} q^{|λ|} · (q; q)_s² = q^{s²}`; for `s = 0`
the only partition is the empty one. -/
theorem durfeeCount_series_mul (R : Type*) [CommRing R] (s : ℕ) :
    PowerSeries.mk (fun n ↦
        (#{μ : n.Partition | (YoungDiagram.ofPartition μ).durfeeSize = s} : R)) *
      TauCeti.qPochhammer (X : R⟦X⟧) X s ^ 2 = X ^ (s ^ 2) := by
  sorry

/-- §2.3, **the two-variable Durfee identity** (Stanley's Proposition 1.8.6(b)), coefficientwise:
`Σ_λ a^ℓ(λ) q^|λ| = Σ_s a^s q^{s²} / ((q; q)_s (a q; q)_s)`. -/
theorem partCountGenFun_eq_sum_durfee (R : Type*) [CommRing R] (a : R) :
    Nat.Partition.partCountGenFun a = PowerSeries.mk fun n ↦
      ∑ s ∈ range (n + 1), coeff n (C (a ^ s) * X ^ (s ^ 2) *
        ((TauCeti.qPochhammer (X : R⟦X⟧) X s).invOfUnit 1 *
          (TauCeti.qPochhammer (C a * X) X s).invOfUnit 1)) := by
  sorry

end Layer2

/-! ## Layer 3: partitions in a rectangle -/

section Layer3

/-- The order `L(k, j)` of PeckOrdersAndGaussianUnimodality §4.1: antitone `Fin k → Fin (j + 1)`
(at most `k` parts, each at most `j`), with the pointwise order. -/
abbrev BoxPartition (k j : ℕ) := {f : Fin k → Fin (j + 1) // Antitone f}

/-- §3.1: the two rectangle carriers agree: `L(k, j)` and Tau Ceti's diagrams below the
rectangle with `k` rows and `j` columns. Complete: a check that the carriers fit together. -/
def boxPartitionOrderIso (k j : ℕ) :
    BoxPartition k j ≃o Set.Iic (YoungDiagram.rect k j) where
  toFun f := ⟨YoungDiagram.ofRowLensFin (fun i ↦ (f.1 i : ℕ)) fun _ _ h ↦ f.2 h, by
    intro c hc
    have hc' := YoungDiagram.mem_iff_lt_rowLen.mp hc
    by_cases hi : c.1 < k
    · have h := YoungDiagram.rowLen_ofRowLensFin (fun i ↦ (f.1 i : ℕ)) (fun _ _ h ↦ f.2 h)
        ⟨c.1, hi⟩
      have := (f.1 ⟨c.1, hi⟩).isLt
      exact YoungDiagram.mem_rect.mpr ⟨hi, by simp only at h; omega⟩
    · have h := YoungDiagram.rowLen_ofRowLensFin_eq_zero_of_le (fun i ↦ (f.1 i : ℕ))
        (fun _ _ h ↦ f.2 h) (not_lt.mp hi)
      omega⟩
  invFun μ := ⟨fun i ↦ ⟨μ.1.rowLen i, Nat.lt_succ_of_le
      ((μ.1.rowLen_anti 0 i (Nat.zero_le _)).trans (YoungDiagram.le_rect_iff.mp μ.2).2)⟩,
    fun _ _ h ↦ μ.1.rowLen_anti _ _ h⟩
  left_inv f := Subtype.ext <| funext fun i ↦ Fin.ext <|
    YoungDiagram.rowLen_ofRowLensFin (fun i ↦ (f.1 i : ℕ)) (fun _ _ h ↦ f.2 h) i
  right_inv μ := Subtype.ext <|
    YoungDiagram.ofRowLensFin_rowLen μ.1 (YoungDiagram.le_rect_iff.mp μ.2).1
  map_rel_iff' {f g} := by
    change YoungDiagram.ofRowLensFin (fun i ↦ (f.1 i : ℕ)) (fun _ _ h ↦ f.2 h) ≤
      YoungDiagram.ofRowLensFin (fun i ↦ (g.1 i : ℕ)) (fun _ _ h ↦ g.2 h) ↔ f ≤ g
    have hf := YoungDiagram.rowLen_ofRowLensFin (fun i ↦ (f.1 i : ℕ)) fun _ _ h ↦ f.2 h
    have hg := YoungDiagram.rowLen_ofRowLensFin (fun i ↦ (g.1 i : ℕ)) fun _ _ h ↦ g.2 h
    constructor
    · intro h i
      by_contra hlt
      have hlt : (g.1 i : ℕ) < f.1 i := not_le.mp hlt
      have hm : ((i : ℕ), (g.1 i : ℕ)) ∈
          YoungDiagram.ofRowLensFin (fun i ↦ (f.1 i : ℕ)) fun _ _ h ↦ f.2 h :=
        YoungDiagram.mem_iff_lt_rowLen.mpr (by rw [hf]; exact hlt)
      have := YoungDiagram.mem_iff_lt_rowLen.mp (h hm)
      rw [hg] at this
      exact lt_irrefl _ this
    · intro h c hc
      have hc' := YoungDiagram.mem_iff_lt_rowLen.mp hc
      refine YoungDiagram.mem_iff_lt_rowLen.mpr ?_
      by_cases hi : c.1 < k
      · have h1 := hf ⟨c.1, hi⟩
        have h2 := hg ⟨c.1, hi⟩
        have h3 : (f.1 ⟨c.1, hi⟩ : ℕ) ≤ g.1 ⟨c.1, hi⟩ := h _
        simp only at h1 h2
        omega
      · have h1 := YoungDiagram.rowLen_ofRowLensFin_eq_zero_of_le (fun i ↦ (f.1 i : ℕ))
          (fun _ _ h ↦ f.2 h) (not_lt.mp hi)
        omega

/-- §3.1: the bridge preserves size. A sanity check, from Tau Ceti's
`YoungDiagram.card_ofRowLensFin`. -/
theorem card_boxPartitionOrderIso {k j : ℕ} (f : BoxPartition k j) :
    (boxPartitionOrderIso k j f).1.card = ∑ i, (f.1 i : ℕ) :=
  YoungDiagram.card_ofRowLensFin _ fun _ _ h ↦ f.2 h

/-- §3.1: transposition maps the diagrams in a `d × m` rectangle onto those in an `m × d`
rectangle. Complete: a check that the carriers fit together. -/
def rectTransposeOrderIso (d m : ℕ) :
    Set.Iic (YoungDiagram.rect d m) ≃o Set.Iic (YoungDiagram.rect m d) where
  toFun μ := ⟨μ.1.transpose, by
    simpa using YoungDiagram.transpose_mono (Set.mem_Iic.mp μ.2)⟩
  invFun μ := ⟨μ.1.transpose, by
    simpa using YoungDiagram.transpose_mono (Set.mem_Iic.mp μ.2)⟩
  left_inv μ := Subtype.ext (YoungDiagram.transpose_transpose μ.1)
  right_inv μ := Subtype.ext (YoungDiagram.transpose_transpose μ.1)
  map_rel_iff' := YoungDiagram.transpose_le_iff

open Classical in
/-- §3.1: the boundary word of a diagram in a `k × j` rectangle: the letter `1` at the positions
`i + j − rowLen i` (`i < k`), the letter `0` elsewhere. -/
def boundaryWord {k j : ℕ} (μ : Set.Iic (YoungDiagram.rect k j)) : Fin (j + k) → Fin 2 :=
  fun p ↦ if ∃ i : Fin k, (p : ℕ) = i + j - μ.1.rowLen i then 1 else 0

/-- §3.1: the boundary word has `k` letters `1`. -/
theorem card_boundaryWord_eq_one {k j : ℕ} (μ : Set.Iic (YoungDiagram.rect k j)) :
    #{p | boundaryWord μ p = 1} = k := by
  sorry

/-- §3.1: the boundary word has as many inversions as the diagram has cells. -/
theorem card_inversions_boundaryWord {k j : ℕ} (μ : Set.Iic (YoungDiagram.rect k j)) :
    #((univ : Finset (Fin (j + k))).inversions (boundaryWord μ)) = μ.1.card := by
  sorry

/-- §3.1: every word with `k` letters `1` is a boundary word, of exactly one diagram. -/
theorem bijective_boundaryWord (k j : ℕ) :
    Function.Bijective fun μ : Set.Iic (YoungDiagram.rect k j) ↦
      (⟨boundaryWord μ, card_boundaryWord_eq_one μ⟩ :
        {w : Fin (j + k) → Fin 2 // #{p | w p = 1} = k}) := by
  sorry

end Layer3

/-! ## Layer 4: covers in Young's lattice -/

section Layer4

/-- §4.1: Young's lattice is graded by the number of cells. Complete, so that later statements can
use `grade`. -/
instance instGradeMinOrderYoungDiagram : GradeMinOrder ℕ YoungDiagram where
  grade μ := μ.card
  grade_strictMono _ _ h := card_lt_card (YoungDiagram.cells_ssubset_iff.mpr h)
  covBy_grade {μ ν} h := by
    obtain ⟨c, hc, hmin⟩ := (ν.cells \ μ.cells).exists_minimal
      (sdiff_nonempty.mpr fun hs ↦ h.lt.not_ge (YoungDiagram.cells_subset_iff.mp hs))
    rw [mem_sdiff, YoungDiagram.mem_cells, YoungDiagram.mem_cells] at hc
    have hadd : μ.IsAddable c := by
      refine ⟨hc.2, fun d hd ↦ ?_⟩
      by_contra hdμ
      exact hd.not_ge (hmin (mem_sdiff.mpr ⟨ν.isLowerSet hd.le hc.1, hdμ⟩) hd.le)
    have hlt : μ < μ.addCell c :=
      lt_of_le_of_ne (μ.le_addCell c) fun he ↦ hc.2 (he ▸ μ.mem_addCell_self c)
    have hν : μ.addCell c = ν :=
      (YoungDiagram.addCell_le_iff.mpr ⟨h.le, hc.1⟩).eq_of_not_lt fun hlt' ↦ h.2 hlt hlt'
    rw [← hν, hadd.card_addCell]
    exact Order.covBy_add_one _
  isMin_grade {μ} h := by
    rw [h.eq_bot]
    simp

/-- §4.1: the covers in Young's lattice add one addable cell. This is the *Covers* step of
DifferentialPosets §4.2, which proves it on the way to `isDifferential_youngDiagram` without naming
it; it is named here for TableauAlgorithms §2.2. -/
theorem covBy_iff {μ ν : YoungDiagram} :
    μ ⋖ ν ↔ ∃ c, μ.IsAddable c ∧ ν = μ.addCell c := by
  sorry

/-- §4.1: the diagrams covering `μ` are counted by its addable cells (again from the *Covers* step
of DifferentialPosets §4.2). -/
theorem natCard_covBy (μ : YoungDiagram) :
    Nat.card {ν // μ ⋖ ν} = #μ.addables := by
  sorry

/-- §4.1: a diagram has one addable cell more than it has distinct row lengths. -/
theorem card_addables (μ : YoungDiagram) :
    #μ.addables = μ.rowLens.toFinset.card + 1 := by
  sorry

/-- §4.1: a diagram has as many corners as distinct row lengths. -/
theorem card_corners (μ : YoungDiagram) :
    #μ.corners = μ.rowLens.toFinset.card := by
  sorry

/-- §4.1: the cover-pair map: delete from `μ` one row of the length of the row that the addable
cell `c` extends (nothing when `c` opens a new row). -/
def coverPairPartition (μ : YoungDiagram) (c : ℕ × ℕ) : Σ j : ℕ, Nat.Partition j :=
  ⟨_, Nat.Partition.ofMultiset ((μ.rowLens : Multiset ℕ).erase (μ.rowLen c.1))⟩

/-- §4.1: on the pairs `(μ, c)` with `|μ| = n` and `c` addable, the cover-pair map is a bijection
onto the partitions of the numbers `j ≤ n`. -/
theorem bijOn_coverPairPartition (n : ℕ) :
    Set.BijOn (fun p : YoungDiagram × (ℕ × ℕ) ↦ coverPairPartition p.1 p.2)
      {p | p.1.card = n ∧ p.1.IsAddable p.2} {x | x.1 ≤ n} := by
  sorry

/-- §4.1: the number of cover pairs `μ ⋖ ν` with `|μ| = n` is `p(0) + p(1) + ⋯ + p(n)`. -/
theorem natCard_coverPairs (n : ℕ) :
    Nat.card {p : YoungDiagram × YoungDiagram // p.1.card = n ∧ p.1 ⋖ p.2} =
      ∑ j ∈ range (n + 1), Fintype.card j.Partition := by
  sorry

end Layer4

/-! ## Layer 5: unimodal sequences and V-partitions -/

section Layer5

/-- §5.1: a list is unimodal when it weakly increases up to some position and weakly decreases
after it; the empty list is unimodal. -/
def ListIsUnimodal {α : Type*} [Preorder α] (l : List α) : Prop :=
  ∃ j, (l.take j).SortedLE ∧ (l.drop j).SortedGE

/-- §5.1: a sequence `ℕ → α` is unimodal when it is monotone up to some index and antitone from
it. -/
def IsUnimodal {α : Type*} [Preorder α] (f : ℕ → α) : Prop :=
  ∃ j, MonotoneOn f (Set.Iic j) ∧ AntitoneOn f (Set.Ici j)

/-- §5.1: the valley criterion. -/
theorem listIsUnimodal_iff {α : Type*} [LinearOrder α] (l : List α) :
    ListIsUnimodal l ↔ ∀ i j k (hij : i < j) (hjk : j < k) (hk : k < l.length),
      ¬ (l[j] < l[i] ∧ l[j] < l[k]) := by
  sorry

/-- §5.1: padding a list of naturals by zeros. -/
theorem listIsUnimodal_iff_getD (l : List ℕ) :
    ListIsUnimodal l ↔ IsUnimodal fun i ↦ l.getD i 0 := by
  sorry

/-- §5.1: positive log-concave lists are unimodal. -/
theorem listIsUnimodal_of_logConcave {α : Type*} [CommSemiring α] [LinearOrder α]
    [IsStrictOrderedRing α] (l : List α) (hpos : ∀ x ∈ l, 0 < x)
    (hlc : ∀ i (h : i + 2 < l.length), l[i] * l[i + 2] ≤ l[i + 1] ^ 2) :
    ListIsUnimodal l := by
  sorry

/-- §5.1: a sequence on `0, …, R`, symmetric under `i ↦ R − i` and monotone on the lower half,
is unimodal (the shape of the rank numbers of a Peck order). -/
theorem listIsUnimodal_ofFn_of_symm {α : Type*} [LinearOrder α] (R : ℕ) (f : ℕ → α)
    (hsymm : ∀ i ≤ R, f (R - i) = f i) (hmono : MonotoneOn f (Set.Iic (R / 2))) :
    ListIsUnimodal (List.ofFn fun i : Fin (R + 1) ↦ f i) := by
  sorry

/-- §5.1: the rows of Pascal's triangle are unimodal. -/
theorem listIsUnimodal_choose (n : ℕ) :
    ListIsUnimodal ((List.range (n + 1)).map n.choose) := by
  sorry

/-- §5.2: the unimodal sequences of weight `n`: nonempty compositions with unimodal parts. -/
def unimodalCompositions (n : ℕ) : Finset (Composition n) :=
  open Classical in univ.filter fun c ↦ c.blocks ≠ [] ∧ ListIsUnimodal c.blocks

/-- §5.2: double partitions of `n`: pairs of Young diagrams of total size `n`. -/
def doublePartitions (n : ℕ) : Set (YoungDiagram × YoungDiagram) :=
  {p | p.1.card + p.2.card = n}

/-- §5.2: V-partitions of `n`: a root `c` with two Young diagrams whose rows are at most `c`, of
total size `n`. -/
def vPartitions (n : ℕ) : Set (ℕ × YoungDiagram × YoungDiagram) :=
  {v | v.2.1.rowLen 0 ≤ v.1 ∧ v.2.2.rowLen 0 ≤ v.1 ∧ v.1 + v.2.1.card + v.2.2.card = n}

/-- §5.2: the series `θ(q) = Σ_{i ≥ 0} (−1)^i q^{i(i+1)/2}`. -/
def triangularSignSeries (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun m ↦ ∑ i ∈ range (m + 1), if i * (i + 1) / 2 = m then (-1 : R) ^ i else 0

/-- §5.2, **(2.29)**: `Σ d(n) qⁿ = P(q)²`. -/
theorem doublePartitions_series (R : Type*) [CommSemiring R] :
    PowerSeries.mk (fun n ↦ ((doublePartitions n).ncard : R)) =
      Nat.Partition.genFun (fun _ _ ↦ (1 : R)) ^ 2 := by
  sorry

/-- §5.2, **(2.26)**: `Σ u(n) qⁿ = Σ_{k ≥ 1} q^k P_{k−1}(q) P_k(q)`, coefficientwise. -/
theorem unimodalCompositions_series_eq_sum (R : Type*) [CommSemiring R] :
    PowerSeries.mk (fun n ↦ (#(unimodalCompositions n) : R)) = PowerSeries.mk fun n ↦
      ∑ k ∈ Icc 1 n, coeff n (X ^ k * (Nat.Partition.boundedPartGenFun (1 : R) (k - 1) *
        Nat.Partition.boundedPartGenFun (1 : R) k)) := by
  sorry

/-- §5.2: **the sieve formula for `v(n)`**. -/
theorem ncard_vPartitions_eq_sum (n : ℕ) :
    ((vPartitions n).ncard : ℤ) =
      ∑ i ∈ (range (n + 1)).filter (fun i ↦ i * (i + 1) / 2 ≤ n),
        (-1) ^ i * ((doublePartitions (n - i * (i + 1) / 2)).ncard : ℤ) := by
  sorry

/-- §5.2, **Proposition 2.5.1**: `Σ v(n) qⁿ = θ(q) P(q)²`. -/
theorem vPartitions_series (R : Type*) [CommRing R] :
    PowerSeries.mk (fun n ↦ ((vPartitions n).ncard : R)) =
      triangularSignSeries R * Nat.Partition.genFun (fun _ _ ↦ (1 : R)) ^ 2 := by
  sorry

/-- §5.3, **Proposition 2.5.2**, coefficientwise: `u(n) + v(n) = d(n)`. -/
theorem card_unimodal_add_ncard_vPartitions (n : ℕ) :
    #(unimodalCompositions n) + (vPartitions n).ncard = (doublePartitions n).ncard := by
  sorry

/-- §5.3, **Corollary 2.5.3**: `Σ u(n) qⁿ = (1 − θ(q)) P(q)²`. -/
theorem unimodalCompositions_series (R : Type*) [CommRing R] :
    PowerSeries.mk (fun n ↦ (#(unimodalCompositions n) : R)) =
      (1 - triangularSignSeries R) * Nat.Partition.genFun (fun _ _ ↦ (1 : R)) ^ 2 := by
  sorry

end Layer5

end TauCetiRoadmap.PartitionProductsAndShapes
