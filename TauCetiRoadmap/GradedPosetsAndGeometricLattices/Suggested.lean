import Mathlib
import TauCeti.LinearAlgebra.Submodule.CardFinrank
import TauCeti.Order.Grade

/-!
# Graded posets, geometric lattices and distributive lattices: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each target with `sorry`: the construction
of a grading from covers, its uniqueness and the lengths of maximal chains (§1.1); the lattice of
partitions of a finite set, its isomorphism with equivalence relations, its covers, gradings and
intervals (§1.2); rank-generating functions with their product formula and values (§1.3); the
gradings of subspace and lower-set lattices (§1.4) and of products, sums, ordinal sums and duals
(§1.5); finite semilattices and the rank criteria for semimodularity and modularity (§2.1);
relative complements (§2.2); geometric lattices, the atomisticity and ranks of lattices of flats,
the representation of geometric lattices by simple matroids and the strict sign of the Möbius
function (§2.3); linear and affine matroids and their flats (§2.4); the flats of the complete
graphic matroid as set partitions (§2.5); finite lower sets, the representation of finitary
distributive lattices and Young's lattice (§3.1); order-preserving maps and linear extensions
counted by chains of lower sets (§3.2).

Definitions carry honest bodies, with every proof field proved. Where a structure's proof fields
would themselves be targets (the gradings of §§1.2 and 1.4, the order isomorphisms of §§1.2 and
3.1, the linear matroid of §2.4), the existence is stated as a theorem with the data pinned inside
it, and
later statements quantify over the structure: by the uniqueness of §1.1 any two gradings agree.
The join of `Finpartition s` is built from the order (the meet of the common upper bounds in a
finite meet-semilattice with a top element), with its proof fields proved. The constructions
`latticeOfSemilatticeInfOrderTop` (§2.1) and `Prod.gradeMinOrder` (§1.5) are complete as written.

Objects of another roadmap: `numChains` and `numMultichains` are the definitions of
EulerianPosetsAndCdIndex §1.1, written out here because the file imports Mathlib and Tau Ceti
modules only. The lattice of flats of a
matroid (MatroidKazhdanLusztigPolynomials §0.1) is not in the libraries at the pins; statements
about flats use the subtype `{F // M.IsFlat F}` with its inclusion order, which is the order of
that lattice. Linear extensions (§3.2) are written out as a subtype of `Fin n ≃ P`.
-/

noncomputable section

open Finset Polynomial IncidenceAlgebra

namespace TauCetiRoadmap.GradedPosetsAndGeometricLattices

/-! ## Chain counts of EulerianPosetsAndCdIndex §1.1 -/

section Chains

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]

/-- EulerianPosetsAndCdIndex §1.1: the number `c_k(a, b)` of chains of length `k`
from `a` to `b`, counted as sets. -/
def numChains (k : ℕ) (a b : P) : ℕ :=
  Nat.card {C : Finset P //
    IsChain (· ≤ ·) (C : Set P) ∧ a ∈ C ∧ b ∈ C ∧ C ⊆ Icc a b ∧ C.card = k + 1}

/-- EulerianPosetsAndCdIndex §1.1: the number of `m`-step multichains. -/
def numMultichains (m : ℕ) (a b : P) : ℕ :=
  Nat.card {f : Fin (m + 1) → P // Monotone f ∧ f 0 = a ∧ f (Fin.last m) = b}

end Chains

/-! ## Layer 1: graded posets -/

section Gradings

variable {P : Type*} [PartialOrder P]

/-- 1.1 A function raising by one along covers and vanishing on minimal elements is a grading,
in a poset whose principal ideals are finite. -/
theorem exists_gradeMinOrder_of_covBy [LocallyFiniteOrderBot P] (ρ : P → ℕ)
    (h0 : ∀ a, IsMin a → ρ a = 0) (hcov : ∀ a b, a ⋖ b → ρ b = ρ a + 1) :
    ∃ g : GradeMinOrder ℕ P, ∀ a, @grade ℕ P _ _ g.toGradeOrder a = ρ a := by
  sorry

/-- 1.1 The grade is the height: gradings are unique. -/
theorem grade_eq_height [LocallyFiniteOrderBot P] [GradeMinOrder ℕ P] (a : P) :
    (grade ℕ a : ℕ∞) = Order.height a := by
  sorry

/-- 1.1 Two gradings of a poset with finite principal ideals have the same grade function. -/
theorem grade_eq_grade [LocallyFiniteOrderBot P] (g g' : GradeMinOrder ℕ P) (a : P) :
    @grade ℕ P _ _ g.toGradeOrder a = @grade ℕ P _ _ g'.toGradeOrder a := by
  sorry

/-- 1.1 Every maximal chain of `[a, b]` has `ρ(b) - ρ(a) + 1` elements (no finiteness is
needed: the grade embeds a chain of `[a, b]` into `[ρ(a), ρ(b)]`). -/
theorem ncard_eq_of_isMaxChain_Icc [GradeOrder ℕ P] {a b : P} (hab : a ≤ b)
    {C : Set (Set.Icc a b)} (hC : IsMaxChain (· ≤ ·) C) :
    C.ncard = grade ℕ b - grade ℕ a + 1 := by
  sorry

/-- 1.1 `ℓ(a, b) = ρ(b) - ρ(a)`. -/
theorem krullDim_Icc_eq [GradeOrder ℕ P] {a b : P} (hab : a ≤ b) :
    Order.krullDim (Set.Icc a b) = ((grade ℕ b - grade ℕ a : ℕ) : WithBot ℕ∞) := by
  sorry

/-- 1.1 A finite poset has a grading exactly when, for every `t`, all maximal chains of the
principal ideal of `t` have the same number of elements. -/
theorem nonempty_gradeMinOrder_iff [Finite P] :
    Nonempty (GradeMinOrder ℕ P) ↔
      ∀ t : P, ∀ C D : Set (Set.Iic t), IsMaxChain (· ≤ ·) C → IsMaxChain (· ≤ ·) D →
        C.ncard = D.ncard := by
  sorry

/-- 1.1 A finite nonempty poset is graded of rank `n` (all maximal chains have `n + 1` elements)
exactly when it has a grading in which every maximal element has grade `n`. -/
theorem isGradedOfRank_iff [Finite P] [Nonempty P] (n : ℕ) :
    (∀ C : Set P, IsMaxChain (· ≤ ·) C → C.ncard = n + 1) ↔
      ∃ g : GradeMinOrder ℕ P, ∀ a, IsMax a → @grade ℕ P _ _ g.toGradeOrder a = n := by
  sorry

/-- 1.1 A finite chain with least element `a` and greatest element `b` is a maximal chain of
`[a, b]` exactly when consecutive elements are covers. -/
theorem isMaxChain_Icc_iff_covBy {a b : P} (C : Finset P) (hC : IsChain (· ≤ ·) (C : Set P))
    (ha : a ∈ C) (hb : b ∈ C) (hCab : ∀ x ∈ C, a ≤ x ∧ x ≤ b) :
    IsMaxChain (· ≤ ·) {x : Set.Icc a b | (x : P) ∈ C} ↔
      ∀ x ∈ C, ∀ y ∈ C, x < y → (∀ z ∈ C, ¬(x < z ∧ z < y)) → x ⋖ y := by
  sorry

/-- 1.1 In a finite bounded poset graded of rank `n`, the maximal chains are the chains of
length `n` from `⊥` to `⊤`, so `c_n(⊥, ⊤)` counts them. -/
theorem isMaxChain_iff_chain_length [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]
    [BoundedOrder P] [GradeMinOrder ℕ P] (C : Finset P) :
    IsMaxChain (· ≤ ·) (C : Set P) ↔
      IsChain (· ≤ ·) (C : Set P) ∧ ⊥ ∈ C ∧ ⊤ ∈ C ∧ C.card = grade ℕ (⊤ : P) + 1 := by
  sorry

end Gradings

section Partitions

variable {α : Type*} [DecidableEq α]

/-- 1.2 The relation "in the same part of `P`" on `s`. -/
def Finpartition.toSetoid {s : Finset α} (P : Finpartition s) : Setoid s :=
  Setoid.ker fun x : s => P.part (x : α)

/-- 1.2 The partition of `s` into the classes of an equivalence relation on `s`. -/
def Finpartition.ofSetoidOn {s : Finset α} (r : Setoid s) : Finpartition s := by
  classical
  exact Finpartition.ofSetSetoid
    (Setoid.ker fun a : α => if h : a ∈ s then some (Quotient.mk r ⟨a, h⟩) else none) s

open Classical in
/-- 1.2 The partitions of a finite set form a lattice, extending Mathlib's meet-semilattice:
`P ⊔ Q` is the meet of the finitely many common upper bounds of `P` and `Q`, which include `⊤`. -/
instance Finpartition.instLatticeFinset (s : Finset α) : Lattice (Finpartition s) :=
  { (inferInstance : SemilatticeInf (Finpartition s)) with
    sup := fun P Q => (Finset.univ.filter fun R => P ≤ R ∧ Q ≤ R).inf id
    le_sup_left := fun _ _ => Finset.le_inf fun _ hR => (Finset.mem_filter.1 hR).2.1
    le_sup_right := fun _ _ => Finset.le_inf fun _ hR => (Finset.mem_filter.1 hR).2.2
    sup_le := fun _ _ R hP hQ =>
      Finset.inf_le (f := id) (Finset.mem_filter.2 ⟨Finset.mem_univ R, hP, hQ⟩) }

/-- 1.2 The partitions of a finite set form a bounded lattice, with Mathlib's `⊥` and `⊤`. -/
instance Finpartition.instBoundedOrderFinset (s : Finset α) : BoundedOrder (Finpartition s) :=
  { (inferInstance : OrderTop (Finpartition s)), (inferInstance : OrderBot (Finpartition s)) with }

/-- 1.2 Two elements of `s` lie in one part of `P ⊔ Q` exactly when a finite sequence joins
them in which consecutive elements share a part of `P` or a part of `Q`. -/
theorem Finpartition.part_sup_eq_part_sup_iff {s : Finset α} (P Q : Finpartition s) {a b : α}
    (ha : a ∈ s) (hb : b ∈ s) :
    (P ⊔ Q).part a = (P ⊔ Q).part b ↔
      Relation.ReflTransGen (fun x y => P.part x = P.part y ∨ Q.part x = Q.part y) a b := by
  sorry

/-- 1.2 Partitions of `s` are equivalence relations on `s`, by the relation "in the same part". -/
theorem Finpartition.exists_orderIso_setoid (s : Finset α) :
    ∃ e : Finpartition s ≃o Setoid s,
      (∀ P, e P = Finpartition.toSetoid P) ∧ ∀ r, e.symm r = Finpartition.ofSetoidOn r := by
  sorry

/-- 1.2 The number of blocks is the number of classes of the relation. -/
theorem Finpartition.card_parts_eq_natCard_quotient (s : Finset α) (P : Finpartition s) :
    P.parts.card = Nat.card (Quotient (Finpartition.toSetoid P)) := by
  sorry

/-- 1.2 Covers in `Π_n` merge two parts. -/
theorem Finpartition.covBy_iff {s : Finset α} {P Q : Finpartition s} :
    P ⋖ Q ↔ ∃ B ∈ P.parts, ∃ C ∈ P.parts, B ≠ C ∧
      Q.parts = insert (B ∪ C) ((P.parts.erase B).erase C) := by
  sorry

/-- 1.2 The grading of `Π_n` by `n - #blocks`. -/
theorem Finpartition.exists_gradeMinOrder (s : Finset α) :
    ∃ g : GradeMinOrder ℕ (Finpartition s),
      ∀ P, @grade ℕ _ _ _ g.toGradeOrder P = s.card - P.parts.card := by
  sorry

/-- 1.2 The grading of the lattice of equivalence relations on a finite type. -/
theorem Setoid.exists_gradeMinOrder (β : Type*) [Finite β] :
    ∃ g : GradeMinOrder ℕ (Setoid β),
      ∀ r, @grade ℕ _ _ _ g.toGradeOrder r = Nat.card β - Nat.card (Quotient r) := by
  sorry

/-- 1.2 Upper intervals of `Π_n` are partition lattices of the set of parts: `Q ≥ P` goes to the
partition of the parts of `P` in which two parts are together when one part of `Q` contains both. -/
theorem Finpartition.exists_orderIso_Ici {s : Finset α} (P : Finpartition s) :
    ∃ e : Set.Ici P ≃o Finpartition (Finset.univ : Finset P.parts),
      ∀ Q, ∀ B C : P.parts, (e Q).part B = (e Q).part C ↔
        ∃ D ∈ Q.1.parts, (B : Finset α) ⊆ D ∧ (C : Finset α) ⊆ D := by
  sorry

/-- 1.2 Lower intervals of `Π_n` are products of partition lattices of the parts: `Q ≤ P` goes to
the family of its restrictions, the parts of `Q` inside each part `B` of `P`. -/
theorem Finpartition.exists_orderIso_Iic {s : Finset α} (P : Finpartition s) :
    ∃ e : Set.Iic P ≃o ((B : P.parts) → Finpartition (B : Finset α)),
      ∀ Q B, (e Q B).parts = {C ∈ Q.1.parts | C ⊆ (B : Finset α)} := by
  sorry

end Partitions

section RankGenFun

variable (R : Type*) [CommSemiring R]

/-- 1.3 The rank-generating function `Σ_t X^ρ(t)`. -/
def rankGenFun (P : Type*) [Preorder P] [Fintype P] [GradeOrder ℕ P] : R[X] :=
  ∑ a : P, X ^ grade ℕ a

/-- 1.3 The product formula (3.3), for Tau Ceti's `Prod.gradeOrder`. -/
theorem rankGenFun_prod (P Q : Type*) [PartialOrder P] [PartialOrder Q] [Fintype P] [Fintype Q]
    [GradeOrder ℕ P] [GradeOrder ℕ Q] :
    rankGenFun R (P × Q) = rankGenFun R P * rankGenFun R Q := by
  sorry

/-- 1.3 Invariance under order isomorphisms, for gradings with minimal grade zero. -/
theorem rankGenFun_congr {P Q : Type*} [PartialOrder P] [PartialOrder Q] [Fintype P] [Fintype Q]
    [GradeMinOrder ℕ P] [GradeMinOrder ℕ Q] (e : P ≃o Q) :
    rankGenFun R P = rankGenFun R Q := by
  sorry

/-- 1.3 The chain `Fin n`. -/
theorem rankGenFun_fin (n : ℕ) : rankGenFun R (Fin n) = ∑ i ∈ range n, X ^ i := by
  sorry

/-- 1.3 The boolean algebra: `(1 + X)^n`. -/
theorem rankGenFun_finset (n : ℕ) : rankGenFun R (Finset (Fin n)) = (1 + X) ^ n := by
  sorry

/-- 1.3 The partition lattice (3.35): `Σ_(k ≤ n) S(n, n - k) X^k`, for every grading (by §1.1
there is one) and every `n`. -/
theorem rankGenFun_finpartition (n : ℕ)
    (g : GradeMinOrder ℕ (Finpartition (Finset.univ : Finset (Fin n)))) :
    @rankGenFun R _ _ _ _ g.toGradeOrder =
      ∑ k ∈ range (n + 1), C (Nat.stirlingSecond n (n - k) : R) * X ^ k := by
  sorry

/-- 1.4 The subspace lattice of `F^n` over a finite field with `q` elements: `Σ_k [n k]_q X^k`,
for every grading. -/
theorem rankGenFun_submodule (F : Type*) [Field F] [Finite F] (n : ℕ)
    [Fintype (Submodule F (Fin n → F))] (g : GradeMinOrder ℕ (Submodule F (Fin n → F))) :
    @rankGenFun R _ _ _ _ g.toGradeOrder =
      ∑ k ∈ range (n + 1), C (TauCeti.gaussianBinomial (Nat.card F : R) n k) * X ^ k := by
  sorry

end RankGenFun

/-- 1.4 Subspaces of a finite-dimensional vector space are graded by dimension. -/
theorem Submodule.exists_gradeMinOrder_finrank (K V : Type*) [DivisionRing K] [AddCommGroup V]
    [Module K V] [FiniteDimensional K V] :
    ∃ g : GradeMinOrder ℕ (Submodule K V),
      ∀ W, @grade ℕ _ _ _ g.toGradeOrder W = Module.finrank K W := by
  sorry

/-- 1.4 Covers of lower sets add one minimal element of the complement. -/
theorem LowerSet.covBy_iff' {Q : Type*} [PartialOrder Q] [Finite Q] {I J : LowerSet Q} :
    I ⋖ J ↔ ∃ p, Minimal (· ∉ (I : Set Q)) p ∧ (J : Set Q) = insert p (I : Set Q) := by
  sorry

/-- 1.4 Every grading of the lower sets of a finite poset is the cardinality. -/
theorem LowerSet.grade_eq_ncard {Q : Type*} [PartialOrder Q] [Finite Q]
    (g : GradeMinOrder ℕ (LowerSet Q)) (I : LowerSet Q) :
    @grade ℕ _ _ _ g.toGradeOrder I = (I : Set Q).ncard := by
  sorry

/-- 1.5 The product of two gradings with minimal grade zero has minimal grade zero. -/
instance Prod.gradeMinOrder {P Q : Type*} [PartialOrder P] [PartialOrder Q] [GradeMinOrder ℕ P]
    [GradeMinOrder ℕ Q] : GradeMinOrder ℕ (P × Q) where
  toGradeOrder := _root_.Prod.gradeOrder
  isMin_grade := by
    intro x hx
    have h1 : IsMin x.1 := fun a ha => (hx (show (a, x.2) ≤ x from ⟨ha, le_rfl⟩)).1
    have h2 : IsMin x.2 := fun b hb => (hx (show (x.1, b) ≤ x from ⟨le_rfl, hb⟩)).2
    have e1 : grade ℕ x.1 = 0 := isMin_iff_eq_bot.1 (h1.grade ℕ)
    have e2 : grade ℕ x.2 = 0 := isMin_iff_eq_bot.1 (h2.grade ℕ)
    show IsMin (grade ℕ x.1 + grade ℕ x.2)
    rw [e1, e2]
    exact isMin_bot

/-- 1.5 The ordinal sum `P ⊕ₗ Q` of a finite nonempty poset graded of rank `m` and a graded
poset. -/
theorem Sum.Lex.exists_gradeMinOrder {P Q : Type*} [PartialOrder P] [PartialOrder Q] [Finite P]
    [Nonempty P] [GradeMinOrder ℕ P]
    [GradeMinOrder ℕ Q] (m : ℕ) (hm : ∀ p : P, IsMax p → grade ℕ p = m) :
    ∃ g : GradeMinOrder ℕ (P ⊕ₗ Q), (∀ p, @grade ℕ _ _ _ g.toGradeOrder (toLex (.inl p)) =
      grade ℕ p) ∧ ∀ q, @grade ℕ _ _ _ g.toGradeOrder (toLex (.inr q)) = m + 1 + grade ℕ q := by
  sorry

/-! ## Layer 2: finite lattices -/

section Lattices

variable {L : Type*} [Lattice L] [Finite L]

/-- 2.1 A finite meet-semilattice with a top element is a lattice; the join is the meet of the
common upper bounds. -/
abbrev latticeOfSemilatticeInfOrderTop (M : Type*) [SemilatticeInf M] [OrderTop M] [Fintype M]
    [DecidableRel (α := M) (· ≤ ·)] : Lattice M :=
  { (inferInstance : SemilatticeInf M) with
    sup := fun a b => (Finset.univ.filter fun c => a ≤ c ∧ b ≤ c).inf id
    le_sup_left := fun _ _ => Finset.le_inf fun _ hc => (Finset.mem_filter.1 hc).2.1
    le_sup_right := fun _ _ => Finset.le_inf fun _ hc => (Finset.mem_filter.1 hc).2.2
    sup_le := fun _ _ c ha hb =>
      Finset.inf_le (f := id) (Finset.mem_filter.2 ⟨Finset.mem_univ c, ha, hb⟩) }

/-- 2.1 A finite upper semimodular lattice is graded. -/
theorem nonempty_gradeMinOrder_of_isUpperModularLattice [IsUpperModularLattice L] :
    Nonempty (GradeMinOrder ℕ L) := by
  sorry

/-- 2.1 Prop. 3.3.2: upper semimodular exactly when the rank is submodular. -/
theorem isUpperModularLattice_iff_grade [GradeMinOrder ℕ L] :
    IsUpperModularLattice L ↔
      ∀ a b : L, grade ℕ (a ⊓ b) + grade ℕ (a ⊔ b) ≤ grade ℕ a + grade ℕ b := by
  sorry

/-- 2.1 Dually: lower semimodular exactly when the rank is supermodular. -/
theorem isLowerModularLattice_iff_grade [GradeMinOrder ℕ L] :
    IsLowerModularLattice L ↔
      ∀ a b : L, grade ℕ a + grade ℕ b ≤ grade ℕ (a ⊓ b) + grade ℕ (a ⊔ b) := by
  sorry

/-- 2.1 (3.6): modular exactly when the rank is modular. -/
theorem isModularLattice_iff_grade [GradeMinOrder ℕ L] :
    IsModularLattice L ↔
      ∀ a b : L, grade ℕ (a ⊓ b) + grade ℕ (a ⊔ b) = grade ℕ a + grade ℕ b := by
  sorry

/-- 2.2 Prop. 3.3.3: a finite upper semimodular lattice is relatively complemented exactly when
it is atomistic. -/
theorem relativelyComplemented_iff_isAtomistic [OrderBot L] [IsUpperModularLattice L] :
    (∀ a x b : L, a ≤ x → x ≤ b → ∃ y, a ≤ y ∧ y ≤ b ∧ x ⊓ y = a ∧ x ⊔ y = b) ↔
      IsAtomistic L := by
  sorry

/-- 2.3 Intervals of a geometric lattice are atomistic. -/
theorem isAtomistic_Icc [OrderBot L] [IsAtomistic L] [IsUpperModularLattice L] {a b : L}
    [Fact (a ≤ b)] : IsAtomistic (Set.Icc a b) := by
  sorry

/-- 2.3 Intervals of an upper semimodular lattice are upper semimodular. -/
theorem isUpperModularLattice_Icc [IsUpperModularLattice L] {a b : L} :
    IsUpperModularLattice (Set.Icc a b) := by
  sorry

/-- 2.3 Rota's theorem for geometric lattices: `(-1)^(ρ(t) - ρ(s)) μ(s, t) > 0`. -/
theorem mu_sign_pos [OrderBot L] [IsAtomistic L] [IsUpperModularLattice L] [GradeMinOrder ℕ L]
    [LocallyFiniteOrder L] [DecidableEq L] {s t : L} (h : s ≤ t) :
    0 < (-1 : ℤ) ^ (grade ℕ t - grade ℕ s) * mu ℤ s t := by
  sorry

/-- 2.3 A finite geometric lattice is the lattice of flats of a simple matroid on its atoms,
`x` going to the atoms below it, with matroid rank the height. -/
theorem exists_simple_matroid_orderIso [OrderBot L] [IsAtomistic L] [IsUpperModularLattice L] :
    ∃ M : Matroid {a : L // IsAtom a}, M.E = Set.univ ∧ M.IsFlat ∅ ∧ (∀ a, M.IsFlat {a}) ∧
      ∃ e : L ≃o {F // M.IsFlat F}, ∀ x, (e x).1 = {a : {a : L // IsAtom a} | (a : L) ≤ x} ∧
        M.eRk (e x).1 = Order.height x := by
  sorry

end Lattices

/-- 2.3 Every flat of a finite matroid is the least upper bound, among flats, of the flats of
rank one below it: the lattice of flats is atomistic. -/
theorem isLUB_rankOne_flats {α : Type*} (M : Matroid α) [M.Finite] (F : {F // M.IsFlat F}) :
    IsLUB {G : {F // M.IsFlat F} | G ≤ F ∧ M.eRk G.1 = 1} F := by
  sorry

/-- 2.3 The rank of a flat of a finite matroid is its height in the poset of flats. -/
theorem eRk_eq_height {α : Type*} (M : Matroid α) [M.Finite] (F : {F // M.IsFlat F}) :
    M.eRk F.1 = Order.height F := by
  sorry

/-- 2.3 The partition lattice is atomistic. -/
theorem Finpartition.isAtomistic {α : Type*} [DecidableEq α] (s : Finset α) :
    IsAtomistic (Finpartition s) := by
  sorry

/-- 2.3 The partition lattice is upper semimodular. -/
theorem Finpartition.isUpperModularLattice {α : Type*} [DecidableEq α] (s : Finset α) :
    IsUpperModularLattice (Finpartition s) := by
  sorry

section LinearMatroid

variable (K : Type*) {V ι : Type*} [DivisionRing K] [AddCommGroup V] [Module K V]

/-- 2.4 `M` is the linear matroid of the family `v`: ground set everything, independent sets the
linearly independent subfamilies. -/
def IsLinearMatroid (M : Matroid ι) (v : ι → V) : Prop :=
  M.E = Set.univ ∧ ∀ I : Set ι, M.Indep I ↔ LinearIndependent K (fun i : I => v i)

/-- 2.4 Every finite family of vectors has a linear matroid (unique, a matroid being determined
by its ground set and independent sets). -/
theorem exists_isLinearMatroid [Finite ι] (v : ι → V) : ∃ M : Matroid ι, IsLinearMatroid K M v := by
  sorry

/-- 2.4 The rank of a set is the dimension of the span of its vectors. -/
theorem IsLinearMatroid.eRk_eq [Finite ι] {M : Matroid ι} {v : ι → V} (hM : IsLinearMatroid K M v)
    (A : Set ι) : M.eRk A = Module.finrank K (Submodule.span K (v '' A)) := by
  sorry

/-- 2.4 The flats of the linear matroid are the preimages of subspaces. -/
theorem IsLinearMatroid.isFlat_iff [Finite ι] {M : Matroid ι} {v : ι → V}
    (hM : IsLinearMatroid K M v) (F : Set ι) :
    M.IsFlat F ↔ ∃ W : Submodule K V, F = v ⁻¹' (W : Set V) := by
  sorry

/-- 2.4 The affine matroid: the linear matroid of `i ↦ (v i, 1)`; its flats are the preimages of
affine subspaces, `⊥` included. -/
theorem IsLinearMatroid.isFlat_affine_iff [Finite ι] {M : Matroid ι} {v : ι → V}
    (hM : IsLinearMatroid K M (fun i => (v i, (1 : K)))) (F : Set ι) :
    M.IsFlat F ↔ ∃ W : AffineSubspace K V, F = v ⁻¹' (W : Set V) := by
  sorry

end LinearMatroid

section CompleteGraph

variable (K : Type*) [Field K] (α : Type*) [Fintype α] [LinearOrder α]

/-- 2.5 The vectors `e_i - e_j`, `i < j`, of the complete graph on `α`. -/
def completeGraphVector : {p : α × α // p.1 < p.2} → (α → K) :=
  fun p => Pi.single p.1.1 1 - Pi.single p.1.2 1

/-- 2.5 The flats of the complete graphic matroid are the set partitions: a partition goes to
the edges inside its blocks, finer partitions lie below coarser ones, and the rank of the flat is
`n - #blocks`. -/
theorem exists_orderIso_finpartition_flats {M : Matroid {p : α × α // p.1 < p.2}}
    (hM : IsLinearMatroid K M (completeGraphVector K α)) :
    ∃ e : Finpartition (Finset.univ : Finset α) ≃o {F // M.IsFlat F},
      ∀ π, (∀ p : {p : α × α // p.1 < p.2}, p ∈ (e π).1 ↔ π.part p.1.1 = π.part p.1.2) ∧
        M.eRk (e π).1 = (Fintype.card α - π.parts.card : ℕ) := by
  sorry

end CompleteGraph

/-! ## Layer 3: distributive lattices -/

/-- 3.1 The finite lower sets `J_f(P)`, a sublattice of the lower sets. -/
def finiteLowerSets (P : Type*) [Preorder P] : Sublattice (LowerSet P) where
  carrier := {I | (I : Set P).Finite}
  supClosed' := fun I hI J hJ => by
    simp only [Set.mem_ofPred_eq, LowerSet.coe_sup]
    exact Set.Finite.union hI hJ
  infClosed' := fun I hI J _ => by
    simp only [Set.mem_ofPred_eq, LowerSet.coe_inf]
    exact Set.Finite.inter_of_left hI _

/-- 3.1 `J_f(P)` has finite principal ideals, for every poset `P`. -/
theorem finiteLowerSets.finite_Iic (P : Type*) [Preorder P] (I : finiteLowerSets P) :
    (Set.Iic I).Finite := by
  sorry

/-- 3.1 Prop. 3.4.3, first half: if every principal ideal of `P` is finite, `P` is the poset of
join-irreducibles of `J_f(P)`, by `p ↦ Iic p`. -/
theorem exists_orderIso_supIrred_finiteLowerSets (P : Type*) [PartialOrder P]
    (hP : ∀ p : P, (Set.Iic p).Finite) :
    ∃ e : P ≃o {I : finiteLowerSets P // SupIrred I},
      ∀ p, ((e p).1 : LowerSet P) = LowerSet.Iic p := by
  sorry

/-- 3.1 Prop. 3.4.3, second half: a distributive lattice with a bottom element and finite
principal ideals has join-irreducibles with finite principal ideals, and is `J_f` of them, by
`x ↦ {a | a ≤ x}`. -/
theorem exists_orderIso_finiteLowerSets (L : Type*) [DistribLattice L] [OrderBot L]
    (hL : ∀ x : L, (Set.Iic x).Finite) :
    (∀ p : {a : L // SupIrred a}, (Set.Iic p).Finite) ∧
      ∃ e : L ≃o finiteLowerSets {a : L // SupIrred a},
        ∀ x, ((e x : LowerSet {a : L // SupIrred a}) : Set {a : L // SupIrred a}) =
          {a : {a : L // SupIrred a} | (a : L) ≤ x} := by
  sorry

/-- 3.1 Young's lattice is `J_f(ℕ × ℕ)`, a diagram going to its set of cells. -/
theorem exists_orderIso_youngDiagram :
    ∃ e : YoungDiagram ≃o finiteLowerSets (ℕ × ℕ),
      ∀ μ, ((e μ : LowerSet (ℕ × ℕ)) : Set (ℕ × ℕ)) = (μ.cells : Set (ℕ × ℕ)) := by
  sorry

section ChainsOfJ

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P]
  [LocallyFiniteOrder (LowerSet P)] [DecidableEq (LowerSet P)] [Fintype (LowerSet P)]

/-- 3.2 Prop. 3.5.1: order-preserving maps to an `m`-chain are `m`-step multichains of `J(P)`. -/
theorem natCard_orderHom_fin (m : ℕ) (hm : 1 ≤ m) :
    Nat.card (P →o Fin m) = numMultichains (LowerSet P) m ⊥ ⊤ := by
  sorry

/-- 3.2 Prop. 3.5.1: and lower sets of `P × Fin (m - 1)`. -/
theorem natCard_orderHom_fin_eq_card_lowerSet (m : ℕ) (hm : 1 ≤ m) :
    Nat.card (P →o Fin m) = Nat.card (LowerSet (P × Fin (m - 1))) := by
  sorry

/-- 3.2 Prop. 3.5.2: surjective ones are chains of length `m`. -/
theorem natCard_surjective_orderHom_fin (m : ℕ) (hm : 1 ≤ m) :
    Nat.card {f : P →o Fin m // Function.Surjective f} = numChains (LowerSet P) m ⊥ ⊤ := by
  sorry

/-- 3.2 `e(P)` is the number of maximal chains of `J(P)`. -/
theorem natCard_linearExtension :
    Nat.card {w : Fin (Fintype.card P) ≃ P // ∀ i j, w i < w j → i < j} =
      numChains (LowerSet P) (Fintype.card P) ⊥ ⊤ := by
  sorry

end ChainsOfJ

/-- 3.2 Example 3.5.4: `e(Fin a ⊕ Fin b)` is a binomial coefficient. -/
theorem natCard_linearExtension_fin_sum (a b : ℕ) :
    Nat.card {w : Fin (a + b) ≃ Fin a ⊕ Fin b // ∀ i j, w i < w j → i < j} =
      Nat.choose (a + b) a := by
  sorry

/-- 3.2 Example 3.5.5: `e(2 × n)` is the Catalan number. -/
theorem natCard_linearExtension_fin_two_prod (k : ℕ) :
    Nat.card {w : Fin (2 * k) ≃ Fin 2 × Fin k // ∀ i j, w i < w j → i < j} = catalan k := by
  sorry

end TauCetiRoadmap.GradedPosetsAndGeometricLattices
