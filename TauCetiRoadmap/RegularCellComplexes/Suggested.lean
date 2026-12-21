module

public import Mathlib
public import TauCeti.AlgebraicTopology.SimplicialComplex.OrderComplex
public import TauCeti.AlgebraicTopology.SimplicialComplex.Pure
public import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Basic
public import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.CWComplex.Basic
public import TauCeti.AlgebraicTopology.SimplicialComplex.CombinatorialManifold.Basic
public import TauCeti.Topology.PL.Map

/-!
# Finite regular cell complexes and shellability: target signatures

The roadmap is `README.md`; this file is not the roadmap. It suggests forms for the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need; every definition has a real body. It is not exhaustive: the README's
remaining targets, API lists and most Checks are not restated, and discharging these statements
does not finish the roadmap.

CW complexes are Mathlib's classical `Topology.CWComplex C` for `C : Set X`. Cells of all
dimensions form `Cells C`, preordered by inclusion of closed cells; this preorder is antisymmetric
for every CW complex (§1.2), and regularity is used only for the statement that a cover raises the
dimension by one. Order complexes are Tau Ceti's `TauCeti.AbstractSimplicialComplex.orderComplex`,
realized by `AbstractSimplicialComplex.Realization`, whose points are finitely supported
barycentric weights; the support of a point is the chain of its nonzero weights. The sphere of
dimension `d - 1` is the unit sphere of `EuclideanSpace ℝ (Fin d)`, empty for `d = 0`.

Thinness follows Björner: for a finite poset `P`, the augmented poset `P̂` is
`WithBot (WithTop P)`, and `P̂` is thin when every interval of rank two has four elements. The
intervals with an endpoint `⊥` or `⊤` count. The unaugmented form of Dorn–Douglas (*Framed
combinatorial topology*, Terminology 3.3.22), internal diamonds only, is `IsThinInterior`; it is
strictly weaker (the two-element chain satisfies it, while its augmentation is not thin), and the
form used by `isCombinatorialSphere_orderComplex_of_isThinInterior` adds both end-rank conditions.

Every headline theorem of the README is statable at the pins and is stated here. The README's
intermediate targets (the link and join closure of shellability, the ball step) are not restated.
-/

@[expose] public section

noncomputable section

open Set Metric Topology

namespace TauCetiRoadmap.RegularCellComplexes

open TauCeti.AbstractSimplicialComplex (orderComplex)
open AbstractSimplicialComplex (Realization)
open PreAbstractSimplicialComplex (IsPure IsCombinatorialSphere)

/-! ## Layer 1: regular cells and incidence -/

section CW

variable {X : Type*} [TopologicalSpace X]

/-- 1.1 A classical CW complex is **regular** when every characteristic map is injective on the
closed unit ball. -/
def IsRegular (C : Set X) [CWComplex C] : Prop :=
  ∀ (n : ℕ) (i : RelCWComplex.cell C n),
    InjOn (RelCWComplex.map (C := C) n i) (closedBall 0 1)

/-- 1.1 For a regular CW complex in a Hausdorff space, each closed cell is homeomorphic to the
closed ball and its frontier to the sphere of one dimension less. -/
theorem IsRegular.nonempty_homeomorph_closedCell [T2Space X] {C : Set X} [CWComplex C]
    (hC : IsRegular C) (n : ℕ) (i : RelCWComplex.cell C n) :
    Nonempty (RelCWComplex.closedCell (C := C) n i ≃ₜ closedBall (0 : Fin n → ℝ) 1) ∧
      Nonempty (RelCWComplex.cellFrontier (C := C) n i ≃ₜ sphere (0 : Fin n → ℝ) 1) := by
  sorry

/-- 1.1 Normality (Lundell–Weingram): every closed cell of a regular CW complex in a Hausdorff
space is the underlying set of a subcomplex. -/
theorem IsRegular.exists_subcomplex_eq_closedCell [T2Space X] {C : Set X} [CWComplex C]
    (hC : IsRegular C) (n : ℕ) (i : RelCWComplex.cell C n) :
    ∃ E : RelCWComplex.Subcomplex C, (E : Set X) = RelCWComplex.closedCell (C := C) n i := by
  sorry

/-- 1.2 The cells of `C` in all dimensions. -/
def Cells (C : Set X) [CWComplex C] : Type _ :=
  Σ n : ℕ, RelCWComplex.cell C n

/-- 1.2 The face preorder: `c ≤ d` when the closed cell of `c` lies in that of `d`. -/
instance (C : Set X) [CWComplex C] : Preorder (Cells C) :=
  Preorder.lift fun c : Cells C => RelCWComplex.closedCell (C := C) c.1 c.2

/-- 1.2 For every CW complex the face preorder is antisymmetric: two cells with the same closed
cell are equal. -/
theorem Cells.le_antisymm {C : Set X} [CWComplex C] {c d : Cells C} (hcd : c ≤ d) (hdc : d ≤ c) :
    c = d := by
  sorry

/-- 1.2 For every CW complex a strict face has strictly smaller dimension. -/
theorem Cells.dim_lt_of_lt {C : Set X} [CWComplex C] {c d : Cells C} (hcd : c < d) :
    c.1 < d.1 := by
  sorry

/-- 1.2 In a regular CW complex in a Hausdorff space a cover in the face order raises the dimension
by exactly one. -/
theorem IsRegular.dim_eq_add_one_of_covBy [T2Space X] {C : Set X} [CWComplex C] (hC : IsRegular C)
    {c d : Cells C} (hcd : c ⋖ d) : d.1 = c.1 + 1 := by
  sorry

/-! ## Layer 2: reconstruction and recognition -/

/-- 2.1 Reconstruction: for a finite regular CW complex `C` in a Hausdorff space, the realization
of the order complex of its face poset is homeomorphic to `C`, carrying the points supported below
`c` onto the closed cell of `c`, the points supported strictly below `c` onto its frontier, and the
points whose support has greatest element `c` onto its open cell. -/
theorem IsRegular.exists_homeomorph_realization_orderComplex [T2Space X] {C : Set X}
    [CWComplex C] [RelCWComplex.Finite C] (hC : IsRegular C) :
    ∃ h : Realization (orderComplex (Cells C)) ≃ₜ C, ∀ c : Cells C,
      Subtype.val '' (h '' {x | ∀ p ∈ x.val.support, p ≤ c}) =
          RelCWComplex.closedCell (C := C) c.1 c.2 ∧
        Subtype.val '' (h '' {x | ∀ p ∈ x.val.support, p < c}) =
          RelCWComplex.cellFrontier (C := C) c.1 c.2 ∧
        Subtype.val '' (h '' {x | c ∈ x.val.support ∧ ∀ p ∈ x.val.support, p ≤ c}) =
          RelCWComplex.openCell (C := C) c.1 c.2 := by
  sorry

/-- 2.1 Two finite regular CW complexes in Hausdorff spaces with isomorphic face posets are
homeomorphic by a homeomorphism carrying each closed cell onto the corresponding closed cell. -/
theorem IsRegular.exists_homeomorph_of_orderIso {Y : Type*} [TopologicalSpace Y] [T2Space X]
    [T2Space Y] {C : Set X} {D : Set Y} [CWComplex C] [CWComplex D] [RelCWComplex.Finite C]
    [RelCWComplex.Finite D] (hC : IsRegular C) (hD : IsRegular D) (e : Cells C ≃o Cells D) :
    ∃ h : C ≃ₜ D, ∀ c : Cells C,
      Subtype.val '' (h '' (Subtype.val ⁻¹' RelCWComplex.closedCell (C := C) c.1 c.2)) =
        RelCWComplex.closedCell (C := D) (e c).1 (e c).2 := by
  sorry

end CW

/-- 2.2 Recognition (Björner, Prop. 3.1): a finite poset is the face poset of a finite regular CW
complex in a Hausdorff space exactly when the order complex of every strict lower interval
realizes to a sphere, the empty interval being the sphere of dimension `-1`. -/
theorem nonempty_orderIso_cells_iff (P : Type) [PartialOrder P] [Finite P] :
    (∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C),
        RelCWComplex.Finite C ∧ IsRegular C ∧ Nonempty (Cells C ≃o P)) ↔
      ∀ x : P, ∃ d : ℕ, Nonempty
        (Realization (orderComplex ↥(Iio x)) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin d)) 1) := by
  sorry

/-- 2.2 Recognition, PL form: if the order complex of every strict lower interval of a finite
poset `P` is a combinatorial sphere (for a minimal element it is void), then the realization
`|Δ(P)|` carries a regular CW structure whose characteristic maps are piecewise linear on the closed
ball, read in the barycentric coordinates of `|Δ(P)|`, and whose closed cells are the subpolyhedra
`|Δ(P_≤x)|`, so that its face poset is `P`. The inverse of each characteristic map on its closed
cell is then piecewise linear too, since the map is injective on the compact ball (the compact
comparison and the inverse criterion of GeometricTopology §1.6). -/
theorem exists_isRegular_isPLOn_of_isCombinatorialSphere (P : Type) [PartialOrder P] [Finite P]
    [DecidableEq P]
    (h : ∀ x : P, IsMin x ∨ ∃ d : ℕ, IsCombinatorialSphere (orderComplex ↥(Iio x)).1 d) :
    ∃ cw : CWComplex (univ : Set (Realization (orderComplex P))),
      @IsRegular _ _ univ cw ∧
      (∀ (n : ℕ) (i : @CWComplex.cell _ _ univ cw n),
        TauCeti.IsPLOn (fun v : Fin n → ℝ => ⇑(@CWComplex.map _ _ univ cw n i v).val)
          (closedBall 0 1)) ∧
      ∃ e : @Cells _ _ univ cw ≃o P, ∀ c : @Cells _ _ univ cw,
        @CWComplex.map _ _ univ cw c.1 c.2 '' closedBall 0 1 =
          {x | ∀ p ∈ x.val.support, p ≤ e c} := by
  sorry

/-! ## Layer 3: shellings -/

section Shelling

variable {ι : Type*} [DecidableEq ι]

/-- 3.1 A **shelling** of a complex pure of dimension `d`: an injective enumeration of its facets
(faces with `d + 1` vertices, which contain every face) such that each facet meets the union of the
earlier ones in a union of its own ridges. -/
def IsShelling (K : PreAbstractSimplicialComplex ι) (d : ℕ) {t : ℕ} (F : Fin t → Finset ι) :
    Prop :=
  Function.Injective F ∧ (∀ j, F j ∈ K ∧ (F j).card = d + 1) ∧ (∀ σ ∈ K, ∃ j, σ ⊆ F j) ∧
    ∀ i j, i < j → ∃ k < j, F i ∩ F j ⊆ F k ∩ F j ∧ (F k ∩ F j).card = d

/-- 3.1 A complex is **shellable** in dimension `d` when it has a shelling. -/
def IsShellable (K : PreAbstractSimplicialComplex ι) (d : ℕ) : Prop :=
  ∃ (t : ℕ) (F : Fin t → Finset ι), IsShelling K d F

/-- 3.1 The ridge condition of a `d`-pseudomanifold, and only that condition (purity and strong
connectivity are not part of it): every ridge, a face with `d` vertices or, when `d = 0`, the empty
face, lies in exactly two facets. -/
def IsPseudomanifoldOfDim (K : PreAbstractSimplicialComplex ι) (d : ℕ) : Prop :=
  ∀ ρ : Finset ι, (ρ = ∅ ∨ ρ ∈ K) → ρ.card = d →
    Nat.card {τ : Finset ι // τ ∈ K ∧ ρ ⊆ τ ∧ τ.card = d + 1} = 2

/-- 3.2 Danaraj–Klee: a nonempty shellable complex of dimension `d` in which every ridge lies in
exactly two facets is a combinatorial `d`-sphere. -/
theorem isCombinatorialSphere_of_isShellable (K : PreAbstractSimplicialComplex ι) (d : ℕ)
    (hne : ∃ σ, σ ∈ K) (hsh : IsShellable K d) (hpm : IsPseudomanifoldOfDim K d) :
    IsCombinatorialSphere K d := by
  sorry

end Shelling

section Thin

/-- 3.1 Björner's thinness: every interval `[x, z]` containing a chain `x ⋖ y ⋖ z` of covers (in a
graded poset, every interval of rank two) has exactly four elements. Applied to the augmented poset
`WithBot (WithTop P)`, the intervals with an endpoint `⊥` or `⊤` count. -/
def IsThin (Q : Type*) [PartialOrder Q] : Prop :=
  ∀ x z : Q, (∃ y, x ⋖ y ∧ y ⋖ z) → Nat.card (Icc x z) = 4

/-- 3.1 Internal diamonds only: the rank-two intervals of `P` itself have four elements. This is
the unaugmented condition of Dorn–Douglas, *Framed combinatorial topology*, Terminology 3.3.22, used
in their Proposition 3.3.19; it says nothing at the end ranks. -/
def IsThinInterior (P : Type*) [PartialOrder P] : Prop :=
  ∀ x z : P, (∃ y, x ⋖ y ∧ y ⋖ z) → Nat.card (Icc x z) = 4

variable (P : Type) [PartialOrder P] [Fintype P] [DecidableEq P]

/-- 3.1 For a nonempty finite poset whose order complex is pure of dimension `d`, thinness of the
augmented poset is the pseudomanifold condition on the order complex. -/
theorem isThin_withBot_withTop_iff [Nonempty P] (d : ℕ) (hpure : IsPure (orderComplex P).1 d) :
    IsThin (WithBot (WithTop P)) ↔ IsPseudomanifoldOfDim (orderComplex P).1 d := by
  sorry

/-- 3.1 In positive dimension, thinness of the augmented poset is internal diamonds together with
both end-rank conditions: every element of rank one covers exactly two minimal elements, and every
element of corank one is covered by exactly two maximal elements. In dimension `0` it says instead
that `P` has exactly two elements. -/
theorem isThin_withBot_withTop_iff_isThinInterior [Nonempty P] (d : ℕ)
    (hpure : IsPure (orderComplex P).1 d) (hd : 1 ≤ d) :
    IsThin (WithBot (WithTop P)) ↔ IsThinInterior P ∧
      (∀ y : P, ¬ IsMin y → (∀ x < y, IsMin x) → Nat.card (Iio y) = 2) ∧
      (∀ x : P, ¬ IsMax x → (∀ z, x < z → IsMax z) → Nat.card (Ioi x) = 2) := by
  sorry

/-- 3.2 Björner, Prop. 4.5: if the augmented poset is thin and the order complex is shellable,
the order complex is a combinatorial sphere, so is the order complex of every strict lower interval
of a non-minimal element, and `P` is the face poset of a finite regular CW complex. -/
theorem isCombinatorialSphere_orderComplex [Nonempty P] (d : ℕ)
    (hthin : IsThin (WithBot (WithTop P)))
    (hsh : IsShellable (orderComplex P).1 d) :
    IsCombinatorialSphere (orderComplex P).1 d ∧
      (∀ x : P, IsMin x ∨ ∃ e : ℕ, IsCombinatorialSphere (orderComplex ↥(Iio x)).1 e) ∧
      ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C),
        RelCWComplex.Finite C ∧ IsRegular C ∧ Nonempty (Cells C ≃o P) := by
  sorry

/-- 3.2 The unaugmented form of Björner's proposition (Dorn–Douglas, Proposition 3.3.19, with the
end-rank conditions that their thinness omits), as a corollary: in positive dimension, internal
diamonds and both end-rank conditions with a shelling give a combinatorial sphere. -/
theorem isCombinatorialSphere_orderComplex_of_isThinInterior [Nonempty P] (d : ℕ)
    (hd : 1 ≤ d) (hint : IsThinInterior P)
    (hbot : ∀ y : P, ¬ IsMin y → (∀ x < y, IsMin x) → Nat.card (Iio y) = 2)
    (htop : ∀ x : P, ¬ IsMax x → (∀ z, x < z → IsMax z) → Nat.card (Ioi x) = 2)
    (hsh : IsShellable (orderComplex P).1 d) :
    IsCombinatorialSphere (orderComplex P).1 d := by
  sorry

end Thin

end TauCetiRoadmap.RegularCellComplexes
