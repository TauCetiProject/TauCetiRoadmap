import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import TauCeti.Geometry.Manifold.SmoothEmbedding.Basic
import TauCeti.Geometry.Manifold.SmoothEmbedding.Diffeomorph
import TauCeti.Geometry.Manifold.SmoothIsotopy.Basic
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.FundamentalClass
import TauCeti.KnotTheory.Slice.Genus

/-!
# Smoothly embedded surfaces in four-manifolds: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap.

Conventions follow the README. A neat embedding is a smooth embedding of a manifold over
`𝓡∂ (k + 1)` into a manifold over `𝓡∂ (n + 1)` that meets the ambient boundary exactly in its
own boundary. Mathlib's immersions are defined by normal forms in charts of the maximal atlas, so
transversality to the boundary is a consequence (`IsNeatEmbedding.mfderiv_boundaryCoord_ne_zero`),
phrased through the first coordinate of a half-space chart, the boundary-defining coordinate of
`EuclideanHalfSpace`. Surfaces are the case `k = 1`, four-manifolds the case `n = 3`; neat
isotopies and their extension (README §§5.1–5.2) are stated for all `k` and `n`. Closed
submanifolds of boundaryless manifolds are stated over arbitrary boundaryless models. Framings
are data: a framed closed codimension-two submanifold (in particular a framed closed surface) is
an embedding of `S × ℝ²` whose restriction to `S × {0}` is the submanifold.

Headline results of the README not stated here, and why:
- the neat tube and the framings of a codimension-two neat submanifold relative to a boundary
  framing, with their `H¹`-torsor classification and the Euler-class obstruction: they need the normal bundle of a neat embedding (README §2.1) and
  homotopy classes of bundle framings (§2.4), neither of which has a carrier at the pins (Tau
  Ceti's `TauCeti.SmoothEmbedding.normalSpaceFiberBundle` is for boundaryless models);
- the relative normal Euler number and its linking-number formula (§3.2), which need the same
  normal bundle over the boundary;
- the identifications `e(Σ) = ⟨e(ν), [Σ]⟩` and `e(Σ) = Q_W([Σ], [Σ])` (§§3.1, 3.3): they compare
  the smooth orientation used by `normalEulerNumber` with homological orientations and Thom
  classes, and Tau Ceti has no comparison between `TauCeti.Manifold.Orientation` and
  `TauCeti.HomologicalOrientation` at the pins;
- gluing and cutting of pairs (§§6.3–6.4), which need GeometricTopology 1.3's smooth structure on
  a manifold glued along boundary components;
- Morse position in `Y × [0, 1]` and in `D⁴` (§§7.1–7.2), whose ambient smooth structure over
  `𝓡∂ (n + 1)` is itself a README target (§1.1).
-/

namespace TauCetiRoadmap.SurfacesInFourManifolds

open Set Manifold Filter Topology
open scoped Manifold ContDiff

noncomputable section

/-! ## Layer 1: neat embeddings -/

section Neat

variable {k n : ℕ} {S W : Type*}
  [TopologicalSpace S] [ChartedSpace (EuclideanHalfSpace (k + 1)) S]
  [TopologicalSpace W] [ChartedSpace (EuclideanHalfSpace (n + 1)) W]

variable (k n) in
/-- A **neat embedding** (README §1.2): a smooth embedding which meets the boundary of the
target exactly in the boundary of the source. This is the condition of Tau Ceti's
`TauCeti.IsSmoothSliceDisc` and `TauCeti.SmoothSliceSurface`. -/
structure IsNeatEmbedding (f : S → W) : Prop where
  /-- The map is a smooth embedding of manifolds with boundary. -/
  isSmoothEmbedding : IsSmoothEmbedding (𝓡∂ (k + 1)) (𝓡∂ (n + 1)) ∞ f
  /-- The map meets the boundary of the target exactly in the boundary of the source. -/
  preimage_boundary : f ⁻¹' (𝓡∂ (n + 1)).boundary W = (𝓡∂ (k + 1)).boundary S

/-- **Transversality to the boundary** (README §1.2): at each boundary point of the source, the
boundary-defining coordinate of a half-space chart of the target, pulled back along a neat
embedding, has nonzero derivative. -/
theorem IsNeatEmbedding.mfderiv_boundaryCoord_ne_zero {f : S → W} (hf : IsNeatEmbedding k n f)
    {x : S} (hx : x ∈ (𝓡∂ (k + 1)).boundary S) :
    mfderiv (𝓡∂ (k + 1)) 𝓘(ℝ, ℝ)
      (fun y ↦ (extChartAt (𝓡∂ (n + 1)) (f x) (f y) : EuclideanSpace ℝ (Fin (n + 1))) 0) x ≠ 0 := by
  sorry

/-- **Neatening** (README §1.2): a smooth topological embedding of a compact manifold with
injective derivative, meeting the boundary of the target exactly in its own boundary, is smoothly
isotopic, by an isotopy fixing the boundary pointwise, to a neat embedding. The map
`t ↦ (t², t)` from `[0, ∞)` into the half-plane satisfies the hypotheses and is not a neat
embedding. -/
theorem exists_isNeatEmbedding_of_preimage_boundary [CompactSpace S] [T2Space W]
    [IsManifold (𝓡∂ (k + 1)) ∞ S] [IsManifold (𝓡∂ (n + 1)) ∞ W]
    (f : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯) (hf : Topology.IsEmbedding f)
    (hdf : ∀ x, Function.Injective (mfderiv (𝓡∂ (k + 1)) (𝓡∂ (n + 1)) f x))
    (hb : f ⁻¹' (𝓡∂ (n + 1)).boundary W = (𝓡∂ (k + 1)).boundary S) :
    ∃ g : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯, IsNeatEmbedding k n g ∧
      (∀ x ∈ (𝓡∂ (k + 1)).boundary S, g x = f x) ∧ Nonempty (TauCeti.SmoothIsotopy f g) := by
  sorry

variable (k n) in
/-- A **neat isotopy rel boundary** (README §5.1): a smooth isotopy through neat embeddings which
is constant on a neighbourhood of the boundary of the source. -/
structure NeatIsotopy (f g : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯)
    extends TauCeti.SmoothIsotopy f g where
  /-- Every time slice is a neat embedding. -/
  isNeatEmbedding (t : unitInterval) : IsNeatEmbedding k n fun x ↦ toSmoothIsotopy (t, x)
  /-- The isotopy is constant on a neighbourhood of the boundary of the source. -/
  exists_nhdsSet_boundary : ∃ U ∈ 𝓝ˢ ((𝓡∂ (k + 1)).boundary S),
    ∀ t, ∀ x ∈ U, toSmoothIsotopy (t, x) = f x

/-- **Isotopy extension rel boundary** (README §5.2): a neat isotopy rel boundary of a compact
manifold is the restriction of a diffeotopy of the ambient manifold which is the identity on a
neighbourhood of the ambient boundary. -/
theorem NeatIsotopy.exists_diffeotopy [CompactSpace S] [T2Space W] [SecondCountableTopology W]
    [IsManifold (𝓡∂ (k + 1)) ∞ S] [IsManifold (𝓡∂ (n + 1)) ∞ W]
    {f g : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯} (F : NeatIsotopy k n f g) :
    ∃ Φ : TauCeti.Diffeotopy (𝓡∂ (n + 1)) ∞ W,
      (∃ V ∈ 𝓝ˢ ((𝓡∂ (n + 1)).boundary W), ∀ t, ∀ y ∈ V, Φ (t, y) = y) ∧
        ∀ x, Φ.final (f x) = g x := by
  sorry

end Neat

/-! ## Layer 6: surfaces in the four-ball with a knot on the boundary -/

section Ball

attribute [local instance] Complex.finrank_real_complex_fact

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [Fact (Module.finrank ℝ E = 3 + 1)]

/-- **Neat surfaces in `D⁴` are slice surfaces** (README §6.2): a compact connected orientable
surface neatly embedded in the closed unit ball, with boundary carried onto a knot `K`, is a
smooth slice surface of `K` in Tau Ceti's sense. -/
def toSmoothSliceSurface {K : TauCeti.SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : E) 1)}
    (S : Type) [TopologicalSpace S] [ChartedSpace (EuclideanHalfSpace 2) S]
    [IsManifold (𝓡∂ 2) ∞ S] [CompactSpace S] [ConnectedSpace S]
    [TauCeti.Orientable (𝓡∂ 2) S] (f : S → Metric.closedBall (0 : E) 1)
    (hf : IsNeatEmbedding 1 3 f)
    (hK : (Subtype.val ∘ f) '' (𝓡∂ 2).boundary S = Subtype.val '' range K) :
    TauCeti.SmoothSliceSurface K where
  carrier := S
  toFun := f
  isEmbedding := hf.isSmoothEmbedding.isEmbedding
  preimage_boundary := hf.preimage_boundary
  image_boundary := hK
  isSmoothEmbedding := hf.isSmoothEmbedding

end Ball

/-! ## Layers 2–4: framings, normal Euler numbers and parallel copies of closed surfaces -/

section Closed

variable {E H E' H' : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H}
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E'] [TopologicalSpace H']
  {J : ModelWithCorners ℝ E' H'}
  {S W : Type*} [TopologicalSpace S] [ChartedSpace H S] [TopologicalSpace W] [ChartedSpace H' W]

/-- A **framed closed codimension-two submanifold** (README §2.4), in particular a framed closed
surface in a four-manifold: a smooth embedding of `S × ℝ²` into `W`, over arbitrary models. Its
core `x ↦ tube (x, 0)` is the submanifold, and the two coordinate directions of `ℝ²` at the core
are the framing of its normal bundle. -/
structure FramedSurface (I : ModelWithCorners ℝ E H) (J : ModelWithCorners ℝ E' H')
    (S W : Type*) [TopologicalSpace S] [ChartedSpace H S] [TopologicalSpace W]
    [ChartedSpace H' W] where
  /-- The framed tube around the surface. -/
  tube : TauCeti.SmoothEmbedding (I.prod 𝓘(ℝ, EuclideanSpace ℝ (Fin 2))) J ∞
    (S × EuclideanSpace ℝ (Fin 2)) W

namespace FramedSurface

/-- The parallel copy of a framed surface at the point `p` of `ℝ²` (README §4.2). -/
def parallelCopy (F : FramedSurface I J S W) (p : EuclideanSpace ℝ (Fin 2)) : S → W :=
  fun x ↦ F.tube (x, p)

/-- The core of a framed surface: its parallel copy at the origin. -/
def core (F : FramedSurface I J S W) : S → W :=
  F.parallelCopy 0

/-- Parallel copies are continuous. -/
theorem continuous_parallelCopy (F : FramedSurface I J S W) (p : EuclideanSpace ℝ (Fin 2)) :
    Continuous (F.parallelCopy p) :=
  F.tube.contMDiff.continuous.comp (continuous_id.prodMk continuous_const)

/-- Parallel copies at distinct points are disjoint. -/
theorem disjoint_range_parallelCopy (F : FramedSurface I J S W)
    {p q : EuclideanSpace ℝ (Fin 2)} (hpq : p ≠ q) :
    Disjoint (range (F.parallelCopy p)) (range (F.parallelCopy q)) := by
  sorry

/-- The reflection `(a, b) ↦ (a, -b)` of `ℝ²`, fixing the first framing direction. -/
def reflectSecond : EuclideanSpace ℝ (Fin 2) ≃L[ℝ] EuclideanSpace ℝ (Fin 2) :=
  (ℝ ∙ EuclideanSpace.single (0 : Fin 2) (1 : ℝ)).reflection.toContinuousLinearEquiv

/-- The framing of the reversed surface (README, Conventions): the first normal vector is kept
and the second is negated, so that the orientation of the reversed surface followed by the new
framing is again the ambient orientation. -/
def reverse [IsManifold I ∞ S] (F : FramedSurface I J S W) : FramedSurface I J S W where
  tube := F.tube.compDiffeomorph ((Diffeomorph.refl I S ∞).prodCongr reflectSecond.toDiffeomorph)

/-- The **product framing** (README §4.3): `S × {0}` in `S × ℝ²`, framed by the coordinate
directions of `ℝ²`. For `S = T²` this is the core torus `T² × {0}` with its product framing. -/
def ofProd [IsManifold I ∞ S] :
    FramedSurface I (I.prod 𝓘(ℝ, EuclideanSpace ℝ (Fin 2))) S (S × EuclideanSpace ℝ (Fin 2)) where
  tube := TauCeti.SmoothEmbedding.id

end FramedSurface

/-- The **normal Euler number** (README §3.1) of a smooth embedding of a closed surface into an
oriented four-manifold: the signed count of zeros of a section of the normal bundle transverse
to the zero section, each zero signed by a local orientation of the surface at it together with
the induced orientation of the normal plane. It needs no orientation of the surface. -/
def normalEulerNumber (oW : TauCeti.Manifold.Orientation J W (Fin 4))
    (f : TauCeti.SmoothEmbedding I J ∞ S W) : ℤ :=
  sorry

variable [I.Boundaryless] [J.Boundaryless] [IsManifold I ∞ S] [IsManifold J ∞ W]
  [CompactSpace S] [T2Space W] [SecondCountableTopology W]

/-- Reversing the ambient orientation negates the normal Euler number. -/
theorem normalEulerNumber_neg (oW : TauCeti.Manifold.Orientation J W (Fin 4))
    (f : TauCeti.SmoothEmbedding I J ∞ S W) :
    normalEulerNumber (-oW) f = -normalEulerNumber oW f := by
  sorry

/-- The normal Euler number is an isotopy invariant. -/
theorem normalEulerNumber_eq_of_smoothIsotopic (oW : TauCeti.Manifold.Orientation J W (Fin 4))
    {f g : TauCeti.SmoothEmbedding I J ∞ S W}
    (h : TauCeti.SmoothIsotopic f.toContMDiffMap g.toContMDiffMap) :
    normalEulerNumber oW f = normalEulerNumber oW g := by
  sorry

/-- A framed surface has normal Euler number zero: the core of a framed tube, bundled as a smooth
embedding `f`, has `e(f) = 0`. -/
theorem normalEulerNumber_eq_zero_of_coe_eq_core (oW : TauCeti.Manifold.Orientation J W (Fin 4))
    (F : FramedSurface I J S W) (f : TauCeti.SmoothEmbedding I J ∞ S W) (hf : ⇑f = F.core) :
    normalEulerNumber oW f = 0 := by
  sorry

end Closed

/-! ## Layers 3, 4 and 6: homology classes of closed surfaces -/

section NullHomologous

variable {S W : Type} [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
  [IsManifold (𝓡 2) ∞ S] [CompactSpace S] [T2Space S]
  [TopologicalSpace W] [ChartedSpace (EuclideanSpace ℝ (Fin 4)) W] [IsManifold (𝓡 4) ∞ W]
  [T2Space W] [SecondCountableTopology W]

/-- **Null-homologous surfaces have normal Euler number zero** (README §3.3): if the image of the
fundamental class of a closed oriented surface vanishes in `H₂(W; ℤ)`, its normal Euler number
vanishes, for either orientation of `W`. -/
theorem normalEulerNumber_eq_zero_of_mapFundamentalClass_eq_zero
    (oS : TauCeti.HomologicalOrientation S (EuclideanSpace ℝ (Fin 2)) 2)
    (oW : TauCeti.Manifold.Orientation (𝓡 4) W (Fin 4))
    (f : TauCeti.SmoothEmbedding (𝓡 2) (𝓡 4) ∞ S W)
    (h : oS.mapFundamentalClass (finrank_euclideanSpace_fin) ⟨f, f.contMDiff.continuous⟩ = 0) :
    normalEulerNumber oW f = 0 := by
  sorry

/-- **Homology class of a parallel copy** (README §4.2): every parallel copy of a framed closed
oriented surface carries the same class in `H₂(W; ℤ)` as its core, so `j` pairs of oppositely
oriented parallel copies are null-homologous. -/
theorem mapFundamentalClass_parallelCopy
    (oS : TauCeti.HomologicalOrientation S (EuclideanSpace ℝ (Fin 2)) 2)
    (F : FramedSurface (𝓡 2) (𝓡 4) S W) (p : EuclideanSpace ℝ (Fin 2)) :
    oS.mapFundamentalClass finrank_euclideanSpace_fin ⟨F.parallelCopy p, F.continuous_parallelCopy p⟩ =
      oS.mapFundamentalClass finrank_euclideanSpace_fin ⟨F.core, F.continuous_parallelCopy 0⟩ := by
  sorry

/-- **Representability** (README §6.1, case of empty boundary): every class of `H₂(W; ℤ)` of a
closed four-manifold is the image of the fundamental class of a closed oriented surface smoothly
embedded in `W`. -/
theorem exists_smoothEmbedding_mapFundamentalClass_eq [CompactSpace W]
    (a : ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 2).obj
      (ModuleCat.of ℤ (ULift.{0} ℤ))).obj (TopCat.of W)) :
    ∃ (Sig : Type) (_ : TopologicalSpace Sig) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 2)) Sig)
      (_ : IsManifold (𝓡 2) ∞ Sig) (_ : CompactSpace Sig) (_ : T2Space Sig)
      (oSig : TauCeti.HomologicalOrientation Sig (EuclideanSpace ℝ (Fin 2)) 2)
      (f : TauCeti.SmoothEmbedding (𝓡 2) (𝓡 4) ∞ Sig W),
      oSig.mapFundamentalClass finrank_euclideanSpace_fin ⟨f, f.contMDiff.continuous⟩ = a := by
  sorry

end NullHomologous

end

end TauCetiRoadmap.SurfacesInFourManifolds
