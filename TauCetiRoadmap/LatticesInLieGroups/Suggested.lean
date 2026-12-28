module

public import Mathlib
public import TauCeti.MeasureTheory.Group.Lattice
public import TauCeti.Geometry.Lie.InvariantVectorField.Foliation

/-!
# Lattices in Lie groups: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need: closed subgroups of finite covolume (README 1.1), the Fell topology on closed
subsets as a local copy of RandomClosedSetsAndBooleanModels §1.1 (README 2.1), the Chabauty topology
on closed subgroups (README 2.2), Lie groups without compact factors and positively diagonalizable
endomorphisms (README, Conventions), irreducible lattices (README 4.3), and the nilradical of a real
Lie algebra and of a Lie group (README 5.1). Lattices are Tau Ceti's `Subgroup.IsLattice`.

The semisimple quotient of a connected Lie group (README 5.1) and the theorem that a lattice maps
onto a lattice of the semisimple quotient with compact fibres (README 5.4) are not stated: the pins
have no semisimple quotient of a connected Lie group, and its construction in README 5.1, the
kernel of the adjoint action on the noncompact part of `𝔤 ⧸ rad 𝔤`, needs the compact and
noncompact parts of a semisimple real Lie algebra and the adjoint action on them, which the pins do
not have.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.LatticesInLieGroups

open MeasureTheory Topology Set TopologicalSpace
open scoped Pointwise ENNReal NNReal

/-! ## Layer 1: finite covolume, closed orbits and the compactness criterion -/

section FiniteCovolume

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [MeasurableSpace G] [BorelSpace G]

/-- A subgroup has **finite covolume** (README 1.1) when it is closed and the space of its left
cosets carries a nonzero finite measure invariant under left translation. -/
def HasFiniteCovolume (H : Subgroup G) : Prop :=
  IsClosed (H : Set G) ∧ ∃ ν : Measure (G ⧸ H),
    ν ≠ 0 ∧ IsFiniteMeasure ν ∧ SMulInvariantMeasure G (G ⧸ H) ν

variable [LocallyCompactSpace G] [SecondCountableTopology G] [T2Space G]

/-- A discrete subgroup has finite covolume exactly when it is a lattice (README 1.1). -/
theorem hasFiniteCovolume_iff_isLattice (μ : Measure G) [μ.IsHaarMeasure] (Γ : Subgroup G)
    [DiscreteTopology Γ] : HasFiniteCovolume Γ ↔ Γ.IsLattice μ := by sorry

/-- **The compactness criterion** (README 1.2): the image in `G ⧸ Γ` of a set `C` is relatively
compact exactly when the conjugates of the lattice `Γ` by the elements of `C` meet a common
neighbourhood of the identity only in the identity. -/
theorem isCompact_closure_image_iff {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ)
    (C : Set G) :
    IsCompact (closure (((↑) : G → G ⧸ Γ) '' C)) ↔
      ∃ U ∈ 𝓝 (1 : G), ∀ c ∈ C, ∀ γ ∈ Γ, c * γ * c⁻¹ ∈ U → γ = 1 := by sorry

/-- A lattice is uniform exactly when the identity is not a limit of nontrivial conjugates of its
elements (README 1.2). -/
theorem isUniformLattice_iff {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ) :
    Γ.IsUniformLattice μ ↔
      ∃ U ∈ 𝓝 (1 : G), ∀ g : G, ∀ γ ∈ Γ, g * γ * g⁻¹ ∈ U → γ = 1 := by sorry

/-- **The closed-orbit theorem** (README 1.2): if `H ⊓ Γ` is a lattice in the closed subgroup
`H`, for a discrete subgroup `Γ` that need not be a lattice, then `HΓ` is closed. -/
theorem isClosed_mul_of_isLattice_inf (Γ H : Subgroup G) [DiscreteTopology Γ]
    (hH : IsClosed (H : Set G)) (μH : Measure H) (h : (Γ.subgroupOf H).IsLattice μH) :
    IsClosed ((H : Set G) * (Γ : Set G)) := by sorry

/-- Properness in the closed-orbit theorem (README 1.2): the part of the orbit of `H` lying over
a compact subset of `G ⧸ Γ` is the image of a compact subset of `H`. -/
theorem exists_isCompact_of_isLattice_inf (Γ H : Subgroup G) [DiscreteTopology Γ]
    (hH : IsClosed (H : Set G)) (μH : Measure H) (h : (Γ.subgroupOf H).IsLattice μH)
    (K : Set (G ⧸ Γ)) (hK : IsCompact K) :
    ∃ C : Set G, IsCompact C ∧ C ⊆ H ∧
      K ∩ ((↑) : G → G ⧸ Γ) '' (H : Set G) ⊆ ((↑) : G → G ⧸ Γ) '' C := by sorry

/-- **Lattices and closed normal subgroups** (README 1.2): for a lattice `Γ` and a closed normal
subgroup `N`, the subgroup `N ⊓ Γ` is a lattice in `N` exactly when `NΓ` is closed. -/
theorem isLattice_inf_normal_iff {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ)
    (N : Subgroup G) [N.Normal] (hN : IsClosed (N : Set G)) (μN : Measure N)
    [μN.IsHaarMeasure] :
    (Γ.subgroupOf N).IsLattice μN ↔ IsClosed ((N : Set G) * (Γ : Set G)) := by sorry

/-- The image of a lattice in a quotient (README 1.2): for a lattice `Γ` and a closed normal
subgroup `N` with `NΓ` closed, the image of `Γ` is a lattice in `G ⧸ N`. -/
theorem isLattice_map_of_isClosed_mul {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ)
    (N : Subgroup G) [N.Normal] (hN : IsClosed (N : Set G))
    (hNΓ : IsClosed ((N : Set G) * (Γ : Set G))) (ν : Measure (G ⧸ N)) [ν.IsHaarMeasure] :
    (Γ.map (QuotientGroup.mk' N)).IsLattice ν := by sorry

end FiniteCovolume

/-! ## Layer 2: the Chabauty topology -/

section Chabauty

/-- The **Fell topology** on the closed subsets of a topological space (README 2.1), generated by
the sets of closed sets missing a compact set and the sets of closed sets meeting an open set: a
local copy of RandomClosedSetsAndBooleanModels §1.1. -/
@[reducible]
def fell (X : Type*) [TopologicalSpace X] : TopologicalSpace (Closeds X) :=
  .generateFrom ((fun K : Set X => {F : Closeds X | Disjoint (F : Set X) K}) '' {K | IsCompact K} ∪
    (fun V : Set X => {F : Closeds X | ((F : Set X) ∩ V).Nonempty}) '' {V | IsOpen V})

variable (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The **Chabauty topology** on the closed subgroups of a topological group (README 2.2),
induced from the Fell topology on closed subsets. -/
@[reducible]
def chabauty : TopologicalSpace (ClosedSubgroup G) :=
  TopologicalSpace.induced (fun H : ClosedSubgroup G => (⟨H, H.isClosed'⟩ : Closeds G)) (fell G)

/-- The space of closed subgroups of a locally compact Hausdorff group is compact
(README 2.2). -/
theorem compactSpace_closedSubgroup [LocallyCompactSpace G] [T2Space G] :
    @CompactSpace (ClosedSubgroup G) (chabauty G) := by sorry

/-- The space of closed subgroups of a locally compact Hausdorff group is Hausdorff
(README 2.2). -/
theorem t2Space_closedSubgroup [LocallyCompactSpace G] [T2Space G] :
    @T2Space (ClosedSubgroup G) (chabauty G) := by sorry

end Chabauty

section ChabautyTheorem

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [LocallyCompactSpace G] [SecondCountableTopology G] [T2Space G]
  [MeasurableSpace G] [BorelSpace G]

/-- **Chabauty's theorem**, semicontinuity (README 2.3): for a right invariant Haar measure and an
open neighbourhood `U` of the identity, the covolume is lower semicontinuous on the closed
subgroups meeting `U` only in the identity. -/
theorem covolume_lowerSemicontinuous (μ : Measure G) [μ.IsHaarMeasure] [μ.IsMulRightInvariant]
    {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    @LowerSemicontinuousOn (ClosedSubgroup G) ℝ≥0∞ (chabauty G) _
      (fun H => covolume (H : Subgroup G).op G μ) {H | (H : Set G) ∩ U = {1}} := by sorry

/-- **Chabauty's theorem**, compactness (README 2.3): the closed subgroups meeting an open
neighbourhood `U` of the identity only in the identity and of covolume at most `c` form a compact
set of the Chabauty space; they are lattices. -/
theorem isCompact_lattices_covolume_le (μ : Measure G) [μ.IsHaarMeasure] [μ.IsMulRightInvariant]
    {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) (c : ℝ≥0) :
    @IsCompact (ClosedSubgroup G) (chabauty G)
      {H | (H : Set G) ∩ U = {1} ∧ covolume (H : Subgroup G).op G μ ≤ c} := by sorry

end ChabautyTheorem

/-! ## Layer 3: Zassenhaus neighbourhoods and the Kazhdan–Margulis theorem -/

section Lie

open scoped Manifold ContDiff

variable {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [CompleteSpace E] [TopologicalSpace G] [ChartedSpace E G] [Group G]
  [LieGroup 𝓘(ℝ, E) (minSmoothness ℝ 3) G] [IsTopologicalGroup G]
  [T2Space G] [SecondCountableTopology G]

include E in
/-- **Zassenhaus neighbourhoods** (README 3.1): a Lie group has a neighbourhood `U` of the
identity such that for every discrete subgroup `Γ` the subgroup generated by `Γ ∩ U` is
nilpotent. -/
theorem exists_zassenhaus_nhds :
    ∃ U ∈ 𝓝 (1 : G), ∀ Γ : Subgroup G, DiscreteTopology Γ →
      Group.IsNilpotent (Subgroup.closure ((Γ : Set G) ∩ U)) := by sorry

variable (G) in
/-- A Lie group **has no compact factors** (README, Conventions) when no nonzero ideal of its Lie
algebra carries a negative definite Killing form; for a semisimple Lie algebra this says that its
compact part is zero. -/
def HasNoCompactFactors : Prop :=
  ∀ I : LieIdeal ℝ (GroupLieAlgebra 𝓘(ℝ, E) G),
    (∀ x ∈ I, x ≠ 0 → killingForm ℝ (GroupLieAlgebra 𝓘(ℝ, E) G) x x < 0) → I = ⊥

/-- **The Kazhdan–Margulis theorem** (README 3.2): a connected semisimple Lie group without
compact factors has a neighbourhood `U` of the identity such that every discrete subgroup has a
conjugate meeting `U` only in the identity. -/
theorem exists_nhds_conj_inf_eq_bot [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G) :
    ∃ U ∈ 𝓝 (1 : G), ∀ Γ : Subgroup G, DiscreteTopology Γ →
      ∃ g : G, ∀ γ ∈ Γ, g * γ * g⁻¹ ∈ U → γ = 1 := by sorry

/-- The covolumes of the lattices of a connected semisimple Lie group without compact factors are
bounded below by a positive constant (README 3.2). -/
theorem exists_pos_le_covolume [ConnectedSpace G] [MeasurableSpace G] [BorelSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G)
    (μ : Measure G) [μ.IsHaarMeasure] :
    ∃ c : ℝ≥0∞, 0 < c ∧ ∀ Γ : Subgroup G, Γ.IsLattice μ → c ≤ covolume Γ.op G μ := by sorry

end Lie

/-! ## Layer 4: Borel density -/

section BorelDensity

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [MeasurableSpace G] [BorelSpace G] [LocallyCompactSpace G] [SecondCountableTopology G]
  [T2Space G]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

/-- An endomorphism is **positively diagonalizable** (README, Conventions) when it is diagonal
with positive entries in some basis. -/
def IsPositivelyDiagonalizable (a : V →L[ℝ] V) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (b : Module.Basis ι ℝ V) (c : ι → ℝ),
    (∀ i, 0 < c i) ∧ ∀ i, a (b i) = c i • b i

/-- **Invariant subspaces** (README 4.1): if `D` has finite covolume and `ρ g` is unipotent or
positively diagonalizable, every subspace invariant under `ρ D` is invariant under `ρ g`. -/
theorem invariant_of_hasFiniteCovolume (ρ : G →* (V →L[ℝ] V)) (hρ : Continuous ρ)
    {D : Subgroup G} (hD : HasFiniteCovolume D) {g : G}
    (hg : IsNilpotent (ρ g - 1) ∨ IsPositivelyDiagonalizable (ρ g))
    (W : Submodule ℝ V) (hW : ∀ d ∈ D, ∀ w ∈ W, ρ d w ∈ W) :
    ∀ w ∈ W, ρ g w ∈ W := by sorry

/-- **Zariski closure** (README 4.1): under the same hypotheses, `ρ g` lies in the Zariski closure
of `ρ D` in `End V`: a polynomial function on `End V`, that is a polynomial in its linear
functionals, vanishing on `ρ D` vanishes at `ρ g`. -/
theorem mem_zariskiClosure_of_hasFiniteCovolume (ρ : G →* (V →L[ℝ] V)) (hρ : Continuous ρ)
    {D : Subgroup G} (hD : HasFiniteCovolume D) {g : G}
    (hg : IsNilpotent (ρ g - 1) ∨ IsPositivelyDiagonalizable (ρ g))
    (P : MvPolynomial (Module.Dual ℝ (V →L[ℝ] V)) ℝ)
    (hP : ∀ d ∈ D, MvPolynomial.eval (fun f : Module.Dual ℝ (V →L[ℝ] V) => f (ρ d)) P = 0) :
    MvPolynomial.eval (fun f : Module.Dual ℝ (V →L[ℝ] V) => f (ρ g)) P = 0 := by sorry

/-- A lattice `Γ` in a topological group `H` is **irreducible** (README 4.3) when `H` is
nontrivial and `ΓN` is dense in `H` for every nontrivial connected closed normal subgroup `N`. -/
def IsIrreducibleLattice {H : Type*} [Group H] [TopologicalSpace H] [MeasurableSpace H]
    (Γ : Subgroup H) (μ : Measure H) : Prop :=
  Γ.IsLattice μ ∧ Nontrivial H ∧
    ∀ N : Subgroup H, N.Normal → IsClosed (N : Set H) → IsConnected (N : Set H) → N ≠ ⊥ →
      Dense ((Γ : Set H) * (N : Set H))

end BorelDensity

section SemisimpleLie

open scoped Manifold ContDiff

variable {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [CompleteSpace E] [TopologicalSpace G] [ChartedSpace E G] [Group G]
  [LieGroup 𝓘(ℝ, E) (minSmoothness ℝ 3) G] [IsTopologicalGroup G]
  [T2Space G] [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]

/-- **The Borel density theorem** (README 4.2): in a connected semisimple Lie group without
compact factors, a subspace of a finite-dimensional continuous representation invariant under a
subgroup of finite covolume is invariant under the whole group. -/
theorem borel_density [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G)
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    (ρ : G →* (V →L[ℝ] V)) (hρ : Continuous ρ) {D : Subgroup G} (hD : HasFiniteCovolume D)
    (W : Submodule ℝ V) (hW : ∀ d ∈ D, ∀ w ∈ W, ρ d w ∈ W) (g : G) :
    ∀ w ∈ W, ρ g w ∈ W := by sorry

/-- **The Borel density theorem**, Zariski form (README 4.2): in a connected semisimple Lie group
without compact factors, the image of a subgroup of finite covolume under a finite-dimensional
continuous representation is Zariski dense in the image of the group: a polynomial function on
`End V` vanishing on `ρ D` vanishes on `ρ G`. -/
theorem borel_density_zariski [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G)
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    (ρ : G →* (V →L[ℝ] V)) (hρ : Continuous ρ) {D : Subgroup G} (hD : HasFiniteCovolume D)
    (P : MvPolynomial (Module.Dual ℝ (V →L[ℝ] V)) ℝ)
    (hP : ∀ d ∈ D, MvPolynomial.eval (fun f : Module.Dual ℝ (V →L[ℝ] V) => f (ρ d)) P = 0)
    (g : G) : MvPolynomial.eval (fun f : Module.Dual ℝ (V →L[ℝ] V) => f (ρ g)) P = 0 := by sorry

/-- **The centralizer of a lattice** (README 4.2): in a connected semisimple Lie group without
compact factors, the centralizer of a lattice is the centre. -/
theorem centralizer_eq_center [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G) {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ) :
    Subgroup.centralizer (Γ : Set G) = Subgroup.center G := by sorry

/-- **The normalizer of a lattice** (README 4.2): in a connected semisimple Lie group without
compact factors, a lattice has finite index in its normalizer. -/
theorem finiteIndex_normalizer [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G) {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ) :
    (Γ.subgroupOf (Subgroup.normalizer (Γ : Set G))).FiniteIndex := by sorry

/-- **The irreducible decomposition** (README 4.3): a lattice in a connected semisimple Lie group
with trivial centre and without compact factors contains with finite index the product of its
intersections with the factors of a direct product decomposition into connected closed normal
subgroups, each intersection an irreducible lattice in its factor. -/
theorem exists_irreducible_decomposition [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (hG : HasNoCompactFactors (E := E) G)
    (hZ : Subgroup.center G = ⊥) {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ) :
    ∃ (ι : Type) (_ : Finite ι) (S : ι → Subgroup G),
      (∀ i, (S i).Normal ∧ IsClosed (S i : Set G) ∧ IsConnected (S i : Set G)) ∧
      iSupIndep S ∧ ⨆ i, S i = ⊤ ∧
      (∀ i (ν : Measure (S i)), ν.IsHaarMeasure →
        IsIrreducibleLattice (Γ.subgroupOf (S i)) ν) ∧
      ((⨆ i, Γ ⊓ S i).subgroupOf Γ).FiniteIndex := by sorry

end SemisimpleLie

/-! ## Layer 5: solvable groups, Auslander's theorem and the semisimple quotient -/

section SolvableLie

open scoped Manifold ContDiff

variable {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [CompleteSpace E] [TopologicalSpace G] [ChartedSpace E G] [Group G]
  [LieGroup 𝓘(ℝ, E) (minSmoothness ℝ 3) G] [IsTopologicalGroup G]
  [T2Space G] [SecondCountableTopology G]

include E in
/-- **Mostow's theorem** (README 5.2): a subgroup of finite covolume in a connected solvable Lie
group is cocompact. -/
theorem compactSpace_quotient_of_isSolvable [MeasurableSpace G] [BorelSpace G]
    [ConnectedSpace G] [Group.IsSolvable G] (H : Subgroup G) (hH : HasFiniteCovolume H) :
    CompactSpace (G ⧸ H) := by sorry

include E in
/-- **Auslander's theorem** (README 5.3): in a connected Lie group with a closed connected
solvable normal subgroup `R`, the image in `G ⧸ R` of a closed subgroup with solvable identity
component has a closure with solvable identity component. -/
theorem auslander [ConnectedSpace G] (R : Subgroup G) [R.Normal] (hR : IsClosed (R : Set G))
    (hRc : IsConnected (R : Set G)) (hRs : Group.IsSolvable R) (H : Subgroup G)
    (hH : IsClosed (H : Set G)) (hH0 : Group.IsSolvable (Subgroup.connectedComponentOfOne H)) :
    Group.IsSolvable (Subgroup.connectedComponentOfOne
      ((H.map (QuotientGroup.mk' R)).topologicalClosure)) := by sorry

end SolvableLie

section Nilradical

open scoped Manifold ContDiff

/-- The **nilradical** of a real Lie algebra (README 5.1): the supremum of its nilpotent ideals.
Mathlib's `LieAlgebra.maxNilpotentIdeal`, the largest ideal on which the algebra acts nilpotently,
is smaller in general. -/
def LieAlgebra.nilradical (L : Type*) [LieRing L] [LieAlgebra ℝ L] : LieIdeal ℝ L :=
  sSup {I : LieIdeal ℝ L | LieRing.IsNilpotent I}

variable {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace G] [ChartedSpace E G] [Group G] [LieGroup 𝓘(ℝ, E) ∞ G]

variable (G) in
/-- The **nilradical** of a Lie group (README 5.1): the subgroup through the identity tangent to
the nilradical of its Lie algebra of left-invariant derivations, Tau Ceti's integral leaf
subgroup. -/
def Lie.nilradical : Subgroup G :=
  (LieAlgebra.nilradical (LeftInvariantDerivation 𝓘(ℝ, E) G) :
    LieSubalgebra ℝ (LeftInvariantDerivation 𝓘(ℝ, E) G)).integralLeafSubgroup

/-- **Mostow's theorem on the nilradical** (README 5.2): a lattice in a connected solvable Lie
group meets the nilradical in a lattice of the nilradical. -/
theorem isLattice_inf_nilradical [IsTopologicalGroup G] [T2Space G] [SecondCountableTopology G]
    [ConnectedSpace G] [Group.IsSolvable G] [MeasurableSpace G] [BorelSpace G]
    {μ : Measure G} {Γ : Subgroup G} (hΓ : Γ.IsLattice μ)
    (ν : Measure (Lie.nilradical (E := E) G)) [ν.IsHaarMeasure] :
    (Γ.subgroupOf (Lie.nilradical (E := E) G)).IsLattice ν := by sorry

end Nilradical

end TauCetiRoadmap.LatticesInLieGroups
