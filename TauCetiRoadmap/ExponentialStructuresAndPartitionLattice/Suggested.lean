import Mathlib
import TauCeti.Order.Pi
import TauCeti.RingTheory.PowerSeries.Coordinate.Basic

/-!
# Exponential structures and multiplicative functions on the partition lattice: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the explicit interval
decomposition of the partition lattice on `Finpartition` and on `Setoid`, and relabelling (§1.1);
intervals, minimal elements and maximal chains of finite products (§1.2); the uniqueness of the
factors of a product of partition lattices (§1.3); multiplicative sequences of incidence functions
with their composition law, units and inverses (§2.1); the composition monoid
`FormalSubstitution` and its units (§2.2); the convolution theorem as a monoid anti-isomorphism,
with its coefficient form through partial Bell polynomials and the values at `δ`, `ζ` and `μ`
(§2.3); lower-interval sums, their product rule and their identification with Bell matrices
(§2.4); exponential structures with their denominators and types (§3.1); the count by type and
the compositional formula (§3.2); r-partitions (§3.3); components of line-sum matrices and their
2-partition (§4.1); the exponential formula for line-sum matrices (§4.2); line sum two (§4.3).

The monoid laws of `FormalSubstitution`, the closure of `multiplicativeSubmonoid`, `Pi.isMin_iff`
and `isMultiplicativeWith_zeta` (the last two are sanity checks) carry real proofs.

Local copies, to be replaced by the supplier's declaration: `egf` is a verbatim copy of the
definition of ExponentialFormulaAndLabelledStructures §1.1; `partialBell` of
`MvPolynomial.partialBell` of BellPolynomialsAndRiordanArrays §4.1 and `expRiordanArray` of its
§6.1; `magicCount` of the count of magic squares of LatticePointEnumeration §6.1;
`lineSumMatrices` is the finite set of magic squares that `magicCount` counts
(`card_lineSumMatrices`). The lattice structure of `Finpartition`
(GradedPosetsAndGeometricLattices §1.2) is not at the pins; no statement below needs more than the
partial order, which Mathlib has. The locally finite order on the partition lattices is the one of
a finite partial order, `Fintype.toLocallyFiniteOrder`.

Owned by other roadmaps and not restated here: the count of set partitions by block type
(BellPolynomialsAndRiordanArrays §4.2, used in §3.2); the upper and lower intervals
`Finpartition.exists_orderIso_Ici`, `Finpartition.exists_orderIso_Iic`
(GradedPosetsAndGeometricLattices §1.2, on which §1.1 builds); the unit criterion of an incidence
algebra (IncidenceAlgebrasAndBinomialPosets §1.2, used in §2.1). Not statable at the pins, and
therefore not stated: the compatibility of the `Setoid` form of §1.1 with the `Finpartition` form,
which needs the isomorphism `Finpartition.exists_orderIso_setoid` of
GradedPosetsAndGeometricLattices §1.2.
-/

noncomputable section

open Finset PowerSeries

namespace TauCetiRoadmap.ExponentialStructuresAndPartitionLattice

/-! ## Conventions and local copies -/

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

/-- Verbatim local copy of `MvPolynomial.partialBell` of BellPolynomialsAndRiordanArrays §4.1:
`B_{n,k}(x₁, x₂, …)`, the sum over the partitions of `Fin n` into `k` blocks of `∏ x_{#B}`. -/
def partialBell (R : Type*) [CommSemiring R] (n k : ℕ) : MvPolynomial ℕ R :=
  ∑ P ∈ (univ : Finset (Finpartition (univ : Finset (Fin n)))).filter (fun P ↦ P.parts.card = k),
    ∏ B ∈ P.parts, MvPolynomial.X B.card

/-- Verbatim local copy of `expRiordanArray` of BellPolynomialsAndRiordanArrays §6.1:
`[g, f]_{n,k} = n!/k! [tⁿ] g fᵏ`. -/
def expRiordanArray {A : Type*} [CommRing A] [Algebra ℚ A] (g f : A⟦X⟧) : Matrix ℕ ℕ A :=
  fun n k ↦ algebraMap ℚ A ((n.factorial : ℚ) / k.factorial) * coeff n (g * f ^ k)

/-! ## Layer 1: the partition lattice and finite products -/

section Layer1

variable {α : Type*} [DecidableEq α]

/-- **The interval decomposition (5.11)** (§1.1): for `σ ≤ π`, the interval `[σ, π]` is the
product, over the blocks `B` of `π`, of the partition lattices of the set of blocks of `σ`
contained in `B`. The blocks of the `B`-component of `τ` are the sets of blocks of `σ` contained in
one block of `τ` inside `B`. -/
theorem Finpartition.exists_orderIso_Icc {s : Finset α} {σ π : Finpartition s} (h : σ ≤ π) :
    ∃ e : Set.Icc σ π ≃o ((B : π.parts) → Finpartition (σ.parts.filter (· ⊆ (B : Finset α)))),
      ∀ (τ : Set.Icc σ π) (B : π.parts),
        (e τ B).parts = ((τ : Finpartition s).parts.filter (· ⊆ (B : Finset α))).image
          fun D => σ.parts.filter (· ⊆ D) := by
  sorry

/-- Relabelling (§1.1): an equivalence carries the partitions of `s` onto the partitions of its
image, block by block, as an order isomorphism. -/
theorem Finpartition.exists_orderIso_map_equiv {β : Type*} [DecidableEq β] (e : α ≃ β)
    (s : Finset α) :
    ∃ E : Finpartition s ≃o Finpartition (s.map e.toEmbedding),
      ∀ P : Finpartition s, (E P).parts = P.parts.image (·.map e.toEmbedding) := by
  sorry

/-- **The interval decomposition on `Setoid`** (§1.1), the form in which MobiusFunctionsOfLattices
§4.1 proves the same decomposition on `Setoid` for its own use. Two classes of `σ` are related by
the `c`-component of `τ` when they lie in one class of `τ`. -/
theorem Setoid.exists_orderIso_Icc [Finite α] {σ π : Setoid α} (h : σ ≤ π) :
    ∃ e : Set.Icc σ π ≃o
        ((c : π.classes) → Setoid {x : Set α // x ∈ σ.classes ∧ x ⊆ (c : Set α)}),
      ∀ (τ : Set.Icc σ π) (c : π.classes) (x y : {x : Set α // x ∈ σ.classes ∧ x ⊆ (c : Set α)}),
        (e τ c) x y ↔ ∃ d ∈ (τ : Setoid α).classes, (x : Set α) ⊆ d ∧ (y : Set α) ⊆ d := by
  sorry

/-- Intervals of a product (§1.2). -/
theorem Pi.nonempty_orderIso_Icc {ι : Type*} {P : ι → Type*} [∀ i, PartialOrder (P i)]
    (x y : ∀ i, P i) :
    Nonempty (Set.Icc x y ≃o ∀ i, Set.Icc (x i) (y i)) := by
  sorry

/-- Lower sets of a product (§1.2). -/
theorem Pi.nonempty_orderIso_Iic {ι : Type*} {P : ι → Type*} [∀ i, PartialOrder (P i)]
    (x : ∀ i, P i) :
    Nonempty (Set.Iic x ≃o ∀ i, Set.Iic (x i)) := by
  sorry

/-- Minimal elements of a product (§1.2): a sanity check, one direction being Tau Ceti's
`IsMin.apply`. The count `Pi.card_isMin` is the target. -/
theorem Pi.isMin_iff {ι : Type*} {P : ι → Type*} [∀ i, PartialOrder (P i)] (x : ∀ i, P i) :
    IsMin x ↔ ∀ i, IsMin (x i) :=
  ⟨fun h i => h.apply i, fun h _ hy i => h i (hy i)⟩

/-- The number of minimal elements of a finite product of finite posets is the product of the
numbers of minimal elements (§1.2). -/
theorem Pi.card_isMin {ι : Type*} [Fintype ι] {P : ι → Type*} [∀ i, PartialOrder (P i)]
    [∀ i, Fintype (P i)] :
    Nat.card {x : ∀ i, P i // IsMin x} = ∏ i, Nat.card {y : P i // IsMin y} := by
  sorry

/-- Maximal chains of a product of partition lattices (§1.2): `1 + ∑ (b j − 1)` elements. -/
theorem ncard_of_isMaxChain_pi {m : ℕ} (b : Fin m → ℕ) (hb : ∀ j, 0 < b j)
    {c : Set ((j : Fin m) → PartitionLattice (b j))} (hc : IsMaxChain (· ≤ ·) c) :
    c.ncard = 1 + ∑ j, (b j - 1) := by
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

/-- Sanity check of `IsMultiplicativeWith` (§2.1): the zeta function is multiplicative with
the constant `1`; both sides are `1`. -/
theorem isMultiplicativeWith_zeta :
    IsMultiplicativeWith (fun _ => IncidenceAlgebra.zeta R : PartitionIncidence R) 1 := by
  intro n σ π h
  simp [IncidenceAlgebra.zeta_apply, h]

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
  mul_mem' := fun ⟨_, hf⟩ ⟨_, hg⟩ => ⟨_, isMultiplicativeWith_mul hf hg⟩
  one_mem' := ⟨_, isMultiplicativeWith_one⟩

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
  mul_assoc φ ψ χ := FormalSubstitution.ext
    (subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' ψ.constantCoeff_toPowerSeries)
      (HasSubst.of_constantCoeff_zero' χ.constantCoeff_toPowerSeries) _)
  one_mul φ := FormalSubstitution.ext
    (subst_X (HasSubst.of_constantCoeff_zero' φ.constantCoeff_toPowerSeries))
  mul_one φ := FormalSubstitution.ext (X_subst (f := φ.toPowerSeries))

/-- The units of the composition monoid are the formal coordinates (§2.2). -/
theorem nonempty_mulEquiv_units :
    Nonempty (TauCeti.FormalCoordinate R ≃* (FormalSubstitution R)ˣ) := by
  sorry

/-- An element is a unit exactly when its linear coefficient is (§2.2). -/
theorem isUnit_iff (φ : FormalSubstitution R) : IsUnit φ ↔ IsUnit (coeff 1 φ.toPowerSeries) := by
  sorry

end FormalSubstitution

/-- **The composition law in Bell form** (§2.3): `(F G)_n(⊥, ⊤) = ∑_k g(k) B_{n,k}(f(1), f(2), …)`
for `n ≥ 1`. -/
theorem IsMultiplicativeWith.mul_apply_bot_top {F G : PartitionIncidence R} {f g : ℕ → R}
    (hF : IsMultiplicativeWith F f) (hG : IsMultiplicativeWith G g) {n : ℕ} (hn : 1 ≤ n) :
    (F * G) n ⊥ ⊤ = ∑ k ∈ range (n + 1), g k * MvPolynomial.eval f (partialBell R n k) := by
  sorry

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- The exponential series `E_F = ∑_{n ≥ 1} F_n(⊥, ⊤) xⁿ/n!`, starting at size one (§2.3). -/
def multiplicativeEGF (F : PartitionIncidence K) : K⟦X⟧ :=
  egf fun n => if n = 0 then 0 else F n ⊥ ⊤

/-- **Theorem 5.1.11, first part** (§2.3). -/
theorem bijOn_multiplicativeEGF :
    Set.BijOn (multiplicativeEGF (K := K)) {F | IsMultiplicative F}
      {P | constantCoeff P = 0} := by
  sorry

/-- **Theorem 5.1.11, second part** (§2.3): `E_{FG} = E_G(E_F)`; the order is reversed. No unit
hypothesis: it holds when `f(1) = 0`. -/
theorem multiplicativeEGF_mul {F G : PartitionIncidence K} (hF : IsMultiplicative F)
    (hG : IsMultiplicative G) :
    multiplicativeEGF (F * G) = (multiplicativeEGF G).subst (multiplicativeEGF F) := by
  sorry

/-- **Theorem 5.1.11 as an anti-isomorphism of monoids** (§2.3). -/
theorem exists_mulEquiv_multiplicativeEGF :
    ∃ e : multiplicativeSubmonoid K ≃* (FormalSubstitution K)ᵐᵒᵖ,
      ∀ F, (e F).unop.toPowerSeries = multiplicativeEGF (F : PartitionIncidence K) := by
  sorry

/-- `E_δ = x` (§2.3). -/
theorem multiplicativeEGF_one : multiplicativeEGF (1 : PartitionIncidence K) = X := by
  sorry

/-- `E_ζ = eˣ − 1` (§2.3). -/
theorem multiplicativeEGF_zeta :
    multiplicativeEGF (fun _ => IncidenceAlgebra.zeta K : PartitionIncidence K) =
      exp K - 1 := by
  sorry

/-- `E_μ = log(1 + x)` (§2.3). -/
theorem multiplicativeEGF_mu :
    multiplicativeEGF (fun _ => IncidenceAlgebra.mu K : PartitionIncidence K) = log K := by
  sorry

/-- The lower-interval sum at `k` blocks: `L(F)_{n,k} = ∑_{π ∈ Π_n, #π = k} F_n(⊥, π)` (§2.4). -/
def lowerIntervalSum (F : PartitionIncidence R) (n k : ℕ) : R :=
  ∑ π ∈ (univ : Finset (PartitionLattice n)).filter (fun π => π.parts.card = k), F n ⊥ π

/-- Lower-interval sums of a multiplicative sequence are partial Bell polynomials (§2.4). -/
theorem IsMultiplicativeWith.lowerIntervalSum_eq {F : PartitionIncidence R} {f : ℕ → R}
    (hF : IsMultiplicativeWith F f) (n k : ℕ) :
    lowerIntervalSum F n k = MvPolynomial.eval f (partialBell R n k) := by
  sorry

/-- **The product rule** (§2.4): `L(F G) = L(F) L(G)` when `G` is multiplicative, in the same
order as the incidence product. -/
theorem lowerIntervalSum_mul {F G : PartitionIncidence R} (hG : IsMultiplicative G) (n k : ℕ) :
    lowerIntervalSum (F * G) n k =
      ∑ j ∈ range (n + 1), lowerIntervalSum F n j * lowerIntervalSum G j k := by
  sorry

/-- **Lower-interval sums are Bell matrix entries** (§2.4): `L(F)_{n,k} = [1, E_F]_{n,k}`. -/
theorem IsMultiplicative.lowerIntervalSum_eq_expRiordanArray {F : PartitionIncidence K}
    (hF : IsMultiplicative F) (n k : ℕ) :
    lowerIntervalSum F n k = expRiordanArray 1 (multiplicativeEGF F) n k := by
  sorry

end Layer2

/-! ## Layer 3: exponential structures -/

section Layer3

/-- **Exponential structure** (§3.1), with the simultaneous reading of (E3): one list `b` serves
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

/-- **The separate reading of (E3) is equivalent** (§3.1): given (E0)–(E2), the lower-set half of
(E3) with `∑ b = n` implies the interval half with the same list. -/
theorem isExponentialStructure_iff :
    IsExponentialStructure Q ↔
      Fintype.card (Q 0) = 1 ∧ (∀ n, ∃ t : Q n, ∀ x, x ≤ t) ∧
      (∀ n, 1 ≤ n → ∀ c : Set (Q n), IsMaxChain (· ≤ ·) c → c.ncard = n) ∧
      (∀ n (π : Q n), ∃ k, Nonempty (Set.Ici π ≃o PartitionLattice k)) ∧
      (∀ n (π : Q n), ∃ (m : ℕ) (b : Fin m → ℕ), (∀ j, 0 < b j) ∧ ∑ j, b j = n ∧
        Nonempty (Set.Iic π ≃o ((j : Fin m) → Q (b j)))) := by
  sorry

/-- The partition lattices form an exponential structure (§3.1). -/
theorem isExponentialStructure_partitionLattice : IsExponentialStructure PartitionLattice := by
  sorry

/-- The denominator `M(n)`: the number of minimal elements of `Q_n` (§3.1). -/
def denom (Q : ℕ → Type*) [∀ n, PartialOrder (Q n)] [∀ n, Fintype (Q n)] (n : ℕ) : ℕ :=
  Nat.card {ρ : Q n // IsMin ρ}

/-- Every element of a finite poset lies above a minimal element (§3.1). -/
theorem exists_isMin_le {n : ℕ} (π : Q n) : ∃ ρ, ρ ≤ π ∧ IsMin ρ := by
  obtain ⟨ρ, hle, hρ⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : Q n => True) π trivial
  exact ⟨ρ, hle, fun x hx => hρ.2 trivial hx⟩

/-- The type `λ(π)` of an element (§3.1): the parts of the list `b` that (E3) provides for a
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

/-- The type does not depend on the choices (§3.1): every list `b` with positive values, sum `n`
and `[ρ, π] ≃o ∏ Π_{b j}` for some minimal `ρ ≤ π` has the parts of `λ(π)` as its values. -/
theorem IsExponentialStructure.map_eq_type_parts (hQ : IsExponentialStructure Q) {n : ℕ}
    {π ρ : Q n} (hρ : IsMin ρ) (hle : ρ ≤ π) {m : ℕ} (b : Fin m → ℕ) (hb : ∀ j, 0 < b j)
    (hsum : ∑ j, b j = n)
    (e : Nonempty (Set.Icc ρ π ≃o ((j : Fin m) → PartitionLattice (b j)))) :
    univ.val.map b = (hQ.type π).parts := by
  sorry

/-- `[π, ⊤] ≃o Π_{|π|}`, with `|π|` the number of parts of the type (§3.1). -/
theorem IsExponentialStructure.nonempty_orderIso_Ici (hQ : IsExponentialStructure Q) {n : ℕ}
    (π : Q n) :
    Nonempty (Set.Ici π ≃o PartitionLattice (Multiset.card (hQ.type π).parts)) := by
  sorry

/-- The denominator weighted series `∑ a(n) xⁿ/(n! M(n))` (§3.2). -/
def denomEGF (Q : ℕ → Type*) [∀ n, PartialOrder (Q n)] [∀ n, Fintype (Q n)]
    {K : Type*} [CommRing K] [Algebra ℚ K] (a : ℕ → K) : K⟦X⟧ :=
  PowerSeries.mk fun n =>
    algebraMap ℚ K ((n.factorial : ℚ) * denom Q n)⁻¹ * a n

/-- **Lemma 5.5.3** (§3.2), with `∏ (i!)^{a_i} a_i! M(i)^{a_i}` written over the parts of `λ`. -/
theorem IsExponentialStructure.card_type_eq_mul (hQ : IsExponentialStructure Q) {n : ℕ}
    (lam : n.Partition) :
    Nat.card {π : Q n // hQ.type π = lam} *
        ((lam.parts.map fun i => i.factorial * denom Q i).prod *
          ∏ i ∈ lam.parts.toFinset, (lam.parts.count i).factorial) =
      n.factorial * denom Q n := by
  sorry

/-- **Theorem 5.5.4** (§3.2). -/
theorem IsExponentialStructure.denomEGF_eq_subst (hQ : IsExponentialStructure Q)
    {K : Type*} [CommRing K] [Algebra ℚ K] (f g : ℕ → K) (hf : f 0 = 0) :
    denomEGF Q (fun n => ∑ π : Q n,
        g (Multiset.card (hQ.type π).parts) * ((hQ.type π).parts.map f).prod) =
      (egf g).subst (denomEGF Q f) := by
  sorry

/-- **Corollary 5.5.5** (§3.2). -/
theorem IsExponentialStructure.denomEGF_eq_exp (hQ : IsExponentialStructure Q)
    {K : Type*} [CommRing K] [Algebra ℚ K] (f : ℕ → K) (hf : f 0 = 0) :
    denomEGF Q (fun n => ∑ π : Q n, ((hQ.type π).parts.map f).prod) =
      (exp K).subst (denomEGF Q f) := by
  sorry

/-- The `j`-th slice of a set of pairs (§3.3). -/
def slice {r : ℕ} {α : Type*} [DecidableEq α] (B : Finset (Fin r × α)) (j : Fin r) : Finset α :=
  (B.filter fun x => x.1 = j).image Prod.snd

/-- A partition of `Fin r × α` is balanced when the slices of each block have equal size. -/
def IsBalanced {r : ℕ} {α : Type*} [Fintype α] [DecidableEq α]
    (P : Finpartition (univ : Finset (Fin r × α))) : Prop :=
  ∀ B ∈ P.parts, ∀ i j : Fin r, (slice B i).card = (slice B j).card

/-- **r-partitions** (§3.3): the balanced partitions of `Fin r × α`, ordered by refinement. -/
def RPartition (r : ℕ) (α : Type*) [Fintype α] [DecidableEq α] : Type _ :=
  {P : Finpartition (univ : Finset (Fin r × α)) // IsBalanced P}

instance (r : ℕ) (α : Type*) [Fintype α] [DecidableEq α] : PartialOrder (RPartition r α) :=
  inferInstanceAs (PartialOrder {P : Finpartition (univ : Finset (Fin r × α)) // IsBalanced P})

open Classical in
noncomputable instance (r : ℕ) (α : Type*) [Fintype α] [DecidableEq α] :
    Fintype (RPartition r α) :=
  inferInstanceAs (Fintype {P : Finpartition (univ : Finset (Fin r × α)) // IsBalanced P})

/-- **Example 5.5.2(d)** (§3.3): the r-partitions form an exponential structure. -/
theorem isExponentialStructure_rPartition {r : ℕ} (hr : 1 ≤ r) :
    IsExponentialStructure fun n => RPartition r (Fin n) := by
  sorry

/-- The denominators of r-partitions: `M(n) = n!^(r − 1)` (§3.3). -/
theorem denom_rPartition {r : ℕ} (hr : 1 ≤ r) (n : ℕ) :
    denom (fun n => RPartition r (Fin n)) n = n.factorial ^ (r - 1) := by
  sorry

/-- The type of an r-partition is the multiset of block sizes of any of its slice partitions
(§3.3). -/
theorem type_rPartition {r : ℕ} (hr : 1 ≤ r) {n : ℕ} (π : RPartition r (Fin n)) (j : Fin r) :
    ((isExponentialStructure_rPartition hr).type π).parts =
      π.1.parts.val.map fun B => (slice B j).card := by
  sorry

end Layer3

/-! ## Layer 4: matrices with line sums `r` -/

section Layer4

variable {m : Type*} [Fintype m] [DecidableEq m]

/-- Local copy of the count `H_n(r)` of magic squares of LatticePointEnumeration §6.1. -/
def magicCount (n r : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin n) (Fin n) ℕ // (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r}

/-- The magic squares of size `n` and line sum `r` as a finite set (§4.1). -/
def lineSumMatrices (n r : ℕ) : Finset (Matrix (Fin n) (Fin n) ℕ) :=
  (Fintype.piFinset fun _ => Fintype.piFinset fun _ => range (r + 1)).filter fun A =>
    (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r

/-- `lineSumMatrices n r` is the set counted by `H_n(r)` (§4.1). -/
theorem card_lineSumMatrices (n r : ℕ) : (lineSumMatrices n r).card = magicCount n r := by
  sorry

/-- A component of `A` for the line sum `r` (§4.1). -/
def IsLineSumComponent (r : ℕ) (A : Matrix m m ℕ) (S T : Finset m) : Prop :=
  S.Nonempty ∧ S.card = T.card ∧ (∀ i ∈ S, ∑ j ∈ T, A i j = r) ∧ ∀ j ∈ T, ∑ i ∈ S, A i j = r

/-- An irreducible component (§4.1). -/
def IsIrreducibleComponent (r : ℕ) (A : Matrix m m ℕ) (S T : Finset m) : Prop :=
  IsLineSumComponent r A S T ∧
    ∀ S' T', IsLineSumComponent r A S' T' → S' ⊆ S → T' ⊆ T → S' = S ∧ T' = T

open Classical in
/-- The irreducible components of `A`. -/
def irreducibleComponents (r : ℕ) (A : Matrix m m ℕ) : Finset (Finset m × Finset m) :=
  univ.filter fun c => IsIrreducibleComponent r A c.1 c.2

/-- **The irreducible components form a 2-partition** (§4.1): the blocks
`{0} × S ∪ {1} × T` are the blocks of a 2-partition of `m`. -/
theorem exists_rPartition_irreducibleComponents {r : ℕ} (hr : 1 ≤ r) (A : Matrix m m ℕ)
    (hrow : ∀ i, ∑ j, A i j = r) (hcol : ∀ j, ∑ i, A i j = r) :
    ∃ π : RPartition 2 m, π.1.parts = (irreducibleComponents r A).image fun c =>
      c.1.map (Function.Embedding.sectR 0 m) ∪ c.2.map (Function.Embedding.sectR 1 m) := by
  sorry

open Classical in
/-- `f_r(n)`: the number of irreducible matrices in `𝓜(n, r)` (§4.2). -/
def irreducibleCount (r n : ℕ) : ℕ :=
  ((lineSumMatrices n r).filter fun A => IsIrreducibleComponent r A univ univ).card

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- `∑ a(n) xⁿ/n!²`. -/
def sqFactorialEGF (a : ℕ → K) : K⟦X⟧ :=
  PowerSeries.mk fun n => algebraMap ℚ K ((n.factorial : ℚ) ^ 2)⁻¹ * a n

/-- **Proposition 5.5.8** (§4.2), for weights `t : ℕ → K`. -/
theorem sqFactorialEGF_lineSum_eq_exp {r : ℕ} (hr : 1 ≤ r) (t : ℕ → K) :
    sqFactorialEGF (fun n => ∑ A ∈ lineSumMatrices n r,
        ∏ c ∈ irreducibleComponents r A, t c.1.card) =
      (exp K).subst (sqFactorialEGF fun n => (irreducibleCount r n : K) * t n) := by
  sorry

open Classical in
/-- **Corollary 5.5.9** (§4.2). -/
theorem sqFactorialEGF_lineSumMatrices {r : ℕ} (hr : 1 ≤ r) :
    sqFactorialEGF (fun n => ((lineSumMatrices n r).card : K)) =
        (exp K).subst (sqFactorialEGF fun n => (irreducibleCount r n : K)) ∧
      sqFactorialEGF (fun n => (((lineSumMatrices n r).filter fun A => ∀ i j, A i j ≠ r).card : K)) =
        (exp K).subst (-X) * sqFactorialEGF (fun n => ((lineSumMatrices n r).card : K)) := by
  sorry

/-- Every matrix with line sums `2` is a sum of two permutation matrices (§4.3). -/
theorem exists_eq_permMatrix_add_permMatrix {n : ℕ} {A : Matrix (Fin n) (Fin n) ℕ}
    (hA : A ∈ lineSumMatrices n 2) :
    ∃ σ τ : Equiv.Perm (Fin n), A = σ.permMatrix ℕ + τ.permMatrix ℕ := by
  sorry

/-- The components of `P_σ + P_τ` (§4.3): the nonempty `S` with `σ(S) = T = τ(S)`. -/
theorem isLineSumComponent_permMatrix_add_permMatrix_iff {n : ℕ} (σ τ : Equiv.Perm (Fin n))
    (S T : Finset (Fin n)) :
    IsLineSumComponent 2 (σ.permMatrix ℕ + τ.permMatrix ℕ) S T ↔
      S.Nonempty ∧ S.map σ.toEmbedding = T ∧ S.map τ.toEmbedding = T := by
  sorry

/-- `2 f_2(n) = n! (n − 1)!` for `n ≥ 2` (§4.3). -/
theorem two_mul_irreducibleCount_two {n : ℕ} (hn : 2 ≤ n) :
    2 * irreducibleCount 2 n = n.factorial * (n - 1).factorial := by
  sorry

/-- **Proposition 5.5.10** (§4.3). -/
theorem sqFactorialEGF_lineSum_two (t : ℕ → K) :
    sqFactorialEGF (fun n => ∑ A ∈ lineSumMatrices n 2,
        ∏ c ∈ irreducibleComponents 2 A, t c.1.card) =
      (exp K).subst (PowerSeries.mk fun n =>
        if n = 1 then t 1 else if n = 0 then 0 else algebraMap ℚ K (2 * n : ℚ)⁻¹ * t n) := by
  sorry

open Classical in
/-- **Corollary 5.5.11** (§4.3): `∑ H(n,2) xⁿ/n!² = (1 − x)^{−1/2} e^{x/2}` and
`∑ H*(n,2) xⁿ/n!² = (1 − x)^{−1/2} e^{−x/2}`. -/
theorem sqFactorialEGF_lineSumMatrices_two :
    sqFactorialEGF (fun n => ((lineSumMatrices n 2).card : K)) =
        rescale (-1 : K) (binomialSeries K (-1 / 2 : ℚ)) * rescale (algebraMap ℚ K (1 / 2)) (exp K) ∧
      sqFactorialEGF (fun n => (((lineSumMatrices n 2).filter fun A => ∀ i j, A i j ≠ 2).card : K)) =
        rescale (-1 : K) (binomialSeries K (-1 / 2 : ℚ)) *
          rescale (algebraMap ℚ K (-1 / 2)) (exp K) := by
  sorry

end Layer4

end TauCetiRoadmap.ExponentialStructuresAndPartitionLattice
