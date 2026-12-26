module

public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.Topology.Algebra.ValuativeRel.Completion
public import Mathlib.Topology.Algebra.Valued.ValuativeRel
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import TauCeti.Algebra.Module.Lattice.LengthIndex
public import TauCeti.RingTheory.Valuation.ValuativeRel.Extension

/-!
# Lattice systems at a place and integral structures: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is stated here:

* the lattice system of a discrete valuation ring (1.2):
  `isLatticeSystemAtPlace_fullLatticeCalculus`;
* limit rays and their universal property (3.3):
  `CalculusData.IsLatticeSystemAtPlace.exists_isLimitRayOf` and
  `CalculusData.IsLatticeSystemAtPlace.forall_mem_homSet_iff_of_isLimitRayOf`;
* the module of rays is a dimension module (4.1), in existence form:
  `CalculusData.IsLatticeSystemAtPlace.exists_isDimensionModule_rays`;
* dimension as a growth rate (4.2): `CalculusData.IsLatticeSystemAtPlace.tendsto_condCount_div`;
* the truncated index is nonnegative and increasing (5.2):
  `CalculusData.IsIntegralStructure.truncIndex_nonneg_monotone`;
* conditions on images and on kernels (5.3):
  `CalculusData.IsIntegralStructure.condCount_sub_le_truncIndex` and
  `CalculusData.IsIntegralStructure.truncIndex_le_condCount_kernel`;
* the rays of a discrete valuation ring are the subspaces over its completion (6.4):
  `bijOn_completionSubspace`;
* the integral structure of saturated lattices and its finite index (6.5):
  `exists_isIntegralStructure_saturatedLattice`.

Conventions of the formal statements:

* The definitions of DimensionModulesAndDefinableSubspaces that the statements use are restated
  in this roadmap's namespace with the bodies its companion Lean file gives them: `matrixAct`,
  `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`,
  `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsLeastObject`,
  `CalculusData.IsGreatestObject`, `CalculusData.IsDimensionModule` and `CalculusData.IsBox`.
  The predicate `CalculusData.IsExactMap` states the two conditions of its exact maps
  (DimensionModulesAndDefinableSubspaces §7.3).
* The balls `B_φ(ι) = (π^φ o)^ι` are passed as a family `B` with the box property
  (`CalculusData.IsBallFamily`). Boxes exist and are unique in a strict calculus
  (DimensionModulesAndDefinableSubspaces §§1.3 and 3.2(a)), so this hypothesis fixes `B`.
* Rays and limit rays are stated through their characterising properties
  (`CalculusData.IsDepthRay`, `CalculusData.IsLimitRayOf`), never through a choice of limit. The
  module of rays is stated in existence form, as a calculus whose objects correspond to the rays
  and whose hom-sets, operations and values are those of README 4.1.
* An integral structure is stated through its lattices `lat(S, n)`
  (`CalculusData.IsIntegralStructure`); this is a reduction to the module of rays along `O → R`,
  read depth by depth. The image `tS` is `tS + Z` for a least subspace `Z`.
* The lattice system of a discrete valuation ring is `fullLatticeCalculus` with the shifts
  `fullLatticeShift` and the balls `fullLatticeBall`; its base lattice is the ball of depth `0` in
  arity one, `o` itself. The calculus is defined for every Noetherian domain.
* The completion is that of Tau Ceti's descent of full lattices: `K` is a field with a valuative
  relation whose valuation ring is a discrete valuation ring, and `V̂` is a `K̂`-module `W` with a
  `K`-linear map `f : V → W` that is a base change.
-/

@[expose] public section

noncomputable section

open Filter Topology UniformSpace ValuativeRel
open scoped Pointwise

universe u v w w'

namespace TauCetiRoadmap.LatticeSystemsAtAPlaceAndIntegralStructures

/-! ## Definitions of DimensionModulesAndDefinableSubspaces -/

/-- DimensionModulesAndDefinableSubspaces, Conventions: a `κ × ι` matrix `t` over `R` acts on
`W^ι` by `(t · x)_k = Σ_i t_(k i) • x_i`. Restated with its body. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- DimensionModulesAndDefinableSubspaces 1.1: the data of a submodule calculus over `R`. For
every arity `ι` a type `Object ι` of objects; for objects `A` of arity `ι` and `B` of arity `κ`, a
set `homSet A B` of `κ × ι` matrices, read as the matrices that map `A` into `B`; the relative
image `relImage t A B`, written `tA + B`, and the relative preimage `relPreimage A t B`, written
`A ∩ t⁻¹B`; and a real value `value A` of every object. Restated with its body. -/
structure CalculusData (R : Type u) [CommRing R] where
  /-- The objects of arity `ι`. -/
  Object : Type → Type w
  /-- hom(A, B): the `κ × ι` matrices that map `A` into `B`. -/
  homSet : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Object ι → Object κ → Set (Matrix κ ι R)
  /-- The relative image `tA + B`. -/
  relImage : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Matrix κ ι R → Object ι → Object κ →
    Object κ
  /-- The relative preimage `A ∩ t⁻¹B`. -/
  relPreimage : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Object ι → Matrix κ ι R → Object κ →
    Object ι
  /-- The value of an object. -/
  value : {ι : Type} → Object ι → ℝ

namespace CalculusData

/-- DimensionModulesAndDefinableSubspaces 1.1: the axioms (P0)–(P6) of a submodule calculus, for
finite arities, with hom(A, B) a submodule of the matrices. Restated with its body. -/
structure IsSubmoduleCalculus {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop where
  /-- (P0): every arity has an object. -/
  object_nonempty : ∀ (ι : Type) [Fintype ι], Nonempty (C.Object ι)
  /-- hom(A, B) contains `0`. -/
  zero_mem_homSet : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : C.Object ι) (B : C.Object κ),
    (0 : Matrix κ ι R) ∈ C.homSet A B
  /-- hom(A, B) is closed under sums. -/
  add_mem_homSet : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] {A : C.Object ι} {B : C.Object κ}
    {s t : Matrix κ ι R}, s ∈ C.homSet A B → t ∈ C.homSet A B → s + t ∈ C.homSet A B
  /-- hom(A, B) is closed under scalar multiples. -/
  smul_mem_homSet : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] {A : C.Object ι} {B : C.Object κ}
    (c : R) {t : Matrix κ ι R}, t ∈ C.homSet A B → c • t ∈ C.homSet A B
  /-- (P1): the identity matrix maps every object into itself. -/
  one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] (A : C.Object ι),
    (1 : Matrix ι ι R) ∈ C.homSet A A
  /-- (P2): composition. -/
  mul_mem_homSet : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] {A : C.Object ι}
    {B : C.Object κ} {D : C.Object μ} {s : Matrix μ κ R} {t : Matrix κ ι R},
    s ∈ C.homSet B D → t ∈ C.homSet A B → s * t ∈ C.homSet A D
  /-- (P3): the universal property of the relative image. -/
  mem_homSet_relImage_iff : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ]
    (t : Matrix κ ι R) (A : C.Object ι) (B : C.Object κ) (Y : C.Object μ) (s : Matrix μ κ R),
    s ∈ C.homSet (C.relImage t A B) Y ↔ s * t ∈ C.homSet A Y ∧ s ∈ C.homSet B Y
  /-- (P4): the universal property of the relative preimage. -/
  mem_homSet_relPreimage_iff : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ]
    (A : C.Object ι) (t : Matrix κ ι R) (B : C.Object κ) (X : C.Object μ) (s : Matrix ι μ R),
    s ∈ C.homSet X (C.relPreimage A t B) ↔ s ∈ C.homSet X A ∧ t * s ∈ C.homSet X B
  /-- (P5): the value is monotone. -/
  value_le_of_one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] {A A' : C.Object ι},
    (1 : Matrix ι ι R) ∈ C.homSet A A' → C.value A ≤ C.value A'
  /-- (P6): the modular law of the two operations. -/
  value_relImage_add_value_relPreimage : ∀ {ι κ : Type} [Fintype ι] [Fintype κ]
    (t : Matrix κ ι R) (A : C.Object ι) (B : C.Object κ),
    C.value (C.relImage t A B) + C.value (C.relPreimage A t B) = C.value A + C.value B

/-- DimensionModulesAndDefinableSubspaces 1.2: the pseudometric
`d(A, A′) = 2·val(A + A′) − val A − val A′`, where `A + A′ = 1A + A′`. Restated with its body. -/
def objDist {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A A' : C.Object ι) : ℝ :=
  2 * C.value (C.relImage 1 A A') - C.value A - C.value A'

/-- DimensionModulesAndDefinableSubspaces 1.2: a calculus is complete if, in every arity, every
Cauchy sequence for `d` converges for `d`. Restated with its body. -/
def IsComplete {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop :=
  ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → C.Object ι),
    (∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ m ≥ N, C.objDist (A n) (A m) < ε) →
      ∃ B, Tendsto (fun n => C.objDist (A n) B) atTop (𝓝 0)

/-- DimensionModulesAndDefinableSubspaces 2.1: a strict calculus is a submodule calculus in which
`1 ∈ hom(A, A′)` and `val A′ ≤ val A` force `A = A′`. Restated with its body. -/
structure IsStrict {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop
    extends C.IsSubmoduleCalculus where
  /-- Strictness. -/
  eq_of_one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] {A A' : C.Object ι},
    (1 : Matrix ι ι R) ∈ C.homSet A A' → C.value A' ≤ C.value A → A = A'

/-- DimensionModulesAndDefinableSubspaces 3.4: `A` is the least object of its arity:
`1 ∈ hom(A, A′)` for every `A′`. Restated with its body. -/
def IsLeastObject {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A : C.Object ι) : Prop :=
  ∀ A' : C.Object ι, (1 : Matrix ι ι R) ∈ C.homSet A A'

/-- DimensionModulesAndDefinableSubspaces 3.4: `A` is the greatest object of its arity:
`1 ∈ hom(A′, A)` for every `A′`. Restated with its body. -/
def IsGreatestObject {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type}
    [Fintype ι] [DecidableEq ι] (A : C.Object ι) : Prop :=
  ∀ A' : C.Object ι, (1 : Matrix ι ι R) ∈ C.homSet A' A

/-- DimensionModulesAndDefinableSubspaces 6.1: a dimension module is a strict calculus with a
least subspace of value `0` and a greatest subspace of value `#ι` in every arity `ι` ((R1), (R3),
(R4)), complete for `d` ((R2)). Restated with its body. -/
structure IsDimensionModule {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop
    extends C.IsStrict where
  /-- (R1) and (R3). -/
  exists_isLeastObject : ∀ (ι : Type) [Fintype ι] [DecidableEq ι],
    ∃ A : C.Object ι, C.IsLeastObject A ∧ C.value A = 0
  /-- (R1) and (R4). -/
  exists_isGreatestObject : ∀ (ι : Type) [Fintype ι] [DecidableEq ι],
    ∃ A : C.Object ι, C.IsGreatestObject A ∧ C.value A = Fintype.card ι
  /-- (R2). -/
  isComplete : C.IsComplete

/-- DimensionModulesAndDefinableSubspaces 3.2: `P` is the box `∏_i U i` of subspaces `U i` of
arity one: the inclusion of each coordinate maps `U i` into `P`, and the projection to each
coordinate maps `P` into `U i`. Restated with its body. -/
def IsBox {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (U : ι → C.Object Unit) (P : C.Object ι) : Prop :=
  ∀ i, (Matrix.of fun (i' : ι) (_ : Unit) => if i' = i then (1 : R) else 0) ∈ C.homSet (U i) P ∧
    (Matrix.of fun (_ : Unit) (i' : ι) => if i' = i then (1 : R) else 0) ∈ C.homSet P (U i)

/-- DimensionModulesAndDefinableSubspaces 7.3: an exact map between calculi over the same ring
keeps differences of values in each arity and commutes with every relative preimage. -/
def IsExactMap {R : Type u} [CommRing R] (M : CalculusData.{u, w} R)
    (N : CalculusData.{u, w'} R) (φ : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι) :
    Prop :=
  (∀ {ι : Type} [Fintype ι] (A B : M.Object ι),
    N.value (φ ι A) - N.value (φ ι B) = M.value A - M.value B) ∧
  ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : M.Object ι) (t : Matrix κ ι R) (B : M.Object κ),
    φ ι (M.relPreimage A t B) = N.relPreimage (φ ι A) t (φ κ B)

/-! ## Layer 1: Lattice systems at a place -/

/-- README 1.1: a lattice system at a place over `R` is a strict calculus `P` over `R` with a base
lattice `o` of arity one and maps `π s`, for `s ∈ ℤ`, such that (A1) `P` is complete in every
arity; (A3) each `π s` is an exact map of `P` to itself, `π 0` is the identity and
`π (s + s′) = π s ∘ π s′`; (A4) `π¹o ≤ o`; and (A5) every box `(π^s o)^ι` has value
`−s·#ι`. -/
structure IsLatticeSystemAtPlace {R : Type u} [CommRing R] (P : CalculusData.{u, w} R)
    (o : P.Object Unit) (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι) : Prop
    extends P.IsStrict where
  /-- (A1): completeness in every arity. -/
  isComplete : P.IsComplete
  /-- (A3): every `π s` is exact. -/
  isExactMap_shift : ∀ s : ℤ, P.IsExactMap P (π s)
  /-- (A3): `π 0` is the identity. -/
  shift_zero_eq : ∀ (ι : Type) [Fintype ι] (X : P.Object ι), π 0 ι X = X
  /-- (A3): `π (s + s′) = π s ∘ π s′`. -/
  shift_add_eq : ∀ (s s' : ℤ) (ι : Type) [Fintype ι] (X : P.Object ι),
    π (s + s') ι X = π s ι (π s' ι X)
  /-- (A4): `π¹o ≤ o`. -/
  one_mem_homSet_shift_one : (1 : Matrix Unit Unit R) ∈ P.homSet (π 1 Unit o) o
  /-- (A5): the box `(π^s o)^ι` has value `−s·#ι`. -/
  value_eq_of_isBox : ∀ (s : ℤ) (ι : Type) [Fintype ι] [DecidableEq ι] (X : P.Object ι),
    P.IsBox (fun _ => π s Unit o) X → P.value X = -((s : ℝ) * Fintype.card ι)

/-- README, Conventions: `B` is the family of balls of `(P, o, π)`: `B φ ι` is the box
`(π^φ o)^ι`, the ball `B_φ(ι)` of depth `φ`. -/
def IsBallFamily {R : Type u} [CommRing R] (P : CalculusData.{u, w} R) (o : P.Object Unit)
    (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι)
    (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι) : Prop :=
  ∀ (φ : ℤ) (ι : Type) [Fintype ι] [DecidableEq ι], P.IsBox (fun _ => π φ Unit o) (B φ ι)

end CalculusData

/-- README 1.2: the calculus `P(V, o)` over `O`. Its objects of arity `ι` are the full
`O`-lattices of `V^ι`; hom(A, B) is the set of matrices `t` over `O` with `tA ⊆ B`; the two
operations are `tA + B` and `A ∩ t⁻¹B`; and the value is `val A = idx(A, o^ι)/d`, with `idx` the
length index and `d = dim_K V`. -/
def fullLatticeCalculus {O : Type u} (K : Type*) {V : Type v} [CommRing O] [IsDomain O]
    [IsNoetherianRing O] [Field K] [Algebra O K] [IsFractionRing O K] [AddCommGroup V]
    [Module K V] [Module O V] [IsScalarTower O K V] (o : Submodule O V) :
    CalculusData.{u, v} O where
  Object ι := {A : Submodule O (ι → V) // A.IsFullLattice K}
  homSet A B := {t | A.1.map (matrixAct t) ≤ B.1}
  relImage t A B := ⟨A.1.map (matrixAct t) ⊔ B.1, by
    -- `tA + B` contains the full lattice `B` and is finitely generated.
    have := A.2; have := B.2
    exact Submodule.IsFullLattice.of_le_of_fg K le_sup_right
      (((Submodule.IsLattice.fg K A.1).map _).sup (Submodule.IsLattice.fg K B.1))⟩
  relPreimage {ι κ} _ _ A t B := ⟨A.1 ⊓ B.1.comap (matrixAct t), by
    -- `A ∩ t⁻¹B` lies between `c·A` and `A` for a nonzero `c` with `c·tA ⊆ B`.
    have := A.2; have := B.2
    obtain ⟨c, hc, hcB⟩ := Submodule.IsLattice.exists_ne_zero_forall_smul_mem K B.1
      (Submodule.IsFullLattice.span_eq_top (A := K) (M := B.1))
      ((Submodule.IsLattice.fg K A.1).map (matrixAct (W := V) t))
    have hc' : algebraMap O K c ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective O K)).2 hc
    let a : Kˣ := Units.mk0 _ hc'
    have hle : a • A.1 ≤ A.1 ⊓ B.1.comap (matrixAct t) := by
      intro x hx
      obtain ⟨y, hy, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).1 hx
      have hxy : a • y = c • y := by simp [a, Units.smul_def, algebraMap_smul]
      rw [hxy]
      refine ⟨A.1.smul_mem c hy, ?_⟩
      change matrixAct t (c • y) ∈ B.1
      rw [map_smul]
      exact hcB _ (Submodule.mem_map_of_mem hy)
    exact Submodule.IsFullLattice.of_le_of_fg K hle
      (Submodule.FG.of_le (Submodule.IsLattice.fg K A.1) inf_le_left)⟩
  value {ι} A := (Submodule.lengthIndex A.1 (Submodule.pi Set.univ fun _ : ι => o) : ℝ) /
    Module.finrank K V

/-- README 1.2: the maps `π^s A = ϖ^s·A` of `P(V, o)`, for a unit `ϖ` of `K`. -/
def fullLatticeShift {O : Type u} (K : Type*) {V : Type v} [CommRing O] [IsDomain O]
    [IsNoetherianRing O] [Field K] [Algebra O K] [IsFractionRing O K] [AddCommGroup V]
    [Module K V] [Module O V] [IsScalarTower O K V] (o : Submodule O V) (ϖ : Kˣ) :
    ℤ → (ι : Type) → [Fintype ι] → (fullLatticeCalculus K o).Object ι →
      (fullLatticeCalculus K o).Object ι :=
  fun s _ _ A => ⟨(ϖ ^ s) • A.1, haveI := A.2; inferInstance⟩

/-- README 1.2: the balls `B_φ(ι) = ϖ^φ·o^ι` of `P(V, o)`. The ball of depth `0` in arity one is
the base lattice `o`. -/
def fullLatticeBall {O : Type u} (K : Type*) {V : Type v} [CommRing O] [IsDomain O]
    [IsNoetherianRing O] [Field K] [Algebra O K] [IsFractionRing O K] [AddCommGroup V]
    [Module K V] [Module O V] [IsScalarTower O K V] (o : Submodule O V) [o.IsFullLattice K]
    (ϖ : Kˣ) : ℤ → (ι : Type) → [Fintype ι] → (fullLatticeCalculus K o).Object ι :=
  fun φ ι _ => ⟨(ϖ ^ φ) • Submodule.pi Set.univ (fun _ : ι => o), inferInstance⟩

/-- README 1.2(a): for a discrete valuation ring `O` with fraction field `K` and a uniformiser
`ϖ`, a nonzero finite-dimensional `K`-vector space `V` and a full lattice `o ⊆ V`, the calculus
`P(V, o)` with base lattice `o` and `π^s = ϖ^s` is a lattice system at a place over `O`, whose
balls are `ϖ^φ·o^ι`. -/
theorem isLatticeSystemAtPlace_fullLatticeCalculus {O : Type u} (K : Type*) {V : Type v}
    [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] [Field K] [Algebra O K]
    [IsFractionRing O K] [AddCommGroup V] [Module K V] [Module O V] [IsScalarTower O K V]
    [Nontrivial V] (o : Submodule O V) [o.IsFullLattice K] (ϖ : Kˣ)
    (hϖ : ∃ w : O, Irreducible w ∧ algebraMap O K w = ϖ) :
    (fullLatticeCalculus K o).IsLatticeSystemAtPlace (fullLatticeBall K o ϖ 0 Unit)
        (fullLatticeShift K o ϖ) ∧
      (fullLatticeCalculus K o).IsBallFamily (fullLatticeBall K o ϖ 0 Unit)
        (fullLatticeShift K o ϖ) (fullLatticeBall K o ϖ) := by
  sorry

namespace CalculusData

/-! ## Layer 2: Windows and numbers of conditions -/

/-- README 2.1: the window `win_(s,n)(X) = (B_0 ⊓ π^(−s)X) ⊔ B_n` of `X` at depth `s` and
width `n`, with `A ⊓ A′ = A ∩ 1⁻¹A′` and `A ⊔ A′ = 1A + A′`. -/
def window {R : Type u} [CommRing R] (P : CalculusData.{u, w} R)
    (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι)
    (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι) {ι : Type} [Fintype ι] [DecidableEq ι]
    (s n : ℕ) (X : P.Object ι) : P.Object ι :=
  P.relImage 1 (P.relPreimage (B 0 ι) 1 (π (-(s : ℤ)) ι X)) (B n ι)

/-- README 2.2: the number of conditions `cond(X; u, D) = val(uX + D) − val D` that `u·x ∈ D`
imposes on `X`. -/
def condCount {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι ρ : Type} [Fintype ι]
    [Fintype ρ] (X : C.Object ι) (u : Matrix ρ ι R) (D : C.Object ρ) : ℝ :=
  C.value (C.relImage u X D) - C.value D

/-! ## Layer 3: Depth shifts and rays -/

/-- README 3.1: the depth shift by `q = (k, l)` of a sequence `X` of objects of arity `ι`:
`(D_q X)_n = win_(k,n)(X_(k+n+l))`. -/
def shiftDepth {R : Type u} [CommRing R] (P : CalculusData.{u, w} R)
    (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι)
    (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι) {ι : Type} [Fintype ι] [DecidableEq ι]
    (q : ℕ × ℕ) (X : ℕ → P.Object ι) : ℕ → P.Object ι :=
  fun n => P.window π B q.1 n (X (q.1 + n + q.2))

/-- README 3.1: a ray is a sequence fixed by every depth shift. -/
def IsDepthRay {R : Type u} [CommRing R] (P : CalculusData.{u, w} R)
    (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι)
    (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι) {ι : Type} [Fintype ι] [DecidableEq ι]
    (X : ℕ → P.Object ι) : Prop :=
  ∀ q : ℕ × ℕ, P.shiftDepth π B q X = X

/-- README 3.3: `L` is the limit of the net `q ↦ D_q X` over `ℕ × ℕ` with the componentwise
order, depth by depth for the distance `d`. -/
def IsLimitRayOf {R : Type u} [CommRing R] (P : CalculusData.{u, w} R)
    (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι)
    (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι) {ι : Type} [Fintype ι] [DecidableEq ι]
    (X L : ℕ → P.Object ι) : Prop :=
  ∀ n : ℕ, Tendsto (fun q : ℕ × ℕ => P.objDist (P.shiftDepth π B q X n) (L n)) atTop (𝓝 0)

/-- README 3.3(a): if every depth shift enlarges `X`, or every depth shift shrinks `X`, then the
net of depth shifts of `X` converges, and its limit is a ray. -/
theorem IsLatticeSystemAtPlace.exists_isLimitRayOf {R : Type u} [CommRing R]
    {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    (hP : P.IsLatticeSystemAtPlace o π) {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    (hB : P.IsBallFamily o π B) {ι : Type} [Fintype ι] [DecidableEq ι] (X : ℕ → P.Object ι)
    (hX : (∀ (q : ℕ × ℕ) (n : ℕ), (1 : Matrix ι ι R) ∈ P.homSet (X n) (P.shiftDepth π B q X n)) ∨
      ∀ (q : ℕ × ℕ) (n : ℕ), (1 : Matrix ι ι R) ∈ P.homSet (P.shiftDepth π B q X n) (X n)) :
    ∃ L : ℕ → P.Object ι, P.IsLimitRayOf π B X L ∧ P.IsDepthRay π B L := by
  sorry

/-- README 3.3(b), the universal property of limit rays: if every depth shift enlarges `X`, of
arity `ι`, and shrinks `X′`, of arity `κ`, then a `κ × ι` matrix `t` maps the limit ray of `X`
into the limit ray of `X′` depth by depth if and only if it maps `X` into `X′` depth by depth. -/
theorem IsLatticeSystemAtPlace.forall_mem_homSet_iff_of_isLimitRayOf {R : Type u} [CommRing R]
    {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    (hP : P.IsLatticeSystemAtPlace o π) {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    (hB : P.IsBallFamily o π B) {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] {X : ℕ → P.Object ι} {X' : ℕ → P.Object κ}
    (hX : ∀ (q : ℕ × ℕ) (n : ℕ), (1 : Matrix ι ι R) ∈ P.homSet (X n) (P.shiftDepth π B q X n))
    (hX' : ∀ (q : ℕ × ℕ) (n : ℕ),
      (1 : Matrix κ κ R) ∈ P.homSet (P.shiftDepth π B q X' n) (X' n))
    {L : ℕ → P.Object ι} {L' : ℕ → P.Object κ} (hL : P.IsLimitRayOf π B X L)
    (hL' : P.IsLimitRayOf π B X' L') (t : Matrix κ ι R) :
    (∀ n, t ∈ P.homSet (L n) (L' n)) ↔ ∀ n, t ∈ P.homSet (X n) (X' n) := by
  sorry

/-! ## Layer 4: The module of rays -/

/-- README 4.1, in existence form: the rays of a lattice system at a place form a dimension
module over `R`. There are a calculus `C` and, in every arity, a bijection `e` from its objects
onto the rays, such that `C` is a dimension module; `t ∈ hom(A, A′)` exactly when
`t ∈ hom(A_n, A′_n)` for every `n`; the relative image `tA + A′` is the limit ray of
`n ↦ tA_n + A′_n` and the relative preimage `A ∩ t⁻¹A′` that of `n ↦ A_n ∩ t⁻¹A′_n`; and the
value is the rank `val A_1 + #ι`. -/
theorem IsLatticeSystemAtPlace.exists_isDimensionModule_rays {R : Type u} [CommRing R]
    {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    (hP : P.IsLatticeSystemAtPlace o π) {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    (hB : P.IsBallFamily o π B) :
    ∃ (C : CalculusData.{u, w} R) (e : (ι : Type) → [Fintype ι] → [DecidableEq ι] →
        C.Object ι ≃ {X : ℕ → P.Object ι // P.IsDepthRay π B X}),
      C.IsDimensionModule ∧
      (∀ {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
        (t : Matrix κ ι R) (A : C.Object ι) (A' : C.Object κ),
        (t ∈ C.homSet A A' ↔ ∀ n, t ∈ P.homSet ((e ι A).1 n) ((e κ A').1 n)) ∧
        P.IsLimitRayOf π B (fun n => P.relImage t ((e ι A).1 n) ((e κ A').1 n))
          (e κ (C.relImage t A A')).1 ∧
        P.IsLimitRayOf π B (fun n => P.relPreimage ((e ι A).1 n) t ((e κ A').1 n))
          (e ι (C.relPreimage A t A')).1) ∧
      ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : C.Object ι),
        C.value A = P.value ((e ι A).1 1) + Fintype.card ι := by
  sorry

/-- README 4.2, dimension as a growth rate: for a ray `A` of arity `ι` and a `κ × ι` matrix `t`,
`cond(A_m; t, B_m)/m` tends to the rank `val L_1 + #κ` of the limit ray `L` of the images
`n ↦ tA_n + B_n`, which is the dimension of the image `tA` in the module of rays. -/
theorem IsLatticeSystemAtPlace.tendsto_condCount_div {R : Type u} [CommRing R]
    {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    (hP : P.IsLatticeSystemAtPlace o π) {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    (hB : P.IsBallFamily o π B) {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] {A : ℕ → P.Object ι} (hA : P.IsDepthRay π B A) (t : Matrix κ ι R)
    {L : ℕ → P.Object κ} (hL : P.IsLimitRayOf π B (fun n => P.relImage t (A n) (B n κ)) L) :
    Tendsto (fun m : ℕ => P.condCount (A m) t (B m κ) / m) atTop
      (𝓝 (P.value (L 1) + Fintype.card κ)) := by
  sorry

/-! ## Layer 5: Integral structures and the index -/

/-- README 5.1: an integral structure of `M` in `P` over `O`, given by its lattices
`lat ι S n`: each `n ↦ lat ι S n` is a ray; (I1) a matrix `t` over `O` with `t ∈ hom(S, T)` in `M`
maps `lat(S, n)` into `lat(T, n)` for every `n`; and (I2) ranks of rays differ as dimensions do,
`val lat(S, 1) − val lat(S′, 1) = val S − val S′`. Matrices over `O` act on `M` through `O → K`
and on `P` through `O → R`. -/
def IsIntegralStructure {K : Type v} {R : Type u} [CommRing K] [CommRing R]
    (M : CalculusData.{v, w'} K) (O : Type*) [CommRing O] [Algebra O K] [Algebra O R]
    (P : CalculusData.{u, w} R) (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι)
    (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι)
    (lat : (ι : Type) → [Fintype ι] → [DecidableEq ι] → M.Object ι → ℕ → P.Object ι) : Prop :=
  (∀ (ι : Type) [Fintype ι] [DecidableEq ι] (S : M.Object ι), P.IsDepthRay π B (lat ι S)) ∧
  (∀ {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] (t : Matrix κ ι O)
    (S : M.Object ι) (T : M.Object κ), t.map (algebraMap O K) ∈ M.homSet S T →
      ∀ n, t.map (algebraMap O R) ∈ P.homSet (lat ι S n) (lat κ T n)) ∧
  ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (S S' : M.Object ι),
    P.value (lat ι S 1) - P.value (lat ι S' 1) = M.value S - M.value S'

/-- README 5.2: the truncated index `i_n(t, S) = val lat(tS, n) − val(t·lat(S, n) + B_n(κ))`,
where the image `tS = tS + Z` is formed with a least subspace `Z` of `M` of arity `κ`. -/
def truncIndex {K : Type v} {R : Type u} [CommRing K] [CommRing R]
    (M : CalculusData.{v, w'} K) {O : Type*} [CommRing O] [Algebra O K] [Algebra O R]
    (P : CalculusData.{u, w} R) (B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι)
    (lat : (ι : Type) → [Fintype ι] → [DecidableEq ι] → M.Object ι → ℕ → P.Object ι)
    {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] (t : Matrix κ ι O)
    (S : M.Object ι) (Z : M.Object κ) (n : ℕ) : ℝ :=
  P.value (lat κ (M.relImage (t.map (algebraMap O K)) S Z) n) -
    P.value (P.relImage (t.map (algebraMap O R)) (lat ι S n) (B n κ))

/-- README 5.2(a), (d): for an integral structure of a dimension module `M` in a lattice system at
a place, the truncated index `n ↦ i_n(t, S)` is nonnegative, vanishes at `0` and is
increasing. -/
theorem IsIntegralStructure.truncIndex_nonneg_monotone {K : Type v} {R : Type u} [CommRing K]
    [CommRing R] {M : CalculusData.{v, w'} K} {O : Type*} [CommRing O] [Algebra O K]
    [Algebra O R] {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    {lat : (ι : Type) → [Fintype ι] → [DecidableEq ι] → M.Object ι → ℕ → P.Object ι}
    (hM : M.IsDimensionModule) (hP : P.IsLatticeSystemAtPlace o π) (hB : P.IsBallFamily o π B)
    (hlat : M.IsIntegralStructure O P π B lat) {ι κ : Type} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (t : Matrix κ ι O) (S : M.Object ι) {Z : M.Object κ}
    (hZ : M.IsLeastObject Z) :
    (∀ n, 0 ≤ M.truncIndex P B lat t S Z n) ∧ M.truncIndex P B lat t S Z 0 = 0 ∧
      Monotone (M.truncIndex P B lat t S Z) := by
  sorry

/-- README 5.3(a), conditions on images: if the lattice `D` of arity `ρ` contains `B_n(ρ)`, the
number of conditions that `u·y ∈ D` imposes on `lat(tS, n)` exceeds the number that `ut·x ∈ D`
imposes on `lat(S, n)` by between `0` and `i_n(t, S)`. -/
theorem IsIntegralStructure.condCount_sub_le_truncIndex {K : Type v} {R : Type u} [CommRing K]
    [CommRing R] {M : CalculusData.{v, w'} K} {O : Type*} [CommRing O] [Algebra O K]
    [Algebra O R] {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    {lat : (ι : Type) → [Fintype ι] → [DecidableEq ι] → M.Object ι → ℕ → P.Object ι}
    (hM : M.IsDimensionModule) (hP : P.IsLatticeSystemAtPlace o π) (hB : P.IsBallFamily o π B)
    (hlat : M.IsIntegralStructure O P π B lat) {ι κ ρ : Type} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] [Fintype ρ] [DecidableEq ρ] (t : Matrix κ ι O) (S : M.Object ι)
    {Z : M.Object κ} (hZ : M.IsLeastObject Z) (u : Matrix ρ κ O) (D : P.Object ρ) (n : ℕ)
    (hD : (1 : Matrix ρ ρ R) ∈ P.homSet (B n ρ) D) :
    0 ≤ P.condCount (lat κ (M.relImage (t.map (algebraMap O K)) S Z) n)
        (u.map (algebraMap O R)) D -
      P.condCount (lat ι S n) ((u * t).map (algebraMap O R)) D ∧
    P.condCount (lat κ (M.relImage (t.map (algebraMap O K)) S Z) n)
        (u.map (algebraMap O R)) D -
      P.condCount (lat ι S n) ((u * t).map (algebraMap O R)) D ≤
      M.truncIndex P B lat t S Z n := by
  sorry

/-- README 5.3(b), conditions on kernels: for `n, k ∈ ℕ`, a `ρ × ι` matrix `u` over `O`, depths
`φ j ≤ n`, the box `D = ∏_j B_(φ j)(1)` and the box `E = B_(n+k)(κ) ⊕ D` of arity `κ ⊕ ρ`,
`i_k(t, S) ≤ (n + k)·dim tS + cond(lat(S ∩ ker t, n); u, D) − cond(lat(S, n + k); [t; u], E)`
and this is at most `i_(n+k)(t, S)`. Here `S ∩ ker t = S ∩ t⁻¹Z` for a least subspace `Z`. -/
theorem IsIntegralStructure.truncIndex_le_condCount_kernel {K : Type v} {R : Type u}
    [CommRing K] [CommRing R] {M : CalculusData.{v, w'} K} {O : Type*} [CommRing O]
    [Algebra O K] [Algebra O R] {P : CalculusData.{u, w} R} {o : P.Object Unit}
    {π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι}
    {B : ℤ → (ι : Type) → [Fintype ι] → P.Object ι}
    {lat : (ι : Type) → [Fintype ι] → [DecidableEq ι] → M.Object ι → ℕ → P.Object ι}
    (hM : M.IsDimensionModule) (hP : P.IsLatticeSystemAtPlace o π) (hB : P.IsBallFamily o π B)
    (hlat : M.IsIntegralStructure O P π B lat) {ι κ ρ : Type} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] [Fintype ρ] [DecidableEq ρ] (t : Matrix κ ι O) (S : M.Object ι)
    {Z : M.Object κ} (hZ : M.IsLeastObject Z) (u : Matrix ρ ι O) (n k : ℕ) (φ : ρ → ℕ)
    (hφ : ∀ j, φ j ≤ n) {D : P.Object ρ} (hD : P.IsBox (fun j => π (φ j) Unit o) D)
    {E : P.Object (κ ⊕ ρ)}
    (hE : P.IsBox (Sum.elim (fun _ => π ((n + k : ℕ) : ℤ) Unit o) fun j => π (φ j) Unit o) E) :
    M.truncIndex P B lat t S Z k ≤
        ((n + k : ℕ) : ℝ) * M.value (M.relImage (t.map (algebraMap O K)) S Z) +
          P.condCount (lat ι (M.relPreimage S (t.map (algebraMap O K)) Z) n)
            (u.map (algebraMap O R)) D -
          P.condCount (lat ι S (n + k)) ((Matrix.fromRows t u).map (algebraMap O R)) E ∧
      ((n + k : ℕ) : ℝ) * M.value (M.relImage (t.map (algebraMap O K)) S Z) +
          P.condCount (lat ι (M.relPreimage S (t.map (algebraMap O K)) Z) n)
            (u.map (algebraMap O R)) D -
          P.condCount (lat ι S (n + k)) ((Matrix.fromRows t u).map (algebraMap O R)) E ≤
        M.truncIndex P B lat t S Z (n + k) := by
  sorry

end CalculusData

/-! ## Layer 6: Rays and integral structures over a discrete valuation ring -/

/-- README 6.4: the subspace `Φ(A) = K̂·⋂_n Ô·A_n` of `V̂^ι` attached to a sequence `A` of
`𝒪[K]`-submodules of `V^ι`, where `V̂` is the `K̂`-module `W` and `f : V → W` is `K`-linear,
applied coordinatewise. -/
def completionSubspace {K V W : Type*} [Field K] [ValuativeRel K] [UniformSpace K]
    [IsUniformAddGroup K] [IsValuativeTopology K] [AddCommGroup V] [Module K V]
    [Module 𝒪[K] V] [AddCommGroup W] [Module K W] [Module (Completion K) W]
    [Module 𝒪[Completion K] W] (f : V →ₗ[K] W) {ι : Type} (A : ℕ → Submodule 𝒪[K] (ι → V)) :
    Submodule (Completion K) (ι → W) :=
  Submodule.span (Completion K)
    ((⨅ n, Submodule.span 𝒪[Completion K] (f.compLeft ι '' (A n : Set (ι → V))) :
      Submodule 𝒪[Completion K] (ι → W)) : Set (ι → W))

/-- README 6.4: for every discrete valuation ring `𝒪[K]`, complete or not, the rays of
`P(V, o)` of arity `ι` correspond bijectively, by `Φ`, to the `K̂`-subspaces of `V̂^ι`; a matrix
`t` over `𝒪[K]` maps a ray `A` into a ray `A′` exactly when `t·Φ(A) ⊆ Φ(A′)`; the rank of `A` is
`dim_K̂ Φ(A)/d`; and the ray `n ↦ (U ∩ o^ι) + ϖ^n·o^ι` of a `K`-subspace `U` of `V^ι` has
`Φ = K̂ ⊗_K U`. -/
theorem bijOn_completionSubspace {K V W : Type*} [Field K] [ValuativeRel K] [UniformSpace K]
    [IsUniformAddGroup K] [IsValuativeTopology K] [IsDiscreteValuationRing 𝒪[K]]
    [AddCommGroup V] [Module K V] [Module 𝒪[K] V] [IsScalarTower 𝒪[K] K V] [Nontrivial V]
    [AddCommGroup W] [Module K W] [Module (Completion K) W] [IsScalarTower K (Completion K) W]
    [Module 𝒪[K] W] [Module 𝒪[Completion K] W] [IsScalarTower 𝒪[K] K W]
    [IsScalarTower 𝒪[K] 𝒪[Completion K] W] [IsScalarTower 𝒪[Completion K] (Completion K) W]
    {f : V →ₗ[K] W} (hf : IsBaseChange (Completion K) f) (o : Submodule 𝒪[K] V)
    [o.IsFullLattice K] (ϖ : Kˣ) (hϖ : ∃ w : 𝒪[K], Irreducible w ∧ (w : K) = ϖ) :
    (∀ (ι : Type) [Fintype ι] [DecidableEq ι],
      Set.BijOn (fun A : ℕ → (fullLatticeCalculus K o).Object ι =>
          completionSubspace f fun n => (A n).1)
        {A | (fullLatticeCalculus K o).IsDepthRay (fullLatticeShift K o ϖ)
          (fullLatticeBall K o ϖ) A} Set.univ) ∧
    (∀ {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
      (A : ℕ → (fullLatticeCalculus K o).Object ι) (A' : ℕ → (fullLatticeCalculus K o).Object κ),
      (fullLatticeCalculus K o).IsDepthRay (fullLatticeShift K o ϖ) (fullLatticeBall K o ϖ) A →
      (fullLatticeCalculus K o).IsDepthRay (fullLatticeShift K o ϖ) (fullLatticeBall K o ϖ) A' →
      ∀ t : Matrix κ ι 𝒪[K], (∀ n, t ∈ (fullLatticeCalculus K o).homSet (A n) (A' n)) ↔
        (completionSubspace f fun n => (A n).1).map
            (matrixAct (t.map fun x => ((x : K) : Completion K))) ≤
          completionSubspace f fun n => (A' n).1) ∧
    (∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → (fullLatticeCalculus K o).Object ι),
      (fullLatticeCalculus K o).IsDepthRay (fullLatticeShift K o ϖ) (fullLatticeBall K o ϖ) A →
      (fullLatticeCalculus K o).value (A 1) + Fintype.card ι =
        (Module.finrank (Completion K) (completionSubspace f fun n => (A n).1) : ℝ) /
          Module.finrank K V) ∧
    ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → (fullLatticeCalculus K o).Object ι)
      (U : Submodule K (ι → V)),
      (∀ n, (A n).1 = U.restrictScalars 𝒪[K] ⊓ Submodule.pi Set.univ (fun _ : ι => o) ⊔
        (fullLatticeBall K o ϖ n ι).1) →
      completionSubspace f (fun n => (A n).1) =
        Submodule.span (Completion K) (f.compLeft ι '' (U : Set (ι → V))) := by
  sorry

/-- DimensionModulesAndDefinableSubspaces, Conventions, used in README 6.5: the normalised field
calculus of a `K`-vector space `V`. Its objects of arity `ι` are the `K`-subspaces of `V^ι`,
hom(A, B) is the set of matrices `t` over `K` with `tA ⊆ B`, the operations are `tA + B` and
`A ∩ t⁻¹B`, and the value is `dim_K A / dim_K V`. -/
def normalisedFieldCalculus (K : Type u) (V : Type v) [Field K] [AddCommGroup V] [Module K V] :
    CalculusData.{u, v} K where
  Object ι := Submodule K (ι → V)
  homSet A B := {t | A.map (matrixAct t) ≤ B}
  relImage t A B := A.map (matrixAct t) ⊔ B
  relPreimage A t B := A ⊓ B.comap (matrixAct t)
  value A := (Module.finrank K A : ℝ) / Module.finrank K V

/-- README 6.5: the saturated lattice `Λ(S) = F·S ∩ o^ι` of a `K`-subspace `S` of `(K^d)^ι`, for
a field map `K → F` and an `R`-lattice `o` of `F^d`. -/
def saturatedLattice {K F R : Type*} [Field K] [Field F] [CommRing R] [Algebra K F]
    [Algebra R F] {d : ℕ} (o : Submodule R (Fin d → F)) {ι : Type}
    (S : Submodule K (ι → Fin d → K)) : Submodule R (ι → Fin d → F) :=
  (Submodule.span F ((fun x : ι → Fin d → K => fun i j => algebraMap K F (x i j)) ''
      (S : Set (ι → Fin d → K)))).restrictScalars R ⊓ Submodule.pi Set.univ fun _ : ι => o

/-- README 6.5(a), (b): let `R` be a discrete valuation ring with fraction field `F` and
uniformiser `ϖ`, `K → F` a field map, and `O` a ring with maps `O → K` and `O → R` whose composites
to `F` agree; let `o = R^d ⊆ F^d`. The saturated lattices `lat(S, n) = Λ(S) + ϖ^n·o^ι` form an
integral structure of the normalised field calculus `M` of `K^d`, a dimension module over `K`
(DimensionModulesAndDefinableSubspaces 6.1, Checks), in `P(F^d, R^d)` over `O`, in which every
matrix `t` over `O` has eventually constant truncated index `idx(Λ(tS), t·Λ(S))/d`. -/
theorem exists_isIntegralStructure_saturatedLattice {O K F R : Type*} [CommRing O] [Field K]
    [Field F] [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] [Algebra R F]
    [IsFractionRing R F] [Algebra O K] [Algebra O R] [Algebra K F] [Algebra O F]
    [IsScalarTower O K F] [IsScalarTower O R F] (d : ℕ) [NeZero d]
    (o : Submodule R (Fin d → F)) [o.IsFullLattice F]
    (ho : o = Submodule.span R (Set.range (Pi.basisFun F (Fin d)))) (ϖ : Fˣ)
    (hϖ : ∃ w : R, Irreducible w ∧ algebraMap R F w = ϖ) :
    ∃ lat : (ι : Type) → [Fintype ι] → [DecidableEq ι] →
        (normalisedFieldCalculus K (Fin d → K)).Object ι → ℕ →
          (fullLatticeCalculus F o).Object ι,
      (normalisedFieldCalculus K (Fin d → K)).IsIntegralStructure O (fullLatticeCalculus F o)
        (fullLatticeShift F o ϖ) (fullLatticeBall F o ϖ) lat ∧
      (∀ (ι : Type) [Fintype ι] [DecidableEq ι] (S : Submodule K (ι → Fin d → K)) (n : ℕ),
        (lat ι S n).1 = saturatedLattice o S ⊔ (fullLatticeBall F o ϖ n ι).1) ∧
      ∀ {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
        (t : Matrix κ ι O) (S : Submodule K (ι → Fin d → K)), ∃ N : ℕ, ∀ n ≥ N,
          (normalisedFieldCalculus K (Fin d → K)).truncIndex (fullLatticeCalculus F o)
              (fullLatticeBall F o ϖ) lat t S (⊥ : Submodule K (κ → Fin d → K)) n =
            (Submodule.lengthIndex
                (saturatedLattice o (S.map (matrixAct (t.map (algebraMap O K)))))
                ((saturatedLattice o S).map (matrixAct (t.map (algebraMap O R)))) : ℝ) / d := by
  sorry

end TauCetiRoadmap.LatticeSystemsAtAPlaceAndIntegralStructures
