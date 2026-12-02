module

public import Mathlib
public import TauCeti.Geometry.Euclidean.Volume.OrthogonalGroup
public import TauCeti.LinearAlgebra.OrthogonalGroup
public import TauCeti.Probability.Distributions.Uniform.Sphere.Basic

/-!
# Random tessellations: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's other headlines are targets of the same
standing, stated there in prose: the measurability of the face maps and the union of the cell
boundaries (2.1), the positivity of the face intensities and the independence of the intensity from
the centre function (2.2), the zero cell as a random compact set and the inverse-volume form (2.3),
the mean volume of the Voronoi cell under the Palm probability and the volume-biased form (2.4), the
exchange formula, the measurability of incidence counts and the Euler relation for polytopes (3.1),
the planar dual relation (3.2), the Mecke form of the intersection densities (4.3), the specific
intrinsic volumes of the faces (5.2), the isoperimetric bound (5.3), the inball probability of the
Poisson–Voronoi cell (6.2), and the intensities of all faces of the Poisson–Voronoi tessellation,
the spherical moments of the simplex volume and the affine Blaschke–Petkantschin formula (6.3).

The conventions of the README are used throughout. The ambient space is `Eucl d`. Cells and
faces are `TopologicalSpace.NonemptyCompacts (Eucl d)` with the Borel σ-algebra of the
Hausdorff metric, a local instance copied from RandomClosedSetsAndBooleanModels. A tessellation
is a set of cells; a random tessellation is a map `X : Ω → Set (NonemptyCompacts (Eucl d))`
whose face counting measures are measurable. Typical faces are defined by the Campbell form with
a translation-covariant centre function, so no Palm probability is needed in their definition;
the zero cell enters through its law, the mean over the cells whose interior contains the
origin. Poisson point processes and hyperplane processes are random measures `N : Ω → Measure _`
with the Poisson property `IsPoissonRandomMeasure P N Λ`, and their points are the atoms of
`N ω`. Hyperplanes are parametrized by `(u, τ) ∈ ℝ^d × ℝ`, the hyperplane `{x | ⟪x, u⟫ = τ}`,
so that a stationary hyperplane process with intensity `γ` and directional law `φ` has intensity
measure `γ • (φ ⊗ λ)`. Quantities that can be infinite are in `ℝ≥0∞` and integrals of them are
lower Lebesgue integrals; lengths, areas and other `k`-dimensional contents of convex sets are
intrinsic volumes.

Local copies, each with a docstring naming its owner and section, all in this roadmap's namespace:
`IsIntegerValued`, `IsPoissonRandomMeasure`, `LocallyFiniteMeasure`, `PointMeasure` with its
coercions, the vague topology and its Borel σ-algebra, `PointMeasure.IsSimple`, `intensity`, `E`,
`unitCube` (the half-open cube `[0,1)^d`), the translation action with its supporting lemma,
`IsStationary`, `intensityDensity` and `palmProbability` from SpatialPointProcessFoundations
§§1.1–1.2, 2.1, 5.1, 7.1–7.2 and 8.1; `supportFunction` and `convexPolar` from
ConvexAnalysisAndDuality §§2.1–2.2 (in the namespace `ConvexAnalysisAndDuality`, as
MeanWidthAndCauchyFormulas copies the first); `realSupportFunction`, `widthFunction` and `meanWidth`
from MeanWidthAndCauchyFormulas §§1.1, 1.2 and 3.1; `Eucl`, `unitBallVolume`, `steinerPolynomial`,
`intrinsicVolume`, `rot`, `rotationMeasure`, `uniformSphere`, `Subspaces`, `rotateSubspace`,
`coordSubspace`, `grassmannianMeasure`, `standardFlat` and `affineFlat` from the open roadmap
IntegralGeometryOfConvexBodies, Conventions and §§1.1, 1.2, 4.1, 4.2 and 4.3;
`compactsMeasurableSpace` from the open roadmap RandomClosedSetsAndBooleanModels §1.2.

One supporting step is proved here, not a target: the copied `map_sub_add_eq_map_map_sub`, with
the proof fields of the copied translation action.

The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Metric Set Filter Topology TopologicalSpace Polynomial
open Function
open scoped ENNReal NNReal Pointwise RealInnerProductSpace CompactlySupported

namespace TauCetiRoadmap.RandomTessellations

attribute [local instance] Classical.propDecidable

/-! ## Local copies from SpatialPointProcessFoundations -/

section Copies

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §1.1: a measure is integer-valued if every
measurable set of finite mass has natural-number mass. -/
def IsIntegerValued (μ : Measure X) : Prop :=
  ∀ ⦃A : Set X⦄, MeasurableSet A → μ A < ∞ → ∃ n : ℕ, μ A = n

/-- Local copy of SpatialPointProcessFoundations §5.1: a measurable random measure with independent
Poisson counts on disjoint measurable sets of finite intensity and almost surely infinite counts
on measurable sets of infinite intensity. -/
def IsPoissonRandomMeasure (P : Measure Ω) (N : Ω → Measure X) (Λ : Measure X) : Prop :=
  Measurable N ∧
    (∀ (n : ℕ) (A : Fin n → Set X), (∀ i, MeasurableSet (A i) ∧ Λ (A i) < ∞) →
      Pairwise (Disjoint on A) →
        iIndepFun (fun i ω => N ω (A i)) P ∧
          ∀ i, HasLaw (fun ω => N ω (A i))
            ((poissonMeasure (Λ (A i)).toNNReal).map (Nat.cast : ℕ → ℝ≥0∞)) P)
    ∧ ∀ A, MeasurableSet A → Λ A = ∞ → ∀ᵐ ω ∂P, N ω A = ∞

end Copies

section Carriers

/-- Local copy of SpatialPointProcessFoundations §1.1: locally finite measures, finite on compact
sets. -/
def LocallyFiniteMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ}

/-- Local copy of SpatialPointProcessFoundations §1.1: point measures, the locally finite
integer-valued measures. -/
def PointMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ ∧ IsIntegerValued μ}

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

instance : CoeOut (LocallyFiniteMeasure S) (Measure S) := ⟨Subtype.val⟩
instance : CoeOut (PointMeasure S) (Measure S) := ⟨Subtype.val⟩

/-- Local copy of SpatialPointProcessFoundations §1.1: a point measure as a locally finite
measure. -/
def PointMeasure.toLocallyFinite (ξ : PointMeasure S) : LocallyFiniteMeasure S := ⟨ξ.1, ξ.2.1⟩

instance : Coe (PointMeasure S) (LocallyFiniteMeasure S) := ⟨PointMeasure.toLocallyFinite⟩

/-- Local copy of SpatialPointProcessFoundations §1.2: the vague topology, the coarsest one
making `μ ↦ ∫ f dμ` continuous for every compactly supported continuous `f`. -/
instance : TopologicalSpace (LocallyFiniteMeasure S) :=
  ⨅ f : C_c(S, ℝ), TopologicalSpace.induced
    (fun μ : LocallyFiniteMeasure S => ∫ x, f x ∂(μ : Measure S)) inferInstance

instance : MeasurableSpace (LocallyFiniteMeasure S) := borel _
instance : BorelSpace (LocallyFiniteMeasure S) := ⟨rfl⟩

/-- Local copy of SpatialPointProcessFoundations §1.2: point measures carry the subspace
topology. -/
instance : TopologicalSpace (PointMeasure S) :=
  TopologicalSpace.induced PointMeasure.toLocallyFinite inferInstance

instance : MeasurableSpace (PointMeasure S) := borel _
instance : BorelSpace (PointMeasure S) := ⟨rfl⟩

/-- Local copy of SpatialPointProcessFoundations §1.1: a point measure is simple when no point
has multiplicity larger than one. -/
def PointMeasure.IsSimple (ξ : PointMeasure S) : Prop := ∀ x, (ξ : Measure S) {x} ≤ 1

end Carriers

section Laws

variable {Ω Ω' X : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω'] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §2.1: the intensity measure of a random measure,
`B ↦ 𝔼 N(B)`, as a mixture. -/
def intensity (P : Measure Ω) (N : Ω → Measure X) : Measure X :=
  P.bind N

end Laws

/-- Local copy of SpatialPointProcessFoundations §7.1: Euclidean space, the carrier of the
stationarity theory. -/
abbrev E (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Local copy of SpatialPointProcessFoundations §7.1: the unit cube `[0,1)^d`. -/
def unitCube (d : ℕ) : Set (E d) := {x | ∀ i, x i ∈ Set.Ico (0 : ℝ) 1}

section Stationary

variable {Ω : Type*} [MeasurableSpace Ω]
variable {G : Type*} [MetricSpace G] [PolishSpace G] [LocallyCompactSpace G] [MeasurableSpace G]
  [BorelSpace G] [AddGroup G] [IsTopologicalAddGroup G]

omit [PolishSpace G] [LocallyCompactSpace G] in
/-- Local copy of SpatialPointProcessFoundations §7.1, a supporting step proved there: translating
by `x + y` is translating by `y`, then by `x`. -/
theorem map_sub_add_eq_map_map_sub (μ : Measure G) (x y : G) :
    μ.map (· - (x + y)) = (μ.map (· - y)).map (· - x) := by
  rw [Measure.map_map (continuous_sub_right x).measurable (continuous_sub_right y).measurable]
  congr 1
  funext z
  simp [Function.comp, sub_eq_add_neg, neg_add_rev, add_assoc]

/-- Local copy of SpatialPointProcessFoundations §7.1: the translation action
`(x +ᵥ ξ) B = ξ (B + x)`, moving a point at `x` to the origin. -/
instance : AddAction G (PointMeasure G) where
  vadd x ξ := ⟨(ξ : Measure G).map (· - x),
    by
      have : IsFiniteMeasureOnCompacts (ξ : Measure G) := ξ.2.1
      exact Measure.IsFiniteMeasureOnCompacts.map (ξ : Measure G) (Homeomorph.subRight x),
    fun A hA hfin => by
      rw [Measure.map_apply (continuous_sub_right x).measurable hA] at hfin ⊢
      exact ξ.2.2 ((continuous_sub_right x).measurable hA) hfin⟩
  zero_vadd ξ := Subtype.ext (show (ξ : Measure G).map (· - 0) = ξ by simp)
  add_vadd x y ξ := Subtype.ext (map_sub_add_eq_map_map_sub (ξ : Measure G) x y)

/-- Local copy of SpatialPointProcessFoundations §7.1: a point process is stationary when its law
is invariant under all translations. -/
def IsStationary (P : Measure Ω) (N : Ω → PointMeasure G) : Prop :=
  VAddInvariantMeasure G (PointMeasure G) (P.map N)

/-- Local copy of SpatialPointProcessFoundations §7.2: the intensity density, the mean mass of a
chosen unit set. -/
def intensityDensity (P : Measure Ω) (Λ : Ω → LocallyFiniteMeasure G) (U : Set G) : ℝ≥0∞ :=
  intensity P (fun ω => (Λ ω : Measure G)) U

end Stationary

section StationaryPalm

variable {Ω : Type*} [MeasurableSpace Ω] {d : ℕ}

/-- Local copy of SpatialPointProcessFoundations §8.1: the stationary Palm probability,
normalized on the unit cube: `P⁰(A) = γ⁻¹ 𝔼 ∫_{[0,1)^d} 1{x +ᵥ N ∈ A} N(dx)`. -/
def palmProbability (P : Measure Ω) (N : Ω → PointMeasure (E d)) :
    Measure (PointMeasure (E d)) :=
  (intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d))⁻¹ •
    P.bind fun ω => ((N ω : Measure (E d)).restrict (unitCube d)).map fun x => x +ᵥ N ω

end StationaryPalm

/-! ## Local copies from ConvexAnalysisAndDuality and MeanWidthAndCauchyFormulas -/

namespace ConvexAnalysisAndDuality

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- Local copy of `ConvexAnalysisAndDuality` §2.1: the support function
`σ_C(y) = ⨆ x ∈ C, B x y`, equal to `⊥` for empty `C`. -/
def supportFunction (B : E →ₗ[ℝ] F →ₗ[ℝ] ℝ) (C : Set E) (y : F) : EReal :=
  ⨆ x ∈ C, (B x y : EReal)

/-- Local copy of `ConvexAnalysisAndDuality` §2.2: the one-sided polar
`{y | ∀ x ∈ C, B x y ≤ 1}`. -/
def convexPolar (B : E →ₗ[ℝ] F →ₗ[ℝ] ℝ) (C : Set E) : Set F :=
  {y | ∀ x ∈ C, B x y ≤ 1}

end ConvexAnalysisAndDuality

section MeanWidthCopies

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Local copy of `MeanWidthAndCauchyFormulas` §1.1: the real support function
`h_K(u) = sup_{x ∈ K} ⟪x, u⟫`, the real value of the support function of
ConvexAnalysisAndDuality §2.1 for the inner product pairing. -/
def realSupportFunction (K : Set E) (u : E) : ℝ :=
  (ConvexAnalysisAndDuality.supportFunction (innerₗ E) K u).toReal

/-- Local copy of `MeanWidthAndCauchyFormulas` §1.2: the width of `K` in the direction `u`,
`w_K(u) = h_K(u) + h_K(-u)`. -/
def widthFunction (K : Set E) (u : E) : ℝ :=
  realSupportFunction K u + realSupportFunction K (-u)

/-- Local copy of `MeanWidthAndCauchyFormulas` §3.1: the mean width, the average of the width
over the unit sphere for Tau Ceti's uniform law. -/
def meanWidth [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (K : Set E) : ℝ :=
  ∫ u, widthFunction K (u : E) ∂TauCeti.Probability.uniformSphereMeasure E

end MeanWidthCopies

/-! ## Local copies from IntegralGeometryOfConvexBodies -/

/-- Local copy of IntegralGeometryOfConvexBodies (Conventions): the model Euclidean space
`ℝ^d`. -/
abbrev Eucl (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Local copy of IntegralGeometryOfConvexBodies §1.1: `κ j`, the volume of the closed unit ball
of `ℝ^j`. -/
def unitBallVolume (j : ℕ) : ℝ :=
  volume.real (closedBall (0 : Eucl j) 1)

section IntegralGeometryCopies

variable {d : ℕ}

/-- Local copy of IntegralGeometryOfConvexBodies §1.2: the polynomial of degree at most `d`
interpolating `ε ↦ V_d(K + ε B^d)` at `ε = 0, 1, …, d`. -/
def steinerPolynomial (K : Set (Eucl d)) : ℝ[X] :=
  Lagrange.interpolate (Finset.range (d + 1)) (fun i : ℕ ↦ (i : ℝ))
    (fun i ↦ volume.real (K + closedBall (0 : Eucl d) (i : ℝ)))

/-- Local copy of IntegralGeometryOfConvexBodies §1.2: the **intrinsic volume** `V_j(K)`, the
coefficient of `ε^{d-j}` in the Steiner polynomial divided by `κ_{d-j}`, and `0` for `j > d`.
It is `0` on the empty set. -/
def intrinsicVolume (j : ℕ) (K : Set (Eucl d)) : ℝ :=
  if j ≤ d then (steinerPolynomial K).coeff (d - j) / unitBallVolume (d - j) else 0

/-- Local copy of IntegralGeometryOfConvexBodies §4.1: the rotation of `ℝ^d` given by an
orthogonal matrix. -/
def rot (g : Matrix.orthogonalGroup (Fin d) ℝ) : Eucl d ≃ₗᵢ[ℝ] Eucl d :=
  TauCeti.orthogonalGroupToLinearIsometryEquiv g

/-- Local copy of IntegralGeometryOfConvexBodies §4.1: the **rotation-invariant probability** on
the orthogonal group, Tau Ceti's Euclidean Haar measure divided by its total mass. -/
def rotationMeasure (d : ℕ) : Measure (Matrix.orthogonalGroup (Fin d) ℝ) :=
  (TauCeti.orthogonalGroupMeasure d univ)⁻¹ • TauCeti.orthogonalGroupMeasure d

/-- Local copy of IntegralGeometryOfConvexBodies §4.1: Tau Ceti's uniform law on the unit
sphere, carried to a measure on `ℝ^d`. -/
def uniformSphere (d : ℕ) : Measure (Eucl d) :=
  (TauCeti.Probability.uniformSphereMeasure (Eucl d)).map Subtype.val

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: the space of linear subspaces of `ℝ^d`,
with the measurable structure of their orthogonal projections. -/
def Subspaces (d : ℕ) : Type := Submodule ℝ (Eucl d)

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: a point of `Subspaces d` as a
submodule. -/
def Subspaces.toSubmodule (L : Subspaces d) : Submodule ℝ (Eucl d) := L

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: a submodule as a point of
`Subspaces d`. -/
def Subspaces.ofSubmodule (L : Submodule ℝ (Eucl d)) : Subspaces d := L

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: the measurable structure of
`Subspaces d`. -/
instance : MeasurableSpace (Subspaces d) :=
  MeasurableSpace.comap
    (fun L : Subspaces d ↦ (L.toSubmodule.starProjection : Eucl d →L[ℝ] Eucl d)) inferInstance

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: the image of a subspace under a
rotation. -/
def rotateSubspace (g : Matrix.orthogonalGroup (Fin d) ℝ) (L : Subspaces d) : Subspaces d :=
  .ofSubmodule (L.toSubmodule.map ((rot g).toLinearEquiv : Eucl d →ₗ[ℝ] Eucl d))

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: the span `L_k` of the first `k`
coordinate vectors. -/
def coordSubspace (d k : ℕ) : Subspaces d :=
  .ofSubmodule (⨅ i : {i : Fin d // k ≤ i.val}, LinearMap.ker (EuclideanSpace.projₗ (𝕜 := ℝ)
    (i : Fin d)))

/-- Local copy of IntegralGeometryOfConvexBodies §4.2: the **invariant probability on the
Grassmannian** `G(d, k)`, the image of the rotation probability under `ϑ ↦ ϑ L_k`. -/
def grassmannianMeasure (d k : ℕ) : Measure (Subspaces d) :=
  (rotationMeasure d).map fun g ↦ rotateSubspace g (coordSubspace d k)

/-- Local copy of IntegralGeometryOfConvexBodies §4.3: the coordinate flat `L_k + y` through the
point with coordinates `y_i`, `i ≥ k`. -/
def standardFlat (k : ℕ) (y : {i : Fin d // k ≤ i.val} → ℝ) : Set (Eucl d) :=
  {x | ∀ i, x.ofLp i.1 = y i}

/-- Local copy of IntegralGeometryOfConvexBodies §4.3: the affine `k`-flat `ϑ (L_k + y)`. -/
def affineFlat (k : ℕ) (g : Matrix.orthogonalGroup (Fin d) ℝ)
    (y : {i : Fin d // k ≤ i.val} → ℝ) : Set (Eucl d) :=
  rot g '' standardFlat k y

end IntegralGeometryCopies

/-- Local copy of RandomClosedSetsAndBooleanModels §1.2: the Borel σ-algebra of the Hausdorff
metric on the nonempty compact sets. -/
@[reducible]
def compactsMeasurableSpace (X : Type*) [EMetricSpace X] :
    MeasurableSpace (NonemptyCompacts X) :=
  borel (NonemptyCompacts X)

attribute [local instance] compactsMeasurableSpace

/-! ## Layer 1: tessellations, faces and Voronoi tessellations -/

section Layer1

variable {d : ℕ}

/-- 1.1: a **tessellation** of `ℝ^d`: a locally finite set of compact convex cells with nonempty
interiors that cover `ℝ^d` and have pairwise disjoint interiors. -/
def IsTessellation (T : Set (NonemptyCompacts (Eucl d))) : Prop :=
  (∀ K ∈ T, Convex ℝ (K : Set (Eucl d)) ∧ (interior (K : Set (Eucl d))).Nonempty) ∧
    (⋃ K ∈ T, (K : Set (Eucl d))) = univ ∧
    (∀ K ∈ T, ∀ L ∈ T, K ≠ L →
      Disjoint (interior (K : Set (Eucl d))) (interior (L : Set (Eucl d)))) ∧
    ∀ C : Set (Eucl d), IsCompact C → {K ∈ T | ((K : Set (Eucl d)) ∩ C).Nonempty}.Finite

/-- 1.1: the `k`-faces of a convex set: its nonempty exposed faces whose affine hull has
dimension `k`. -/
def faces (K : Set (Eucl d)) (k : ℕ) : Set (NonemptyCompacts (Eucl d)) :=
  {F | IsExposed ℝ K (F : Set (Eucl d)) ∧
    Module.finrank ℝ (vectorSpan ℝ (F : Set (Eucl d))) = k}

/-- 1.1: the `k`-faces of a tessellation, the `k`-faces of its cells. -/
def tessFaces (T : Set (NonemptyCompacts (Eucl d))) (k : ℕ) : Set (NonemptyCompacts (Eucl d)) :=
  {F | ∃ K ∈ T, F ∈ faces (K : Set (Eucl d)) k}

/-- 1.1: a tessellation is **face-to-face** when two cells meet, if at all, in a common face. -/
def IsFaceToFace (T : Set (NonemptyCompacts (Eucl d))) : Prop :=
  ∀ K ∈ T, ∀ L ∈ T, ((K : Set (Eucl d)) ∩ L).Nonempty →
    IsExposed ℝ (K : Set (Eucl d)) (K ∩ L) ∧ IsExposed ℝ (L : Set (Eucl d)) (K ∩ L)

/-- 1.1: the number of `k`-faces of `T` incident with `F`, those containing `F` or contained in
`F`. -/
def incidence (T : Set (NonemptyCompacts (Eucl d))) (F : NonemptyCompacts (Eucl d)) (k : ℕ) :
    ℕ∞ :=
  {G | G ∈ tessFaces T k ∧ ((G : Set (Eucl d)) ⊆ F ∨ (F : Set (Eucl d)) ⊆ G)}.encard

/-- 1.1: a face-to-face tessellation is **normal** when every `k`-face lies in exactly
`d - k + 1` cells. -/
def IsNormal (T : Set (NonemptyCompacts (Eucl d))) : Prop :=
  IsFaceToFace T ∧ ∀ k ≤ d, ∀ F ∈ tessFaces T k, incidence T F d = (d - k + 1 : ℕ)

/-- 1.1: the translate `K + x` of a nonempty compact set. -/
def translate (x : Eucl d) (K : NonemptyCompacts (Eucl d)) : NonemptyCompacts (Eucl d) :=
  K.map (· + x) (continuous_id.add continuous_const)

/-- 1.1, Schneider–Weil Lemma 10.1.1: every cell of a tessellation is a convex polytope, the
convex hull of finitely many points. -/
theorem IsTessellation.exists_finset_eq_convexHull {T : Set (NonemptyCompacts (Eucl d))}
    (hT : IsTessellation T) {K : NonemptyCompacts (Eucl d)} (hK : K ∈ T) :
    ∃ s : Finset (Eucl d), (K : Set (Eucl d)) = convexHull ℝ (s : Set (Eucl d)) := by
  sorry

/-- 1.2: the **Voronoi cell** of `x` with respect to `A`, the points at least as close to `x` as
to every point of `A`. -/
def voronoiCellSet (A : Set (Eucl d)) (x : Eucl d) : Set (Eucl d) :=
  {y | ∀ z ∈ A, dist y x ≤ dist y z}

/-- 1.2: the Voronoi cell as a nonempty compact set when it is compact, and `{x}` otherwise. -/
def voronoiCellNC (A : Set (Eucl d)) (x : Eucl d) : NonemptyCompacts (Eucl d) :=
  if h : IsCompact (voronoiCellSet A x) then
    ⟨⟨voronoiCellSet A x, h⟩, ⟨x, fun z _ ↦ by simp [dist_nonneg]⟩⟩
  else {x}

/-- 1.2: the **Voronoi tessellation** of `A`, the set of the Voronoi cells of its points. -/
def voronoiTess (A : Set (Eucl d)) : Set (NonemptyCompacts (Eucl d)) :=
  {K | ∃ x ∈ A, (K : Set (Eucl d)) = voronoiCellSet A x}

/-- 1.2, Schneider–Weil Theorem 10.2.1 with the boundedness criterion before it: the Voronoi
cells of a locally finite set whose convex hull is `ℝ^d` form a face-to-face tessellation, and
distinct points have distinct cells. -/
theorem isTessellation_voronoiTess {A : Set (Eucl d)}
    (hA : ∀ C : Set (Eucl d), IsCompact C → (A ∩ C).Finite) (hconv : convexHull ℝ A = univ) :
    IsTessellation (voronoiTess A) ∧ IsFaceToFace (voronoiTess A) ∧
      ∀ x ∈ A, ∀ y ∈ A, voronoiCellSet A x = voronoiCellSet A y → x = y := by
  sorry

end Layer1

/-! ## Layer 2: random tessellations, typical faces and the zero cell -/

section Layer2

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 2.1: the counting measure of the `k`-faces of a tessellation. -/
def faceMeasure (T : Set (NonemptyCompacts (Eucl d))) (k : ℕ) :
    Measure (NonemptyCompacts (Eucl d)) :=
  Measure.count.restrict (tessFaces T k)

/-- 2.1: a **random tessellation**: almost surely a face-to-face tessellation, with measurable
face counting measures. -/
structure IsRandomTessellation (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d))) :
    Prop where
  ae_isTessellation : ∀ᵐ ω ∂P, IsTessellation (X ω) ∧ IsFaceToFace (X ω)
  measurable_faceMeasure : ∀ k, Measurable fun ω ↦ faceMeasure (X ω) k

/-- 2.1: a random tessellation is **stationary** when the joint law of its face counting
measures is invariant under translations. -/
def IsStationaryTessellation (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d))) : Prop :=
  ∀ x : Eucl d, P.map (fun ω k ↦ faceMeasure (translate x '' X ω) k) =
    P.map (fun ω k ↦ faceMeasure (X ω) k)

/-- 2.2: a **centre function**: measurable and translation covariant. -/
def IsCentreFunction (c : NonemptyCompacts (Eucl d) → Eucl d) : Prop :=
  Measurable c ∧ ∀ (x : Eucl d) (K : NonemptyCompacts (Eucl d)), c (translate x K) = c K + x

/-- 2.2: the measure `A ↦ E #{F ∈ X^(k) : c(F) ∈ B, F - c(F) ∈ A}` of the centred `k`-faces with
centre in `B`. -/
def centredFaceMeasure (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d)))
    (c : NonemptyCompacts (Eucl d) → Eucl d) (k : ℕ) (B : Set (Eucl d)) :
    Measure (NonemptyCompacts (Eucl d)) :=
  P.bind fun ω ↦
    ((faceMeasure (X ω) k).restrict {F | c F ∈ B}).map fun F ↦ translate (-c F) F

/-- 2.2: the **intensity** `γ^(k)` of the `k`-faces, the mean number of `k`-faces with centre
in the unit cube `[0,1)^d`. -/
def faceIntensity (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d)))
    (c : NonemptyCompacts (Eucl d) → Eucl d) (k : ℕ) : ℝ≥0∞ :=
  centredFaceMeasure P X c k (unitCube d) univ

/-- 2.2: the law of the **typical `k`-face** for the centre function `c`, the normalized centred
face measure. The typical cell is the case `k = d`. -/
def typicalFace (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d)))
    (c : NonemptyCompacts (Eucl d) → Eucl d) (k : ℕ) : Measure (NonemptyCompacts (Eucl d)) :=
  (faceIntensity P X c k)⁻¹ • centredFaceMeasure P X c k (unitCube d)

/-- 2.3: the law of the **zero cell**, `A ↦ E #{K ∈ X : 0 ∈ int K, K ∈ A}`, the mean over the
cells whose interior contains the origin. -/
def zeroCellLaw (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d))) :
    Measure (NonemptyCompacts (Eucl d)) :=
  P.bind fun ω ↦
    (faceMeasure (X ω) d).restrict {K | (0 : Eucl d) ∈ interior (K : Set (Eucl d))}

variable {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → Set (NonemptyCompacts (Eucl d))}
  {c c' : NonemptyCompacts (Eucl d) → Eucl d}

/-- 2.2, Schneider–Weil Theorem 4.1.1, (4.2)–(4.3): for a stationary random tessellation with
finite `k`-face intensity, the centred face measure over a window `B` is `λ(B)` times the one
over the unit cube. -/
theorem centredFaceMeasure_eq_volume_smul (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c) (k : ℕ)
    (hfin : faceIntensity P X c k < ∞) {B : Set (Eucl d)} (hB : MeasurableSet B) :
    centredFaceMeasure P X c k B = volume B • centredFaceMeasure P X c k (unitCube d) := by
  sorry

/-- 2.2, Schneider–Weil p. 102: under a change of centre function from `c` to `c'`, the centred
face measure over the unit cube is carried to the new one by re-centring `K ↦ K - c'(K)`. -/
theorem map_centredFaceMeasure_recentre (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c) (hc' : IsCentreFunction c')
    (k : ℕ) (hfin : faceIntensity P X c k < ∞) :
    (centredFaceMeasure P X c k (unitCube d)).map (fun K ↦ translate (-c' K) K) =
      centredFaceMeasure P X c' k (unitCube d) := by
  sorry

/-- 2.2, Schneider–Weil (10.4): the typical cell has mean volume `1 / γ^(d)`. -/
theorem lintegral_volume_typicalFace (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : faceIntensity P X c d < ∞) :
    ∫⁻ K, volume (K : Set (Eucl d)) ∂typicalFace P X c d = (faceIntensity P X c d)⁻¹ := by
  sorry

/-- 2.3, Schneider–Weil p. 493: for a stationary random tessellation the origin lies almost
surely in the interior of exactly one cell, so the law of the zero cell is a probability. -/
theorem isProbabilityMeasure_zeroCellLaw (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) : IsProbabilityMeasure (zeroCellLaw P X) := by
  sorry

/-- 2.3, Schneider–Weil Theorem 10.4.1: the zero cell has the volume-biased law of the typical
cell, `E f(Z₀) = γ^(d) E[f(Z) V_d(Z)]` for translation-invariant `f ≥ 0`. -/
theorem lintegral_zeroCell (hX : IsRandomTessellation P X) (hs : IsStationaryTessellation P X)
    (hc : IsCentreFunction c) (hγ : faceIntensity P X c d < ∞)
    {f : NonemptyCompacts (Eucl d) → ℝ≥0∞} (hf : Measurable f)
    (hfi : ∀ x K, f (translate x K) = f K) :
    ∫⁻ K, f K ∂zeroCellLaw P X =
      faceIntensity P X c d * ∫⁻ K, f K * volume (K : Set (Eucl d)) ∂typicalFace P X c d := by
  sorry

/-- 2.3, Schneider–Weil Theorems 10.4.2–10.4.3: the volume of the zero cell is stochastically
larger than that of the typical cell, and so are all its moments. -/
theorem zeroCell_volume_stochasticOrder (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : faceIntensity P X c d < ∞) :
    (∀ x : ℝ≥0∞, zeroCellLaw P X {K | volume (K : Set (Eucl d)) ≤ x} ≤
      typicalFace P X c d {K | volume (K : Set (Eucl d)) ≤ x}) ∧
    ∀ k : ℕ, ∫⁻ K, volume (K : Set (Eucl d)) ^ k ∂typicalFace P X c d ≤
      ∫⁻ K, volume (K : Set (Eucl d)) ^ k ∂zeroCellLaw P X := by
  sorry

end Layer2

/-! ## 2.4: Voronoi cells of a stationary point process and Palm inversion -/

/-- 2.4: the **atoms** of a measure, the points of a point process. -/
def atoms {Y : Type*} [MeasurableSpace Y] (μ : Measure Y) : Set Y :=
  {y | μ {y} ≠ 0}

section VoronoiPalm

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {N : Ω → PointMeasure (E d)}

/-- 2.4, Baccelli–Błaszczyszyn–Karray Theorem 6.2.8 and Last–Penrose Theorem 9.6, (9.17): the
**inversion formula** of stationary Palm theory. For a stationary simple point process of finite
intensity `γ`, `E[f(N); N ≠ 0] = γ ∫ ∫_{C(0, ξ)} f(x +ᵥ ξ) dx P⁰(dξ)`, with `C(0, ξ)` the Voronoi
cell of the origin. -/
theorem lintegral_eq_palmProbability_voronoiCell (hN : Measurable N) (hst : IsStationary P N)
    (hsimple : ∀ᵐ ω ∂P, (N ω).IsSimple)
    (hγ : intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d) < ∞)
    {f : PointMeasure (E d) → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ ω in {ω | (N ω : Measure (E d)) ≠ 0}, f (N ω) ∂P =
      intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d) *
        ∫⁻ ξ : PointMeasure (E d),
          (∫⁻ x : E d in voronoiCellSet (atoms (ξ : Measure (E d))) 0, f (x +ᵥ ξ))
          ∂palmProbability P N := by
  sorry

end VoronoiPalm

/-! ## Layer 3: mean-value relations -/

section Layer3

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 3.1: the **mean incidence number** `n_jk`, the mean number of `k`-faces incident with the
typical `j`-face. -/
def incidenceNumber (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d)))
    (c : NonemptyCompacts (Eucl d) → Eucl d) (j k : ℕ) : ℝ≥0∞ :=
  (faceIntensity P X c j)⁻¹ *
    ∫⁻ ω, ∫⁻ F in {F | c F ∈ unitCube d}, (incidence (X ω) F k : ℝ≥0∞) ∂faceMeasure (X ω) j ∂P

/-- 3.2: the **mean `i`-th intrinsic volume of the typical `k`-face**. -/
def meanFaceVolume (P : Measure Ω) (X : Ω → Set (NonemptyCompacts (Eucl d)))
    (c : NonemptyCompacts (Eucl d) → Eucl d) (k i : ℕ) : ℝ≥0∞ :=
  ∫⁻ F, ENNReal.ofReal (intrinsicVolume i (F : Set (Eucl d))) ∂typicalFace P X c k

variable {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → Set (NonemptyCompacts (Eucl d))}
  {c : NonemptyCompacts (Eucl d) → Eucl d}

/-- 3.1, Schneider–Weil Theorem 10.1.2: `γ^(j) n_jk = γ^(k) n_kj`. -/
theorem faceIntensity_mul_incidenceNumber_comm (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : ∀ i ≤ d, faceIntensity P X c i < ∞) {j k : ℕ} (hj : j ≤ d) (hk : k ≤ d) :
    faceIntensity P X c j * incidenceNumber P X c j k =
      faceIntensity P X c k * incidenceNumber P X c k j := by
  sorry

/-- 3.1, Schneider–Weil (10.14) and (10.17): `∑_{k ≤ j} (-1)^k n_jk = 1` and
`∑_{j ≤ k ≤ d} (-1)^(d-k) n_jk = 1`. -/
theorem incidenceNumber_euler (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : ∀ i ≤ d, faceIntensity P X c i < ∞)
    (hn : ∀ i ≤ d, ∀ k ≤ d, incidenceNumber P X c i k < ∞) {j : ℕ} (hj : j ≤ d) :
    ∑ k ∈ Finset.range (j + 1), (-1 : ℝ) ^ k * (incidenceNumber P X c j k).toReal = 1 ∧
      ∑ k ∈ Finset.Icc j d, (-1 : ℝ) ^ (d - k) * (incidenceNumber P X c j k).toReal = 1 := by
  sorry

/-- 3.1, Schneider–Weil Theorem 10.1.3, (10.21): `∑_i (-1)^i γ^(i) = 0` for `d ≥ 1`. -/
theorem euler_faceIntensity (hd : 1 ≤ d) (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : ∀ i ≤ d, faceIntensity P X c i < ∞) :
    ∑ i ∈ Finset.range (d + 1), (-1 : ℝ) ^ i * (faceIntensity P X c i).toReal = 0 := by
  sorry

/-- 3.1, Schneider–Weil Theorem 10.1.5: for a normal random tessellation,
`n_jk = binom(d + 1 - j, k - j)` for `j ≤ k`, and
`(1 - (-1)^k) γ^(k) = ∑_{j < k} (-1)^j binom(d + 1 - j, k - j) γ^(j)` for `1 ≤ k ≤ d`. -/
theorem incidenceNumber_of_isNormal (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : ∀ i ≤ d, faceIntensity P X c i < ∞) (hn : ∀ᵐ ω ∂P, IsNormal (X ω)) :
    (∀ j k, j ≤ k → k ≤ d → incidenceNumber P X c j k = ((d + 1 - j).choose (k - j) : ℕ)) ∧
      ∀ k, 1 ≤ k → k ≤ d → (1 - (-1 : ℝ) ^ k) * (faceIntensity P X c k).toReal =
        ∑ j ∈ Finset.range k,
          (-1 : ℝ) ^ j * ((d + 1 - j).choose (k - j) : ℝ) * (faceIntensity P X c j).toReal := by
  sorry

/-- 3.2, Schneider–Weil Theorem 10.1.6: the planar relations `γ^(1) = γ^(0) + γ^(2)`,
`n_02 = 2 + 2 γ^(2)/γ^(0)`, `n_20 = 2 + 2 γ^(0)/γ^(2)`, mean cell area `1/γ^(2)` and mean cell
perimeter `2 γ^(1) l_1 / γ^(2)`; for a normal tessellation `n_02 = 3` and `n_20 = 6`. -/
theorem planar_relations {X : Ω → Set (NonemptyCompacts (Eucl 2))}
    {c : NonemptyCompacts (Eucl 2) → Eucl 2} (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : ∀ i ≤ 2, faceIntensity P X c i < ∞) :
    faceIntensity P X c 1 = faceIntensity P X c 0 + faceIntensity P X c 2 ∧
      incidenceNumber P X c 0 2 = 2 + 2 * faceIntensity P X c 2 / faceIntensity P X c 0 ∧
      incidenceNumber P X c 2 0 = 2 + 2 * faceIntensity P X c 0 / faceIntensity P X c 2 ∧
      meanFaceVolume P X c 2 2 = (faceIntensity P X c 2)⁻¹ ∧
      2 * meanFaceVolume P X c 2 1 =
        2 * faceIntensity P X c 1 / faceIntensity P X c 2 * meanFaceVolume P X c 1 1 ∧
      ((∀ᵐ ω ∂P, IsNormal (X ω)) →
        incidenceNumber P X c 0 2 = 3 ∧ incidenceNumber P X c 2 0 = 6) := by
  sorry

/-- 3.2, Schneider–Weil Theorem 10.1.7: the spatial relations `γ^(1) + γ^(3) = γ^(0) + γ^(2)`,
`n_01 - n_02 + n_03 = 2`, `n_30 - n_31 + n_32 = 2`, `γ^(0) n_01 = 2 γ^(1)`,
`γ^(3) n_32 = 2 γ^(2)`, and for a normal tessellation `n_01 = n_03 = 4`, `n_12 = 3`,
`n_02 = 6`. -/
theorem spatial_relations {X : Ω → Set (NonemptyCompacts (Eucl 3))}
    {c : NonemptyCompacts (Eucl 3) → Eucl 3} (hX : IsRandomTessellation P X)
    (hs : IsStationaryTessellation P X) (hc : IsCentreFunction c)
    (hγ : ∀ i ≤ 3, faceIntensity P X c i < ∞)
    (hn : ∀ i ≤ 3, ∀ k ≤ 3, incidenceNumber P X c i k < ∞) :
    faceIntensity P X c 1 + faceIntensity P X c 3 =
        faceIntensity P X c 0 + faceIntensity P X c 2 ∧
      (incidenceNumber P X c 0 1).toReal - (incidenceNumber P X c 0 2).toReal +
        (incidenceNumber P X c 0 3).toReal = 2 ∧
      (incidenceNumber P X c 3 0).toReal - (incidenceNumber P X c 3 1).toReal +
        (incidenceNumber P X c 3 2).toReal = 2 ∧
      faceIntensity P X c 0 * incidenceNumber P X c 0 1 = 2 * faceIntensity P X c 1 ∧
      faceIntensity P X c 3 * incidenceNumber P X c 3 2 = 2 * faceIntensity P X c 2 ∧
      ((∀ᵐ ω ∂P, IsNormal (X ω)) →
        incidenceNumber P X c 0 1 = 4 ∧ incidenceNumber P X c 0 3 = 4 ∧
          incidenceNumber P X c 1 2 = 3 ∧ incidenceNumber P X c 0 2 = 6) := by
  sorry

end Layer3

/-! ## Layer 4: flat and hyperplane processes -/

section Layer4

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 4.1: the intensity measure `γ • (ρ ⊗ λ)` of a stationary `k`-flat process with intensity
`γ` on the parameters `(ϑ, y)` of IntegralGeometryOfConvexBodies §4.3; its directional
distribution is the image of `ρ` under `ϑ ↦ ϑ L_k`. -/
def flatIntensity (d k : ℕ) (γ : ℝ) (ρ : Measure (Matrix.orthogonalGroup (Fin d) ℝ)) :
    Measure (Matrix.orthogonalGroup (Fin d) ℝ × ({i : Fin d // k ≤ i.val} → ℝ)) :=
  ENNReal.ofReal γ • ρ.prod volume

/-- 4.2: the hyperplane `{x | ⟪x, u⟫ = τ}` with parameters `p = (u, τ)`. -/
def hyperplane (p : Eucl d × ℝ) : Set (Eucl d) :=
  {x | ⟪x, p.1⟫ = p.2}

/-- 4.2: a **directional law**: a probability carried by the unit sphere. -/
def IsDirectionalLaw (φ : Measure (Eucl d)) : Prop :=
  IsProbabilityMeasure φ ∧ ∀ᵐ v ∂φ, ‖v‖ = 1

/-- 4.2: a directional law is **nondegenerate** when it is not concentrated on a great
subsphere. -/
def IsNondegenerate (φ : Measure (Eucl d)) : Prop :=
  ∀ v : Eucl d, v ≠ 0 → φ {u | ⟪u, v⟫ = 0} < 1

/-- 4.2: the intensity measure `γ • (φ ⊗ λ)` of a stationary hyperplane process with intensity
`γ` and directional law `φ`, on the parameters `(u, τ)`. -/
def hyperplaneIntensity (γ : ℝ) (φ : Measure (Eucl d)) : Measure (Eucl d × ℝ) :=
  ENNReal.ofReal γ • φ.prod volume

/-- 4.3: the support function `h_Π(u) = (γ/2) ∫ |⟪u, v⟫| φ(dv)` of the associated zonoid. -/
def zonoidSupport (γ : ℝ) (φ : Measure (Eucl d)) (u : Eucl d) : ℝ :=
  γ / 2 * ∫ v, |⟪u, v⟫| ∂φ

/-- 4.3: the **associated zonoid** `Π` of a stationary hyperplane process. -/
def associatedZonoid (γ : ℝ) (φ : Measure (Eucl d)) : Set (Eucl d) :=
  {x | ∀ u, ⟪x, u⟫ ≤ zonoidSupport γ φ u}

/-- 4.3: the `k`-th **intersection density** `γ_k`, the mean `(d-k)`-volume per unit volume of the
intersections of `k` distinct hyperplanes, written by the multivariate Mecke formula as
`(γ^k / k!) ∫ V_{d-k}(H_1 ∩ ⋯ ∩ H_k ∩ B^d) (φ ⊗ λ)^k / κ_d`. -/
def intersectionDensity (d : ℕ) (γ : ℝ) (φ : Measure (Eucl d)) (k : ℕ) : ℝ≥0∞ :=
  ENNReal.ofReal γ ^ k / k.factorial *
    (∫⁻ p : Fin k → Eucl d × ℝ,
        ENNReal.ofReal (intrinsicVolume (d - k) ((⋂ i, hyperplane (p i)) ∩ closedBall 0 1))
        ∂Measure.pi fun _ ↦ φ.prod volume) / ENNReal.ofReal (unitBallVolume d)

variable {P : Measure Ω} [IsProbabilityMeasure P]

/-- 4.1, Schneider–Weil Theorem 4.4.3: a stationary Poisson `k`-flat process with intensity `γ`
has mean `k`-volume `γ λ(B)` in a compact convex window `B`. -/
theorem poissonFlat_meanContent {k : ℕ} (hk : k ≤ d) {γ : ℝ}
    {ρ : Measure (Matrix.orthogonalGroup (Fin d) ℝ)} [IsProbabilityMeasure ρ]
    {N : Ω → Measure (Matrix.orthogonalGroup (Fin d) ℝ × ({i : Fin d // k ≤ i.val} → ℝ))}
    (hN : IsPoissonRandomMeasure P N (flatIntensity d k γ ρ)) {B : Set (Eucl d)}
    (hB : IsCompact B) (hBc : Convex ℝ B) :
    ∫⁻ ω, ∫⁻ p, ENNReal.ofReal (intrinsicVolume k (affineFlat k p.1 p.2 ∩ B)) ∂N ω ∂P =
      ENNReal.ofReal γ * volume B := by
  sorry

/-- 4.1, Schneider–Weil Theorem 4.4.5: for a stationary Poisson `k`-flat process, almost surely
(a) two distinct flats are disjoint if `2k < d`; (b) no two distinct flats are translates if the
directional distribution has no atoms; (c) the direction spaces of two distinct flats are in
general position if the directional distribution is absolutely continuous with respect to the
invariant measure. -/
theorem poissonFlat_generalPosition {k : ℕ} {γ : ℝ}
    {ρ : Measure (Matrix.orthogonalGroup (Fin d) ℝ)} [IsProbabilityMeasure ρ]
    {N : Ω → Measure (Matrix.orthogonalGroup (Fin d) ℝ × ({i : Fin d // k ≤ i.val} → ℝ))}
    (hN : IsPoissonRandomMeasure P N (flatIntensity d k γ ρ)) :
    (2 * k < d → ∀ᵐ ω ∂P, ∀ p ∈ atoms (N ω), ∀ q ∈ atoms (N ω), p ≠ q →
      Disjoint (affineFlat k p.1 p.2) (affineFlat k q.1 q.2)) ∧
    ((∀ L, ρ.map (fun g ↦ rotateSubspace g (coordSubspace d k)) {L} = 0) →
      ∀ᵐ ω ∂P, ∀ p ∈ atoms (N ω), ∀ q ∈ atoms (N ω), p ≠ q → ∀ x : Eucl d,
        (· + x) '' affineFlat k p.1 p.2 ≠ affineFlat k q.1 q.2) ∧
    (ρ.map (fun g ↦ rotateSubspace g (coordSubspace d k)) ≪ grassmannianMeasure d k →
      ∀ᵐ ω ∂P, ∀ p ∈ atoms (N ω), ∀ q ∈ atoms (N ω), p ≠ q →
        (rotateSubspace p.1 (coordSubspace d k)).toSubmodule ⊔
            (rotateSubspace q.1 (coordSubspace d k)).toSubmodule = ⊤ ∨
          (rotateSubspace p.1 (coordSubspace d k)).toSubmodule ⊓
            (rotateSubspace q.1 (coordSubspace d k)).toSubmodule = ⊥) := by
  sorry

variable {γ : ℝ} {φ : Measure (Eucl d)} {N : Ω → Measure (Eucl d × ℝ)}

/-- 4.2, Schneider–Weil (4.60): the mean number of hyperplanes of a stationary Poisson
hyperplane process hitting the segment `[0, u]` is `2 h_Π(u)`. -/
theorem poissonHyperplane_hitSegment (hφ : IsDirectionalLaw φ)
    (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ)) (u : Eucl d) :
    ∫⁻ ω, N ω {p | (hyperplane p ∩ segment ℝ 0 u).Nonempty} ∂P =
      ENNReal.ofReal (2 * zonoidSupport γ φ u) := by
  sorry

/-- 4.2, Calka (Coupier) (1.14) and Schneider–Weil (4.60): a compact convex `K` is hit by no
hyperplane with probability `exp(-γ ∫ w_K(v) φ(dv))`, `w_K(v) = h_K(v) + h_K(-v)`; for
`K = B(0, r)` this is `exp(-2γr)`, and for the uniform law it is `exp(-γ w(K))`. -/
theorem poissonHyperplane_avoid (hγ : 0 ≤ γ) (hφ : IsDirectionalLaw φ)
    (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ)) {K : Set (Eucl d)}
    (hK : IsCompact K) (hKc : Convex ℝ K) {r : ℝ} (hr : 0 ≤ r) :
    P {ω | N ω {p | (hyperplane p ∩ K).Nonempty} = 0} =
        ENNReal.ofReal (Real.exp (-(γ * ∫ v, widthFunction K v ∂φ))) ∧
      P {ω | N ω {p | (hyperplane p ∩ closedBall 0 r).Nonempty} = 0} =
        ENNReal.ofReal (Real.exp (-(2 * γ * r))) ∧
      (φ = uniformSphere d → P {ω | N ω {p | (hyperplane p ∩ K).Nonempty} = 0} =
        ENNReal.ofReal (Real.exp (-(γ * meanWidth K)))) := by
  sorry

/-- 4.3, Schneider–Weil (4.63): the `k`-th intersection density is the `k`-th intrinsic volume
of the associated zonoid. -/
theorem intersectionDensity_eq (hγ : 0 ≤ γ) (hφ : IsDirectionalLaw φ) (k : ℕ) :
    intersectionDensity d γ φ k = ENNReal.ofReal (intrinsicVolume k (associatedZonoid γ φ)) := by
  sorry

end Layer4

/-! ## Layer 5: Poisson hyperplane tessellations -/

section Layer5

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 5.1: the cells of a set of hyperplanes, the closures of the connected components of the
complement of their union. -/
def hyperplaneCells (S : Set (Set (Eucl d))) : Set (NonemptyCompacts (Eucl d)) :=
  {K | ∃ x ∉ ⋃₀ S, (K : Set (Eucl d)) = closure (connectedComponentIn (⋃₀ S)ᶜ x)}

/-- 5.1: the **hyperplane tessellation** of a hyperplane process, the cells of the hyperplanes
of its atoms. -/
def hyperplaneTess (μ : Measure (Eucl d × ℝ)) : Set (NonemptyCompacts (Eucl d)) :=
  hyperplaneCells (hyperplane '' atoms μ)

/-- 5.3: the **inradius**, the largest radius of a closed ball contained in `K`. -/
def inradius (K : Set (Eucl d)) : ℝ :=
  sSup {r | 0 ≤ r ∧ ∃ x, closedBall x r ⊆ K}

variable {P : Measure Ω} [IsProbabilityMeasure P] {γ : ℝ} {φ : Measure (Eucl d)}
  {N : Ω → Measure (Eucl d × ℝ)} {c : NonemptyCompacts (Eucl d) → Eucl d}

/-- 5.1, Schneider–Weil Theorem 10.3.2: a nondegenerate stationary Poisson hyperplane process
induces a stationary random tessellation in general position: almost surely any `m ≤ d` distinct
hyperplanes have empty intersection or independent normals, and any `m > d` have empty
intersection. -/
theorem isRandomTessellation_poissonHyperplane (hγ : 0 < γ) (hφ : IsDirectionalLaw φ)
    (hnd : IsNondegenerate φ) (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ)) :
    IsRandomTessellation P (fun ω ↦ hyperplaneTess (N ω)) ∧
      IsStationaryTessellation P (fun ω ↦ hyperplaneTess (N ω)) ∧
      ∀ᵐ ω ∂P, ∀ (m : ℕ) (p : Fin m → Eucl d × ℝ), Function.Injective p →
        (∀ i, p i ∈ atoms (N ω)) →
          (m ≤ d → ⋂ i, hyperplane (p i) = ∅ ∨ LinearIndependent ℝ fun i ↦ (p i).1) ∧
            (d < m → ⋂ i, hyperplane (p i) = ∅) := by
  sorry

/-- 5.2, Schneider–Weil (10.44): the `k`-face intensity of a Poisson hyperplane tessellation is
`binom(d, k) V_d(Π)`. -/
theorem poissonHyperplane_faceIntensity (hγ : 0 < γ) (hφ : IsDirectionalLaw φ)
    (hnd : IsNondegenerate φ) (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ))
    (hc : IsCentreFunction c) {k : ℕ} (hk : k ≤ d) :
    faceIntensity P (fun ω ↦ hyperplaneTess (N ω)) c k =
      ENNReal.ofReal (d.choose k * intrinsicVolume d (associatedZonoid γ φ)) := by
  sorry

/-- 5.2, Schneider–Weil Theorem 10.3.1, (10.34)–(10.35): `γ^(k) = binom(d, k) γ^(0)`, the
typical `k`-face has on average `2^(k-j) binom(k, j)` faces of dimension `j ≤ k`, and the typical
`j`-face lies on average in `2^(k-j) binom(d-j, d-k)` faces of dimension `k ≥ j`. -/
theorem poissonHyperplane_incidenceNumber (hγ : 0 < γ) (hφ : IsDirectionalLaw φ)
    (hnd : IsNondegenerate φ) (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ))
    (hc : IsCentreFunction c) {j k : ℕ} (hjk : j ≤ k) (hk : k ≤ d) :
    faceIntensity P (fun ω ↦ hyperplaneTess (N ω)) c k =
        d.choose k * faceIntensity P (fun ω ↦ hyperplaneTess (N ω)) c 0 ∧
      incidenceNumber P (fun ω ↦ hyperplaneTess (N ω)) c k j = 2 ^ (k - j) * k.choose j ∧
      incidenceNumber P (fun ω ↦ hyperplaneTess (N ω)) c j k =
        2 ^ (k - j) * (d - j).choose (d - k) := by
  sorry

/-- 5.2, Schneider–Weil (10.46): for the uniform directional law,
`γ^(k) = binom(d, k) κ_{d-1}^d / (d^d κ_d^(d-1)) γ^d`. -/
theorem poissonHyperplane_faceIntensity_isotropic (hd : 1 ≤ d) (hγ : 0 < γ)
    (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ (uniformSphere d)))
    (hc : IsCentreFunction c) {k : ℕ} (hk : k ≤ d) :
    faceIntensity P (fun ω ↦ hyperplaneTess (N ω)) c k =
      ENNReal.ofReal (d.choose k * unitBallVolume (d - 1) ^ d /
        ((d : ℝ) ^ d * unitBallVolume d ^ (d - 1)) * γ ^ d) := by
  sorry

/-- 5.3, Schneider–Weil (10.49): the zero cell of a Poisson hyperplane tessellation has mean
volume `2^(-d) d! V_d(Π°)`. -/
theorem poissonHyperplane_zeroCell_meanVolume (hγ : 0 < γ) (hφ : IsDirectionalLaw φ)
    (hnd : IsNondegenerate φ) (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ)) :
    ∫⁻ K, volume (K : Set (Eucl d)) ∂zeroCellLaw P (fun ω ↦ hyperplaneTess (N ω)) =
      ENNReal.ofReal (d.factorial / 2 ^ d) *
        volume (ConvexAnalysisAndDuality.convexPolar (innerₗ (Eucl d)) (associatedZonoid γ φ)) := by
  sorry

/-- 5.3, Schneider–Weil Theorem 10.4.8: the inradius of the typical cell of a Poisson hyperplane
tessellation is exponential with parameter `2γ`, for every directional law. -/
theorem poissonHyperplane_inradius (hγ : 0 < γ) (hφ : IsDirectionalLaw φ)
    (hnd : IsNondegenerate φ) (hN : IsPoissonRandomMeasure P N (hyperplaneIntensity γ φ))
    (hc : IsCentreFunction c) (a : ℝ) :
    typicalFace P (fun ω ↦ hyperplaneTess (N ω)) c d {K | inradius (K : Set (Eucl d)) ≤ a} =
      ENNReal.ofReal (1 - Real.exp (-(2 * γ * a))) := by
  sorry

variable {L : ℝ} {N₂ : Ω → Measure (Eucl 2 × ℝ)} {c₂ : NonemptyCompacts (Eucl 2) → Eucl 2}

/-- 5.4: in the isotropic Poisson line tessellation almost surely every vertex lies on exactly
four cells and four edges. -/
theorem poissonLine_simple
    (hN : IsPoissonRandomMeasure P N₂ (hyperplaneIntensity L (uniformSphere 2))) :
    ∀ᵐ ω ∂P, ∀ v ∈ tessFaces (hyperplaneTess (N₂ ω)) 0,
      incidence (hyperplaneTess (N₂ ω)) v 2 = 4 ∧ incidence (hyperplaneTess (N₂ ω)) v 1 = 4 := by
  sorry

/-- 5.4, Chiu et al. Table 9.1: with `ϱ = 2L/π`, the isotropic Poisson line tessellation of
length density `L` has vertex, edge and cell intensities `πϱ²/4`, `πϱ²/2`, `πϱ²/4`, and mean edge
length `1/ϱ`. -/
theorem poissonLine_intensities (hL : 0 < L)
    (hN : IsPoissonRandomMeasure P N₂ (hyperplaneIntensity L (uniformSphere 2)))
    (hc : IsCentreFunction c₂) :
    let ϱ := 2 * L / Real.pi
    faceIntensity P (fun ω ↦ hyperplaneTess (N₂ ω)) c₂ 0 = ENNReal.ofReal (Real.pi * ϱ ^ 2 / 4) ∧
      faceIntensity P (fun ω ↦ hyperplaneTess (N₂ ω)) c₂ 1 =
        ENNReal.ofReal (Real.pi * ϱ ^ 2 / 2) ∧
      faceIntensity P (fun ω ↦ hyperplaneTess (N₂ ω)) c₂ 2 =
        ENNReal.ofReal (Real.pi * ϱ ^ 2 / 4) ∧
      meanFaceVolume P (fun ω ↦ hyperplaneTess (N₂ ω)) c₂ 1 1 = ENNReal.ofReal (1 / ϱ) := by
  sorry

/-- 5.4, Chiu et al. (9.64)–(9.69) and Table 9.1: with `ϱ = 2L/π`, the typical cell of the
isotropic Poisson line tessellation has mean area `4/(πϱ²)`, mean perimeter `4/ϱ`, mean number of
vertices `4` and mean squared area `8/ϱ⁴`. -/
theorem poissonLine_typical (hL : 0 < L)
    (hN : IsPoissonRandomMeasure P N₂ (hyperplaneIntensity L (uniformSphere 2)))
    (hc : IsCentreFunction c₂) :
    let ϱ := 2 * L / Real.pi
    let Q := typicalFace P (fun ω ↦ hyperplaneTess (N₂ ω)) c₂ 2
    ∫⁻ K, volume (K : Set (Eucl 2)) ∂Q = ENNReal.ofReal (4 / (Real.pi * ϱ ^ 2)) ∧
      ∫⁻ K, ENNReal.ofReal (2 * intrinsicVolume 1 (K : Set (Eucl 2))) ∂Q =
        ENNReal.ofReal (4 / ϱ) ∧
      ∫⁻ K, ((faces (K : Set (Eucl 2)) 0).encard : ℝ≥0∞) ∂Q = 4 ∧
      ∫⁻ K, volume (K : Set (Eucl 2)) ^ 2 ∂Q = ENNReal.ofReal (8 / ϱ ^ 4) := by
  sorry

end Layer5

/-! ## Layer 6: Poisson–Voronoi tessellations -/

section Layer6

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 6.2: the **Voronoi flower** `D(K) = ⋃_{x ∈ K} B°(x, ‖x‖)`. -/
def voronoiFlower (K : Set (Eucl d)) : Set (Eucl d) :=
  ⋃ x ∈ K, ball x ‖x‖

/-- 6.3: the unnormalized surface measure `σ` of the unit sphere, as a measure on `ℝ^d`. -/
def sphereMeasure (d : ℕ) : Measure (Eucl d) :=
  ((volume : Measure (Eucl d)).toSphere).map Subtype.val

/-- 6.3: the volume `Δ_d(u_0, …, u_d)` of the simplex with vertices `u_0, …, u_d`. -/
def simplexVolume (u : Fin (d + 1) → Eucl d) : ℝ :=
  |(Matrix.of fun i j : Fin d ↦ (u j.succ - u 0).ofLp i).det| / d.factorial

/-- 6.2: the ball `B(0, r)` has Voronoi flower `B°(0, 2r) \ {0}`; the origin lies in no
flower. -/
theorem voronoiFlower_closedBall (r : ℝ) :
    voronoiFlower (closedBall (0 : Eucl d) r) = ball 0 (2 * r) \ {0} := by
  sorry

/-- 6.3, Schneider–Weil Theorem 7.3.1, a **Blaschke–Petkantschin formula** with spheres as
pivots: `∫ f dλ^{d+1} = d! ∫∫∫ f(z + r u_0, …, z + r u_d) r^{d²-1} Δ_d(u) σ^{d+1}(du) dr dz`
for `d ≥ 1`. -/
theorem blaschkePetkantschin_sphere (hd : 1 ≤ d) {f : (Fin (d + 1) → Eucl d) → ℝ≥0∞}
    (hf : Measurable f) :
    ∫⁻ x, f x = d.factorial * ∫⁻ z : Eucl d, ∫⁻ r in Ioi (0 : ℝ),
      ∫⁻ u, f (fun i ↦ z + r • u i) * ENNReal.ofReal (r ^ (d ^ 2 - 1) * simplexVolume u)
        ∂Measure.pi (fun _ ↦ sphereMeasure d) := by
  sorry

variable {P : Measure Ω} [IsProbabilityMeasure P] {γ : ℝ} {N : Ω → Measure (Eucl d)}
  {c : NonemptyCompacts (Eucl d) → Eucl d}

/-- 6.1, Schneider–Weil Theorems 10.2.2–10.2.3: the Voronoi tessellation of a stationary Poisson
process is a stationary random tessellation, almost surely normal. -/
theorem isRandomTessellation_poissonVoronoi (hd : 1 ≤ d) (hγ : 0 < γ)
    (hN : IsPoissonRandomMeasure P N (ENNReal.ofReal γ • volume)) :
    IsRandomTessellation P (fun ω ↦ voronoiTess (atoms (N ω))) ∧
      IsStationaryTessellation P (fun ω ↦ voronoiTess (atoms (N ω))) ∧
      ∀ᵐ ω ∂P, IsNormal (voronoiTess (atoms (N ω))) := by
  sorry

/-- 6.1, Schneider–Weil (10.32) and Calka (Kendall–Molchanov) §5.1.2.4: the cell intensity of
the Poisson–Voronoi tessellation is `γ`, the typical cell has mean volume `1/γ`, and its law is
that of the cell of `0` in the tessellation of `η + δ₀`, centred by `c`. -/
theorem poissonVoronoi_cells (hd : 1 ≤ d) (hγ : 0 < γ)
    (hN : IsPoissonRandomMeasure P N (ENNReal.ofReal γ • volume)) (hc : IsCentreFunction c) :
    faceIntensity P (fun ω ↦ voronoiTess (atoms (N ω))) c d = ENNReal.ofReal γ ∧
      ∫⁻ K, volume (K : Set (Eucl d)) ∂typicalFace P (fun ω ↦ voronoiTess (atoms (N ω))) c d =
        ENNReal.ofReal (1 / γ) ∧
      typicalFace P (fun ω ↦ voronoiTess (atoms (N ω))) c d =
        P.map fun ω ↦
          translate (-c (voronoiCellNC (insert 0 (atoms (N ω))) 0))
            (voronoiCellNC (insert 0 (atoms (N ω))) 0) := by
  sorry

/-- 6.2, Calka (Coupier) §1.3.4.3: a compact `K` lies in the cell of `0` in the tessellation of
`η + δ₀` with probability `exp(-γ |D(K)|)`. -/
theorem poissonVoronoi_containment (hγ : 0 ≤ γ)
    (hN : IsPoissonRandomMeasure P N (ENNReal.ofReal γ • volume)) {K : Set (Eucl d)}
    (hK : IsCompact K) :
    P {ω | K ⊆ voronoiCellSet (insert 0 (atoms (N ω))) 0} =
      ENNReal.ofReal (Real.exp (-(γ * volume.real (voronoiFlower K)))) := by
  sorry

/-- 6.3, Schneider–Weil (10.31): the vertex intensity of the Poisson–Voronoi tessellation. -/
theorem poissonVoronoi_vertexIntensity (hd : 1 ≤ d)
    (hN : IsPoissonRandomMeasure P N (ENNReal.ofReal γ • volume)) (hc : IsCentreFunction c) :
    faceIntensity P (fun ω ↦ voronoiTess (atoms (N ω))) c 0 =
      ENNReal.ofReal (2 ^ (d + 1) * Real.pi ^ (((d : ℝ) - 1) / 2) /
        ((d : ℝ) ^ 2 * (d + 1)) * Real.Gamma (((d : ℝ) ^ 2 + 1) / 2) /
          Real.Gamma ((d : ℝ) ^ 2 / 2) *
            (Real.Gamma (1 + (d : ℝ) / 2) / Real.Gamma (((d : ℝ) + 1) / 2)) ^ d * γ) := by
  sorry

/-- 6.4, Schneider–Weil Theorem 10.2.5 (`d = 2`): vertex, edge and cell intensities `2γ`, `3γ`,
`γ`; `n_02 = 3`, `n_20 = 6`; mean edge length `2/(3√γ)`, mean cell perimeter `4/√γ`, and edge
length per unit area `2√γ`. -/
theorem poissonVoronoi_plane {N : Ω → Measure (Eucl 2)} {c : NonemptyCompacts (Eucl 2) → Eucl 2}
    (hγ : 0 < γ) (hN : IsPoissonRandomMeasure P N (ENNReal.ofReal γ • volume))
    (hc : IsCentreFunction c) :
    let X := fun ω ↦ voronoiTess (atoms (N ω))
    faceIntensity P X c 0 = ENNReal.ofReal (2 * γ) ∧
      faceIntensity P X c 1 = ENNReal.ofReal (3 * γ) ∧
      faceIntensity P X c 2 = ENNReal.ofReal γ ∧
      incidenceNumber P X c 0 2 = 3 ∧ incidenceNumber P X c 2 0 = 6 ∧
      meanFaceVolume P X c 1 1 = ENNReal.ofReal (2 / (3 * Real.sqrt γ)) ∧
      2 * meanFaceVolume P X c 2 1 = ENNReal.ofReal (4 / Real.sqrt γ) ∧
      faceIntensity P X c 1 * meanFaceVolume P X c 1 1 = ENNReal.ofReal (2 * Real.sqrt γ) := by
  sorry

/-- 6.4, Schneider–Weil Theorem 10.2.5 (`d = 3`): vertex, edge, facet and cell intensities
`24π²γ/35`, `48π²γ/35`, `(24π²/35 + 1)γ`, `γ`, and the typical cell has on average `96π²/35`
vertices. -/
theorem poissonVoronoi_space {N : Ω → Measure (Eucl 3)} {c : NonemptyCompacts (Eucl 3) → Eucl 3}
    (hγ : 0 < γ) (hN : IsPoissonRandomMeasure P N (ENNReal.ofReal γ • volume))
    (hc : IsCentreFunction c) :
    let X := fun ω ↦ voronoiTess (atoms (N ω))
    faceIntensity P X c 0 = ENNReal.ofReal (24 * Real.pi ^ 2 / 35 * γ) ∧
      faceIntensity P X c 1 = ENNReal.ofReal (48 * Real.pi ^ 2 / 35 * γ) ∧
      faceIntensity P X c 2 = ENNReal.ofReal ((24 * Real.pi ^ 2 / 35 + 1) * γ) ∧
      faceIntensity P X c 3 = ENNReal.ofReal γ ∧
      incidenceNumber P X c 3 0 = ENNReal.ofReal (96 * Real.pi ^ 2 / 35) := by
  sorry

end Layer6

-- Route tools named in the README (proof routes and supplier contracts), pinned here so that a
-- rename at a later pin fails in this file rather than leaving a stale name in the README.

#check @MeasureTheory.Measure.toSphere_apply_univ
#check @TopologicalSpace.NonemptyCompacts.toCloseds
#check @InnerProductSpace.volume_ball
#check @MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd
#check @ConvexOn.map_integral_le

end TauCetiRoadmap.RandomTessellations
