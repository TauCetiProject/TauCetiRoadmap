module

public import Mathlib
public import TauCeti.Geometry.Manifold.SmoothEmbedding.Basic
public import TauCeti.Geometry.Manifold.SmoothIsotopy.Basic
public import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
public import TauCeti.Geometry.Manifold.Orientation.Basic
public import TauCeti.Geometry.Manifold.RegularValue.Scalar.Sublevel.Basic
public import TauCeti.Geometry.Manifold.Morse.Basic
public import TauCeti.AlgebraicTopology.Singular.LocalHomology.FundamentalClass

/-!
# Smoothly embedded surfaces in four-manifolds: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states some of the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each
with `sorry`; discharging all of them finishes neither a layer nor the roadmap.

A neat embedding is a smooth embedding of a manifold over `𝓡∂ (k + 1)` into a manifold over
`𝓡∂ (n + 1)` that meets the ambient boundary exactly in its own boundary. Mathlib's immersions
are defined by normal forms in charts of the maximal atlas, so transversality to the boundary is a
consequence (`IsNeatEmbedding.mfderiv_boundaryCoord_ne_zero`). Surfaces in four-manifolds are the
case `k = 1`, `n = 3`; neatening, isotopy extension and Morse position are stated for all `k` and
`n`. The ambient `Y × [0, 1]` of Morse position is Tau Ceti's band
`TauCeti.scalarRegularBandChartedSpace` of the height `Prod.snd` on `Y × ℝ` (README §1.1). A framed
closed codimension-two submanifold is an embedding of `S × ℝ²` whose restriction to `S × {0}` is
the submanifold.

Headline results of the README not stated here, and the carrier each lacks at the pins:
- neat tubes (§2.2), products along the boundary collar and unique up to isotopy through neat
  tubes, which need GeometricTopology 1.1's smooth collars of a manifold with boundary: Tau
  Ceti's collar data `TauCeti.IsCollar` are topological;
- the normal Euler number and its identifications with `⟨e(ν), [Σ]⟩` and `Q_W([Σ], [Σ])`
  (§§3.1, 3.3): its definition counts the zeros of a transverse normal section, whose existence is
  itself a theorem, and Tau Ceti has no comparison between `TauCeti.Manifold.Orientation` and
  `TauCeti.HomologicalOrientation`;
- the `H¹`-torsor classification of framings and the relative Euler-class obstruction (§2.4):
  the normal bundle of a neat embedding is Tau Ceti's
  `TauCeti.SmoothEmbedding.normalSpaceFiberBundle`, but homotopy classes of framings of a
  vector bundle and relative Euler classes have no carrier;
- the relative normal Euler number and its linking-number formula (§3.2), which need relative
  Euler classes and the linking numbers of GeometricTopology 4.1;
- parallel copies (§4.2): for a framed tube `F` the copy at `p` is `x ↦ F.tube (x, p)`, and
  copies at distinct points are disjoint by injectivity of the tube, but their uniqueness up to
  isotopy goes through homotopy classes of framings, which have no carrier; the class of an
  oppositely oriented pair vanishes by `TauCeti.HomologicalOrientation.mapFundamentalClass_neg`
  and `TauCeti.HomologicalOrientation.mapFundamentalClass_eq_of_homotopic`, so it asks an
  implementer for nothing and is not stated, and the pinned libraries have no construction of the
  orientation of a disjoint union from those of its parts;
- gluing and cutting of pairs (§§6.3–6.4), which need GeometricTopology 1.3's smooth structure on
  a manifold glued along boundary components;
- every neat surface in `D⁴` as a capped link cobordism (§7.2), which needs the capping of §6.2,
  built on that gluing, and KhovanovHomology 7.1's link cobordisms.
-/

@[expose] public section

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
injective derivative, meeting the boundary of the target exactly in its own boundary, is joined
to a neat embedding by a jointly smooth family of maps with these properties, fixed on the
boundary of the source. The map `t ↦ (t²(1 − t)², t)` from `[0, 1]` into the half-plane satisfies
the hypotheses and is not neat, since it is tangent to the boundary line at both ends. -/
theorem exists_isNeatEmbedding_of_preimage_boundary [CompactSpace S] [T2Space W]
    [IsManifold (𝓡∂ (k + 1)) ∞ S] [IsManifold (𝓡∂ (n + 1)) ∞ W]
    (f : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯) (hf : Topology.IsEmbedding f)
    (hdf : ∀ x, Function.Injective (mfderiv (𝓡∂ (k + 1)) (𝓡∂ (n + 1)) f x))
    (hb : f ⁻¹' (𝓡∂ (n + 1)).boundary W = (𝓡∂ (k + 1)).boundary S) :
    ∃ (g : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯)
      (F : C^∞⟮(𝓡∂ 1).prod (𝓡∂ (k + 1)), unitInterval × S; 𝓡∂ (n + 1), W⟯),
      IsNeatEmbedding k n g ∧ (∀ x, F (0, x) = f x) ∧ (∀ x, F (1, x) = g x) ∧
        ∀ t : unitInterval,
          Topology.IsEmbedding (fun x ↦ F (t, x)) ∧
          (∀ x, Function.Injective
            (mfderiv (𝓡∂ (k + 1)) (𝓡∂ (n + 1)) (fun x ↦ F (t, x)) x)) ∧
          (fun x ↦ F (t, x)) ⁻¹' (𝓡∂ (n + 1)).boundary W = (𝓡∂ (k + 1)).boundary S ∧
          ∀ x ∈ (𝓡∂ (k + 1)).boundary S, F (t, x) = f x := by
  sorry

end Neat

/-! ## Layers 2 and 3: framed closed surfaces and null-homologous surfaces -/

section Closed

variable {E H E' H' : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [TopologicalSpace H']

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

/-- The core of a framed surface, the restriction of its tube to `S × {0}`. -/
def FramedSurface.core {I : ModelWithCorners ℝ E H} {J : ModelWithCorners ℝ E' H'}
    {S W : Type*} [TopologicalSpace S] [ChartedSpace H S] [TopologicalSpace W]
    [ChartedSpace H' W] (F : FramedSurface I J S W) : S → W :=
  fun x ↦ F.tube (x, 0)

variable {S W : Type} [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
  [IsManifold (𝓡 2) ∞ S] [CompactSpace S] [T2Space S]
  [TopologicalSpace W] [ChartedSpace (EuclideanSpace ℝ (Fin 4)) W] [IsManifold (𝓡 4) ∞ W]
  [T2Space W] [SecondCountableTopology W]

/-- **Null-homologous surfaces are framed** (README §3.3): a closed oriented surface smoothly
embedded in an orientable boundaryless four-manifold, compact or not, whose image of the
fundamental class vanishes in `H₂(W; ℤ)`, is the core of a framed tube. Its normal Euler number
is then zero. -/
theorem exists_framedSurface_core_eq_of_mapFundamentalClass_eq_zero
    [TauCeti.Orientable (𝓡 4) W]
    (oS : TauCeti.HomologicalOrientation S (EuclideanSpace ℝ (Fin 2)) 2)
    (f : TauCeti.SmoothEmbedding (𝓡 2) (𝓡 4) ∞ S W)
    (h : oS.mapFundamentalClass finrank_euclideanSpace_fin ⟨f, f.contMDiff.continuous⟩ = 0) :
    ∃ F : FramedSurface (𝓡 2) (𝓡 4) S W, F.core = ⇑f := by
  sorry

end Closed

/-! ## Layer 5: isotopy rel boundary -/

section Isotopy

variable {k n : ℕ} {S W : Type*}
  [TopologicalSpace S] [ChartedSpace (EuclideanHalfSpace (k + 1)) S]
  [TopologicalSpace W] [ChartedSpace (EuclideanHalfSpace (n + 1)) W]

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
manifold is, after the time change `Real.smoothTransition`, the trace of a diffeotopy of the
ambient manifold which is the identity on a neighbourhood of the ambient boundary. -/
theorem NeatIsotopy.exists_diffeotopy [CompactSpace S] [T2Space W] [SecondCountableTopology W]
    [IsManifold (𝓡∂ (k + 1)) ∞ S] [IsManifold (𝓡∂ (n + 1)) ∞ W]
    {f g : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), W⟯} (F : NeatIsotopy k n f g) :
    ∃ Φ : TauCeti.Diffeotopy (𝓡∂ (n + 1)) ∞ W,
      (∃ V ∈ 𝓝ˢ ((𝓡∂ (n + 1)).boundary W), ∀ t, ∀ y ∈ V, Φ (t, y) = y) ∧
        ∀ t x, Φ (t, f x) = F.toSmoothIsotopy (⟨Real.smoothTransition t,
          Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩, x) := by
  sorry

end Isotopy

/-! ## Layer 7: Morse position in `Y × [0, 1]` -/

section Morse

variable {E' H' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {J : ModelWithCorners ℝ E' H'} [J.Boundaryless]
  {Y : Type*} [TopologicalSpace Y] [ChartedSpace H' Y] [IsManifold J ∞ Y] [T2Space Y]
  [SecondCountableTopology Y]
  {k n : ℕ} {S : Type*} [TopologicalSpace S] [ChartedSpace (EuclideanHalfSpace (k + 1)) S]
  [CompactSpace S] [IsManifold (𝓡∂ (k + 1)) ∞ S]

/-- **Morse position** (README §7.1): a compact neat submanifold of `Y × [0, 1]`, the band of the
height `Prod.snd` on `Y × ℝ` between the regular values `0` and `1`, is isotopic rel boundary to
one on which the height is Morse in the interior with pairwise distinct critical values. At the
boundary the height has no critical point, by transversality. The charted structure `cs` of the
band is the band's preferred atlas, by the hypothesis `hcs`. -/
theorem exists_neatIsotopy_isMorseOn_height
    (hn : Module.finrank ℝ (E' × ℝ) = n + 1)
    (h₀ : TauCeti.IsRegularValue (J.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) (Prod.snd : Y × ℝ → ℝ) 0)
    (h₁ : TauCeti.IsRegularValue (J.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) (Prod.snd : Y × ℝ → ℝ) 1)
    [cs : ChartedSpace (EuclideanHalfSpace (n + 1)) ((Prod.snd : Y × ℝ → ℝ) ⁻¹' Icc 0 1)]
    (hcs : cs = TauCeti.scalarRegularBandChartedSpace contMDiff_snd hn h₀ h₁ zero_lt_one) :
    ∀ f : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), (Prod.snd : Y × ℝ → ℝ) ⁻¹' Icc 0 1⟯,
      IsNeatEmbedding k n f →
        ∃ (g : C^∞⟮𝓡∂ (k + 1), S; 𝓡∂ (n + 1), (Prod.snd : Y × ℝ → ℝ) ⁻¹' Icc 0 1⟯)
          (_ : NeatIsotopy k n f g),
          TauCeti.IsMorseOn (𝓡∂ (k + 1)) (fun x ↦ (g x : Y × ℝ).2)
              ((𝓡∂ (k + 1)).interior S) ∧
            InjOn (fun x ↦ (g x : Y × ℝ).2)
              {x | mfderiv (𝓡∂ (k + 1)) 𝓘(ℝ, ℝ) (fun x ↦ (g x : Y × ℝ).2) x = 0} := by
  sorry

end Morse

end

end TauCetiRoadmap.SurfacesInFourManifolds
