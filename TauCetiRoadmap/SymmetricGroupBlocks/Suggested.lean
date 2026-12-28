module

public import Mathlib
public import TauCeti.Combinatorics.Enumerative.Partition.Dominance
public import TauCeti.Combinatorics.Young.RimHook
public import TauCeti.RepresentationTheory.Symmetric.SignCharacter
public import TauCeti.RepresentationTheory.Symmetric.Specht.Module
public import TauCeti.RingTheory.CompositionSeries.Multiplicity
public import TauCeti.RingTheory.Idempotents.Primitive.Basic

/-!
# Modular representations and blocks of symmetric groups

`README.md` is the definitive roadmap. This file gives suggested forms for selected targets.
The README specifies the following headline targets in prose. They are not stated here,
because their carriers (the Brauer projection and `IsDefectGroup` of
ModularCharactersAndBlocks §§6.1–6.2, and the Murphy basis) are not declarations of the
pinned Tau Ceti.

* The Cartan identity `C = Dᵀ D` in §1.4 specializes Brauer reciprocity
  (ModularCharactersAndBlocks §3.1) to the Specht lattices and the projective covers of
  the labelled simples. The native Cartan matrix has the projective label in the column.
* The comparison in §1.5 transports the Murphy cell module of TypeAHeckeAlgebras §1.2 at `q = 1`
  along `groupAlgebraEquiv` and identifies it with the dual of the row Specht module.
* The identity `Br_Q(e_κ(Ω)) = e_κ(Ω^Q)` in §2.3 uses the Brauer projection of
  ModularCharactersAndBlocks §6.1 and the inclusion of permutations of the fixed letters
  into the centralizer.
  `brauerProjection_ne_zero_iff` states its nonvanishing criterion in coefficients.
* The defect-group formula in §2.3 uses that supplier's §6.2 predicate `IsDefectGroup` for
  maximality among the `p`-subgroups with nonzero Brauer image. The defect groups are the
  conjugates of a Sylow `p`-subgroup on `n − |κ|` letters.
-/

public section

namespace TauCetiRoadmap.SymmetricGroupBlocks

open TauCeti

/-! ## Layer 0. Cores and residue counts -/

/-- One step from the outer diagram to the diagram left after removing a rim hook of size `p`. -/
def RemovesHook (p : ℕ) (outer inner : YoungDiagram) : Prop :=
  outer.IsRimHook inner ∧ outer.card = inner.card + p

/-- Iterated removal ends at the irreducible diagram `κ`. The starting diagram is `shape`. -/
def IsCoreOf (p : ℕ) (κ shape : YoungDiagram) : Prop :=
  Relation.ReflTransGen (RemovesHook p) shape κ ∧ ∀ ν, ¬ RemovesHook p κ ν

/-- Removing rim hooks of size `p` in any order gives a unique core. -/
theorem existsUnique_core (p : ℕ) [Fact p.Prime] (shape : YoungDiagram) :
    ∃! κ, IsCoreOf p κ shape := sorry

/-- Equality of these natural-valued counts compares the full multiset of residues. -/
def residueCount (p : ℕ) (shape : YoungDiagram) (i : ZMod p) : ℕ :=
  (shape.cells.filter fun a ↦ (YoungDiagram.cellContent a : ZMod p) = i).card

/-- Two partitions of the same size have the same residue counts exactly when they share a core. -/
theorem residueCount_eq_iff_common_core {p n : ℕ} [Fact p.Prime] (μ ν : n.Partition) :
    residueCount p (.ofPartition μ) = residueCount p (.ofPartition ν) ↔
      ∃ κ, IsCoreOf p κ (.ofPartition μ) ∧ IsCoreOf p κ (.ofPartition ν) := sorry

/-! ## Layer 1. Specht modules, simple labels and decomposition numbers -/

/-- Standard polytabloids form a basis of the Specht submodule over any commutative ring. -/
theorem exists_standardPolytabloidBasis (R : Type*) [CommRing R] (shape : YoungDiagram) :
    ∃ b : Module.Basis (StandardYoungTableau shape) R
          (spechtSubrepresentation (R := R) shape).toSubmodule,
      ∀ t, (b t).val = YoungTableau.polytabloid (R := R) t.toTableau := sorry

/-- Pull the tabloid orthogonal back along the inclusion of the Specht module. -/
noncomputable def formRadical (R : Type*) [CommRing R] {n : ℕ} (μ : n.Partition) :
    Subrepresentation (spechtModule (R := R) μ).ρ :=
  let S := spechtSubrepresentation (R := R) (YoungDiagram.ofPartition μ)
  let O := orthogonalSubrepresentation S
  { toSubmodule := O.toSubmodule.comap S.toSubmodule.subtype
    apply_mem_toSubmodule g _ hx :=
      O.apply_mem_toSubmodule ((finCongr (YoungDiagram.card_ofPartition μ).symm).permCongrHom g) hx }

/-- Membership can be tested against the tabloid form on every Specht vector. -/
theorem mem_formRadical_iff (R : Type*) [CommRing R] {n : ℕ} (μ : n.Partition)
    (v : spechtModule (R := R) μ) :
    v ∈ formRadical R μ ↔ ∀ w : spechtModule (R := R) μ,
      tabloidForm (R := R) (shapePartition (.ofPartition μ)) w.val v.val = 0 := by
  change v.val ∈ (orthogonalSubrepresentation
    (spechtSubrepresentation (R := R) (.ofPartition μ))).toSubmodule ↔ _
  rw [toSubmodule_orthogonalSubrepresentation, LinearMap.BilinForm.mem_orthogonal_iff]
  exact ⟨fun h w ↦ h w.val w.property, fun h x hx ↦ h ⟨x, hx⟩⟩

/-- §1.2, James's Theorem 8.15 over a commutative ring. For transposed shapes the Specht module of
one is the dual of the other, twisted by the sign. The twist is written on the intertwining
identity, and the dual carries the contragredient action. -/
theorem exists_linearEquiv_dual_transpose (R : Type*) [CommRing R] {n : ℕ} (μ ν : n.Partition)
    (h : YoungDiagram.ofPartition ν = (YoungDiagram.ofPartition μ).transpose) :
    ∃ e : spechtModule (R := R) μ ≃ₗ[R] Module.Dual R (spechtModule (R := R) ν),
      ∀ (g : Equiv.Perm (Fin n)) (v : spechtModule (R := R) μ),
        e ((spechtModule (R := R) μ).ρ g v) =
          (signLinearCharacter R (Fin n) g : R) •
            Representation.dual (spechtModule (R := R) ν).ρ g (e v) := sorry

section Simples

variable {p n : ℕ} [Fact p.Prime] (k : Type*) [Field k] [CharP k p]

/-- §1.3. The form quotient of a row Specht module is nonzero exactly for a `p`-regular partition. -/
theorem nontrivial_quotient_iff (μ : n.Partition) :
    Nontrivial ((spechtModule (R := k) μ) ⧸ (formRadical k μ).toSubmodule) ↔
      μ ∈ Nat.Partition.countRestricted n p := sorry

/-- §§1.2–1.3. For a `p`-regular partition the form quotient is irreducible. -/
theorem irreducible_quotient (μ : n.Partition) (hμ : μ ∈ Nat.Partition.countRestricted n p) :
    (formRadical k μ).quotient.IsIrreducible := sorry

/-- §1.3. Every irreducible representation is equivalent to the form quotient of a unique
`p`-regular partition. -/
theorem existsUnique_simple_label {V : Type*} [AddCommGroup V] [Module k V]
    (ρ : Representation k (Equiv.Perm (Fin n)) V) (hρ : ρ.IsIrreducible) :
    ∃! μ : ↥(Nat.Partition.countRestricted n p),
      Nonempty (ρ.Equiv (formRadical k μ.val).quotient) := sorry

/-- The row is an arbitrary ordinary label. The column lies in `countRestricted`, so it is
`p`-regular: an upper simple label in the sense of the README. -/
noncomputable def decompositionNumber (ν : n.Partition) (μ : ↥(Nat.Partition.countRestricted n p)) :
    ℕ := by
  let A := MonoidAlgebra k (Equiv.Perm (Fin n))
  let ρ : Representation k (Equiv.Perm (Fin n)) (spechtModule (R := k) ν) :=
    (spechtModule (R := k) ν).ρ
  letI : FiniteDimensional k ρ.asModule := Module.Finite.equiv ρ.asModuleEquiv.symm
  letI : IsNoetherian A ρ.asModule := isNoetherian_of_tower k inferInstance
  letI : IsArtinian A ρ.asModule := isArtinian_of_tower k inferInstance
  exact jordanHolderMultiplicity A ρ.asModule (formRadical k μ.val).quotient.asModule

/-- §1.4. An upper simple label occurring in a row Specht module dominates its shape. -/
theorem dominates_of_decompositionNumber_ne_zero (ν : n.Partition)
    (μ : ↥(Nat.Partition.countRestricted n p)) (h : decompositionNumber k ν μ ≠ 0) :
    μ.val.Dominates ν := sorry

/-- §1.4. For a `p`-regular partition, the Specht module contains the simple of its own label
with multiplicity one. -/
theorem decompositionNumber_self (μ : ↥(Nat.Partition.countRestricted n p)) :
    decompositionNumber k μ.val μ = 1 := sorry

/-- §1.5. A partition `ν` is `p`-restricted when its transposed shape is the shape of a `p`-regular
`μ`. Its Specht module then has exactly one irreducible subrepresentation, the lower-label simple
`D_ν`. -/
theorem existsUnique_irreducible_subrepresentation (μ : ↥(Nat.Partition.countRestricted n p))
    (ν : n.Partition)
    (h : YoungDiagram.ofPartition ν = (YoungDiagram.ofPartition μ.val).transpose) :
    ∃! U : Subrepresentation (spechtModule (R := k) ν).ρ, U.toRepresentation.IsIrreducible := sorry

/-- §1.5, `D_ν ≅ D^μ ⊗ sgn`. The form quotient of the transposed shape embeds in `S^ν` after the
sign twist. By the previous theorem its image is the socle. -/
theorem exists_injective_signTwisted_map (μ : ↥(Nat.Partition.countRestricted n p))
    (ν : n.Partition)
    (h : YoungDiagram.ofPartition ν = (YoungDiagram.ofPartition μ.val).transpose) :
    ∃ f : (spechtModule (R := k) μ.val ⧸ (formRadical k μ.val).toSubmodule) →ₗ[k]
        spechtModule (R := k) ν,
      Function.Injective f ∧ ∀ (g : Equiv.Perm (Fin n))
          (x : spechtModule (R := k) μ.val ⧸ (formRadical k μ.val).toSubmodule),
        f ((formRadical k μ.val).quotient g x) =
          (signLinearCharacter k (Fin n) g : k) • (spechtModule (R := k) ν).ρ g (f x) := sorry

end Simples

/-! ## Layer 2. Core blocks, Brauer images and regularization -/

section Blocks

variable {p n : ℕ} {k : Type*} [Field k]

/-- Position of a block idempotent in the ordinary partition labelling, tested on modular Spechts. -/
def IsCoreBlock (p : ℕ) (κ : YoungDiagram)
    (e : Subalgebra.center k (MonoidAlgebra k (Equiv.Perm (Fin n)))) : Prop := by
  classical
  exact IsPrimitiveIdempotent e ∧ ∀ μ : n.Partition,
    Representation.asAlgebraHom (spechtModule (R := k) μ).ρ e.val =
      if IsCoreOf p κ (.ofPartition μ) then 1 else 0

variable [Fact p.Prime] [CharP k p]

/-- §2.2. Each admissible core determines a unique primitive central idempotent acting as the
identity on Specht modules with that core and as zero on the others. -/
theorem existsUnique_coreBlock (κ : YoungDiagram) (hκ : ∀ ν, ¬ RemovesHook p κ ν)
    (hsize : κ.card ≤ n) (hcong : p ∣ n - κ.card) :
    ∃! e : Subalgebra.center k (MonoidAlgebra k (Equiv.Perm (Fin n))), IsCoreBlock p κ e := sorry

/-- §2.3. A core-block idempotent has a nonzero coefficient on the centralizer of `Q`
exactly when `Q` fixes at least as many letters as the size of the core. -/
theorem brauerProjection_ne_zero_iff {κ : YoungDiagram}
    {e : Subalgebra.center k (MonoidAlgebra k (Equiv.Perm (Fin n)))} (he : IsCoreBlock p κ e)
    (Q : Subgroup (Equiv.Perm (Fin n))) (hQ : IsPGroup p Q) :
    (∃ c : Subgroup.centralizer (Q : Set (Equiv.Perm (Fin n))), e.val.coeff c.val ≠ 0) ↔
      κ.card ≤ Nat.card {a : Fin n // ∀ g : Q, (g : Equiv.Perm (Fin n)) a = a} := sorry

end Blocks

/-! ### §2.4. James's regularization theorem -/

section Regularization

variable {p n : ℕ} [Fact p.Prime] (k : Type*) [Field k] [CharP k p]

/-- §2.4. The number of cells of a diagram on the ladder `m`. The cell in row `a` and column `b`,
both counted from zero, lies on the ladder `a + 1 + (p - 1) * b`. -/
def ladderCount (p : ℕ) (shape : YoungDiagram) (m : ℕ) : ℕ :=
  (shape.cells.filter fun c ↦ c.1 + 1 + (p - 1) * c.2 = m).card

/-- A `p`-regular partition with the ladder counts of `ν`. The next theorem shows that there is
exactly one: the regularization of `ν`. -/
def IsRegularization (p : ℕ) {n : ℕ} (ν : n.Partition)
    (μ : ↥(Nat.Partition.countRestricted n p)) : Prop :=
  ∀ m, ladderCount p (.ofPartition μ.val) m = ladderCount p (.ofPartition ν) m

/-- Every partition has exactly one `p`-regular partition with the same ladder counts. -/
theorem existsUnique_isRegularization (ν : n.Partition) :
    ∃! μ : ↥(Nat.Partition.countRestricted n p), IsRegularization p ν μ := sorry

/-- James's regularization theorem: the regularization occurs once. -/
theorem decompositionNumber_of_isRegularization (ν : n.Partition)
    (μ : ↥(Nat.Partition.countRestricted n p)) (h : IsRegularization p ν μ) :
    decompositionNumber k ν μ = 1 := sorry

/-- James's regularization theorem: every other constituent label dominates the regularization. -/
theorem dominates_of_isRegularization_of_decompositionNumber_ne_zero (ν : n.Partition)
    (ρ μ : ↥(Nat.Partition.countRestricted n p)) (h : IsRegularization p ν ρ)
    (hd : decompositionNumber k ν μ ≠ 0) : μ.val.Dominates ρ.val := sorry

end Regularization

end TauCetiRoadmap.SymmetricGroupBlocks
