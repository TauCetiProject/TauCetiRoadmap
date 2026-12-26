module

public import Mathlib
public import TauCeti.Topology.Homotopy.LocallyEquiconnected.Basic
public import TauCeti.Topology.EuclideanNeighborhoodRetract
public import TauCeti.Topology.Dimension.Covering
public import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Basic

/-!
# Absolute retracts and extensors: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
principal definitions and headline theorems against the pinned Mathlib and Tau Ceti, every theorem
with `sorry`; every definition has a real body. The README's remaining targets, API lists, routes
and Checks are not restated, and the forms below are suggestions, not an exhaustive checklist.

Metric ANRs and ANEs belong to the AlgebraicTopology roadmap (§8.11) and are not declarations of
the pinned libraries; `IsAbsoluteNeighborhoodRetract` and `IsAbsoluteNeighborhoodExtensor` below
repeat its definitions so that the statements here can be written. The metric realization of a
simplicial complex is also that roadmap's; `metricRealizationTopology` below puts its topology on
the points of Tau Ceti's weak realization `AbstractSimplicialComplex.Realization`, so that the
characterisation of README 3.3 can be stated.
-/

@[expose] public section

universe u v w

namespace TauCetiRoadmap.AbsoluteRetractsAndExtensors

open Set Topology TopologicalSpace unitInterval

/-! ## Conventions: the notions of AlgebraicTopology §8.11 -/

/-- A metric absolute neighbourhood retract (AlgebraicTopology §8.11): a metrizable space such that
for every closed embedding `e` into a metrizable space there are an open set `U` containing the
image and a continuous retraction `r : U → X` with `r (e x) = x`. The retraction is a map on `U`,
so the empty space is an ANR. -/
def IsAbsoluteNeighborhoodRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ (U : Set Z) (_ : IsOpen U) (hU : range e ⊆ U) (r : C(U, X)),
        ∀ x, r ⟨e x, hU (mem_range_self x)⟩ = x

/-- A metric absolute neighbourhood extensor (AlgebraicTopology §8.11), with test spaces in the
universe `w`: every map into `Y` from a closed subset `A` of a metrizable space extends to a
continuous map on an open set containing `A`. -/
def IsAbsoluteNeighborhoodExtensor (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∀ (Z : Type w) [TopologicalSpace Z] [MetrizableSpace Z] (A : Set Z), IsClosed A →
    ∀ f : C(A, Y), ∃ (U : Set Z) (_ : IsOpen U) (hA : A ⊆ U) (F : C(U, Y)),
      ∀ a : A, F ⟨a, hA a.2⟩ = f a

/-! ## Layer 1: absolute retracts and absolute extensors -/

/-- An absolute retract (README 1.1): a metrizable space that is a retract of every metrizable
space in which it is embedded as a closed subset. -/
def IsAbsoluteRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ r : C(Z, X), ∀ x, r (e x) = x

/-- An absolute extensor (README 1.1), with test spaces in the universe `w`: every map into `Y`
from a closed subset of a metrizable space extends to the whole space. -/
def IsAbsoluteExtensor (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∀ (Z : Type w) [TopologicalSpace Z] [MetrizableSpace Z] (A : Set Z), IsClosed A →
    ∀ f : C(A, Y), ∃ F : C(Z, Y), ∀ a : A, F a = f a

/-- README 1.1: a metrizable space is an AR if and only if it is an AE for test spaces in any
universe at least its own. -/
theorem isAbsoluteRetract_iff_isAbsoluteExtensor (X : Type u) [TopologicalSpace X]
    [MetrizableSpace X] : IsAbsoluteRetract X ↔ IsAbsoluteExtensor.{u, max u w} X := by
  sorry

/-- README 1.1, universe independence: an AR has the extension property for test spaces in every
universe. -/
theorem IsAbsoluteRetract.isAbsoluteExtensor {X : Type u} [TopologicalSpace X]
    (h : IsAbsoluteRetract X) : IsAbsoluteExtensor.{u, w} X := by
  sorry

/-- README 1.1: the neighbourhood extension property of an ANR for test spaces in every
universe. -/
theorem IsAbsoluteNeighborhoodRetract.isAbsoluteNeighborhoodExtensor {X : Type u}
    [TopologicalSpace X] (h : IsAbsoluteNeighborhoodRetract X) :
    IsAbsoluteNeighborhoodExtensor.{u, w} X := by
  sorry

/-- README 1.2, Dugundji's extension theorem: a continuous map from a nonempty closed subset of a
metrizable space into a locally convex space extends continuously, with values in the convex hull
of its range. -/
theorem exists_continuousMap_extension_range_subset_convexHull {Z : Type w} [TopologicalSpace Z]
    [MetrizableSpace Z] {A : Set Z} (hA : IsClosed A) (hAne : A.Nonempty) {E : Type v}
    [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
    [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E] (f : C(A, E)) :
    ∃ F : C(Z, E), (∀ a : A, F a = f a) ∧ range F ⊆ convexHull ℝ (range f) := by
  sorry

/-- README 1.2: a nonempty convex subset of a locally convex space is an absolute extensor. -/
theorem isAbsoluteExtensor_of_convex {E : Type v} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
    {C : Set E} (hC : Convex ℝ C) (hne : C.Nonempty) : IsAbsoluteExtensor.{v, w} C := by
  sorry

/-- README 1.3: the absolute retracts are the contractible ANRs. -/
theorem isAbsoluteRetract_iff_contractibleSpace (X : Type u) [TopologicalSpace X] :
    IsAbsoluteRetract X ↔ IsAbsoluteNeighborhoodRetract X ∧ ContractibleSpace X := by
  sorry

/-- README 1.4: a countable product of absolute retracts is an absolute retract. -/
theorem isAbsoluteRetract_pi {X : ℕ → Type u} [∀ n, TopologicalSpace (X n)]
    (h : ∀ n, IsAbsoluteRetract (X n)) : IsAbsoluteRetract (∀ n, X n) := by
  sorry

/-- README 1.4: a countable product of nonempty metrizable spaces is an ANR exactly when every
factor is an ANR and all but finitely many factors are ARs. -/
theorem isAbsoluteNeighborhoodRetract_pi_iff {X : ℕ → Type u} [∀ n, TopologicalSpace (X n)]
    [∀ n, MetrizableSpace (X n)] [∀ n, Nonempty (X n)] :
    IsAbsoluteNeighborhoodRetract (∀ n, X n) ↔
      (∀ n, IsAbsoluteNeighborhoodRetract (X n)) ∧ ∃ N, ∀ n ≥ N, IsAbsoluteRetract (X n) := by
  sorry

/-! ## Layer 2: control by open covers -/

section CoverControl

variable {T : Type*} {Y : Type*} [TopologicalSpace Y]

/-- An open cover, as a set of sets (README Conventions). -/
def IsOpenCoverSet (𝒰 : Set (Set Y)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ

/-- `𝒱` refines `𝒰`. -/
def Refines (𝒱 𝒰 : Set (Set Y)) : Prop :=
  ∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U

/-- The star of a set `S` in the family `𝒰`. -/
def star (𝒰 : Set (Set Y)) (S : Set Y) : Set Y :=
  ⋃₀ {U ∈ 𝒰 | (U ∩ S).Nonempty}

/-- `𝒱` star-refines `𝒰`. -/
def StarRefines (𝒱 𝒰 : Set (Set Y)) : Prop :=
  ∀ V ∈ 𝒱, ∃ U ∈ 𝒰, star 𝒱 V ⊆ U

/-- Two functions are `𝒰`-close when each pair of values lies in a common member of `𝒰`
(README Conventions and 2.1). -/
def CoverClose (𝒰 : Set (Set Y)) (f g : T → Y) : Prop :=
  ∀ t, ∃ U ∈ 𝒰, f t ∈ U ∧ g t ∈ U

/-- A homotopy is a `𝒰`-homotopy when each of its tracks lies in a member of `𝒰`
(README Conventions and 2.1). -/
def IsCoverHomotopy [TopologicalSpace T] (𝒰 : Set (Set Y)) {f g : C(T, Y)}
    (H : ContinuousMap.Homotopy f g) : Prop :=
  ∀ t, ∃ U ∈ 𝒰, ∀ s : I, H (s, t) ∈ U

/-- Two maps are `𝒰`-homotopic. -/
def CoverHomotopic [TopologicalSpace T] (𝒰 : Set (Set Y)) (f g : C(T, Y)) : Prop :=
  ∃ H : ContinuousMap.Homotopy f g, IsCoverHomotopy 𝒰 H

/-- README 2.1: every open cover of a metrizable space has an open star-refinement. -/
theorem exists_isOpenCoverSet_starRefines [MetrizableSpace Y] {𝒰 : Set (Set Y)}
    (h𝒰 : IsOpenCoverSet 𝒰) : ∃ 𝒱, IsOpenCoverSet 𝒱 ∧ StarRefines 𝒱 𝒰 := by
  sorry

end CoverControl

/-- README 2.2, Borsuk's homotopy extension theorem with control: a `𝒰`-homotopy of a closed
subset `A` of a metrizable space `Z` in an ANE `Y`, starting at the restriction of `f : Z → Y`,
extends to a `𝒰`-homotopy of `Z` starting at `f`. -/
theorem exists_homotopy_extension {Z : Type w} [TopologicalSpace Z] [MetrizableSpace Z] {A : Set Z}
    (hA : IsClosed A) {Y : Type v} [TopologicalSpace Y] (hY : IsAbsoluteNeighborhoodExtensor.{v, w} Y)
    {𝒰 : Set (Set Y)} (h𝒰 : IsOpenCoverSet 𝒰) (f : C(Z, Y)) (g : C(A, Y))
    (h : ContinuousMap.Homotopy (f.restrict A) g) (hh : IsCoverHomotopy 𝒰 h) :
    ∃ (G : C(Z, Y)) (H : ContinuousMap.Homotopy f G),
      IsCoverHomotopy 𝒰 H ∧ ∀ (s : I) (a : A), H (s, (a : Z)) = h (s, a) := by
  sorry

/-- README 2.3: every open cover `𝒰` of an ANR has an open refinement `𝒱` such that `𝒱`-close
maps from any space are `𝒰`-homotopic, by a homotopy stationary where the maps agree. -/
theorem exists_refinement_coverClose_imp_coverHomotopic {X : Type u} [TopologicalSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) {𝒰 : Set (Set X)} (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱, IsOpenCoverSet 𝒱 ∧ Refines 𝒱 𝒰 ∧
      ∀ (T : Type w) [TopologicalSpace T] (f g : C(T, X)), CoverClose 𝒱 f g →
        ∃ H : ContinuousMap.Homotopy f g, IsCoverHomotopy 𝒰 H ∧
          ∀ t, f t = g t → ∀ s : I, H (s, t) = f t := by
  sorry

/-- README 2.4: an ANR is locally equiconnected. -/
theorem IsAbsoluteNeighborhoodRetract.locallyEquiconnectedSpace {X : Type u} [TopologicalSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) : TauCeti.LocallyEquiconnectedSpace X := by
  sorry

/-- README 2.4: a Euclidean neighbourhood retract is an ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_isEuclideanNeighborhoodRetract (X : Type u)
    [TopologicalSpace X] [TauCeti.IsEuclideanNeighborhoodRetract X] :
    IsAbsoluteNeighborhoodRetract X := by
  sorry

/-! ## Layer 3: Hanner's theorems -/

/-- README 3.1, Hanner's open cover theorem: a metrizable space covered by open ANRs is an ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_iUnion_opens {X : Type u} [TopologicalSpace X]
    [MetrizableSpace X] {ι : Type*} (U : ι → Opens X) (hU : ⋃ i, (U i : Set X) = univ)
    (h : ∀ i, IsAbsoluteNeighborhoodRetract (U i)) : IsAbsoluteNeighborhoodRetract X := by
  sorry

/-- README 3.1: a metrizable space with an atlas modelled on an ANR is an ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_chartedSpace (H : Type u) [TopologicalSpace H]
    (hH : IsAbsoluteNeighborhoodRetract H) (M : Type v) [TopologicalSpace M] [MetrizableSpace M]
    [ChartedSpace H M] : IsAbsoluteNeighborhoodRetract M := by
  sorry

/-- `X` is `𝒰`-dominated by `Y` (README 3.2). -/
def IsCoverDominatedBy (X : Type u) [TopologicalSpace X] (𝒰 : Set (Set X)) (Y : Type v)
    [TopologicalSpace Y] : Prop :=
  ∃ (p : C(X, Y)) (q : C(Y, X)), CoverHomotopic 𝒰 (q.comp p) (ContinuousMap.id X)

/-- README 3.2, Hanner's domination theorem: a metrizable space that is `𝒰`-dominated by an ANR
for every open cover `𝒰` is an ANR. The dominating ANRs may lie in any universe. -/
theorem isAbsoluteNeighborhoodRetract_of_forall_isCoverDominatedBy {X : Type u}
    [TopologicalSpace X] [MetrizableSpace X]
    (h : ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → ∃ (Y : Type v) (_ : TopologicalSpace Y),
      IsAbsoluteNeighborhoodRetract Y ∧ IsCoverDominatedBy X 𝒰 Y) :
    IsAbsoluteNeighborhoodRetract X := by
  sorry

/-- The topology of the metric realization of a simplicial complex `K` (README Conventions and
3.3, AlgebraicTopology §8.11), on the points of Tau Ceti's realization, whose own instance is the
weak topology: the coarsest topology making every barycentric coordinate continuous. On points
with nonnegative coordinates of sum `1` it is the topology of the distance
`d(a, b) = Σ_v |a_v − b_v|`. -/
abbrev metricRealizationTopology {ι : Type u} (K : AbstractSimplicialComplex ι) :
    TopologicalSpace K.Realization :=
  TopologicalSpace.induced (fun a v => (a : ι →₀ ℝ) v) inferInstance

/-- README 3.3, the characterisation by simplicial complexes: a metrizable space `X` is an ANR
exactly when, for every open cover `𝒰`, it is `𝒰`-dominated by the metric realization of a
simplicial complex (Dugundji 1958, Theorem 14.3, where the complex carries the weak topology). The
vertices are taken in the universe of `X`, which holds the nerves of its covers. -/
theorem isAbsoluteNeighborhoodRetract_iff_forall_isCoverDominatedBy_realization {X : Type u}
    [TopologicalSpace X] [MetrizableSpace X] :
    IsAbsoluteNeighborhoodRetract X ↔ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ (ι : Type u) (K : AbstractSimplicialComplex ι),
        @IsCoverDominatedBy X _ 𝒰 K.Realization (metricRealizationTopology K) := by
  sorry

/-- README 3.4: a metrizable space that is the union of two closed ANRs meeting in an ANR is an
ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_union {X : Type u} [TopologicalSpace X] [MetrizableSpace X]
    {X₁ X₂ : Set X} (h₁ : IsClosed X₁) (h₂ : IsClosed X₂) (hX : X₁ ∪ X₂ = univ)
    (a₁ : IsAbsoluteNeighborhoodRetract X₁) (a₂ : IsAbsoluteNeighborhoodRetract X₂)
    (a₀ : IsAbsoluteNeighborhoodRetract ↥(X₁ ∩ X₂)) : IsAbsoluteNeighborhoodRetract X := by
  sorry

/-- The adjunction space `X ∪_f Y` (README 3.4): the pushout in `TopCat` of the inclusion of a
subset `A` of `X` and of a map `f : C(A, Y)`. The pushout is taken in `TopCat.{u}`, so `X` and `Y`
lie in one universe. -/
noncomputable def adjunctionSpace {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (A : Set X) (f : C(A, Y)) : TopCat.{u} :=
  CategoryTheory.Limits.pushout
    (TopCat.ofHom ⟨Subtype.val, continuous_subtypeVal⟩ : TopCat.of A ⟶ TopCat.of X)
    (TopCat.ofHom f)

/-- README 3.4, the adjunction theorem: if `X` and `Y` are ANRs, `A` is a closed subset of `X`
that is an ANR and `f : C(A, Y)`, and the adjunction space `X ∪_f Y` is metrizable, then it is an
ANR. -/
theorem isAbsoluteNeighborhoodRetract_adjunctionSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsAbsoluteNeighborhoodRetract X)
    (hY : IsAbsoluteNeighborhoodRetract Y) {A : Set X} (hA : IsClosed A)
    (hA' : IsAbsoluteNeighborhoodRetract A) (f : C(A, Y))
    [MetrizableSpace (adjunctionSpace A f)] :
    IsAbsoluteNeighborhoodRetract (adjunctionSpace A f) := by
  sorry

/-! ## Layer 4: local connectedness in dimension n -/

/-- Every map of `Sᵏ` into `V` extends to a map of `Bᵏ⁺¹` into `U`. -/
def SphereMapsExtend {X : Type u} [TopologicalSpace X] (k : ℕ) (V U : Set X) : Prop :=
  ∀ f : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1, X), range f ⊆ V →
    ∃ F : C(Metric.closedBall (0 : EuclideanSpace ℝ (Fin (k + 1))) 1, X), range F ⊆ U ∧
      ∀ (p : EuclideanSpace ℝ (Fin (k + 1))) (hp : p ∈ Metric.sphere 0 1),
        F ⟨p, Metric.sphere_subset_closedBall hp⟩ = f ⟨p, hp⟩

/-- `X` is `n`-connected, `Cⁿ` (README 4.1). -/
def IsNConnected (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  Nonempty X ∧ ∀ k ≤ n, SphereMapsExtend k (univ : Set X) univ

/-- `X` is locally `n`-connected, `LCⁿ` (README 4.1). -/
def IsLocallyNConnected (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ (x : X), ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ ∀ k ≤ n, SphereMapsExtend k V U

/-- README 4.2: a metrizable space of covering dimension at most `n` is an ANR exactly when it is
locally `n`-connected. -/
theorem isAbsoluteNeighborhoodRetract_iff_isLocallyNConnected {X : Type u} [TopologicalSpace X]
    [MetrizableSpace X] {n : ℕ} (hdim : TauCeti.coveringDimension X ≤ n) :
    IsAbsoluteNeighborhoodRetract X ↔ IsLocallyNConnected X n := by
  sorry

/-- README 4.2: a metrizable space of covering dimension at most `n` is an AR exactly when it is
locally `n`-connected and `n`-connected. -/
theorem isAbsoluteRetract_iff_isLocallyNConnected_and_isNConnected {X : Type u}
    [TopologicalSpace X] [MetrizableSpace X] {n : ℕ} (hdim : TauCeti.coveringDimension X ≤ n) :
    IsAbsoluteRetract X ↔ IsLocallyNConnected X n ∧ IsNConnected X n := by
  sorry

/-- README 4.3: an ANR that is `n`-connected for every `n` is an AR. -/
theorem IsAbsoluteNeighborhoodRetract.isAbsoluteRetract_of_forall_isNConnected {X : Type u}
    [TopologicalSpace X] (hX : IsAbsoluteNeighborhoodRetract X) (h : ∀ n, IsNConnected X n) :
    IsAbsoluteRetract X := by
  sorry

/-! ## Layer 5: homotopy dense subsets -/

/-- A subset `A` of `X` is homotopy dense (README 5.1): the identity of `X` is the start of a
homotopy that maps `X` into `A` at every positive time. -/
def IsHomotopyDense {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ h : C(I × X, X), (∀ x, h (0, x) = x) ∧ ∀ (t : I) (x : X), 0 < t → h (t, x) ∈ A

/-- README 5.1: for a homotopy dense subset `A` of a metrizable space `X`, `X` is an ANR exactly
when `A` is. -/
theorem IsHomotopyDense.isAbsoluteNeighborhoodRetract_iff {X : Type u} [TopologicalSpace X]
    [MetrizableSpace X] {A : Set X} (hA : IsHomotopyDense A) :
    IsAbsoluteNeighborhoodRetract X ↔ IsAbsoluteNeighborhoodRetract A := by
  sorry

/-- README 5.1: the same for absolute retracts. -/
theorem IsHomotopyDense.isAbsoluteRetract_iff {X : Type u} [TopologicalSpace X]
    [MetrizableSpace X] {A : Set X} (hA : IsHomotopyDense A) :
    IsAbsoluteRetract X ↔ IsAbsoluteRetract A := by
  sorry

end TauCetiRoadmap.AbsoluteRetractsAndExtensors
