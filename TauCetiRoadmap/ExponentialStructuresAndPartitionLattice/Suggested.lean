import Mathlib
import TauCeti.Combinatorics.Digraph.Arborescence
import TauCeti.Combinatorics.SimpleGraph.RootedForest
import TauCeti.RingTheory.PowerSeries.Coordinate.Basic

/-!
# Exponential structures and multiplicative functions on the partition lattice: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the explicit interval
decomposition of the partition lattice on `Finpartition` and on `Setoid`, and relabelling (§1.1); intervals and
minimal elements of finite products (§1.2); the uniqueness of the factors of a product of
partition lattices (§1.3); multiplicative sequences of incidence functions with their
composition law, units and inverses (§2.1); the composition monoid `FormalSubstitution` and its
units (§2.2); Theorem 5.1.11 as a monoid anti-isomorphism, with the values at `ζ` and `μ` (§2.3);
rooted forests by parent functions with their bridges to Tau Ceti's arborescences and rooted
forests and the count of all rooted forests (§3.1); the degree polynomial, the count by degree
sequence and by type (§3.2); the exponential generating functions of rooted forests (§3.3);
exponential structures with their denominators and types (§4.1); Lemma 5.5.3, Theorem 5.5.4 and
Corollary 5.5.5 (§4.2); r-partitions (§4.3); components of line-sum matrices and their 2-partition
(§5.1); Proposition 5.5.8 and Corollary 5.5.9 (§5.2); line sum two with Proposition 5.5.10 and
Corollary 5.5.11 (§5.3).

Local copies, to be replaced by the supplier's declaration when it exists: `egf` is a verbatim
copy of the definition of ExponentialFormulaAndLabelledStructures §1.1, and `magicCount` of
QuasipolynomialsAndEhrhartTheory §8.1; `lineSumMatrices` is the finite set of magic squares that
`magicCount` counts (`card_lineSumMatrices`). The lattice structure of
`Finpartition` (GradedPosetsAndGeometricLattices §1.2) is not at the pins; no statement below needs
more than the partial order, which Mathlib has. The locally finite order on the partition lattices
is the one of a finite partial order, `Fintype.toLocallyFiniteOrder`.

Not statable at the pins, and therefore not stated: the count of set partitions by block type
(BellPolynomialsAndRiordanArrays §4.2, cited by §4.2); the upper and lower intervals
`Finpartition.orderIsoIci`, `Finpartition.orderIsoIic` of GradedPosetsAndGeometricLattices §1.2,
which §1.1 builds on and this roadmap does not restate; the identification of the Setoid form of
§1.1 with the `Finpartition` form along the isomorphism of GradedPosetsAndGeometricLattices §1.2,
which is not at the pins.
-/

noncomputable section

open Finset PowerSeries

namespace TauCetiRoadmap.ExponentialStructuresAndPartitionLattice

/-! ## Conventions -/

/-- The partition lattice `Π_n`: the set partitions of `Fin n`, ordered by refinement. -/
abbrev PartitionLattice (n : ℕ) : Type := Finpartition (univ : Finset (Fin n))

noncomputable instance (n : ℕ) : DecidableLE (PartitionLattice n) :=
  fun _ _ => Classical.propDecidable _

noncomputable instance (n : ℕ) : DecidableLT (PartitionLattice n) :=
  fun _ _ => Classical.propDecidable _

noncomputable instance (n : ℕ) : LocallyFiniteOrder (PartitionLattice n) :=
  Fintype.toLocallyFiniteOrder

/-- Verbatim local copy of `egf` of ExponentialFormulaAndLabelledStructures §1.1. -/
noncomputable def egf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => algebraMap ℚ R (1 / (n.factorial : ℚ)) * a n

/-! ## Layer 1: the partition lattice and finite products -/

section Layer1

variable {α : Type*} [DecidableEq α]

/-- **The interval decomposition (5.11)** (§1.1): for `σ ≤ π`, the interval `[σ, π]` is the
product, over the blocks `B` of `π`, of the partition lattices of the set of blocks of `σ`
contained in `B`. -/
theorem Finpartition.nonempty_orderIso_Icc {s : Finset α} {σ π : Finpartition s} (h : σ ≤ π) :
    Nonempty (Set.Icc σ π ≃o
      ((B : π.parts) → Finpartition (σ.parts.filter (· ⊆ (B : Finset α))))) := by
  sorry

/-- Relabelling (§1.1): an equivalence of finite types gives an order isomorphism of their
partition lattices. -/
theorem Finpartition.nonempty_orderIso_of_equiv {β : Type*} [DecidableEq β] [Fintype α]
    [Fintype β] (e : α ≃ β) :
    Nonempty (Finpartition (univ : Finset α) ≃o Finpartition (univ : Finset β)) := by
  sorry

/-- **The interval decomposition on `Setoid`** (§1.1), the form in which
MobiusFunctionsOfLattices §4.1 uses it. -/
theorem Setoid.nonempty_orderIso_Icc [Finite α] {σ π : Setoid α} (h : σ ≤ π) :
    Nonempty (Set.Icc σ π ≃o
      ((c : π.classes) → Setoid {x : Set α // x ∈ σ.classes ∧ x ⊆ (c : Set α)})) := by
  sorry

/-- Intervals of a finite product (§1.2). -/
theorem Pi.nonempty_orderIso_Icc {ι : Type*} {P : ι → Type*} [∀ i, PartialOrder (P i)]
    (x y : ∀ i, P i) :
    Nonempty (Set.Icc x y ≃o ∀ i, Set.Icc (x i) (y i)) := by
  sorry

/-- Minimal elements of a finite product (§1.2). -/
theorem Pi.isMin_iff {ι : Type*} {P : ι → Type*} [∀ i, PartialOrder (P i)] (x : ∀ i, P i) :
    IsMin x ↔ ∀ i, IsMin (x i) := by
  sorry

/-- The number of minimal elements of a finite product of finite posets is the product of the
numbers of minimal elements (§1.2). -/
theorem Pi.card_isMin {ι : Type*} [Fintype ι] {P : ι → Type*} [∀ i, PartialOrder (P i)]
    [∀ i, Fintype (P i)] :
    Nat.card {x : ∀ i, P i // IsMin x} = ∏ i, Nat.card {y : P i // IsMin y} := by
  sorry

/-- **Products of partition lattices determine their factors** (§1.3): if
`Π_{b_1} × ⋯ × Π_{b_m} ≃o Π_{c_1} × ⋯ × Π_{c_{m'}}`, with positive factors and equal sums, then
the multisets `{b_j}` and `{c_j}` agree. -/
theorem multiset_eq_of_orderIso_pi {m m' : ℕ} (b : Fin m → ℕ) (c : Fin m' → ℕ)
    (hb : ∀ j, 0 < b j) (hc : ∀ j, 0 < c j) (hsum : ∑ j, b j = ∑ j, c j)
    (e : ((j : Fin m) → PartitionLattice (b j)) ≃o ((j : Fin m') → PartitionLattice (c j))) :
    (univ.val.map b : Multiset ℕ) = univ.val.map c := by
  sorry

end Layer1

/-! ## Layer 2: multiplicative functions on the partition lattices -/

section Layer2

/-- Sequences of incidence functions on the partition lattices, with the product ring structure
(§2.1). -/
abbrev PartitionIncidence (R : Type*) [CommRing R] : Type _ :=
  ∀ n, IncidenceAlgebra R (PartitionLattice n)

variable {R : Type*} [CommRing R]

/-- The number of blocks of `σ` contained in `B`. -/
def blocksIn {n : ℕ} (σ : PartitionLattice n) (B : Finset (Fin n)) : ℕ :=
  (σ.parts.filter (· ⊆ B)).card

/-- `F` is **multiplicative with `f`** (§2.1). -/
def IsMultiplicativeWith (F : PartitionIncidence R) (f : ℕ → R) : Prop :=
  ∀ n (σ π : PartitionLattice n), σ ≤ π → F n σ π = ∏ B ∈ π.parts, f (blocksIn σ B)

/-- `F` is **multiplicative** (§2.1). -/
def IsMultiplicative (F : PartitionIncidence R) : Prop :=
  ∃ f : ℕ → R, IsMultiplicativeWith F f

/-- The zeta function is multiplicative with `1` (§2.1). -/
theorem isMultiplicativeWith_zeta :
    IsMultiplicativeWith (fun n => IncidenceAlgebra.zeta R : PartitionIncidence R) 1 := by
  sorry

/-- The identity is multiplicative with `[n = 1]` (§2.1). -/
theorem isMultiplicativeWith_one :
    IsMultiplicativeWith (1 : PartitionIncidence R) (fun n => if n = 1 then 1 else 0) := by
  sorry

/-- **Lemma 5.1.10 with the composition law** (§2.1): `F G` is multiplicative with
`h(n) = ∑_π g(#π) ∏_{B ∈ π} f(#B)` for `n ≥ 1`. -/
theorem isMultiplicativeWith_mul {F G : PartitionIncidence R} {f g : ℕ → R}
    (hF : IsMultiplicativeWith F f) (hG : IsMultiplicativeWith G g) :
    IsMultiplicativeWith (F * G) fun n =>
      if n = 0 then 1 else
        ∑ π : PartitionLattice n, g π.parts.card * ∏ B ∈ π.parts, f B.card := by
  sorry

/-- A multiplicative sequence exists for every `f`, and it is determined by its values at
`(⊥, ⊤)` in positive degrees (§2.1). -/
theorem existsUnique_isMultiplicativeWith (f : ℕ → R) :
    ∃! F : PartitionIncidence R, IsMultiplicativeWith F f := by
  sorry

/-- The multiplicative sequences form a submonoid (§2.1). -/
def multiplicativeSubmonoid (R : Type*) [CommRing R] : Submonoid (PartitionIncidence R) where
  carrier := {F | IsMultiplicative F}
  mul_mem' := by sorry
  one_mem' := by sorry

/-- A multiplicative sequence with `f` is a unit exactly when `f 1` is a unit (§2.1). -/
theorem IsMultiplicativeWith.isUnit_iff {F : PartitionIncidence R} {f : ℕ → R}
    (hF : IsMultiplicativeWith F f) : IsUnit F ↔ IsUnit (f 1) := by
  sorry

/-- **Proposition 5.1.12** (§2.1): the inverse of a multiplicative unit is multiplicative. -/
theorem IsMultiplicative.inv {F G : PartitionIncidence R} (hF : IsMultiplicative F)
    (hFG : F * G = 1) : IsMultiplicative G := by
  sorry

/-- **The composition monoid** (§2.2): power series with zero constant coefficient, with
`φ * ψ = φ(ψ)`, the convention of `TauCeti.FormalCoordinate`. -/
@[ext]
structure FormalSubstitution (R : Type*) [CommRing R] where
  toPowerSeries : R⟦X⟧
  constantCoeff_toPowerSeries : constantCoeff toPowerSeries = 0

namespace FormalSubstitution

instance : Mul (FormalSubstitution R) where
  mul φ ψ :=
    { toPowerSeries := φ.toPowerSeries.subst ψ.toPowerSeries
      constantCoeff_toPowerSeries :=
        constantCoeff_subst_eq_zero ψ.constantCoeff_toPowerSeries _ φ.constantCoeff_toPowerSeries }

instance : One (FormalSubstitution R) where
  one := ⟨X, constantCoeff_X⟩

instance : Monoid (FormalSubstitution R) where
  mul_assoc := by sorry
  one_mul := by sorry
  mul_one := by sorry

/-- The units of the composition monoid are the formal coordinates (§2.2). -/
theorem nonempty_mulEquiv_units :
    Nonempty (TauCeti.FormalCoordinate R ≃* (FormalSubstitution R)ˣ) := by
  sorry

end FormalSubstitution

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- The map `φ` of Theorem 5.1.11 (§2.3). -/
def multiplicativeEGF (F : PartitionIncidence K) : K⟦X⟧ :=
  egf fun n => if n = 0 then 0 else F n ⊥ ⊤

/-- **Theorem 5.1.11, first part** (§2.3). -/
theorem bijOn_multiplicativeEGF :
    Set.BijOn (multiplicativeEGF (K := K)) {F | IsMultiplicative F}
      {P | constantCoeff P = 0} := by
  sorry

/-- **Theorem 5.1.11, second part** (§2.3): `φ(F G) = φ(G)(φ(F))`. -/
theorem multiplicativeEGF_mul {F G : PartitionIncidence K} (hF : IsMultiplicative F)
    (hG : IsMultiplicative G) :
    multiplicativeEGF (F * G) = (multiplicativeEGF G).subst (multiplicativeEGF F) := by
  sorry

/-- **Theorem 5.1.11 as an anti-isomorphism of monoids** (§2.3). -/
theorem exists_mulEquiv_multiplicativeEGF :
    ∃ e : multiplicativeSubmonoid K ≃* (FormalSubstitution K)ᵐᵒᵖ,
      ∀ F, (e F).unop.toPowerSeries = multiplicativeEGF (F : PartitionIncidence K) := by
  sorry

/-- `φ(ζ) = eˣ − 1` (§2.3). -/
theorem multiplicativeEGF_zeta :
    multiplicativeEGF (fun n => IncidenceAlgebra.zeta K : PartitionIncidence K) =
      exp K - 1 := by
  sorry

/-- `φ(μ) = log(1 + x)` (§2.3). -/
theorem multiplicativeEGF_mu :
    multiplicativeEGF (fun n => IncidenceAlgebra.mu K : PartitionIncidence K) = log K := by
  sorry

end Layer2

/-! ## Layer 3: labelled rooted forests -/

section Layer3

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A **rooted forest** on `V` (§3.1): a parent function `p : V → Option V` whose extension
`Option.bind · p` is an arborescence of `Option V` converging to `none`. -/
def IsRootedForest (p : V → Option V) : Prop :=
  TauCeti.IsArborescence none fun o => o.bind p

/-- The roots: the vertices without a parent (§3.1). -/
def rootSet (p : V → Option V) : Finset V := univ.filter fun v => p v = none

/-- The number of children of `v` (§3.1). -/
def numChildren (p : V → Option V) (v : V) : ℕ := (univ.filter fun u => p u = some v).card

/-- The edges `{v, u}` with `p v = some u` (§3.1). -/
def forestEdges (p : V → Option V) : Finset (Sym2 V) :=
  univ.biUnion fun v => match p v with
    | none => ∅
    | some u => {s(v, u)}

/-- The tree on `Option V` attached to a rooted forest: the edges `{some v, p v}` (§3.1). -/
def treeEdges (p : V → Option V) : Finset (Sym2 (Option V)) :=
  univ.image fun v => s(some v, p v)

/-- Children and roots account for every vertex (§3.1). -/
theorem IsRootedForest.sum_numChildren_add_card_rootSet {p : V → Option V}
    (hp : IsRootedForest p) : ∑ v, numChildren p v + (rootSet p).card = Fintype.card V := by
  sorry

open Classical in
/-- **The bridge with rooted forests as edge sets** (§3.1): `p ↦ forestEdges p` is a bijection
from the rooted forests with root set `R` onto `(⊤ : SimpleGraph V).rootedForests R`. -/
theorem bijOn_forestEdges (R : Finset V) :
    Set.BijOn forestEdges {p : V → Option V | IsRootedForest p ∧ rootSet p = R}
      ((⊤ : SimpleGraph V).rootedForests R : Set (Finset (Sym2 V))) := by
  sorry

open Classical in
/-- **The bridge with trees on one more vertex** (§3.1). -/
theorem bijOn_treeEdges :
    Set.BijOn treeEdges {p : V → Option V | IsRootedForest p}
      ((⊤ : SimpleGraph (Option V)).spanningTrees : Set (Finset (Sym2 (Option V)))) := by
  sorry

open Classical in
/-- All rooted forests on `n` vertices: `(n + 1)^(n − 1)` (§3.1). -/
theorem card_isRootedForest :
    (univ.filter fun p : V → Option V => IsRootedForest p).card =
      (Fintype.card V + 1) ^ (Fintype.card V - 1) := by
  sorry

open Classical in
/-- **The degree polynomial** (§3.2): for a proper subset `S`,
`∑_{roots = S} ∏ X_v^{deg v} = (∑_{s ∈ S} X_s)(∑_v X_v)^{n − #S − 1}`. -/
theorem sum_prod_pow_numChildren_of_rootSet_eq (R : Type*) [CommRing R] {S : Finset V}
    (hS : S ≠ univ) :
    ∑ p ∈ univ.filter (fun p : V → Option V => IsRootedForest p ∧ rootSet p = S),
        ∏ v, (MvPolynomial.X v : MvPolynomial V R) ^ numChildren p v =
      (∑ s ∈ S, MvPolynomial.X s) * (∑ v, MvPolynomial.X v) ^ (Fintype.card V - S.card - 1) := by
  sorry

open Classical in
/-- **(5.47)** (§3.2). -/
theorem sum_prod_pow_numChildren_of_card_rootSet_eq (R : Type*) [CommRing R] {k : ℕ}
    (hk : 1 ≤ k) (hkn : k ≤ Fintype.card V) :
    ∑ p ∈ univ.filter (fun p : V → Option V => IsRootedForest p ∧ (rootSet p).card = k),
        ∏ v, (MvPolynomial.X v : MvPolynomial V R) ^ numChildren p v =
      ((Fintype.card V - 1).choose (k - 1) : MvPolynomial V R) *
        (∑ v, MvPolynomial.X v) ^ (Fintype.card V - k) := by
  sorry

open Classical in
/-- **Theorem 5.3.4** (§3.2): rooted forests with prescribed numbers of children. -/
theorem card_numChildren_eq {k : ℕ} (hk : 1 ≤ k) (δ : V → ℕ)
    (hδ : ∑ v, δ v + k = Fintype.card V) :
    (univ.filter fun p : V → Option V =>
        IsRootedForest p ∧ (rootSet p).card = k ∧ ∀ v, numChildren p v = δ v).card =
      (Fintype.card V - 1).choose (k - 1) * Nat.multinomial univ δ := by
  sorry

open Classical in
/-- **Corollary 5.3.5** (§3.2): rooted forests by type, the multiset of the numbers of children,
with denominators cleared. -/
theorem card_numChildren_multiset_eq_mul {k : ℕ} (hk : 1 ≤ k) (m : Multiset ℕ)
    (hcard : Multiset.card m = Fintype.card V) (hsum : m.sum + k = Fintype.card V) :
    (univ.filter fun p : V → Option V =>
        IsRootedForest p ∧ univ.val.map (numChildren p) = m).card *
        ((m.map Nat.factorial).prod * ∏ i ∈ m.toFinset, (m.count i).factorial) =
      (Fintype.card V - 1).choose (k - 1) * (Fintype.card V - k).factorial *
        (Fintype.card V).factorial := by
  sorry

open Classical in
/-- The number of rooted forests on `Fin n` with `k` roots. -/
def forestCount (k n : ℕ) : ℕ :=
  (univ.filter fun p : Fin n → Option (Fin n) => IsRootedForest p ∧ (rootSet p).card = k).card

open Classical in
/-- The number of rooted forests on `Fin n`. -/
def allForestCount (n : ℕ) : ℕ :=
  (univ.filter fun p : Fin n → Option (Fin n) => IsRootedForest p).card

/-- **(5.40)** (§3.3): `R^k = k! ∑ p_k(n) xⁿ/n!`, with `R` the series of rooted trees. -/
theorem egf_forestCount_pow {K : Type*} [CommRing K] [Algebra ℚ K] (k : ℕ) :
    (egf fun n => (forestCount 1 n : K)) ^ k =
      (k.factorial : K⟦X⟧) * egf fun n => (forestCount k n : K) := by
  sorry

/-- **Proposition 5.3.1** (§3.3): `∑ p(n) xⁿ/n! = exp R` and `R = x exp R`. -/
theorem egf_allForestCount {K : Type*} [CommRing K] [Algebra ℚ K] :
    (egf fun n => (allForestCount n : K)) = (exp K).subst (egf fun n => (forestCount 1 n : K)) ∧
      (egf fun n => (forestCount 1 n : K)) =
        X * (exp K).subst (egf fun n => (forestCount 1 n : K)) := by
  sorry

end Layer3

/-! ## Layer 4: exponential structures -/

section Layer4

/-- **Exponential structure** (§4.1), with the simultaneous reading of (E3): one list `b` serves
both isomorphisms. -/
structure IsExponentialStructure (Q : ℕ → Type*) [∀ n, PartialOrder (Q n)]
    [∀ n, Fintype (Q n)] : Prop where
  card_zero : Fintype.card (Q 0) = 1
  exists_greatest : ∀ n, ∃ t : Q n, ∀ x, x ≤ t
  ncard_of_isMaxChain : ∀ n, 1 ≤ n → ∀ c : Set (Q n), IsMaxChain (· ≤ ·) c → c.ncard = n
  upper : ∀ n (π : Q n), ∃ k, Nonempty (Set.Ici π ≃o PartitionLattice k)
  lower : ∀ n (π ρ : Q n), IsMin ρ → ρ ≤ π → ∃ (m : ℕ) (b : Fin m → ℕ),
    (∀ j, 0 < b j) ∧ ∑ j, b j = n ∧
      Nonempty (Set.Icc ρ π ≃o ((j : Fin m) → PartitionLattice (b j))) ∧
      Nonempty (Set.Iic π ≃o ((j : Fin m) → Q (b j)))

variable {Q : ℕ → Type*} [∀ n, PartialOrder (Q n)] [∀ n, Fintype (Q n)]

/-- **The separate reading of (E3) is equivalent** (§4.1): given (E0)–(E2), the lower-set half of
(E3) with `∑ b = n` implies the interval half with the same list. -/
theorem isExponentialStructure_iff :
    IsExponentialStructure Q ↔
      Fintype.card (Q 0) = 1 ∧ (∀ n, ∃ t : Q n, ∀ x, x ≤ t) ∧
      (∀ n, 1 ≤ n → ∀ c : Set (Q n), IsMaxChain (· ≤ ·) c → c.ncard = n) ∧
      (∀ n (π : Q n), ∃ k, Nonempty (Set.Ici π ≃o PartitionLattice k)) ∧
      (∀ n (π : Q n), ∃ (m : ℕ) (b : Fin m → ℕ), (∀ j, 0 < b j) ∧ ∑ j, b j = n ∧
        Nonempty (Set.Iic π ≃o ((j : Fin m) → Q (b j)))) := by
  sorry

/-- The partition lattices form an exponential structure (§4.1). -/
theorem isExponentialStructure_partitionLattice : IsExponentialStructure PartitionLattice := by
  sorry

/-- The denominator `M(n)`: the number of minimal elements of `Q_n` (§4.1). -/
def denom (Q : ℕ → Type*) [∀ n, PartialOrder (Q n)] [∀ n, Fintype (Q n)] (n : ℕ) : ℕ :=
  Nat.card {ρ : Q n // IsMin ρ}

/-- Every element of a finite poset lies above a minimal element (§4.1). -/
theorem exists_isMin_le {n : ℕ} (π : Q n) : ∃ ρ, ρ ≤ π ∧ IsMin ρ := by
  obtain ⟨ρ, hle, hρ⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : Q n => True) π trivial
  exact ⟨ρ, hle, fun x hx => hρ.2 trivial hx⟩

/-- The type `λ(π)` of an element (§4.1): the parts of the list `b` that (E3) provides for a
chosen minimal `ρ ≤ π`. It is defined from the data of (E3); its independence of the choices is
`IsExponentialStructure.map_eq_type_parts`. -/
def IsExponentialStructure.type (hQ : IsExponentialStructure Q) {n : ℕ} (π : Q n) :
    n.Partition :=
  let hρ := exists_isMin_le π
  let hl := hQ.lower n π hρ.choose hρ.choose_spec.2 hρ.choose_spec.1
  let b := hl.choose_spec.choose
  have hb := hl.choose_spec.choose_spec
  { parts := univ.val.map b
    parts_pos := by
      intro i hi
      obtain ⟨j, -, rfl⟩ := Multiset.mem_map.1 hi
      exact hb.1 j
    parts_sum := hb.2.1 }

/-- The type does not depend on the choices (§4.1): every list `b` with positive values, sum `n`
and `[ρ, π] ≃o ∏ Π_{b j}` for some minimal `ρ ≤ π` has the parts of `λ(π)` as its values. -/
theorem IsExponentialStructure.map_eq_type_parts (hQ : IsExponentialStructure Q) {n : ℕ}
    {π ρ : Q n} (hρ : IsMin ρ) (hle : ρ ≤ π) {m : ℕ} (b : Fin m → ℕ) (hb : ∀ j, 0 < b j)
    (hsum : ∑ j, b j = n)
    (e : Nonempty (Set.Icc ρ π ≃o ((j : Fin m) → PartitionLattice (b j)))) :
    univ.val.map b = (hQ.type π).parts := by
  sorry

/-- `[π, ⊤] ≃o Π_{|π|}`, with `|π|` the number of parts of the type (§4.1). -/
theorem IsExponentialStructure.nonempty_orderIso_Ici (hQ : IsExponentialStructure Q) {n : ℕ}
    (π : Q n) :
    Nonempty (Set.Ici π ≃o PartitionLattice (Multiset.card (hQ.type π).parts)) := by
  sorry

/-- The denominator weighted series `∑ a(n) xⁿ/(n! M(n))` (§4.2). -/
def denomEGF (Q : ℕ → Type*) [∀ n, PartialOrder (Q n)] [∀ n, Fintype (Q n)]
    {K : Type*} [CommRing K] [Algebra ℚ K] (a : ℕ → K) : K⟦X⟧ :=
  PowerSeries.mk fun n =>
    algebraMap ℚ K ((n.factorial : ℚ) * denom Q n)⁻¹ * a n

/-- **Lemma 5.5.3** (§4.2), with `∏ (i!)^{a_i} a_i! M(i)^{a_i}` written over the parts of `λ`. -/
theorem IsExponentialStructure.card_type_eq_mul (hQ : IsExponentialStructure Q) {n : ℕ}
    (lam : n.Partition) :
    Nat.card {π : Q n // hQ.type π = lam} *
        ((lam.parts.map fun i => i.factorial * denom Q i).prod *
          ∏ i ∈ lam.parts.toFinset, (lam.parts.count i).factorial) =
      n.factorial * denom Q n := by
  sorry

/-- **Theorem 5.5.4** (§4.2). -/
theorem IsExponentialStructure.denomEGF_eq_subst (hQ : IsExponentialStructure Q)
    {K : Type*} [CommRing K] [Algebra ℚ K] (f g : ℕ → K) (hf : f 0 = 0) :
    denomEGF Q (fun n => ∑ π : Q n,
        g (Multiset.card (hQ.type π).parts) * ((hQ.type π).parts.map f).prod) =
      (egf g).subst (denomEGF Q f) := by
  sorry

/-- **Corollary 5.5.5** (§4.2). -/
theorem IsExponentialStructure.denomEGF_eq_exp (hQ : IsExponentialStructure Q)
    {K : Type*} [CommRing K] [Algebra ℚ K] (f : ℕ → K) (hf : f 0 = 0) :
    denomEGF Q (fun n => ∑ π : Q n, ((hQ.type π).parts.map f).prod) =
      (exp K).subst (denomEGF Q f) := by
  sorry

/-- The `j`-th slice of a set of pairs (§4.3). -/
def slice {r : ℕ} {α : Type*} [DecidableEq α] (B : Finset (Fin r × α)) (j : Fin r) : Finset α :=
  (B.filter fun x => x.1 = j).image Prod.snd

/-- A partition of `Fin r × α` is balanced when the slices of each block have equal size. -/
def IsBalanced {r : ℕ} {α : Type*} [Fintype α] [DecidableEq α]
    (P : Finpartition (univ : Finset (Fin r × α))) : Prop :=
  ∀ B ∈ P.parts, ∀ i j : Fin r, (slice B i).card = (slice B j).card

/-- **r-partitions** (§4.3): the balanced partitions of `Fin r × α`, ordered by refinement. -/
def RPartition (r : ℕ) (α : Type*) [Fintype α] [DecidableEq α] : Type _ :=
  {P : Finpartition (univ : Finset (Fin r × α)) // IsBalanced P}

instance (r : ℕ) (α : Type*) [Fintype α] [DecidableEq α] : PartialOrder (RPartition r α) :=
  inferInstanceAs (PartialOrder {P : Finpartition (univ : Finset (Fin r × α)) // IsBalanced P})

open Classical in
noncomputable instance (r : ℕ) (α : Type*) [Fintype α] [DecidableEq α] :
    Fintype (RPartition r α) :=
  inferInstanceAs (Fintype {P : Finpartition (univ : Finset (Fin r × α)) // IsBalanced P})

/-- **Example 5.5.2(d)** (§4.3): the r-partitions form an exponential structure. -/
theorem isExponentialStructure_rPartition {r : ℕ} (hr : 1 ≤ r) :
    IsExponentialStructure fun n => RPartition r (Fin n) := by
  sorry

/-- The denominators of r-partitions: `M(n) = n!^(r − 1)` (§4.3). -/
theorem denom_rPartition {r : ℕ} (hr : 1 ≤ r) (n : ℕ) :
    denom (fun n => RPartition r (Fin n)) n = n.factorial ^ (r - 1) := by
  sorry

/-- The type of an r-partition is the multiset of block sizes of any of its slice partitions
(§4.3). -/
theorem type_rPartition {r : ℕ} (hr : 1 ≤ r) {n : ℕ} (π : RPartition r (Fin n)) (j : Fin r) :
    ((isExponentialStructure_rPartition hr).type π).parts =
      π.1.parts.val.map fun B => (slice B j).card := by
  sorry

end Layer4

/-! ## Layer 5: matrices with line sums `r` -/

section Layer5

variable {m : Type*} [Fintype m] [DecidableEq m]

/-- Verbatim local copy of `magicCount` of QuasipolynomialsAndEhrhartTheory §8.1: `H_n(r)`. -/
def magicCount (n r : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin n) (Fin n) ℕ // (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r}

/-- The magic squares of size `n` and line sum `r` as a finite set (§5.1). -/
def lineSumMatrices (n r : ℕ) : Finset (Matrix (Fin n) (Fin n) ℕ) :=
  (Fintype.piFinset fun _ => Fintype.piFinset fun _ => range (r + 1)).filter fun A =>
    (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r

/-- `lineSumMatrices n r` is the set counted by `H_n(r)` (§5.1). -/
theorem card_lineSumMatrices (n r : ℕ) : (lineSumMatrices n r).card = magicCount n r := by
  sorry

/-- A component of `A` for the line sum `r` (§5.1). -/
def IsLineSumComponent (r : ℕ) (A : Matrix m m ℕ) (S T : Finset m) : Prop :=
  S.Nonempty ∧ S.card = T.card ∧ (∀ i ∈ S, ∑ j ∈ T, A i j = r) ∧ ∀ j ∈ T, ∑ i ∈ S, A i j = r

/-- An irreducible component (§5.1). -/
def IsIrreducibleComponent (r : ℕ) (A : Matrix m m ℕ) (S T : Finset m) : Prop :=
  IsLineSumComponent r A S T ∧
    ∀ S' T', IsLineSumComponent r A S' T' → S' ⊆ S → T' ⊆ T → S' = S ∧ T' = T

open Classical in
/-- The irreducible components of `A`. -/
def irreducibleComponents (r : ℕ) (A : Matrix m m ℕ) : Finset (Finset m × Finset m) :=
  univ.filter fun c => IsIrreducibleComponent r A c.1 c.2

/-- **The irreducible components form a 2-partition** (§5.1): the blocks
`{0} × S ∪ {1} × T` are the blocks of a 2-partition of `m`. -/
theorem exists_rPartition_irreducibleComponents {r : ℕ} (hr : 1 ≤ r) (A : Matrix m m ℕ)
    (hrow : ∀ i, ∑ j, A i j = r) (hcol : ∀ j, ∑ i, A i j = r) :
    ∃ π : RPartition 2 m, π.1.parts = (irreducibleComponents r A).image fun c =>
      c.1.map (Function.Embedding.sectR 0 m) ∪ c.2.map (Function.Embedding.sectR 1 m) := by
  sorry

open Classical in
/-- `f_r(n)`: the number of irreducible matrices in `𝓜(n, r)` (§5.2). -/
def irreducibleCount (r n : ℕ) : ℕ :=
  ((lineSumMatrices n r).filter fun A => IsIrreducibleComponent r A univ univ).card

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- `∑ a(n) xⁿ/n!²`. -/
def sqFactorialEGF (a : ℕ → K) : K⟦X⟧ :=
  PowerSeries.mk fun n => algebraMap ℚ K ((n.factorial : ℚ) ^ 2)⁻¹ * a n

/-- **Proposition 5.5.8** (§5.2), for weights `t : ℕ → K`. -/
theorem sqFactorialEGF_lineSum_eq_exp {r : ℕ} (hr : 1 ≤ r) (t : ℕ → K) :
    sqFactorialEGF (fun n => ∑ A ∈ lineSumMatrices n r,
        ∏ c ∈ irreducibleComponents r A, t c.1.card) =
      (exp K).subst (sqFactorialEGF fun n => (irreducibleCount r n : K) * t n) := by
  sorry

open Classical in
/-- **Corollary 5.5.9** (§5.2). -/
theorem sqFactorialEGF_lineSumMatrices {r : ℕ} (hr : 1 ≤ r) :
    sqFactorialEGF (fun n => ((lineSumMatrices n r).card : K)) =
        (exp K).subst (sqFactorialEGF fun n => (irreducibleCount r n : K)) ∧
      sqFactorialEGF (fun n => (((lineSumMatrices n r).filter fun A => ∀ i j, A i j ≠ r).card : K)) =
        (exp K).subst (-X) * sqFactorialEGF (fun n => ((lineSumMatrices n r).card : K)) := by
  sorry

/-- Every matrix with line sums `2` is a sum of two permutation matrices (§5.3). -/
theorem exists_eq_permMatrix_add_permMatrix {n : ℕ} {A : Matrix (Fin n) (Fin n) ℕ}
    (hA : A ∈ lineSumMatrices n 2) :
    ∃ σ τ : Equiv.Perm (Fin n), A = σ.permMatrix ℕ + τ.permMatrix ℕ := by
  sorry

/-- `2 f_2(n) = n! (n − 1)!` for `n ≥ 2` (§5.3). -/
theorem two_mul_irreducibleCount_two {n : ℕ} (hn : 2 ≤ n) :
    2 * irreducibleCount 2 n = n.factorial * (n - 1).factorial := by
  sorry

/-- **Proposition 5.5.10** (§5.3). -/
theorem sqFactorialEGF_lineSum_two (t : ℕ → K) :
    sqFactorialEGF (fun n => ∑ A ∈ lineSumMatrices n 2,
        ∏ c ∈ irreducibleComponents 2 A, t c.1.card) =
      (exp K).subst (PowerSeries.mk fun n =>
        if n = 1 then t 1 else if n = 0 then 0 else algebraMap ℚ K (2 * n : ℚ)⁻¹ * t n) := by
  sorry

open Classical in
/-- **Corollary 5.5.11** (§5.3): `∑ H(n,2) xⁿ/n!² = (1 − x)^{−1/2} e^{x/2}` and
`∑ H*(n,2) xⁿ/n!² = (1 − x)^{−1/2} e^{−x/2}`. -/
theorem sqFactorialEGF_lineSumMatrices_two :
    sqFactorialEGF (fun n => ((lineSumMatrices n 2).card : K)) =
        rescale (-1 : K) (binomialSeries K (-1 / 2 : ℚ)) * rescale (algebraMap ℚ K (1 / 2)) (exp K) ∧
      sqFactorialEGF (fun n => (((lineSumMatrices n 2).filter fun A => ∀ i j, A i j ≠ 2).card : K)) =
        rescale (-1 : K) (binomialSeries K (-1 / 2 : ℚ)) *
          rescale (algebraMap ℚ K (-1 / 2)) (exp K) := by
  sorry

end Layer5

end TauCetiRoadmap.ExponentialStructuresAndPartitionLattice
