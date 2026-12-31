import Mathlib
import TauCeti.Combinatorics.Young.SemistandardTableau
import TauCeti.Combinatorics.Young.HookLength.Basic
import TauCeti.Combinatorics.Young.Frobenius.Coordinates
import TauCeti.Combinatorics.Tiling.Lozenge.Tiling
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic

/-!
# Plane partitions, reverse plane partitions and the Hillman–Grassl correspondence: target
# signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Definitions, equivalences and instances are complete, proofs included; the targets are theorems
stated with `sorry`. Stated here, against the pinned Mathlib and Tau Ceti: the plane partition
carrier with its statistics, transpose, finiteness and the two small equivalences (§1.1); solid
diagrams, their identification with the finite lower sets of `ℕ³`, and row conjugation (§1.2); the
box model by antitone maps `Fin a × Fin b → Fin (c + 1)`, the box complement and the symmetries of
the box polynomial (§1.3); MacMahon's box formula on these arrays (§1.4); the lozenge tilings of a
hexagon (§1.5); reverse semistandard tableaux with complementation and their principal
specialization (§2.1); the diagram of a sorted list of Frobenius coordinates, the merge of two
reverse tableaux and its statistics (§2.2); the matrix encodings and the generating functions of
plane partitions with bounded rows and columns, with bounded rows, of all plane partitions, and of
symmetric plane partitions (§§2.3–2.4); reverse plane partitions with the shift and the tableau
bijection (§3.1); the Hillman–Grassl map, given by its paths, with its bijectivity, the size
identity and the inverse (§3.2); the hook generating functions (§3.3).

Owned by PartitionFunctionAsymptotics §2.2 and not restated here: every pair of finite sets of
naturals of equal cardinality is the arms and legs of a diagram. `ofFrobeniusCoordinates` is its
form for sorted lists, with explicit cells, in which Tau Ceti states
`YoungDiagram.frobeniusCoordinates`.

Not stated: the elementary lemmas of §§1.1–1.3 on entries, transposes and bounds, which the README
lists; the action of `Equiv.Perm (Fin 3)` on plane partitions of §1.2, which is the transport along
`solid` of the coordinate permutations of `ℕ × ℕ × ℕ` and is represented here by its two generating
transpositions, `transpose` and `rowConj`; the `DistribLattice` instance of §1.2, whose join and
meet are the pointwise maximum and minimum; the transpose of reverse plane partitions (§3.1); the
description of `merge` as the row conjugate of the column-wise merge (§2.2).
-/

noncomputable section

open Finset
open scoped Polynomial

namespace TauCetiRoadmap.PlanePartitions

/-- Auxiliary: a sequence that drops at every step up to `n` drops by at least the distance. -/
private theorem add_sub_le_of_lt {F : ℕ → ℕ} {n : ℕ} (h : ∀ k, k + 1 ≤ n → F (k + 1) < F k)
    {i j : ℕ} (hij : i ≤ j) (hj : j ≤ n) : F j + (j - i) ≤ F i := by
  induction j, hij using Nat.le_induction with
  | base => simp
  | succ k hk ih =>
    have h₁ := h k hj
    have h₂ := ih (by omega)
    omega

/-- Auxiliary: a sequence that rises at every step up to `n` rises by at least the distance. -/
private theorem add_sub_le_of_gt {F : ℕ → ℕ} {n : ℕ} (h : ∀ k, k + 1 ≤ n → F k < F (k + 1))
    {i j : ℕ} (hij : i ≤ j) (hj : j ≤ n) : F i + (j - i) ≤ F j := by
  induction j, hij using Nat.le_induction with
  | base => simp
  | succ k hk ih =>
    have h₁ := h k hj
    have h₂ := ih (by omega)
    omega

/-! ## Layer 1: plane partitions -/

/-- **A plane partition** (§1.1): a finitely supported array of natural numbers indexed by
zero-indexed cells `(i, j)`, weakly decreasing along rows and down columns, i.e. antitone for the
product order on `ℕ × ℕ`. -/
structure PlanePartition where
  /-- `entries (i, j)` is the entry in row `i` and column `j`. -/
  entries : ℕ × ℕ →₀ ℕ
  /-- Entries weakly decrease along rows and down columns. -/
  antitone_entries : Antitone entries

namespace PlanePartition

/-- A plane partition is used as the function of its entries (§1.1). -/
instance : FunLike PlanePartition (ℕ × ℕ) ℕ where
  coe π := π.entries
  coe_injective π π' h := by
    cases π
    cases π'
    congr
    exact DFunLike.coe_injective h

/-- Two plane partitions with the same entries are equal (§1.1). -/
@[ext]
theorem ext {π π' : PlanePartition} (h : ∀ c, π c = π' c) : π = π' :=
  DFunLike.ext _ _ h

/-- The entries weakly decrease along rows and down columns (§1.1). -/
theorem antitone (π : PlanePartition) : Antitone π := π.antitone_entries

/-- The empty plane partition. -/
instance : Zero PlanePartition := ⟨⟨0, fun _ _ _ => le_rfl⟩⟩

/-- The size `|π|`, the sum of the entries. -/
def size (π : PlanePartition) : ℕ := π.entries.sum fun _ v => v

/-- The trace, the sum of the diagonal entries `π (i, i)`. -/
def trace (π : PlanePartition) : ℕ :=
  ∑ c ∈ π.entries.support.filter (fun c => c.1 = c.2), π c

/-- The shape: the Young diagram of the cells carrying a positive entry. -/
def shape (π : PlanePartition) : YoungDiagram where
  cells := π.entries.support
  isLowerSet := by
    intro a b hba ha
    simp only [Finset.mem_coe, Finsupp.mem_support_iff] at ha ⊢
    intro h
    exact ha (Nat.eq_zero_of_le_zero (h ▸ π.antitone_entries hba))

/-- The number of nonzero rows. -/
def numRows (π : PlanePartition) : ℕ := π.shape.colLen 0

/-- The number of nonzero columns. -/
def numCols (π : PlanePartition) : ℕ := π.shape.rowLen 0

private theorem lt_numRows {π : PlanePartition} {i j : ℕ} (h : π (i, j) ≠ 0) : i < π.numRows :=
  YoungDiagram.mem_iff_lt_colLen.1 <|
    π.shape.up_left_mem le_rfl (Nat.zero_le j) (Finsupp.mem_support_iff.2 h)

private theorem lt_numCols {π : PlanePartition} {i j : ℕ} (h : π (i, j) ≠ 0) : j < π.numCols :=
  YoungDiagram.mem_iff_lt_rowLen.1 <|
    π.shape.up_left_mem (Nat.zero_le i) le_rfl (Finsupp.mem_support_iff.2 h)

private theorem numRows_le {π : PlanePartition} {a : ℕ} (h : ∀ i j, a ≤ i → π (i, j) = 0) :
    π.numRows ≤ a := by
  by_contra hlt
  exact Finsupp.mem_support_iff.1 (YoungDiagram.mem_iff_lt_colLen.2 (not_le.1 hlt)) (h a 0 le_rfl)

private theorem numCols_le {π : PlanePartition} {b : ℕ} (h : ∀ i j, b ≤ j → π (i, j) = 0) :
    π.numCols ≤ b := by
  by_contra hlt
  exact Finsupp.mem_support_iff.1 (YoungDiagram.mem_iff_lt_rowLen.2 (not_le.1 hlt)) (h 0 b le_rfl)

/-- The largest part `π (0, 0)` (zero for the empty plane partition). -/
def maxPart (π : PlanePartition) : ℕ := π (0, 0)

/-- Only the zero plane partition has size `0` (§1.1). -/
theorem size_eq_zero_iff (π : PlanePartition) : π.size = 0 ↔ π = 0 := by
  sorry

/-- The transpose, `πᵗ (i, j) = π (j, i)`. -/
def transpose (π : PlanePartition) : PlanePartition where
  entries := Finsupp.equivMapDomain (Equiv.prodComm ℕ ℕ) π.entries
  antitone_entries _ _ h := π.antitone_entries (Prod.mk_le_mk.2 ⟨h.2, h.1⟩)

/-- A plane partition is **symmetric** when it equals its transpose. -/
def IsSymmetric (π : PlanePartition) : Prop := π.transpose = π

/-- **Finiteness of each size** (§1.1). -/
theorem finite_size_eq (n : ℕ) : Finite {π : PlanePartition // π.size = n} := by
  sorry

/-- **Plane partitions with entries at most one are Young diagrams**, through their shape (§1.1). -/
theorem shape_bijective_of_maxPart_le_one :
    Function.Bijective fun π : {π : PlanePartition // π.maxPart ≤ 1} => π.1.shape := by
  sorry

/-- For entries at most `1` the size is the number of cells of the shape (§1.1). -/
theorem size_eq_card_shape {π : PlanePartition} (h : π.maxPart ≤ 1) : π.size = π.shape.card := by
  sorry

/-- **Plane partitions with at most one row are partitions** (§1.1): the size is the number
partitioned and the nonzero entries `π (0, 0) ≥ π (0, 1) ≥ ⋯` of the row are the parts. -/
theorem exists_equiv_partition :
    ∃ e : {π : PlanePartition // π.numRows ≤ 1} ≃ Σ n : ℕ, n.Partition,
      ∀ π, (e π).1 = π.1.size ∧
        (e π).2.parts = (Multiset.range π.1.numCols).map fun j => π.1 (0, j) := by
  sorry

/-! ### 1.2 Solid diagrams -/

/-- The solid diagram: the cubes `(i, j, k)` with `k < π (i, j)`. -/
def solid (π : PlanePartition) : Finset (ℕ × ℕ × ℕ) :=
  π.entries.support.biUnion fun c => (range (π c)).image fun k => (c.1, c.2, k)

/-- `(i, j, k)` is a cube of the solid diagram exactly when `k < π (i, j)` (§1.2). -/
theorem mem_solid {π : PlanePartition} {i j k : ℕ} : (i, j, k) ∈ π.solid ↔ k < π (i, j) := by
  sorry

/-- The solid diagram has as many cubes as the size (§1.2). -/
theorem card_solid (π : PlanePartition) : π.solid.card = π.size := by
  sorry

/-- The pointwise order. -/
instance : PartialOrder PlanePartition :=
  PartialOrder.lift (fun π : PlanePartition => (π : ℕ × ℕ → ℕ)) DFunLike.coe_injective

/-- **Plane partitions are finite lower sets of `ℕ³`** (§1.2): `solid` is injective, its values
are the finite lower sets, and it carries the pointwise order to inclusion. -/
theorem solid_injective : Function.Injective solid := by
  sorry

/-- The solid diagrams are exactly the finite lower sets of `ℕ³` (§1.2). -/
theorem range_solid :
    Set.range solid = {s : Finset (ℕ × ℕ × ℕ) | IsLowerSet (s : Set (ℕ × ℕ × ℕ))} := by
  sorry

/-- The entrywise order is the inclusion of solid diagrams (§1.2). -/
theorem le_iff_solid_subset (π π' : PlanePartition) : π ≤ π' ↔ π.solid ⊆ π'.solid := by
  sorry

/-- **Row conjugation**: each row, a partition, is replaced by its conjugate,
`rowConj π (i, k) = #{j | k < π (i, j)}`. On solid diagrams it exchanges the last two
coordinates. -/
def rowConj (π : PlanePartition) : PlanePartition where
  entries :=
    Finsupp.onFinset (range π.numRows ×ˢ range π.maxPart)
      (fun c => ((range π.numCols).filter fun j => c.2 < π (c.1, j)).card) (by
      rintro ⟨i, k⟩ h
      obtain ⟨j, hj⟩ := Finset.card_ne_zero.1 h
      have hk : k < π (i, j) := (Finset.mem_filter.1 hj).2
      have hm : π (i, j) ≤ π.maxPart := π.antitone (Prod.mk_le_mk.2 ⟨Nat.zero_le _, Nat.zero_le _⟩)
      exact Finset.mem_product.2 ⟨Finset.mem_range.2 (lt_numRows (by omega : π (i, j) ≠ 0)),
        Finset.mem_range.2 (hk.trans_le hm)⟩)
  antitone_entries := by
    intro x y hxy
    rw [Finsupp.onFinset_apply, Finsupp.onFinset_apply]
    refine Finset.card_le_card fun j hj => ?_
    obtain ⟨hj, hlt⟩ := Finset.mem_filter.1 hj
    have hle : π (y.1, j) ≤ π (x.1, j) := π.antitone (Prod.mk_le_mk.2 ⟨hxy.1, le_rfl⟩)
    exact Finset.mem_filter.2 ⟨hj, (hxy.2.trans_lt hlt).trans_le hle⟩

/-- Row conjugation exchanges the last two coordinates of the solid diagram (§1.2). -/
theorem solid_rowConj (π : PlanePartition) :
    π.rowConj.solid = π.solid.map ⟨fun x => (x.1, x.2.2, x.2.1), fun x y h => by aesop⟩ := by
  sorry

/-- Row conjugation is an involution (§1.2). -/
theorem rowConj_rowConj (π : PlanePartition) : π.rowConj.rowConj = π := by
  sorry

/-! ### 1.3 Plane partitions in a box -/

/-- `π` lies in the `a × b × c` box: at most `a` rows, at most `b` columns, parts at most `c`. -/
def IsInBox (a b c : ℕ) (π : PlanePartition) : Prop :=
  π.numRows ≤ a ∧ π.numCols ≤ b ∧ π.maxPart ≤ c

/-- **The box lemma** (§1.3): lying in the box is containment of the solid diagram. -/
theorem isInBox_iff_solid_subset (a b c : ℕ) (π : PlanePartition) :
    π.IsInBox a b c ↔ π.solid ⊆ range a ×ˢ range b ×ˢ range c := by
  sorry

/-- Extension by zero of an antitone map on `Fin a × Fin b` (§1.3). -/
def zeroExtend (a b c : ℕ) (f : {f : Fin a × Fin b → Fin (c + 1) // Antitone f}) :
    PlanePartition where
  entries :=
    Finsupp.onFinset (range a ×ˢ range b)
      (fun x => if h : x.1 < a ∧ x.2 < b then (f.1 (⟨x.1, h.1⟩, ⟨x.2, h.2⟩) : ℕ) else 0) (by
        intro x hx
        by_cases h : x.1 < a ∧ x.2 < b
        · exact Finset.mem_product.2 ⟨Finset.mem_range.2 h.1, Finset.mem_range.2 h.2⟩
        · exact absurd (dite_eq_right h) hx)
  antitone_entries := by
    intro x y hxy
    simp only [Finsupp.onFinset_apply]
    by_cases hy : y.1 < a ∧ y.2 < b
    · have hx : x.1 < a ∧ x.2 < b := ⟨hxy.1.trans_lt hy.1, hxy.2.trans_lt hy.2⟩
      rw [dite_eq_left hy, dite_eq_left hx]
      exact f.2 (Prod.mk_le_mk.2 ⟨hxy.1, hxy.2⟩)
    · rw [dite_eq_right hy]
      exact Nat.zero_le _

private theorem zeroExtend_apply (a b c : ℕ)
    (f : {f : Fin a × Fin b → Fin (c + 1) // Antitone f}) (x : ℕ × ℕ) :
    zeroExtend a b c f x =
      if h : x.1 < a ∧ x.2 < b then (f.1 (⟨x.1, h.1⟩, ⟨x.2, h.2⟩) : ℕ) else 0 :=
  rfl

/-- **The box model** (§1.3): restriction to the box and extension by zero are mutually inverse
bijections between the plane partitions in the `a × b × c` box and the antitone maps
`Fin a × Fin b → Fin (c + 1)`. -/
def boxEquiv (a b c : ℕ) :
    {π : PlanePartition // π.IsInBox a b c} ≃ {f : Fin a × Fin b → Fin (c + 1) // Antitone f} where
  toFun π :=
    ⟨fun p => ⟨π.1 (p.1, p.2), Nat.lt_succ_of_le <|
        (π.1.antitone (Prod.mk_le_mk.2 ⟨Nat.zero_le _, Nat.zero_le _⟩)).trans π.2.2.2⟩,
      fun _ _ h => π.1.antitone (Prod.mk_le_mk.2 ⟨h.1, h.2⟩)⟩
  invFun f :=
    ⟨zeroExtend a b c f, by
      refine ⟨numRows_le fun i j h => ?_, numCols_le fun i j h => ?_, ?_⟩
      · rw [zeroExtend_apply, dite_eq_right (by simp only; omega)]
      · rw [zeroExtend_apply, dite_eq_right (by simp only; omega)]
      · change zeroExtend a b c f (0, 0) ≤ c
        rw [zeroExtend_apply]
        split
        · exact Nat.le_of_lt_succ (Fin.is_lt _)
        · exact Nat.zero_le _⟩
  left_inv π := by
    refine Subtype.ext (PlanePartition.ext fun x => ?_)
    obtain ⟨i, j⟩ := x
    rw [zeroExtend_apply]
    split
    · rfl
    · rename_i h
      by_contra h0
      exact h ⟨(lt_numRows (Ne.symm h0)).trans_le π.2.1, (lt_numCols (Ne.symm h0)).trans_le π.2.2.1⟩
  right_inv f := by
    refine Subtype.ext (funext fun p => Fin.ext ?_)
    change zeroExtend a b c f (p.1, p.2) = _
    rw [zeroExtend_apply, dite_eq_left ⟨p.1.2, p.2.2⟩]

/-- The box model preserves the size (§1.3). -/
theorem sum_boxEquiv (a b c : ℕ) (π : {π : PlanePartition // π.IsInBox a b c}) :
    ∑ p, ((boxEquiv a b c π).1 p : ℕ) = π.1.size := by
  sorry

open Classical in
/-- The plane partitions in a box, enumerated through the box model. -/
instance (a b c : ℕ) : Fintype {π : PlanePartition // π.IsInBox a b c} :=
  Fintype.ofEquiv _ (boxEquiv a b c).symm

/-- **The box complement** `π (i, j) ↦ c − π (a − 1 − i, b − 1 − j)` on the box, zero outside
(§1.3). -/
def boxCompl (a b c : ℕ) (π : PlanePartition) : PlanePartition where
  entries :=
    Finsupp.onFinset (range a ×ˢ range b)
      (fun x => if x.1 < a ∧ x.2 < b then c - π (a - 1 - x.1, b - 1 - x.2) else 0) (by
        intro x hx
        by_cases h : x.1 < a ∧ x.2 < b
        · exact Finset.mem_product.2 ⟨Finset.mem_range.2 h.1, Finset.mem_range.2 h.2⟩
        · exact absurd (ite_eq_right h) hx)
  antitone_entries := by
    intro x y hxy
    simp only [Finsupp.onFinset_apply]
    have h₁ : x.1 ≤ y.1 := hxy.1
    have h₂ : x.2 ≤ y.2 := hxy.2
    by_cases hy : y.1 < a ∧ y.2 < b
    · rw [ite_eq_left hy, ite_eq_left ⟨h₁.trans_lt hy.1, h₂.trans_lt hy.2⟩]
      exact Nat.sub_le_sub_left (π.antitone (Prod.mk_le_mk.2 ⟨by omega, by omega⟩)) c
    · rw [ite_eq_right hy]
      exact Nat.zero_le _

/-- The box complement lies in the box (§1.3). -/
theorem isInBox_boxCompl (a b c : ℕ) (π : PlanePartition) : (boxCompl a b c π).IsInBox a b c := by
  sorry

/-- The box complement is an involution on the plane partitions in the box (§1.3). -/
theorem boxCompl_boxCompl {a b c : ℕ} {π : PlanePartition} (h : π.IsInBox a b c) :
    boxCompl a b c (boxCompl a b c π) = π := by
  sorry

/-- A plane partition in the box and its complement have sizes adding up to `a b c` (§1.3). -/
theorem size_add_size_boxCompl {a b c : ℕ} {π : PlanePartition} (h : π.IsInBox a b c) :
    π.size + (boxCompl a b c π).size = a * b * c := by
  sorry

/-- The size generating polynomial of the plane partitions in the `a × b × c` box. -/
def boxPoly (a b c : ℕ) : ℤ[X] :=
  ∑ π : {π : PlanePartition // π.IsInBox a b c}, Polynomial.X ^ π.1.size

open Classical in
/-- The box polynomial is the generating polynomial of the antitone maps of
SymmetricFunctions §3.5 (§1.3). -/
theorem boxPoly_eq_sum_antitone (a b c : ℕ) :
    boxPoly a b c = ∑ f ∈ (univ : Finset (Fin a × Fin b → Fin (c + 1))).filter Antitone,
      (Polynomial.X : ℤ[X]) ^ (∑ p, (f p : ℕ)) := by
  sorry

/-- The box polynomial is symmetric in the first two sides (§1.3). -/
theorem boxPoly_swap₁₂ (a b c : ℕ) : boxPoly b a c = boxPoly a b c := by
  sorry

/-- The box polynomial is symmetric in the last two sides (§1.3). -/
theorem boxPoly_swap₂₃ (a b c : ℕ) : boxPoly a c b = boxPoly a b c := by
  sorry

/-- The box polynomial is palindromic of degree `a b c` (§1.3), by the box complement. -/
theorem coeff_boxPoly_sub (a b c k : ℕ) (hk : k ≤ a * b * c) :
    (boxPoly a b c).coeff (a * b * c - k) = (boxPoly a b c).coeff k := by
  sorry

/-! ### 1.4 MacMahon's box formula -/

/-- **MacMahon's box formula for plane partitions** (§1.4), multiplied out in `ℤ[q]`; the sums
are the `q`-integers `[i + j + 1]_q` and `[i + j + c + 1]_q`. -/
theorem boxPoly_mul_prod (a b c : ℕ) :
    boxPoly a b c *
        ∏ i ∈ range a, ∏ j ∈ range b, ∑ k ∈ range (i + j + 1), (Polynomial.X : ℤ[X]) ^ k =
      ∏ i ∈ range a, ∏ j ∈ range b, ∑ k ∈ range (i + j + c + 1), (Polynomial.X : ℤ[X]) ^ k := by
  sorry

/-- **The number of plane partitions in a box** (§1.4), the value at `q = 1`. -/
theorem card_isInBox_mul_prod (a b c : ℕ) :
    Nat.card {π : PlanePartition // π.IsInBox a b c} *
        ∏ i ∈ range a, ∏ j ∈ range b, (i + j + 1) =
      ∏ i ∈ range a, ∏ j ∈ range b, (i + j + c + 1) := by
  sorry

/-! ### 1.5 Lozenge tilings of a hexagon -/

/-- The hexagon of the triangular lattice with sides `a, b, c, a, b, c` (§1.5): the faces with all
vertices `(x, y)` in the region `-c ≤ x ≤ a`, `-c ≤ y ≤ b`, `-b ≤ x - y ≤ a`. -/
def hexRegion (a b c : ℕ) : Set TauCeti.TriFace :=
  TauCeti.facesOf {u | (-c ≤ u.1 ∧ u.1 ≤ a) ∧ (-c ≤ u.2 ∧ u.2 ≤ b) ∧ -b ≤ u.1 - u.2 ∧ u.1 - u.2 ≤ a}

/-- The inner edges of the lozenges seen on the stack of cubes of `π` in the `a × b × c` box
(§1.5): the tops of the columns, then the walls facing the row axis and the walls facing the column
axis. The directions `1, 2, 3` are the indices `0, 1, 2`. -/
def boxTiling (a b c : ℕ) (π : PlanePartition) : Set TauCeti.TriEdge :=
  {e | ∃ i < a, ∃ j < b, e = ⟨((i : ℤ) - π (i, j), (j : ℤ) - π (i, j)), 2⟩} ∪
  {e | ∃ i ≤ a, ∃ j < b, ∃ k < c, π (i, j) ≤ k ∧ (i = 0 ∨ k < π (i - 1, j)) ∧
    e = ⟨((i : ℤ) - k - 1, (j : ℤ) - k), 0⟩} ∪
  {e | ∃ i < a, ∃ j ≤ b, ∃ k < c, π (i, j) ≤ k ∧ (j = 0 ∨ k < π (i, j - 1)) ∧
    e = ⟨((i : ℤ) - k, (j : ℤ) - k - 1), 1⟩}

/-- **Plane partitions in a box are lozenge tilings of a hexagon** (§1.5). -/
theorem boxTiling_bijOn (a b c : ℕ) :
    Set.BijOn (boxTiling a b c) {π | π.IsInBox a b c}
      {M | TauCeti.IsTiling (hexRegion a b c) M} := by
  sorry

/-- **The number of lozenge tilings of a hexagon** (§1.5). -/
theorem card_isTiling_hexRegion_mul_prod (a b c : ℕ) :
    Nat.card {M : Set TauCeti.TriEdge // TauCeti.IsTiling (hexRegion a b c) M} *
        ∏ i ∈ range a, ∏ j ∈ range b, (i + j + 1) =
      ∏ i ∈ range a, ∏ j ∈ range b, (i + j + c + 1) := by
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

private theorem entry_add_sub_le (T : ReverseSSYT μ) {i₁ i₂ j : ℕ} (hi : i₁ ≤ i₂)
    (h : (i₂, j) ∈ μ) : T.entry i₂ j + (i₂ - i₁) ≤ T.entry i₁ j :=
  add_sub_le_of_lt (F := fun i => T.entry i j)
    (fun k hk => T.col_strict' k.lt_succ_self (μ.up_left_mem hk le_rfl h)) hi le_rfl

private theorem entry_add_le_zero (T : ReverseSSYT μ) {i j : ℕ} (h : (i, j) ∈ μ) :
    T.entry i j + i ≤ T.entry 0 0 := by
  have h₁ := T.entry_add_sub_le (Nat.zero_le i) h
  have h₂ : T.entry 0 j ≤ T.entry 0 0 := by
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · exact le_rfl
    · exact T.row_weak' hj (μ.up_left_mem (Nat.zero_le i) le_rfl h)
  omega

end ReverseSSYT

/-- The reverse semistandard tableaux of shape `μ` with entries below `N`. -/
abbrev BoundedReverseSSYT (N : ℕ) (μ : YoungDiagram) : Type :=
  {T : ReverseSSYT μ // ∀ i j : ℕ, (i, j) ∈ μ → T.entry i j < N}

/-- The size of a semistandard tableau, the sum of its entries over the cells. -/
def ssytSize {μ : YoungDiagram} (T : SemistandardYoungTableau μ) : ℕ :=
  ∑ c ∈ μ.cells, T c.1 c.2

/-- **Complementation** `e ↦ N − 1 − e` on the cells (§2.1). -/
def complEquiv (N : ℕ) (μ : YoungDiagram) : BoundedReverseSSYT N μ ≃ TauCeti.BoundedSSYT N μ where
  toFun T :=
    ⟨{ entry := fun i j => if (i, j) ∈ μ then N - 1 - T.1.entry i j else 0
       row_weak' := fun {i j₁ j₂} hj h => by
         have h' := μ.up_left_mem le_rfl hj.le h
         have := T.1.row_weak' hj h
         rw [ite_eq_left h, ite_eq_left h']
         exact Nat.sub_le_sub_left this _
       col_strict' := fun {i₁ i₂ j} hi h => by
         have h' := μ.up_left_mem hi.le le_rfl h
         have h₁ := T.1.col_strict' hi h
         have h₂ := T.2 _ _ h
         have h₃ := T.2 _ _ h'
         rw [ite_eq_left h, ite_eq_left h']
         omega
       zeros' := fun h => ite_eq_right h }, fun i j h => by
         have h₁ := T.2 _ _ h
         change (if (i, j) ∈ μ then N - 1 - T.1.entry i j else 0) < N
         rw [ite_eq_left h]
         omega⟩
  invFun T :=
    ⟨{ entry := fun i j => if (i, j) ∈ μ then N - 1 - T.1 i j else 0
       row_weak' := fun {i j₁ j₂} hj h => by
         have h' := μ.up_left_mem le_rfl hj.le h
         have := T.1.row_weak' hj h
         rw [ite_eq_left h, ite_eq_left h']
         exact Nat.sub_le_sub_left this _
       col_strict' := fun {i₁ i₂ j} hi h => by
         have h' := μ.up_left_mem hi.le le_rfl h
         have h₁ := T.1.col_strict' hi h
         have h₂ := T.2 _ _ h
         have h₃ := T.2 _ _ h'
         simp only [SemistandardYoungTableau.to_fun_eq_coe] at *
         rw [ite_eq_left h, ite_eq_left h']
         omega
       zeros' := fun h => ite_eq_right h }, fun i j h => by
         have h₁ := T.2 _ _ h
         change (if (i, j) ∈ μ then N - 1 - T.1 i j else 0) < N
         rw [ite_eq_left h]
         omega⟩
  left_inv T := by
    obtain ⟨⟨f, h₁, h₂, h₃⟩, hb⟩ := T
    refine Subtype.ext ?_
    simp only [ReverseSSYT.mk.injEq]
    funext i j
    change (if (i, j) ∈ μ then N - 1 - (if (i, j) ∈ μ then N - 1 - f i j else 0) else 0) = f i j
    by_cases h : (i, j) ∈ μ
    · have : f i j < N := hb i j h
      rw [ite_eq_left h, ite_eq_left h]
      omega
    · rw [ite_eq_right h, h₃ h]
  right_inv T := by
    refine Subtype.ext (SemistandardYoungTableau.ext fun i j => ?_)
    change (if (i, j) ∈ μ then N - 1 - (if (i, j) ∈ μ then N - 1 - T.1 i j else 0) else 0) = T.1 i j
    by_cases h : (i, j) ∈ μ
    · have : T.1 i j < N := T.2 i j h
      rw [ite_eq_left h, ite_eq_left h]
      omega
    · rw [ite_eq_right h, T.1.zeros h]

/-- The bounded reverse tableaux, enumerated through complementation. -/
instance (N : ℕ) (μ : YoungDiagram) : Fintype (BoundedReverseSSYT N μ) :=
  Fintype.ofEquiv _ (complEquiv N μ).symm

/-- Complementation in the alphabet of size `N` sends size `s` to `(N − 1) |μ| − s` (§2.1). -/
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

private theorem getD_add_sub_le {f : ℕ × ℕ → ℕ} {l : List (ℕ × ℕ)} (h : (l.map f).SortedGT)
    {i j : ℕ} (hij : i ≤ j) (hj : j < l.length) :
    f (l.getD j (0, 0)) + (j - i) ≤ f (l.getD i (0, 0)) := by
  refine add_sub_le_of_lt (F := fun k => f (l.getD k (0, 0))) (n := l.length - 1)
    (fun k hk => ?_) hij (by omega)
  have h₁ : k + 1 < l.length := by omega
  have h₂ : k < l.length := by omega
  have := h.getElem_gt_getElem_of_lt (i := k + 1) (j := k) (hi := by simpa using h₁)
    (hj := by simpa using h₂) k.lt_succ_self
  rw [List.getElem_map, List.getElem_map] at this
  change f (l.getD (k + 1) (0, 0)) < f (l.getD k (0, 0))
  rw [List.getD_eq_getElem _ _ h₁, List.getD_eq_getElem _ _ h₂]
  exact this

/-- **The diagram of a sorted list of Frobenius coordinates** (§2.2), the list form of
PartitionFunctionAsymptotics §2.2: for strictly decreasing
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
    rintro ⟨i', s'⟩ ⟨i, s⟩ ⟨hi, hs⟩ ha
    simp only at hi hs
    simp only [Finset.coe_filter, Finset.mem_product, Finset.mem_range, Set.mem_ofPred_eq] at ha ⊢
    obtain ⟨⟨hN₁, hN₂⟩, h⟩ := ha
    refine ⟨⟨by omega, by omega⟩, ?_⟩
    rcases le_or_gt i s with his | his
    · refine Or.inl ⟨his, ?_⟩
      rcases h with ⟨h₃, h₄, h₅⟩ | ⟨h₃, h₄, h₅⟩
      · have := getD_add_sub_le h₁ hi h₄
        omega
      · have := getD_add_sub_le h₁ (show i ≤ s' by omega) h₄
        omega
    · refine Or.inr ⟨his.le, ?_⟩
      rcases h with ⟨h₃, h₄, h₅⟩ | ⟨h₃, h₄, h₅⟩
      · have := getD_add_sub_le h₂ (show s ≤ i' by omega) h₄
        omega
      · have := getD_add_sub_le h₂ hs h₄
        omega

/-- The Frobenius coordinates of the diagram of a sorted list are that list (§2.2). -/
theorem frobeniusCoordinates_ofFrobeniusCoordinates (l : List (ℕ × ℕ))
    (h₁ : (l.map Prod.fst).SortedGT) (h₂ : (l.map Prod.snd).SortedGT) :
    (ofFrobeniusCoordinates l h₁ h₂).frobeniusCoordinates = l := by
  sorry

/-- **The merge of two reverse tableaux of a common shape** (§2.2), in closed form:
`merge ν P Q (i, s)` is the number of columns `c` with `(i, c) ∈ ν`, `i ≤ s` and
`s − i ≤ P i c`, or `(s, c) ∈ ν`, `s ≤ i` and `i − s ≤ Q s c`. -/
def merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) : PlanePartition where
  entries :=
    Finsupp.onFinset
      (range (ν.card + P.entry 0 0 + Q.entry 0 0 + 1) ×ˢ
        range (ν.card + P.entry 0 0 + Q.entry 0 0 + 1))
      (fun x => ((range (ν.rowLen 0)).filter fun c =>
        ((x.1, c) ∈ ν ∧ x.1 ≤ x.2 ∧ x.2 - x.1 ≤ P.entry x.1 c) ∨
          ((x.2, c) ∈ ν ∧ x.2 ≤ x.1 ∧ x.1 - x.2 ≤ Q.entry x.2 c)).card)
      (by
        rintro ⟨i, s⟩ h
        obtain ⟨c, hc⟩ := Finset.card_ne_zero.1 h
        simp only [Finset.mem_product, Finset.mem_range]
        rcases (Finset.mem_filter.1 hc).2 with ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂, h₃⟩
        · have := P.entry_add_le_zero h₁
          simp only at h₁ h₂ h₃ this
          omega
        · have := Q.entry_add_le_zero h₁
          simp only at h₁ h₂ h₃ this
          omega)
  antitone_entries := by
    rintro ⟨i, s⟩ ⟨i', s'⟩ ⟨hi, hs⟩
    simp only at hi hs
    rw [Finsupp.onFinset_apply, Finsupp.onFinset_apply]
    refine Finset.card_le_card fun c hc => ?_
    obtain ⟨hc, h⟩ := Finset.mem_filter.1 hc
    refine Finset.mem_filter.2 ⟨hc, ?_⟩
    simp only at h ⊢
    rcases le_or_gt i s with his | his
    · refine Or.inl ?_
      rcases h with ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂, h₃⟩
      · have := P.entry_add_sub_le hi h₁
        exact ⟨ν.up_left_mem hi le_rfl h₁, his, by omega⟩
      · have := P.entry_add_sub_le (show i ≤ s' by omega) h₁
        exact ⟨ν.up_left_mem (by omega) le_rfl h₁, his, by omega⟩
    · refine Or.inr ?_
      rcases h with ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂, h₃⟩
      · have := Q.entry_add_sub_le (show s ≤ i' by omega) h₁
        exact ⟨ν.up_left_mem (by omega) le_rfl h₁, his.le, by omega⟩
      · have := Q.entry_add_sub_le hs h₁
        exact ⟨ν.up_left_mem hs le_rfl h₁, his.le, by omega⟩

/-- **The merge is a bijection** onto all plane partitions (§2.2). -/
theorem merge_bijective :
    Function.Bijective fun x : Σ ν : YoungDiagram, ReverseSSYT ν × ReverseSSYT ν =>
      merge x.1 x.2.1 x.2.2 := by
  sorry

/-- The diagonal entries of the merge are the row lengths of `ν` (§2.2). -/
theorem merge_apply_diag (ν : YoungDiagram) (P Q : ReverseSSYT ν) (i : ℕ) :
    merge ν P Q (i, i) = ν.rowLen i := by
  sorry

/-- The trace of the merge is the number of cells of `ν` (§2.2). -/
theorem trace_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) :
    (merge ν P Q).trace = ν.card := by
  sorry

/-- The size of the merge is `|P| + |Q| + |ν|` (§2.2). -/
theorem size_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) :
    (merge ν P Q).size = P.size + Q.size + ν.card := by
  sorry

/-- The merge has `Q(0, 0) + 1` rows (§2.2). -/
theorem numRows_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) (hν : ν ≠ ⊥) :
    (merge ν P Q).numRows = Q.entry 0 0 + 1 := by
  sorry

/-- The merge has `P(0, 0) + 1` columns (§2.2). -/
theorem numCols_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) (hν : ν ≠ ⊥) :
    (merge ν P Q).numCols = P.entry 0 0 + 1 := by
  sorry

/-- Transposing the merge exchanges the two tableaux (§2.2). -/
theorem transpose_merge (ν : YoungDiagram) (P Q : ReverseSSYT ν) :
    (merge ν P Q).transpose = merge ν Q P := by
  sorry

open PlanePartition in
/-- **The matrix encoding** behind the trace generating function (§2.3). -/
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

/-- **The trace generating function** (EC2 Theorem 7.20.1), denominators cleared (§2.3). -/
theorem traceSizeSeries_mul_prod (R : Type*) [CommRing R] (r c : ℕ) :
    traceSizeSeries R r c *
        ∏ i ∈ range r, ∏ j ∈ range c,
          (1 - PowerSeries.C (Polynomial.X : R[X]) * PowerSeries.X ^ (i + j + 1)) = 1 := by
  sorry

/-- **At most `r` rows** (EC2 Corollary 7.20.2) (§2.3), truncated at degree `N`. -/
theorem trunc_sizeSeries_rows_mul_prod (R : Type*) [CommRing R] (r N : ℕ) :
    PowerSeries.trunc (N + 1)
        (PowerSeries.mk (fun n => (Nat.card {π : PlanePartition //
            π.numRows ≤ r ∧ π.size = n} : R)) *
          ∏ i ∈ range N, (1 - PowerSeries.X ^ (i + 1)) ^ min (i + 1) r) = 1 := by
  sorry

/-- **MacMahon's generating function** (EC2 Corollary 7.20.3) (§2.3), truncated at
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

/-- **Symmetric plane partitions** (EC2 Theorem 7.20.4), denominators cleared (§2.4). -/
theorem symmTraceSizeSeries_mul_prod (R : Type*) [CommRing R] (r : ℕ) :
    symmTraceSizeSeries R r *
        (∏ i ∈ range r, (1 - PowerSeries.C (Polynomial.X : R[X]) * PowerSeries.X ^ (2 * i + 1))) *
        ∏ i ∈ range r, ∏ j ∈ Ioo i r,
          (1 - PowerSeries.C ((Polynomial.X : R[X]) ^ 2) * PowerSeries.X ^ (2 * (i + j + 1))) =
      1 := by
  sorry

/-- **All symmetric plane partitions** (EC2 Corollary 7.20.5) (§2.4), truncated at degree `N`. -/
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

/-- **Finiteness of each size** (§3.1). -/
theorem finite_size_eq (n : ℕ) : Finite {π : ReversePlanePartition μ // π.size = n} := by
  sorry

/-- Adding one on every cell (§3.1). -/
def shiftEquiv : ReversePlanePartition μ ≃ {π : ReversePlanePartition μ // π.IsPositive} where
  toFun π :=
    ⟨{ entry := fun i j => if (i, j) ∈ μ then π.entry i j + 1 else 0
       row_weak' := fun hj h => by
         rw [ite_eq_left h, ite_eq_left (μ.up_left_mem le_rfl hj.le h)]
         exact Nat.succ_le_succ (π.row_weak' hj h)
       col_weak' := fun hi h => by
         rw [ite_eq_left h, ite_eq_left (μ.up_left_mem hi.le le_rfl h)]
         exact Nat.succ_le_succ (π.col_weak' hi h)
       zeros' := fun h => ite_eq_right h }, fun c hc => by
         change 0 < if (c.1, c.2) ∈ μ then π.entry c.1 c.2 + 1 else 0
         rw [ite_eq_left hc]
         exact Nat.succ_pos _⟩
  invFun π :=
    { entry := fun i j => π.1.entry i j - 1
      row_weak' := fun hj h => Nat.sub_le_sub_right (π.1.row_weak' hj h) 1
      col_weak' := fun hi h => Nat.sub_le_sub_right (π.1.col_weak' hi h) 1
      zeros' := fun h => by rw [π.1.zeros' h] }
  left_inv π := by
    obtain ⟨f, h₁, h₂, h₃⟩ := π
    simp only [ReversePlanePartition.mk.injEq]
    funext i j
    by_cases h : (i, j) ∈ μ
    · rw [ite_eq_left h, Nat.add_sub_cancel]
    · rw [ite_eq_right h, h₃ h]
  right_inv π := by
    obtain ⟨⟨f, h₁, h₂, h₃⟩, hpos⟩ := π
    refine Subtype.ext ?_
    simp only [ReversePlanePartition.mk.injEq]
    funext i j
    by_cases h : (i, j) ∈ μ
    · have : 0 < f i j := hpos (i, j) h
      rw [ite_eq_left h]
      omega
    · rw [ite_eq_right h, h₃ h]

/-- The shift adds `|μ|` to the size (§3.1). -/
theorem size_shiftEquiv (π : ReversePlanePartition μ) :
    (shiftEquiv π).1.size = π.size + μ.card := by
  sorry

private theorem ssyt_add_sub_le (T : SemistandardYoungTableau μ) {i₁ i₂ j : ℕ} (hi : i₁ ≤ i₂)
    (h : (i₂, j) ∈ μ) : T i₁ j + (i₂ - i₁) ≤ T i₂ j :=
  add_sub_le_of_gt (F := fun i => T i j)
    (fun k hk => T.col_strict k.lt_succ_self (μ.up_left_mem hk le_rfl h)) hi le_rfl

/-- **Semistandard tableaux are reverse plane partitions** (§3.1): subtract the row index. -/
def ssytEquiv (μ : YoungDiagram) : SemistandardYoungTableau μ ≃ ReversePlanePartition μ where
  toFun T :=
    { entry := fun i j => T i j - i
      row_weak' := fun hj h => Nat.sub_le_sub_right (T.row_weak hj h) _
      col_weak' := fun {i₁ i₂ j} hi h => by
        have := ssyt_add_sub_le T hi.le h
        omega
      zeros' := fun h => by rw [T.zeros h, Nat.zero_sub] }
  invFun π :=
    { entry := fun i j => if (i, j) ∈ μ then π.entry i j + i else 0
      row_weak' := fun hj h => by
        rw [ite_eq_left h, ite_eq_left (μ.up_left_mem le_rfl hj.le h)]
        exact Nat.add_le_add_right (π.row_weak' hj h) _
      col_strict' := fun hi h => by
        rw [ite_eq_left h, ite_eq_left (μ.up_left_mem hi.le le_rfl h)]
        exact Nat.add_lt_add_of_le_of_lt (π.col_weak' hi h) hi
      zeros' := fun h => ite_eq_right h }
  left_inv T := by
    refine SemistandardYoungTableau.ext fun i j => ?_
    change (if (i, j) ∈ μ then T i j - i + i else 0) = T i j
    by_cases h : (i, j) ∈ μ
    · have := ssyt_add_sub_le T (Nat.zero_le i) h
      rw [ite_eq_left h]
      omega
    · rw [ite_eq_right h, T.zeros h]
  right_inv π := by
    obtain ⟨f, h₁, h₂, h₃⟩ := π
    simp only [ReversePlanePartition.mk.injEq]
    funext i j
    change (if (i, j) ∈ μ then f i j + i else 0) - i = f i j
    by_cases h : (i, j) ∈ μ
    · rw [ite_eq_left h, Nat.add_sub_cancel]
    · rw [ite_eq_right h, h₃ h, Nat.zero_sub]

/-- Subtracting the row index lowers the size by `n(μ)` (§3.1). -/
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

/-- **The Hillman–Grassl map is a bijection** (§3.2). -/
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

/-- **The inverse construction** (§3.2), as a filling: insert the cells of `μ` with multiplicities
`a` into the zero filling. -/
def hillmanGrasslInv (a : μ.cells → ℕ) : ℕ → ℕ → ℕ :=
  (hgInsertionOrder a).foldl (hgInsert μ) fun _ _ => 0

/-- The inverse construction undoes the Hillman–Grassl map (§3.2). -/
theorem hillmanGrasslInv_hillmanGrassl (π : ReversePlanePartition μ) :
    hillmanGrasslInv (hillmanGrassl π) = π.entry := by
  sorry

/-- The inverse construction yields a reverse plane partition, whose image is `a` (§3.2). -/
theorem exists_entry_eq_hillmanGrasslInv (a : μ.cells → ℕ) :
    ∃ π : ReversePlanePartition μ, π.entry = hillmanGrasslInv a ∧ hillmanGrassl π = a := by
  sorry

end ReversePlanePartition

/-! ### 3.3 Hook generating functions -/

open ReversePlanePartition in
/-- **The hook generating function** (EC2 Theorem 7.22.1), denominators cleared (§3.3). -/
theorem rppSeries_mul_prod_hookLength (R : Type*) [CommRing R] (μ : YoungDiagram) :
    PowerSeries.mk (fun n => (Nat.card {π : ReversePlanePartition μ // π.size = n} : R)) *
        ∏ c ∈ μ.cells, (1 - PowerSeries.X ^ μ.hookLength c) = 1 := by
  sorry

open ReversePlanePartition in
/-- **The hook generating function**, positive entries (§3.3). -/
theorem positiveRppSeries_mul_prod_hookLength (R : Type*) [CommRing R] (μ : YoungDiagram) :
    PowerSeries.mk (fun n => (Nat.card {π : ReversePlanePartition μ //
          π.IsPositive ∧ π.size = n} : R)) *
        ∏ c ∈ μ.cells, (1 - PowerSeries.X ^ μ.hookLength c) = PowerSeries.X ^ μ.card := by
  sorry

end TauCetiRoadmap.PlanePartitions
