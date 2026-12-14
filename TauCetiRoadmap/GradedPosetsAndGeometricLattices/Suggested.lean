import Mathlib
import TauCeti.Order.Grade
import TauCeti.Combinatorics.Enumerative.IncidenceAlgebra

/-!
# Graded posets, geometric lattices and computing Möbius functions: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the construction of a
grading from covers, its uniqueness and the lengths of maximal chains (§1.1); the lattice of
partitions of a finite set, its isomorphism with equivalence relations and its gradings (§1.2);
rank-generating functions with their product formula and values (§1.3); the gradings of subspace
and lower-set lattices (§1.4) and of products (§1.5); the rank criteria (§2.1), Prop. 3.3.3
(§2.2), atomisticity of lattices of flats and Rota's strict sign theorem for geometric lattices
(§2.3); linear matroids and their flats (§2.4); finite lower sets and Young's lattice (§3.1); the
counts of order-preserving maps and linear extensions (§3.2); units of incidence algebras and
`(2 - ζ)⁻¹` (§§4.1–4.2); the Möbius functions of linear orders and boolean algebras (§4.3); order
complexes (§4.4); the falling-factorial identity on partitions (§4.5); the Möbius algebra, the
crosscut theorem and characteristic polynomials (Layer 5).

Local copies, to be replaced by the supplier's declaration: `numChains` and `numMultichains` are
verbatim copies of the definitions of EulerianPosetsAndCdIndex §1.1. The lattice of flats of a
matroid (MatroidKazhdanLusztigPolynomials §0.1) has no lattice structure at the pins; §2.3 is
stated on the subtype of flats with its inclusion order only.

Definitions carry honest data: where a construction's data would itself be a target (the grading
of a finite upper semimodular lattice, the isomorphism of upper intervals of `Π_n`), the existence
is stated as a theorem instead.

Not statable at the pins, and therefore not stated: the atom matroid of a geometric lattice and
the isomorphism with its lattice of flats (they need the lattice of flats of
MatroidKazhdanLusztigPolynomials §0.1); the Gaussian-binomial values of §§1.4, 4.3, 5.3 (no
Gaussian binomial coefficient exists at the pins); the Whitney numbers of `Π_n` (the signed
Stirling numbers of StirlingLahAndBellNumbers §1.1 do not exist at the pins).
-/

noncomputable section

open Finset Polynomial IncidenceAlgebra

namespace TauCetiRoadmap.GradedPosetsAndGeometricLattices

/-! ## Local copies of EulerianPosetsAndCdIndex §1.1 -/

section Chains

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]

/-- Copied from EulerianPosetsAndCdIndex §1.1: the number `c_k(a, b)` of chains of length `k`
from `a` to `b`, counted as sets. -/
def numChains (k : ℕ) (a b : P) : ℕ :=
  Nat.card {C : Finset P //
    IsChain (· ≤ ·) (C : Set P) ∧ a ∈ C ∧ b ∈ C ∧ C ⊆ Icc a b ∧ C.card = k + 1}

/-- Copied from EulerianPosetsAndCdIndex §1.1: the number of `m`-step multichains. -/
def numMultichains (m : ℕ) (a b : P) : ℕ :=
  Nat.card {f : Fin (m + 1) → P // Monotone f ∧ f 0 = a ∧ f (Fin.last m) = b}

end Chains

/-! ## Layer 1: graded posets -/

section Gradings

variable {P : Type*} [PartialOrder P]

/-- 1.1 A function raising by one along covers and vanishing on minimal elements is a grading. -/
abbrev gradeMinOrderOfCovBy [LocallyFiniteOrderBot P] (ρ : P → ℕ) (h0 : ∀ a, IsMin a → ρ a = 0)
    (hcov : ∀ a b, a ⋖ b → ρ b = ρ a + 1) : GradeMinOrder ℕ P where
  grade := ρ
  grade_strictMono := sorry
  covBy_grade := sorry
  isMin_grade := sorry

/-- 1.1 The grade is the height: gradings are unique. -/
theorem grade_eq_height [LocallyFiniteOrderBot P] [GradeMinOrder ℕ P] (a : P) :
    (grade ℕ a : ℕ∞) = Order.height a := by
  sorry

/-- 1.1 The setting of §1.1 contains every locally finite poset with a least element. -/
example [LocallyFiniteOrder P] [OrderBot P] : LocallyFiniteOrderBot P := inferInstance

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

/-- 1.1 A finite nonempty poset is graded of rank `n` (all maximal chains have `n + 1` elements)
exactly when it has a grading in which every maximal element has grade `n`. -/
theorem isGradedOfRank_iff [Finite P] [Nonempty P] (n : ℕ) :
    (∀ C : Set P, IsMaxChain (· ≤ ·) C → C.ncard = n + 1) ↔
      ∃ g : GradeMinOrder ℕ P, ∀ a, IsMax a → @grade ℕ P _ _ g.toGradeOrder a = n := by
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

/-- 1.2 The partitions of a finite set form a lattice, extending Mathlib's meet-semilattice. The
join is determined by the order; Mathlib PR #46395 builds it with `mergeAlong`, and here it is
written through the join of equivalence relations. -/
instance Finpartition.instLatticeFinset (s : Finset α) : Lattice (Finpartition s) :=
  { (inferInstance : SemilatticeInf (Finpartition s)) with
    sup := fun P Q =>
      Finpartition.ofSetoidOn (Finpartition.toSetoid P ⊔ Finpartition.toSetoid Q)
    le_sup_left := sorry
    le_sup_right := sorry
    sup_le := sorry }

/-- 1.2 The partitions of a finite set form a bounded lattice, with Mathlib's `⊥` and `⊤`. -/
instance Finpartition.instBoundedOrderFinset (s : Finset α) : BoundedOrder (Finpartition s) :=
  { (inferInstance : OrderTop (Finpartition s)), (inferInstance : OrderBot (Finpartition s)) with }

/-- 1.2 Partitions of `s` are equivalence relations on `s`. -/
def Finpartition.orderIsoSetoid (s : Finset α) : Finpartition s ≃o Setoid s where
  toFun := Finpartition.toSetoid
  invFun := Finpartition.ofSetoidOn
  left_inv := sorry
  right_inv := sorry
  map_rel_iff' := sorry

/-- 1.2 The number of blocks is preserved. -/
theorem Finpartition.card_parts_eq_natCard_quotient (s : Finset α) (P : Finpartition s) :
    P.parts.card = Nat.card (Quotient (Finpartition.orderIsoSetoid s P)) := by
  sorry

/-- 1.2 The grading of `Π_n` by `n - #blocks`. -/
instance Finpartition.instGradeMinOrder (s : Finset α) : GradeMinOrder ℕ (Finpartition s) where
  grade P := s.card - P.parts.card
  grade_strictMono := sorry
  covBy_grade := sorry
  isMin_grade := sorry

/-- 1.2 The grading of the lattice of equivalence relations on a finite type. -/
instance Setoid.instGradeMinOrder {β : Type*} [Finite β] : GradeMinOrder ℕ (Setoid β) where
  grade r := Nat.card β - Nat.card (Quotient r)
  grade_strictMono := sorry
  covBy_grade := sorry
  isMin_grade := sorry

/-- 1.2 Covers in `Π_n` merge two parts. -/
theorem Finpartition.covBy_iff {s : Finset α} {P Q : Finpartition s} :
    P ⋖ Q ↔ ∃ B ∈ P.parts, ∃ C ∈ P.parts, B ≠ C ∧
      Q.parts = insert (B ∪ C) ((P.parts.erase B).erase C) := by
  sorry

/-- 1.2 Upper intervals of `Π_n` are partition lattices of the set of parts (the README asks for
the explicit isomorphism `Finpartition.orderIsoIci`, merging parts of `P`). -/
theorem Finpartition.nonempty_orderIso_Ici {s : Finset α} (P : Finpartition s) :
    Nonempty (Set.Ici P ≃o Finpartition (Finset.univ : Finset P.parts)) := by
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

/-- 1.3 The boolean algebra: `(1 + X)^n`. -/
theorem rankGenFun_finset (n : ℕ) : rankGenFun R (Finset (Fin n)) = (1 + X) ^ n := by
  sorry

/-- 1.3 The partition lattice (3.35): `Σ_(k ≤ n) S(n, n - k) X^k`, valid for every `n` (the
term `k = n` is `S(n, 0)`, which is `0` for `n ≥ 1` and `1` for `n = 0`). -/
theorem rankGenFun_finpartition (n : ℕ) :
    rankGenFun R (Finpartition (Finset.univ : Finset (Fin n))) =
      ∑ k ∈ range (n + 1), C (Nat.stirlingSecond n (n - k) : R) * X ^ k := by
  sorry

end RankGenFun

/-- 1.4 Subspaces are graded by dimension. -/
instance Submodule.instGradeMinOrderFinrank {K V : Type*} [DivisionRing K] [AddCommGroup V]
    [Module K V] [FiniteDimensional K V] : GradeMinOrder ℕ (Submodule K V) where
  grade W := Module.finrank K W
  grade_strictMono := sorry
  covBy_grade := sorry
  isMin_grade := sorry

/-- 1.4 Lower sets of a finite poset, graded by cardinality (the proof is that of
MobiusFunctionsOfLattices' `Suggested.lean`). -/
instance LowerSet.instGradeMinOrderNcard {Q : Type*} [PartialOrder Q] [Finite Q] :
    GradeMinOrder ℕ (LowerSet Q) where
  grade I := (I : Set Q).ncard
  grade_strictMono I J h := Set.ncard_lt_ncard (LowerSet.coe_ssubset_coe.2 h) (Set.toFinite _)
  covBy_grade := sorry
  isMin_grade {I} h := by
    have : I = ⊥ := le_bot_iff.1 (h bot_le)
    subst this
    simp

/-- 1.4 Covers of lower sets add one minimal element of the complement. -/
theorem LowerSet.covBy_iff' {Q : Type*} [PartialOrder Q] [Finite Q] {I J : LowerSet Q} :
    I ⋖ J ↔ ∃ p, Minimal (· ∉ (I : Set Q)) p ∧ (J : Set Q) = insert p (I : Set Q) := by
  sorry

/-- 1.5 The product of two gradings with minimal grade zero. -/
instance Prod.gradeMinOrder' {P Q : Type*} [PartialOrder P] [PartialOrder Q] [GradeMinOrder ℕ P]
    [GradeMinOrder ℕ Q] : GradeMinOrder ℕ (P × Q) where
  toGradeOrder := Prod.gradeOrder
  isMin_grade := sorry

/-! ## Layer 2: finite lattices -/

section Lattices

variable {L : Type*} [Lattice L] [Finite L]

/-- 2.1 A finite upper semimodular lattice is graded. -/
theorem nonempty_gradeMinOrder_of_isUpperModularLattice [IsUpperModularLattice L] :
    Nonempty (GradeMinOrder ℕ L) := by
  sorry

/-- 2.1 Prop. 3.3.2: upper semimodular exactly when the rank is submodular. -/
theorem isUpperModularLattice_iff_grade [GradeMinOrder ℕ L] :
    IsUpperModularLattice L ↔
      ∀ a b : L, grade ℕ (a ⊓ b) + grade ℕ (a ⊔ b) ≤ grade ℕ a + grade ℕ b := by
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

/-- 2.3 Rota's theorem for geometric lattices: `(-1)^(ρ(t) - ρ(s)) μ(s, t) > 0`. -/
theorem mu_sign_pos [OrderBot L] [IsAtomistic L] [IsUpperModularLattice L] [GradeMinOrder ℕ L]
    [LocallyFiniteOrder L] [DecidableEq L] {s t : L} (h : s ≤ t) :
    0 < (-1 : ℤ) ^ (grade ℕ t - grade ℕ s) * mu ℤ s t := by
  sorry

end Lattices

/-- 2.3 Every flat of a finite matroid is the least upper bound, among flats, of the flats of
rank one below it: the lattice of flats is atomistic. -/
theorem isLUB_rankOne_flats {α : Type*} (M : Matroid α) [M.Finite] (F : {F // M.IsFlat F}) :
    IsLUB {G : {F // M.IsFlat F} | G ≤ F ∧ M.eRk G.1 = 1} F := by
  sorry

/-- 2.3 The partition lattice is geometric. -/
theorem Finpartition.isAtomistic {α : Type*} [DecidableEq α] (s : Finset α) :
    IsAtomistic (Finpartition s) := by
  sorry

/-- 2.3 The partition lattice is upper semimodular. -/
theorem Finpartition.isUpperModularLattice {α : Type*} [DecidableEq α] (s : Finset α) :
    IsUpperModularLattice (Finpartition s) := by
  sorry

section LinearMatroid

variable (K : Type*) {V ι : Type*} [DivisionRing K] [AddCommGroup V] [Module K V] [Finite ι]

/-- 2.4 The linear matroid of a finite family of vectors. -/
def linearMatroid (v : ι → V) : Matroid ι :=
  (IndepMatroid.ofFinite Set.finite_univ (fun I => LinearIndependent K (fun i : I => v i))
    sorry sorry sorry (fun _ _ => Set.subset_univ _)).matroid

/-- 2.4 The flats of the linear matroid are the preimages of subspaces. -/
theorem isFlat_linearMatroid_iff (v : ι → V) (F : Set ι) :
    (linearMatroid K v).IsFlat F ↔ ∃ W : Submodule K V, F = v ⁻¹' (W : Set V) := by
  sorry

/-- 2.4 The affine matroid: the linear matroid of `i ↦ (v i, 1)`; its flats are the preimages of
affine subspaces. -/
theorem isFlat_affineMatroid_iff (v : ι → V) (F : Set ι) :
    (linearMatroid K (fun i => (v i, (1 : K)))).IsFlat F ↔
      ∃ W : AffineSubspace K V, F = v ⁻¹' (W : Set V) := by
  sorry

end LinearMatroid

/-! ## Layer 3: distributive lattices -/

/-- 3.1 The finite lower sets `J_f(P)`. -/
def finiteLowerSets (P : Type*) [Preorder P] : Type _ :=
  {I : LowerSet P // (I : Set P).Finite}

instance (P : Type*) [Preorder P] : PartialOrder (finiteLowerSets P) :=
  inferInstanceAs (PartialOrder {I : LowerSet P // (I : Set P).Finite})

/-- 3.1 Prop. 3.4.3: a locally finite distributive lattice with a bottom element is `J_f` of its
join-irreducibles. -/
theorem nonempty_orderIso_finiteLowerSets (L : Type*) [DistribLattice L] [OrderBot L]
    [LocallyFiniteOrder L] : Nonempty (L ≃o finiteLowerSets {a : L // SupIrred a}) := by
  sorry

/-- 3.1 Young's lattice is `J_f(ℕ × ℕ)`. -/
theorem nonempty_orderIso_youngDiagram : Nonempty (YoungDiagram ≃o finiteLowerSets (ℕ × ℕ)) := by
  sorry

section ChainsOfJ

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P]
  [LocallyFiniteOrder (LowerSet P)] [DecidableEq (LowerSet P)] [Fintype (LowerSet P)]

/-- 3.2 Prop. 3.5.1: order-preserving maps to an `m`-chain are `m`-step multichains of `J(P)`. -/
theorem natCard_orderHom_fin (m : ℕ) (hm : 1 ≤ m) :
    Nat.card (P →o Fin m) = numMultichains (LowerSet P) m ⊥ ⊤ := by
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

/-- 3.2 Example 3.5.5: `e(2 × n)` is the Catalan number. -/
theorem natCard_linearExtension_fin_two_prod (k : ℕ) :
    Nat.card {w : Fin (2 * k) ≃ Fin 2 × Fin k // ∀ i j, w i < w j → i < j} = catalan k := by
  sorry

/-! ## Layer 4: incidence algebras -/

section Incidence

variable {R P : Type*} [PartialOrder P] [LocallyFiniteOrder P] [DecidableEq P]

/-- 4.1 Prop. 3.6.2 over a ring: units are the elements with unit diagonal. -/
theorem isUnit_iff_forall_isUnit_apply_self [Ring R] (f : IncidenceAlgebra R P) :
    IsUnit f ↔ ∀ t, IsUnit (f t t) := by
  sorry

variable [Fintype P] [DecidableLE P]

/-- 4.2 `(ζ - 1)^k(s, t) = c_k(s, t)`. -/
theorem zeta_sub_one_pow_apply [Ring R] (k : ℕ) (s t : P) :
    ((zeta R - 1) ^ k : IncidenceAlgebra R P) s t = numChains P k s t := by
  sorry

/-- 4.2 `(2 - ζ)⁻¹(s, t)` is the number of chains from `s` to `t`. -/
theorem two_sub_zeta_mul_eq_one [Ring R] :
    ∃ g : IncidenceAlgebra R P, (2 - zeta R) * g = 1 ∧ g * (2 - zeta R) = 1 ∧
      ∀ s t, g s t = ∑ k ∈ range (Fintype.card P), (numChains P k s t : R) := by
  sorry

end Incidence

open Classical in
/-- 4.3 The Möbius function of a locally finite linear order. -/
theorem mu_linearOrder {P : Type*} [LinearOrder P] [LocallyFiniteOrder P] (s t : P) :
    mu ℤ s t = if s = t then 1 else if s ⋖ t then -1 else 0 := by
  sorry

/-- 4.3 Example 3.8.3: the boolean algebra. -/
theorem mu_finset {α : Type*} [DecidableEq α] {A B : Finset α} (h : A ⊆ B) :
    mu ℤ A B = (-1) ^ (B \ A).card := by
  sorry

/-- 4.4 The order complex: the nonempty finite chains. -/
def orderComplex (P : Type*) [PartialOrder P] : AbstractSimplicialComplex P where
  faces := {C | C.Nonempty ∧ IsChain (· ≤ ·) (C : Set P)}
  isRelLowerSet_faces := sorry
  singleton_mem := fun v => ⟨Finset.singleton_nonempty v, by simp⟩

/-- 4.4 The reduced Euler characteristic of a finite complex, the empty face counted. -/
def reducedEulerChar {ι : Type*} (K : AbstractSimplicialComplex ι) (hK : K.faces.Finite) : ℤ :=
  -1 + ∑ F ∈ hK.toFinset, (-1) ^ (F.card - 1)

/-- 4.4 Prop. 3.8.6: `μ_(P̂)(0̂, 1̂) = χ̃(Δ(P))`. -/
theorem mu_withBot_withTop_eq_reducedEulerChar (P : Type*) [PartialOrder P] [Fintype P]
    [DecidableEq P] [LocallyFiniteOrder (WithBot (WithTop P))] (hK : (orderComplex P).faces.Finite) :
    mu ℤ (⊥ : WithBot (WithTop P)) ⊤ = reducedEulerChar (orderComplex P) hK := by
  sorry

/-- 4.5 (3.38): `Σ_π μ(⊥, π) X^(#π)` is the falling factorial. -/
theorem sum_mu_mul_X_pow_card {β : Type*} [Fintype β] [Fintype (Setoid β)] [DecidableEq (Setoid β)]
    [LocallyFiniteOrder (Setoid β)] :
    ∑ π : Setoid β, C (mu ℤ ⊥ π) * X ^ Nat.card (Quotient π) =
      descPochhammer ℤ (Fintype.card β) := by
  sorry

/-! ## Layer 5: the Möbius algebra, crosscuts and characteristic polynomials -/

/-- 5.1 The meet monoid of a meet-semilattice with a top element. -/
def MeetMonoid (L : Type*) : Type _ := L

instance (L : Type*) [SemilatticeInf L] [OrderTop L] : CommMonoid (MeetMonoid L) where
  mul a b := @Min.min L _ a b
  one := @Top.top L _
  mul_assoc a b c := @inf_assoc L _ a b c
  one_mul a := @top_inf_eq L _ _ a
  mul_one a := @inf_top_eq L _ _ a
  mul_comm a b := @inf_comm L _ a b

/-- 5.1 Def. 3.9.1: the Möbius algebra. -/
abbrev MoebiusAlgebra (K L : Type*) [CommRing K] [SemilatticeInf L] [OrderTop L] :=
  MonoidAlgebra K (MeetMonoid L)

section Moebius

variable (K : Type*) {L : Type*} [CommRing K] [Lattice L] [BoundedOrder L] [Fintype L]
  [DecidableEq L] [LocallyFiniteOrder L]

/-- 5.1 `δ_t = Σ_(s ≤ t) μ(s, t) s`. -/
def moebiusDelta (t : L) : MoebiusAlgebra K L :=
  ∑ s ∈ Finset.Iic t, MonoidAlgebra.single (s : MeetMonoid L) (mu K s t)

/-- 5.1 Thm. 3.9.2: the Möbius algebra is a product of copies of `K`, `δ_t` going to the
indicator of `t`. -/
theorem exists_algEquiv_moebiusDelta :
    ∃ θ : MoebiusAlgebra K L ≃ₐ[K] (L → K), ∀ t, θ (moebiusDelta K t) = Pi.single t 1 := by
  sorry

/-- 5.2 Cor. 3.9.4, the crosscut theorem. -/
theorem mu_bot_top_eq_sum_crosscut (X : Finset L) (hX : ⊤ ∉ X)
    (hcov : ∀ s : L, s ≠ ⊤ → ∃ t ∈ X, s ≤ t) :
    mu ℤ (⊥ : L) ⊤ = ∑ Y ∈ X.powerset with Y.inf id = ⊥, (-1) ^ Y.card := by
  sorry

open Classical in
/-- 5.2 Cor. 3.9.5: if the coatoms do not meet in `⊥`, then `μ(⊥, ⊤) = 0`. -/
theorem mu_bot_top_eq_zero_of_inf_coatoms_ne_bot
    (h : ({c | IsCoatom c} : Finset L).inf id ≠ ⊥) : mu ℤ (⊥ : L) ⊤ = 0 := by
  sorry

end Moebius

/-- 5.3 (3.39): the characteristic polynomial of a finite bounded graded poset. -/
def charPoly (P : Type*) [PartialOrder P] [BoundedOrder P] [Fintype P] [DecidableEq P]
    [LocallyFiniteOrder P] [GradeMinOrder ℕ P] : ℤ[X] :=
  ∑ t : P, C (mu ℤ ⊥ t) * X ^ (grade ℕ (⊤ : P) - grade ℕ t)

/-- 5.3 `χ` of the boolean algebra. -/
theorem charPoly_finset (n : ℕ) [LocallyFiniteOrder (Finset (Fin n))] :
    charPoly (Finset (Fin n)) = (X - 1) ^ n := by
  sorry

/-- 5.3 `X · χ(Π_n)` is the falling factorial. -/
theorem X_mul_charPoly_finpartition (n : ℕ) (hn : 1 ≤ n)
    [LocallyFiniteOrder (Finpartition (Finset.univ : Finset (Fin n)))] :
    X * charPoly (Finpartition (Finset.univ : Finset (Fin n))) = descPochhammer ℤ n := by
  sorry

end TauCetiRoadmap.GradedPosetsAndGeometricLattices
