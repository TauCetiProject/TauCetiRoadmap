import Mathlib
import TauCeti.Combinatorics.Young.SemistandardTableau
import TauCeti.Combinatorics.Young.HookLength.Basic
import TauCeti.Combinatorics.Young.FrobeniusCoordinates
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic

/-!
# Plane partitions, reverse plane partitions and the Hillman–Grassl correspondence: target
# signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the plane partition
carrier with its statistics, transpose, finiteness and the two small equivalences (§1.1); solid
diagrams, the order isomorphism with finite lower sets of `ℕ³`, pointwise maximum and minimum, and
row conjugation (§1.2); plane partitions in a box with the equivalence to antitone maps
`Fin a × Fin b → Fin (c + 1)`, the box complement and the symmetries of the box polynomial (§1.3); reverse semistandard tableaux with complementation and their principal
specialization (§2.1); diagrams with prescribed Frobenius coordinates, the merge map of two
reverse tableaux and its statistics (§2.2); the matrix encodings and the generating functions of
plane partitions with bounded rows and columns, with bounded rows, of all plane partitions, and
of symmetric plane partitions (§§2.3–2.4); reverse plane partitions with the tableau bijection
(§3.1); the Hillman–Grassl map, given by its algorithm, with its bijectivity, the size identity
and the inverse algorithm, which is the inverse of `hillmanGrasslEquiv` (§3.2); the hook generating functions (§3.3).

Not stated: the action of `Equiv.Perm (Fin 3)` on plane partitions of §1.2, which is the transport
along `solidOrderIso` of the coordinate permutations of `ℕ × ℕ × ℕ` and is represented here by its
two generating transpositions, `transpose` and `rowConj`; the `DistribLattice` instance of §1.2,
represented by the pointwise `max` and `min` and their solid diagrams; the transpose of reverse
plane partitions (§3.1), a routine equivalence; the description of `merge` as the row conjugate of
the column-wise merge of §2.2, which is a remark on the route.
-/

noncomputable section

open Finset
open scoped Polynomial

namespace TauCetiRoadmap.PlanePartitions

/-! ## Layer 1: plane partitions -/

/-- **A plane partition** (§1.1): a finitely supported array of natural numbers indexed by
zero-indexed cells `(i, j)`, weakly decreasing along rows and down columns, i.e. antitone for the
product order on `ℕ × ℕ`. -/
structure PlanePartition where
  /-- The array of entries; `toFinsupp (i, j)` is the entry in row `i` and column `j`. -/
  toFinsupp : ℕ × ℕ →₀ ℕ
  /-- Entries weakly decrease along rows and down columns. -/
  antitone' : Antitone toFinsupp

namespace PlanePartition

instance : FunLike PlanePartition (ℕ × ℕ) ℕ where
  coe π := π.toFinsupp
  coe_injective π π' h := by
    cases π
    cases π'
    congr
    exact DFunLike.coe_injective h

@[ext]
theorem ext {π π' : PlanePartition} (h : ∀ c, π c = π' c) : π = π' :=
  DFunLike.ext _ _ h

theorem antitone (π : PlanePartition) : Antitone π := π.antitone'

/-- The empty plane partition. -/
instance : Zero PlanePartition := ⟨⟨0, fun _ _ _ => le_rfl⟩⟩

/-- The size `|π|`, the sum of the entries. -/
def size (π : PlanePartition) : ℕ := π.toFinsupp.sum fun _ v => v

/-- The trace, the sum of the diagonal entries `π (i, i)`. -/
def trace (π : PlanePartition) : ℕ :=
  ∑ c ∈ π.toFinsupp.support.filter (fun c => c.1 = c.2), π c

/-- The shape: the Young diagram of the cells carrying a positive entry. -/
def shape (π : PlanePartition) : YoungDiagram where
  cells := π.toFinsupp.support
  isLowerSet := by
    intro a b hba ha
    simp only [Finset.mem_coe, Finsupp.mem_support_iff] at ha ⊢
    intro h
    exact ha (Nat.eq_zero_of_le_zero (h ▸ π.antitone' hba))

theorem mem_shape {π : PlanePartition} {c : ℕ × ℕ} : c ∈ π.shape ↔ π c ≠ 0 := by
  sorry

/-- The number of nonzero rows. -/
def numRows (π : PlanePartition) : ℕ := π.shape.colLen 0

/-- The number of nonzero columns. -/
def numCols (π : PlanePartition) : ℕ := π.shape.rowLen 0

/-- The largest part `π (0, 0)` (zero for the empty plane partition). -/
def maxPart (π : PlanePartition) : ℕ := π (0, 0)

theorem apply_le_maxPart (π : PlanePartition) (c : ℕ × ℕ) : π c ≤ π.maxPart := by
  sorry

theorem size_eq_zero_iff (π : PlanePartition) : π.size = 0 ↔ π = 0 := by
  sorry

/-- The transpose, `πᵗ (i, j) = π (j, i)`. -/
def transpose (π : PlanePartition) : PlanePartition where
  toFinsupp := Finsupp.equivMapDomain (Equiv.prodComm ℕ ℕ) π.toFinsupp
  antitone' := by
    sorry

@[simp]
theorem transpose_apply (π : PlanePartition) (i j : ℕ) : π.transpose (i, j) = π (j, i) := by
  sorry

@[simp]
theorem transpose_transpose (π : PlanePartition) : π.transpose.transpose = π := by
  sorry

@[simp]
theorem size_transpose (π : PlanePartition) : π.transpose.size = π.size := by
  sorry

@[simp]
theorem trace_transpose (π : PlanePartition) : π.transpose.trace = π.trace := by
  sorry

theorem shape_transpose (π : PlanePartition) : π.transpose.shape = π.shape.transpose := by
  sorry

theorem numRows_transpose (π : PlanePartition) : π.transpose.numRows = π.numCols := by
  sorry

/-- A plane partition is **symmetric** when it equals its transpose. -/
def IsSymmetric (π : PlanePartition) : Prop := π.transpose = π

theorem card_shape_le_size (π : PlanePartition) : π.shape.card ≤ π.size := by
  sorry

theorem maxPart_le_size (π : PlanePartition) : π.maxPart ≤ π.size := by
  sorry

/-- **Finiteness of each size** (§1.1). -/
instance instFiniteSizeEq (n : ℕ) : Finite {π : PlanePartition // π.size = n} := by
  sorry

/-- Plane partitions with entries at most one are Young diagrams, through their shape. -/
def shapeEquiv : {π : PlanePartition // π.maxPart ≤ 1} ≃ YoungDiagram := by
  sorry

theorem shapeEquiv_apply (π : {π : PlanePartition // π.maxPart ≤ 1}) :
    shapeEquiv π = π.1.shape := by
  sorry

/-- Plane partitions with at most one row are partitions, the size being the number
partitioned: the row `π (0, 0) ≥ π (0, 1) ≥ ⋯` lists the parts. -/
def oneRowEquiv : {π : PlanePartition // π.numRows ≤ 1} ≃ Σ n : ℕ, n.Partition := by
  sorry

theorem fst_oneRowEquiv (π : {π : PlanePartition // π.numRows ≤ 1}) :
    (oneRowEquiv π).1 = π.1.size := by
  sorry

/-! ### 1.2 Solid diagrams -/

/-- The solid diagram: the cubes `(i, j, k)` with `k < π (i, j)`. -/
def solid (π : PlanePartition) : Finset (ℕ × ℕ × ℕ) :=
  π.toFinsupp.support.biUnion fun c => (range (π c)).image fun k => (c.1, c.2, k)

theorem mem_solid {π : PlanePartition} {i j k : ℕ} : (i, j, k) ∈ π.solid ↔ k < π (i, j) := by
  sorry

theorem card_solid (π : PlanePartition) : π.solid.card = π.size := by
  sorry

/-- The pointwise order. -/
instance : PartialOrder PlanePartition :=
  PartialOrder.lift (fun π : PlanePartition => (π : ℕ × ℕ → ℕ)) DFunLike.coe_injective

/-- The pointwise maximum, the join of the lattice of plane partitions. -/
instance : Max PlanePartition :=
  ⟨fun π π' => ⟨π.toFinsupp ⊔ π'.toFinsupp, by sorry⟩⟩

/-- The pointwise minimum, the meet of the lattice of plane partitions. -/
instance : Min PlanePartition :=
  ⟨fun π π' => ⟨π.toFinsupp ⊓ π'.toFinsupp, by sorry⟩⟩

theorem solid_max (π π' : PlanePartition) : (max π π').solid = π.solid ∪ π'.solid := by
  sorry

theorem solid_min (π π' : PlanePartition) : (min π π').solid = π.solid ∩ π'.solid := by
  sorry

/-- **Plane partitions are finite lower sets of `ℕ³`** (§1.2), as ordered sets. -/
def solidOrderIso :
    PlanePartition ≃o {s : Finset (ℕ × ℕ × ℕ) // IsLowerSet (s : Set (ℕ × ℕ × ℕ))} := by
  sorry

theorem coe_solidOrderIso (π : PlanePartition) : (solidOrderIso π : Finset _) = π.solid := by
  sorry

/-- **Row conjugation**: each row, a partition, is replaced by its conjugate,
`rowConj π (i, k) = #{j | k < π (i, j)}`. On solid diagrams it exchanges the last two
coordinates. -/
def rowConj (π : PlanePartition) : PlanePartition where
  toFinsupp :=
    Finsupp.onFinset (range π.numRows ×ˢ range π.maxPart)
      (fun c => ((range π.numCols).filter fun j => c.2 < π (c.1, j)).card) (by sorry)
  antitone' := by
    sorry

theorem solid_rowConj (π : PlanePartition) :
    π.rowConj.solid = π.solid.map ⟨fun x => (x.1, x.2.2, x.2.1), by sorry⟩ := by
  sorry

theorem rowConj_rowConj (π : PlanePartition) : π.rowConj.rowConj = π := by
  sorry

theorem size_rowConj (π : PlanePartition) : π.rowConj.size = π.size := by
  sorry

/-! ### 1.3 Plane partitions in a box -/

/-- `π` lies in the `a × b × c` box: at most `a` rows, at most `b` columns, parts at most `c`. -/
def IsInBox (a b c : ℕ) (π : PlanePartition) : Prop :=
  π.numRows ≤ a ∧ π.numCols ≤ b ∧ π.maxPart ≤ c

/-- **Stanley's lemma of EC2 p. 372**: lying in the box is containment of the solid diagram. -/
theorem isInBox_iff_solid_subset (a b c : ℕ) (π : PlanePartition) :
    π.IsInBox a b c ↔ π.solid ⊆ range a ×ˢ range b ×ˢ range c := by
  sorry

instance (a b c : ℕ) : Fintype {π : PlanePartition // π.IsInBox a b c} := by
  sorry

/-- **The box model** (§1.3): plane partitions in the `a × b × c` box are the antitone maps
`Fin a × Fin b → Fin (c + 1)`. -/
def boxEquiv (a b c : ℕ) :
    {π : PlanePartition // π.IsInBox a b c} ≃ {f : Fin a × Fin b → Fin (c + 1) // Antitone f} := by
  sorry

theorem boxEquiv_apply (a b c : ℕ) (π : {π : PlanePartition // π.IsInBox a b c})
    (i : Fin a) (j : Fin b) : ((boxEquiv a b c π).1 (i, j) : ℕ) = π.1 (i, j) := by
  sorry

/-- **The box complement** `π (i, j) ↦ c − π (a − 1 − i, b − 1 − j)`. -/
def boxCompl (a b c : ℕ) :
    {π : PlanePartition // π.IsInBox a b c} ≃ {π : PlanePartition // π.IsInBox a b c} := by
  sorry

theorem boxCompl_apply (a b c : ℕ) (π : {π : PlanePartition // π.IsInBox a b c}) {i j : ℕ}
    (hi : i < a) (hj : j < b) : (boxCompl a b c π).1 (i, j) = c - π.1 (a - 1 - i, b - 1 - j) := by
  sorry

theorem boxCompl_involutive (a b c : ℕ) : Function.Involutive (boxCompl a b c) := by
  sorry

theorem size_add_size_boxCompl (a b c : ℕ) (π : {π : PlanePartition // π.IsInBox a b c}) :
    π.1.size + (boxCompl a b c π).1.size = a * b * c := by
  sorry

/-- The size generating polynomial of the plane partitions in the `a × b × c` box. -/
def boxPoly (a b c : ℕ) : ℤ[X] :=
  ∑ π : {π : PlanePartition // π.IsInBox a b c}, Polynomial.X ^ π.1.size

theorem boxPoly_swap₁₂ (a b c : ℕ) : boxPoly b a c = boxPoly a b c := by
  sorry

theorem boxPoly_swap₂₃ (a b c : ℕ) : boxPoly a c b = boxPoly a b c := by
  sorry

/-- The box polynomial is palindromic of degree `a b c` (§1.3), by the box complement. -/
theorem coeff_boxPoly_sub (a b c k : ℕ) (hk : k ≤ a * b * c) :
    (boxPoly a b c).coeff (a * b * c - k) = (boxPoly a b c).coeff k := by
  sorry

end PlanePartition

/-! ## Layer 2: reverse tableaux and the generating functions of plane partitions -/

/-- **A reverse semistandard tableau** of shape `μ` (§2.1): entries in `ℕ`, weakly decreasing
along rows and strictly decreasing down columns, vanishing off `μ`. -/
structure ReverseSSYT (μ : YoungDiagram) where
  /-- `entry i j` is the entry in row `i` and column `j`. -/
  entry : ℕ → ℕ → ℕ
  row_weak' : ∀ {i j₁ j₂ : ℕ}, j₁ < j₂ → (i, j₂) ∈ μ → entry i j₂ ≤ entry i j₁
  col_strict' : ∀ {i₁ i₂ j : ℕ}, i₁ < i₂ → (i₂, j) ∈ μ → entry i₂ j < entry i₁ j
  zeros' : ∀ {i j : ℕ}, (i, j) ∉ μ → entry i j = 0

namespace ReverseSSYT

variable {μ : YoungDiagram}

/-- The size, the sum of the entries. -/
def size (T : ReverseSSYT μ) : ℕ := ∑ c ∈ μ.cells, T.entry c.1 c.2

end ReverseSSYT

/-- The reverse semistandard tableaux of shape `μ` with entries below `N`. -/
abbrev BoundedReverseSSYT (N : ℕ) (μ : YoungDiagram) : Type :=
  {T : ReverseSSYT μ // ∀ i j : ℕ, (i, j) ∈ μ → T.entry i j < N}

instance (N : ℕ) (μ : YoungDiagram) : Fintype (BoundedReverseSSYT N μ) := by
  sorry

/-- The size of a semistandard tableau, the sum of its entries over the cells. -/
def ssytSize {μ : YoungDiagram} (T : SemistandardYoungTableau μ) : ℕ :=
  ∑ c ∈ μ.cells, T c.1 c.2

/-- **Complementation** `e ↦ N − 1 − e` (§2.1). -/
def complEquiv (N : ℕ) (μ : YoungDiagram) : BoundedReverseSSYT N μ ≃ TauCeti.BoundedSSYT N μ := by
  sorry

theorem complEquiv_apply (N : ℕ) (μ : YoungDiagram) (T : BoundedReverseSSYT N μ) {i j : ℕ}
    (h : (i, j) ∈ μ) : (complEquiv N μ T).1 i j = N - 1 - T.1.entry i j := by
  sorry

theorem size_add_ssytSize_complEquiv (N : ℕ) (μ : YoungDiagram) (T : BoundedReverseSSYT N μ) :
    T.1.size + ssytSize (complEquiv N μ T).1 = (N - 1) * μ.card := by
  sorry

/-- **The principal specialization of a Schur polynomial by reverse tableaux** (§2.1). -/
theorem aeval_diagramSchurPoly_eq_sum_boundedReverseSSYT (N : ℕ) (R : Type*) [CommSemiring R]
    (μ : YoungDiagram) :
    MvPolynomial.aeval (fun i : Fin N => (Polynomial.X : R[X]) ^ (i : ℕ))
        (TauCeti.diagramSchurPoly N R μ) =
      ∑ T : BoundedReverseSSYT N μ, Polynomial.X ^ T.1.size := by
  sorry

/-- **The diagram with prescribed Frobenius coordinates** (§2.2): for strictly decreasing
sequences `a`, `b` of a common length `r`, the cells `(i, j)` with `i ≤ j`, `i < r`,
`j ≤ i + aᵢ`, or `j ≤ i`, `j < r`, `i ≤ j + bⱼ`. -/
def ofFrobeniusCoordinates (l : List (ℕ × ℕ)) (h₁ : (l.map Prod.fst).SortedGT)
    (h₂ : (l.map Prod.snd).SortedGT) : YoungDiagram where
  cells :=
    let N := l.length + (l.headD (0, 0)).1 + (l.headD (0, 0)).2 + 1
    (range N ×ˢ range N).filter fun c =>
      (c.1 ≤ c.2 ∧ c.1 < l.length ∧ c.2 ≤ c.1 + (l.getD c.1 (0, 0)).1) ∨
        (c.2 ≤ c.1 ∧ c.2 < l.length ∧ c.1 ≤ c.2 + (l.getD c.2 (0, 0)).2)
  isLowerSet := by
    sorry

theorem frobeniusCoordinates_ofFrobeniusCoordinates (l : List (ℕ × ℕ))
    (h₁ : (l.map Prod.fst).SortedGT) (h₂ : (l.map Prod.snd).SortedGT) :
    (ofFrobeniusCoordinates l h₁ h₂).frobeniusCoordinates = l := by
  sorry

/-- **The merge of two reverse tableaux of a common shape** (§2.2), in closed form:
`merge ν P Q (i, s)` is the number of columns `c` with `(i, c) ∈ ν`, `i ≤ s` and
`s − i ≤ P i c`, or `(s, c) ∈ ν`, `s ≤ i` and `i − s ≤ Q s c`. -/
def merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) : PlanePartition where
  toFinsupp :=
    Finsupp.onFinset
      (range (ν.card + P.entry 0 0 + Q.entry 0 0 + 1) ×ˢ
        range (ν.card + P.entry 0 0 + Q.entry 0 0 + 1))
      (fun x => ((range (ν.rowLen 0)).filter fun c =>
        ((x.1, c) ∈ ν ∧ x.1 ≤ x.2 ∧ x.2 - x.1 ≤ P.entry x.1 c) ∨
          ((x.2, c) ∈ ν ∧ x.2 ≤ x.1 ∧ x.1 - x.2 ≤ Q.entry x.2 c)).card)
      (by sorry)
  antitone' := by
    sorry

/-- **The merge is a bijection** onto all plane partitions (§2.2). -/
theorem merge_bijective :
    Function.Bijective fun x : Σ ν : YoungDiagram, ReverseSSYT ν × ReverseSSYT ν =>
      merge x.1 x.2.1 x.2.2 := by
  sorry

theorem merge_apply_diag (ν : YoungDiagram) (P Q : ReverseSSYT ν) (i : ℕ) :
    merge ν P Q (i, i) = ν.rowLen i := by
  sorry

theorem trace_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) :
    (merge ν P Q).trace = ν.card := by
  sorry

theorem size_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) :
    (merge ν P Q).size = P.size + Q.size + ν.card := by
  sorry

theorem numRows_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) (hν : ν ≠ ⊥) :
    (merge ν P Q).numRows = Q.entry 0 0 + 1 := by
  sorry

theorem numCols_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) (hν : ν ≠ ⊥) :
    (merge ν P Q).numCols = P.entry 0 0 + 1 := by
  sorry

theorem transpose_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) :
    (merge ν P Q).transpose = merge ν Q P := by
  sorry

open PlanePartition in
/-- **The matrix encoding** behind Stanley's Theorem 7.20.1 (§2.3). -/
theorem exists_equiv_finsupp_rows_cols (r c : ℕ) :
    ∃ e : {π : PlanePartition // π.numRows ≤ r ∧ π.numCols ≤ c} ≃ (Fin r × Fin c →₀ ℕ),
      ∀ π, π.1.trace = (e π).sum (fun _ v => v) ∧
        π.1.size = (e π).sum fun p v => v * (p.1 + p.2 + 1) := by
  sorry

/-- The trace–size generating function of the plane partitions with at most `r` rows and at most
`c` columns, as a power series in `x` over `R[q]`. -/
def traceSizeSeries (R : Type*) [CommRing R] (r c : ℕ) : PowerSeries R[X] :=
  PowerSeries.mk fun n => ∑ a ∈ range (n + 1),
    (Nat.card {π : PlanePartition //
      π.numRows ≤ r ∧ π.numCols ≤ c ∧ π.trace = a ∧ π.size = n} : R[X]) * Polynomial.X ^ a

/-- **Stanley's Theorem 7.20.1**, denominators cleared (§2.3). -/
theorem traceSizeSeries_mul_prod (R : Type*) [CommRing R] (r c : ℕ) :
    traceSizeSeries R r c *
        ∏ i ∈ range r, ∏ j ∈ range c,
          (1 - PowerSeries.C (Polynomial.X : R[X]) * PowerSeries.X ^ (i + j + 1)) = 1 := by
  sorry

/-- **Stanley's Corollary 7.20.2** (§2.3), truncated at degree `N`. -/
theorem trunc_sizeSeries_rows_mul_prod (R : Type*) [CommRing R] (r N : ℕ) :
    PowerSeries.trunc (N + 1)
        (PowerSeries.mk (fun n => (Nat.card {π : PlanePartition //
            π.numRows ≤ r ∧ π.size = n} : R)) *
          ∏ i ∈ range N, (1 - PowerSeries.X ^ (i + 1)) ^ min (i + 1) r) = 1 := by
  sorry

/-- **MacMahon's generating function, Stanley's Corollary 7.20.3** (§2.3), truncated at
degree `N`. -/
theorem trunc_sizeSeries_mul_prod (R : Type*) [CommRing R] (N : ℕ) :
    PowerSeries.trunc (N + 1)
        (PowerSeries.mk (fun n => (Nat.card {π : PlanePartition // π.size = n} : R)) *
          ∏ i ∈ range N, (1 - PowerSeries.X ^ (i + 1)) ^ (i + 1)) = 1 := by
  sorry

open PlanePartition in
/-- **The symmetric matrix encoding** (§2.4). -/
theorem exists_equiv_finsupp_symmetric (r : ℕ) :
    ∃ e : {π : PlanePartition // π.IsSymmetric ∧ π.numRows ≤ r} ≃
        {A : Fin r × Fin r →₀ ℕ // ∀ i j, A (i, j) = A (j, i)},
      ∀ π, π.1.trace = (e π).1.sum (fun _ v => v) ∧
        π.1.size = (e π).1.sum fun p v => v * (p.1 + p.2 + 1) := by
  sorry

/-- The trace–size generating function of the symmetric plane partitions with at most `r`
rows. -/
def symmTraceSizeSeries (R : Type*) [CommRing R] (r : ℕ) : PowerSeries R[X] :=
  PowerSeries.mk fun n => ∑ a ∈ range (n + 1),
    (Nat.card {π : PlanePartition //
      π.IsSymmetric ∧ π.numRows ≤ r ∧ π.trace = a ∧ π.size = n} : R[X]) * Polynomial.X ^ a

/-- **Stanley's Theorem 7.20.4**, denominators cleared (§2.4). -/
theorem symmTraceSizeSeries_mul_prod (R : Type*) [CommRing R] (r : ℕ) :
    symmTraceSizeSeries R r *
        (∏ i ∈ range r, (1 - PowerSeries.C (Polynomial.X : R[X]) * PowerSeries.X ^ (2 * i + 1))) *
        ∏ i ∈ range r, ∏ j ∈ Ioo i r,
          (1 - PowerSeries.C ((Polynomial.X : R[X]) ^ 2) * PowerSeries.X ^ (2 * (i + j + 1))) =
      1 := by
  sorry

/-- **Stanley's Corollary 7.20.5** (§2.4), truncated at degree `N`. -/
theorem trunc_symmSizeSeries_mul_prod (R : Type*) [CommRing R] (N : ℕ) :
    PowerSeries.trunc (N + 1)
        (PowerSeries.mk (fun n => (Nat.card {π : PlanePartition //
            π.IsSymmetric ∧ π.size = n} : R)) *
          ∏ i ∈ range N,
            (1 - PowerSeries.X ^ (2 * i + 1)) * (1 - PowerSeries.X ^ (2 * i + 2)) ^ ((i + 1) / 2)) =
      1 := by
  sorry

/-! ## Layer 3: reverse plane partitions and the Hillman–Grassl correspondence -/

/-- **A reverse plane partition** of shape `μ` (§3.1): entries in `ℕ`, weakly increasing along
rows and down columns, vanishing off `μ`. -/
structure ReversePlanePartition (μ : YoungDiagram) where
  /-- `entry i j` is the entry in row `i` and column `j`. -/
  entry : ℕ → ℕ → ℕ
  row_weak' : ∀ {i j₁ j₂ : ℕ}, j₁ < j₂ → (i, j₂) ∈ μ → entry i j₁ ≤ entry i j₂
  col_weak' : ∀ {i₁ i₂ j : ℕ}, i₁ < i₂ → (i₂, j) ∈ μ → entry i₁ j ≤ entry i₂ j
  zeros' : ∀ {i j : ℕ}, (i, j) ∉ μ → entry i j = 0

namespace ReversePlanePartition

variable {μ : YoungDiagram}

/-- The size, the sum of the entries. -/
def size (π : ReversePlanePartition μ) : ℕ := ∑ c ∈ μ.cells, π.entry c.1 c.2

/-- All entries on the cells are positive. -/
def IsPositive (π : ReversePlanePartition μ) : Prop := ∀ c ∈ μ, 0 < π.entry c.1 c.2

instance instFiniteSizeEq (n : ℕ) : Finite {π : ReversePlanePartition μ // π.size = n} := by
  sorry

/-- Adding one on every cell (§3.1). -/
def shiftEquiv : ReversePlanePartition μ ≃ {π : ReversePlanePartition μ // π.IsPositive} := by
  sorry

theorem size_shiftEquiv (π : ReversePlanePartition μ) :
    (shiftEquiv π).1.size = π.size + μ.card := by
  sorry

/-- **Stanley's bijection of p. 380** (§3.1): subtract the row index. -/
def ssytEquiv (μ : YoungDiagram) : SemistandardYoungTableau μ ≃ ReversePlanePartition μ := by
  sorry

theorem ssytEquiv_entry (T : SemistandardYoungTableau μ) {i j : ℕ} (h : (i, j) ∈ μ) :
    T i j = (ssytEquiv μ T).entry i j + i := by
  sorry

theorem ssytSize_eq (T : SemistandardYoungTableau μ) :
    ssytSize T = (ssytEquiv μ T).size + ∑ c ∈ μ.cells, c.1 := by
  sorry

/-! ### 3.2 The Hillman–Grassl correspondence -/

/-- One Hillman–Grassl path in the filling `f` of `μ`, from the cell `x`, with at most `fuel`
moves: move up when the entry above is equal, otherwise move right while staying in `μ`,
otherwise stop. -/
def hgPath (μ : YoungDiagram) (f : ℕ → ℕ → ℕ) : ℕ → ℕ × ℕ → List (ℕ × ℕ)
  | 0, x => [x]
  | n + 1, (i, j) =>
    if 0 < i ∧ f (i - 1) j = f i j then (i, j) :: hgPath μ f n (i - 1, j)
    else if (i, j + 1) ∈ μ then (i, j) :: hgPath μ f n (i, j + 1)
    else [(i, j)]

/-- The start of the next path: the bottom cell of the leftmost column with a positive entry. -/
def hgStart (μ : YoungDiagram) (f : ℕ → ℕ → ℕ) : Option (ℕ × ℕ) :=
  ((List.range (μ.rowLen 0)).find? fun j => f (μ.colLen j - 1) j != 0).map
    fun j => (μ.colLen j - 1, j)

/-- The cells recorded by the algorithm, in order: for each path, the row where it ends and the
column where it starts; the path's entries are then decreased by one. -/
def hgRecord (μ : YoungDiagram) : ℕ → (ℕ → ℕ → ℕ) → List (ℕ × ℕ)
  | 0, _ => []
  | n + 1, f =>
    match hgStart μ f with
    | none => []
    | some x =>
      let p := hgPath μ f (μ.rowLen 0 + μ.colLen 0) x
      ((p.getLastD x).1, x.2) ::
        hgRecord μ n (fun i j => if (i, j) ∈ p then f i j - 1 else f i j)

/-- **The Hillman–Grassl map** (§3.2): `a(u)` is the number of paths recorded at the cell `u`. -/
def hillmanGrassl (π : ReversePlanePartition μ) : μ.cells → ℕ :=
  fun u => (hgRecord μ π.size π.entry).count u.1

theorem hillmanGrassl_bijective : Function.Bijective (hillmanGrassl (μ := μ)) := by
  sorry

/-- **The size identity** `|π| = Σ_u a(u) h(u)` (§3.2). -/
theorem size_eq_sum_hillmanGrassl (π : ReversePlanePartition μ) :
    π.size = ∑ u : μ.cells, hillmanGrassl π u * μ.hookLength u.1 := by
  sorry


/-- One reverse path in the filling `f`, from `x`, bounded by the column `j₀`: move down when the
entry below is in `μ` and equal, otherwise move left while the column exceeds `j₀`, otherwise
stop. -/
def hgRevPath (μ : YoungDiagram) (f : ℕ → ℕ → ℕ) (j₀ : ℕ) : ℕ → ℕ × ℕ → List (ℕ × ℕ)
  | 0, x => [x]
  | n + 1, (i, j) =>
    if (i + 1, j) ∈ μ ∧ f (i + 1) j = f i j then (i, j) :: hgRevPath μ f j₀ n (i + 1, j)
    else if j₀ < j then (i, j) :: hgRevPath μ f j₀ n (i, j - 1)
    else [(i, j)]

/-- Insert the cell `u = (r, j₀)`: increase by one the entries on the reverse path from the last
cell of row `r`, bounded by the column `j₀`. -/
def hgInsert (μ : YoungDiagram) (f : ℕ → ℕ → ℕ) (u : ℕ × ℕ) : ℕ → ℕ → ℕ :=
  let p := hgRevPath μ f u.2 (μ.rowLen 0 + μ.colLen 0) (u.1, μ.rowLen u.1 - 1)
  fun i j => if (i, j) ∈ p then f i j + 1 else f i j

/-- The cells of `μ` with multiplicities `a`, columns from right to left and, within a column,
from top to bottom. -/
def hgInsertionOrder (a : μ.cells → ℕ) : List (ℕ × ℕ) :=
  ((Finset.univ : Finset μ.cells).toList.mergeSort fun u v =>
      decide (v.1.2 < u.1.2 ∨ (u.1.2 = v.1.2 ∧ u.1.1 ≤ v.1.1))).flatMap
    fun u => List.replicate (a u) u.1

/-- **The inverse algorithm** (§3.2). -/
theorem foldl_hgInsert_hillmanGrassl (π : ReversePlanePartition μ) :
    (hgInsertionOrder (hillmanGrassl π)).foldl (hgInsert μ) (fun _ _ => 0) = π.entry := by
  sorry

/-- The inverse Hillman–Grassl map: insert the cells of `μ` with multiplicities `a` into the
zero filling. -/
def hillmanGrasslInv (a : μ.cells → ℕ) : ReversePlanePartition μ where
  entry i j := if (i, j) ∈ μ then (hgInsertionOrder a).foldl (hgInsert μ) (fun _ _ => 0) i j else 0
  row_weak' := by sorry
  col_weak' := by sorry
  zeros' := by sorry

/-- The Hillman–Grassl correspondence as an equivalence (§3.2). -/
def hillmanGrasslEquiv (μ : YoungDiagram) : ReversePlanePartition μ ≃ (μ.cells → ℕ) where
  toFun := hillmanGrassl
  invFun := hillmanGrasslInv
  left_inv := by sorry
  right_inv := by sorry

end ReversePlanePartition

/-! ### 3.3 Hook generating functions -/

open ReversePlanePartition in
/-- **Stanley's Theorem 7.22.1**, (7.112), denominators cleared (§3.3). -/
theorem rppSeries_mul_prod_hookLength (R : Type*) [CommRing R] (μ : YoungDiagram) :
    PowerSeries.mk (fun n => (Nat.card {π : ReversePlanePartition μ // π.size = n} : R)) *
        ∏ c ∈ μ.cells, (1 - PowerSeries.X ^ μ.hookLength c) = 1 := by
  sorry

open ReversePlanePartition in
/-- **Stanley's Theorem 7.22.1**, positive entries (§3.3). -/
theorem positiveRppSeries_mul_prod_hookLength (R : Type*) [CommRing R] (μ : YoungDiagram) :
    PowerSeries.mk (fun n => (Nat.card {π : ReversePlanePartition μ //
          π.IsPositive ∧ π.size = n} : R)) *
        ∏ c ∈ μ.cells, (1 - PowerSeries.X ^ μ.hookLength c) = PowerSeries.X ^ μ.card := by
  sorry

end TauCetiRoadmap.PlanePartitions
