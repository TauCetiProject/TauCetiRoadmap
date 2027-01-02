# Roadmap: smoothly embedded surfaces in four-manifolds

**Summary.** This roadmap builds the basic differential topology of compact surfaces smoothly
embedded in smooth four-manifolds: the vocabulary that knotted surfaces, link cobordisms,
skein-theoretic invariants of four-manifolds and surgery along surfaces all speak. A surface may
be closed and lie in the interior, or have boundary and meet the boundary of the ambient
four-manifold exactly in its own boundary, transversally and with matching collars; such a
surface is *neat*. Its boundary is then a link in the boundary three-manifold.

The objects are neat embeddings, their normal bundles and tubular neighbourhoods, framings of
the normal bundle (always carried as data), push-offs and parallel copies, isotopies and ambient
isotopies relative to the boundary, and pairs (four-manifold, surface) glued along
(three-manifold, link). The headline theorems are these.

- *Tubes and framings.* A compact neat submanifold, of any dimension and codimension, has a
  tubular neighbourhood which is a product along its boundary collar, unique up to isotopy
  relative to the boundary. For every compact oriented codimension-two neat submanifold `S` of
  an oriented manifold, the homotopy classes of positive framings of the normal bundle (oriented
  bases of every fibre) form a torsor under `H¹(S; ℤ)`, and relative to a fixed boundary framing
  under `H¹(S, ∂S; ℤ)`; positive framings exist
  (extending a given boundary framing) exactly when the (relative) Euler class of the normal
  bundle vanishes in `H²(S; ℤ)` (in `H²(S, ∂S; ℤ)`). For surfaces in four-manifolds these
  classes are the (relative) normal Euler numbers of the components.
- *Normal Euler number and self-intersection.* For a closed surface `Σ` in an oriented
  four-manifold `W` the normal Euler number `e(Σ)` is the signed count of zeros of a transverse
  normal section, defined without an orientation of `Σ`. When `Σ` is oriented it is
  `⟨e(ν), [Σ]⟩`, and when moreover `W` is compact it is the self-intersection
  `Q_W([Σ], [Σ])`. In particular a null-homologous closed oriented surface has normal Euler
  number zero and a trivial normal bundle (it is the core of a framed tube). For a surface in the four-ball bounded by a link `L`
  and a framing `φ` of `L`, the relative normal Euler number is the linking number of `L` with
  its `φ`-push-off.
- *Parallel copies.* A framed surface has disjoint parallel copies, unique up to isotopy; `j`
  pairs of oppositely oriented parallel copies form a null-homologous surface of Euler
  characteristic `2jχ(Σ)`. For `Σ × {0}` in `Σ × D²` with its product framing, and through any
  framed embedding of `Σ × D²`, the parallel copies are the slices `Σ × {p}`.
- *Isotopy extension relative to the boundary.* In every dimension and codimension, an isotopy
  of a compact neat submanifold through neat submanifolds, fixed near the boundary, is the trace
  of a diffeotopy of the ambient manifold fixed near the boundary (the relative form of Hirsch,
  *Differential Topology*, Chapter 8, Theorem 1.3); for compact submanifolds isotopy and ambient
  isotopy rel boundary agree.
- *Gluing and cutting.* In every dimension, neat pairs glue along a common boundary pair, with
  `χ(S) = χ(S₁) + χ(S₂) − χ(S₁ ∩ S₂)`, relative Euler classes of codimension-two normal bundles
  restricting, and relative homology classes restricting; for surfaces glued along links the
  Euler characteristics and relative normal Euler numbers add. Conversely a neat submanifold
  transverse to a separating closed hypersurface `Y` is, after an isotopy, a product near `Y`,
  and the pair is recovered by gluing its two cut pieces.
- *Height functions.* In every dimension, a compact neat submanifold of `Y × [0, 1]` is isotopic
  relative to its boundary to one in Morse position for the height, with
  `χ(S) − χ(∂₀S) = Σ_λ (−1)^λ c_λ`. For surfaces in `S³ × [0, 1]` this is the number of minima
  minus saddles plus maxima. Every neat surface in `D⁴` is, after an
  isotopy relative to its boundary, the composite of the empty surface in a small ball with a
  link cobordism.

Within Tau Ceti this roadmap sits between the general manifold theory and the four-dimensional
theories built on surfaces. GeometricTopology supplies collars, gluing along the boundary,
tubular neighbourhoods of boundaryless submanifolds, isotopy extension, framings of knots and
linking numbers, and the link cobordisms and slice genus of its knot-concordance layer.
KhovanovHomology owns the collared link cobordisms of `S³ × [0, 1]` with their composition, and
states the movie presentation theorem, the case of a disc of KnottedSurfaceMovies' relative movie
theorem in thickened surfaces; this roadmap identifies KhovanovHomology's carrier with the neat
surfaces of `S³ × [0, 1]` and does not rebuild movies. The KnottedSurfaceMovies roadmap is a
consumer: its Morse movie theorem in `M × [0, 1]` is built on the neat embeddings, isotopy
extension and dimension-free Morse position of this roadmap. CharacteristicClasses supplies Euler
classes, the embedding Gysin map, the self-intersection formula and the embedded representatives
of classes in codimension two. FourManifolds owns immersed surfaces,
their intersection invariants and the intersection form of closed four-manifolds; this roadmap
owns the embedded case. The SkeinLasagnaModules roadmap and the
FourDimensionalTorusSurgery roadmap consume the surfaces with link boundary, the
isotopy relation and the product framings of tori built here.

Layer 1 sets up neat embeddings and their collars, including the smooth structures on
`Y × [0, 1]` used as ambient manifolds. Layer 2 builds normal bundles and neat tubes in all
dimensions, and normal orientations and framings in codimension two.
Layer 3 defines normal Euler numbers, homology classes and intersection numbers and does the
Euler characteristic bookkeeping. Layer 4 builds push-offs, parallel copies and product
framings. Layer 5 treats isotopy relative to the boundary and isotopy extension in all
dimensions. Layer 6 treats surfaces bounded by links, link cobordisms and surfaces in the
four-ball, and gluing and cutting of pairs in all dimensions. Layer 7 puts neat submanifolds of
products in Morse position for the height, in all dimensions, and connects surfaces to the
movies of KhovanovHomology.

## How to read the build

The layers are in build order. Layer 1 needs only GeometricTopology Layer 1 and Tau Ceti's
boundary charts and regular bands. Layer 2 needs Layer 1 and Tau Ceti's normal bundle and tubular neighbourhood
theorem. Layer 3 needs Layer 2 and the characteristic-class and duality suppliers. Layer 4 needs
Layers 2 and 3. Layer 5 needs Layers 1 and 2 and GeometricTopology 3.3; Layers 3 and 4 use
Layer 5 only for their isotopy-invariance statements, which are proved after Layer 5.2. The
order is target by target: the relative existence criterion of 2.4 uses 3.2, which uses the
push-offs of 4.1, which use only the definitions of 2.1–2.3 and 3.1; the gluing formulas for Euler
characteristics, normal Euler numbers and relative classes of pairs are stated in 6.3. Layer 6
needs Layers 1 to 5. Layer 7 needs Layers 1, 5 and 6 and GeometricTopology 1.3.1. Each layer ends
with its examples and dependencies.

## Conventions

1. **Ambient manifolds.** A four-manifold with boundary is a type `W` with
   `TopologicalSpace W`, `ChartedSpace (EuclideanHalfSpace 4) W` and
   `IsManifold (𝓡∂ 4) ∞ W`, Hausdorff and second countable, with boundary
   `(𝓡∂ 4).boundary W` and its boundary manifold structure `TauCeti.boundaryChartedSpace`,
   `TauCeti.isManifold_boundary` over `𝓡 3`. The boundary may be empty. A boundaryless
   four-manifold is a type over any boundaryless model `J : ModelWithCorners ℝ E' H'` with
   `finrank ℝ E' = 4` (in particular `𝓡 4`, products such as `(𝓡 3).prod 𝓘(ℝ)` and
   `I.prod 𝓘(ℝ, EuclideanSpace ℝ (Fin 2))`); its interior statements apply to the interior of a
   four-manifold with boundary through AlgebraicTopology 6.3's recharted interior. Closed means
   compact without boundary. Hypotheses such as compactness, connectedness and orientability
   are explicit typeclass or predicate arguments.
2. **Surfaces.** A surface is a type `Σ` over `𝓡∂ 2` (with boundary, possibly empty) or over a
   boundaryless two-dimensional model (closed surfaces), Hausdorff and second countable; it is
   compact whenever a statement says so, and is not assumed connected or orientable. The genus
   of a compact connected orientable surface, its classification and its standard models are
   GeometricTopology 1.7's.
3. **Neat embeddings and the dimension parameters.** Neatness (1.2) is defined for an embedding
   of a manifold over `𝓡∂ (k + 1)` into one over `𝓡∂ (n + 1)`, matching Tau Ceti's boundary API;
   surfaces in four-manifolds are `k = 1`, `n = 3`. Layer 1, Sections 2.1–2.2, Layer 5 (isotopy
   and isotopy extension rel boundary, except the invariants of 5.3), Sections 6.3–6.4 (gluing
   and cutting) and 7.1 (Morse position) hold in this generality, Sections 2.3–2.4 (normal
   orientations, framings and the Euler-class obstruction) for every codimension-two pair
   (`n = k + 2`), and the rest of Layers 3, 4, 6 and 7 for `k = 1`, `n = 3`, as instances.
4. **Collars.** Smooth collars are GeometricTopology 1.1's: data, a smooth embedding
   `c : ∂M × [0, 1) → M` with open image restricting to the inclusion on `∂M × {0}`. A collared
   neat surface (1.3) carries a collar of `W` and a collar of `Σ` intertwined by `f`.
5. **Orientations.** Orientations are Tau Ceti's `TauCeti.Manifold.Orientation`, data passed
   as arguments. Boundaries are oriented outward normal first (`TauCeti.boundaryOrientation`).
   `S³` is oriented as the boundary of `D⁴`. For an oriented `Y` of dimension `n`, the product
   `Y × [a, b]` is oriented **interval first**: by `∂_t` followed by an oriented frame of `Y`,
   which is `(−1)ⁿ` times the product orientation with `Y` first. With this convention
   `∂(Y × [a, b]) = −(Y × {a}) ⊔ (Y × {b})` in every dimension, the shell `{r ≤ ‖x‖ ≤ 1}` of
   `D⁴` with `t = ‖x‖` carries the orientation of `D⁴`, and a product cylinder `L × [0, 1]` of an
   oriented link is bounded by `−L ⊔ L`. This agrees with KhovanovHomology's slice convention
   (`dt` first).
6. **Normal orientations.** For an oriented surface `Σ` in an oriented four-manifold `W` the
   normal plane `N_x` at `f(x)` is oriented so that an oriented basis of `T_xΣ` followed by a
   lift of an oriented basis of `N_x` is an oriented basis of `T_{f(x)}W`. A framing is
   *positive* when it is an oriented basis of every fibre.
7. **Reversal of framed surfaces.** Reversing the orientation of a framed oriented surface keeps
   the first framing vector and negates the second: `(Σ, (s₁, s₂))` becomes `(−Σ, (s₁, −s₂))`,
   which is again positive. The oppositely oriented parallel copies of Layer 4.2 carry these
   framings.
8. **Signs of intersections.** At a transverse intersection point of oriented surfaces `Σ₁`,
   `Σ₂` in oriented `W` the sign is `+1` when an oriented basis of `T Σ₁` followed by one of
   `T Σ₂` is an oriented basis of `T W`. In dimension four the algebraic intersection number is
   symmetric.
9. **Linking numbers and framings of links.** Linking numbers, framings of knots in `S³` as
   homotopy classes of nowhere-vanishing normal sections, framing coefficients relative to the
   Seifert framing, and push-offs are GeometricTopology 4.1's; the positive Hopf link has
   linking number `+1`. For a link `L` in `S³` and a framing `φ`, `lk(L, L^φ)` is the total
   linking number of `L` with its push-off, `Σᵢ nᵢ + Σ_{i≠j} lk(Lᵢ, Lⱼ)` with `nᵢ` the framing
   coefficients.
10. **Boundary of a surface bounded by a link.** A neat oriented surface `Σ` in oriented `W` is
    *bounded by* the oriented link `L ⊂ ∂W` when its boundary, oriented outward normal first,
    is `L`. For `W = Y × [0, 1]` and `Σ` a link cobordism from `L₀` to `L₁` this reads
    `∂Σ = −L₀ ⊔ L₁`, KhovanovHomology's convention. GeometricTopology 6.5 uses
    `∂Σ = L₀ ⊔ −L₁`, which is the same surface with its orientation reversed; Layer 6.2
    states the comparison.
11. **Euler characteristic.** The Euler characteristic of a compact manifold is
    `Σᵢ (−1)ⁱ finrank ℚ Hᵢ(−; ℚ)`, the alternating sum of the ranks of its finitely generated
    rational singular homology, as in GeometricTopology 1.4 and Tau Ceti's knot cobordism genus;
    for spaces of finite CW type it agrees with Tau Ceti's `TauCeti.eulerChar`.
12. **Names.** A backticked name without a library prefix is a suggested declaration of
    `Suggested.lean` in the namespace `TauCetiRoadmap.SurfacesInFourManifolds`. Library
    declarations are written with their full names.

## Layer 1: neat surfaces and collars

### 1.1 Ambient models: products with an interval and the four-ball

Two families of ambient four-manifolds with boundary recur: the closed unit ball
`D⁴ = Metric.closedBall (0 : E) 1` of a four-dimensional real inner product space `E`, which
carries Tau Ceti's half-space charts (the ambient manifold of `TauCeti.SmoothSliceSurface` and
`TauCeti.IsSmoothSliceDisc`), and products `Y × [0, 1]` with `Y` a boundaryless manifold over a
model of dimension `n` (a three-manifold in the four-dimensional applications). The smooth
structures come from Tau Ceti's regular bands and sublevels
(`TauCeti/Geometry/Manifold/RegularValue/Scalar/Sublevel.lean`): for a smooth `h : M → ℝ` on a
boundaryless manifold over a model of dimension `n + 1` and regular values `a < b`, the band
`h ⁻¹' Set.Icc a b` carries `TauCeti.scalarRegularBandChartedSpace` over `𝓡∂ (n + 1)`, is a
manifold (`TauCeti.isManifold_scalarRegularBand`) with boundary the two levels
(`TauCeti.boundary_scalarRegularBand`) and interior `h ⁻¹' Set.Ioo a b`
(`TauCeti.interior_scalarRegularBand`); its chart at the lower level has inward coordinate
`h − a` in slot `0`, and at the upper level `b − h`. The sublevel `h ⁻¹' Set.Iic a` is likewise
`TauCeti.scalarRegularSublevelChartedSpace`, with boundary `h⁻¹(a)`
(`TauCeti.isManifold_scalarRegularSublevel`, `TauCeti.boundary_scalarRegularSublevel`). These
are not constructed again here. Prove:

- **The product structure.** For `Y` over a boundaryless model `J` of dimension `n`, every value
  of `Prod.snd : Y × ℝ → ℝ` is regular (over `J.prod 𝓘(ℝ, ℝ)`), so `Y × [a, b]` is the band
  `Prod.snd ⁻¹' Set.Icc a b`. Transport this structure along the homeomorphism with the type
  `Y × Set.Icc a b`, and prove that the identity of `Y × Set.Icc a b` is a `Diffeomorph` to
  Mathlib's product structure over `J.prod (𝓡∂ 1)` (both are manifolds with corners in Mathlib's
  sense); that `y ↦ (y, a)` and `y ↦ (y, b)` are diffeomorphisms of `Y` onto the two boundary
  components; that the affine rescaling `[a, b] ≅ [0, 1]` is a diffeomorphism; and that for an
  oriented `Y` the interval-first orientation (Convention 5) induces `−Y` on `Y × {a}` and `Y` on
  `Y × {b}`.
- **The product collar.** `(y, t) ↦ (y, t/2)` on `Y × {0} × [0, 1)` and `(y, t) ↦ (y, 1 − t/2)`
  on `Y × {1} × [0, 1)` form a smooth collar of `Y × [0, 1]` in the sense of GeometricTopology
  1.1, the *product collar*.
- **Stacking.** For `a < b < c`, `Y × [a, b]` and `Y × [b, c]` glued along `Y × {b}` with their
  product collars (GeometricTopology 1.3) are diffeomorphic to `Y × [a, c]` by the map that is
  the identity on each piece.
- **Disc products.** For a closed surface `Σ` over a boundaryless two-dimensional model,
  `Σ × D²` is the sublevel `{‖z‖² ≤ 1}` of `(x, z) ↦ ‖z‖²` on `Σ × ℝ²`, at the regular value
  `1`. Prove that its boundary is `Σ × S¹`, that the inclusion of `Σ × int D²` is a
  diffeomorphism onto the interior, and that near the boundary polar coordinates
  `(x, r e^{iθ}) ↦ ((x, e^{iθ}), r)` are a diffeomorphism onto `(Σ × S¹) × [1/2, 1]`.
- **The ball and the shell.** For `0 < r < 1`, the closed shell `{r ≤ ‖x‖ ≤ 1}` is the band of
  `‖x‖²` on `E` between the regular values `r²` and `1`, and is diffeomorphic to `S³ × [r, 1]` by
  `x ↦ (x/‖x‖, ‖x‖)`; the identity of `D⁴` is a diffeomorphism between Tau Ceti's half-space
  charts on the closed ball and the sublevel structure of `‖x‖²` at `1`; and `D⁴` is
  diffeomorphic to the gluing of the ball of radius `r` and `S³ × [r, 1]` along `S³ × {r}` with
  the radial collars. The orientation of `D⁴` restricts to the interval-first orientation of the
  shell (Convention 5).

**Checks.**
- *First coordinate.* The band chart at the lower level has inward coordinate `t − a` in slot `0`
  and lands in `EuclideanHalfSpace (n + 1)`, whose first coordinate is nonnegative; a chart
  `(y, t) ↦ (φ(y), t)` would land outside it, since Mathlib's half-space constrains the first
  coordinate, not the last.
- *Boundary orientation.* For `Y = S³` with the interval-first orientation,
  `∂(S³ × [0, 1]) = −S³ ⊔ S³`: the outward normal at `t = 0` is `−∂_t`, and `(−∂_t, frame of S³)`
  is negatively oriented. With `S³` first the product orientation would give `+S³` at `t = 0`,
  since `(−∂_t, frame)` and `(frame, ∂_t)` differ by `(−1)·(−1)³ = +1`. The product cylinder over
  an oriented knot `K` has boundary `−K ⊔ K`, a link cobordism from `K` to itself in the
  convention of Convention 10.

*Needs:* Mathlib `EuclideanHalfSpace`, `modelWithCornersEuclideanHalfSpace`, `Set.Icc` with
its `𝓡∂ 1` structure, `ModelWithCorners.prod`, `Diffeomorph`; Tau Ceti
`TauCeti.scalarRegularBandChartedSpace`, `TauCeti.isManifold_scalarRegularBand`,
`TauCeti.boundary_scalarRegularBand`, `TauCeti.interior_scalarRegularBand`,
`TauCeti.scalarRegularSublevelChartedSpace`, `TauCeti.isManifold_scalarRegularSublevel`,
`TauCeti.boundary_scalarRegularSublevel`, `TauCeti.IsRegularValue`,
`TauCeti.boundaryChartedSpace`, `TauCeti.isManifold_boundary`, `TauCeti.boundaryOrientation`;
GeometricTopology 1.1 (collars), 1.3 (gluing).

### 1.2 Neat embeddings

For `S` over `𝓡∂ (k + 1)` and `W` over `𝓡∂ (n + 1)`, a map `f : S → W` is a **neat embedding**,
`IsNeatEmbedding k n f`, when

- it is a smooth embedding, `Manifold.IsSmoothEmbedding (𝓡∂ (k + 1)) (𝓡∂ (n + 1)) ∞ f`; and
- it meets the boundary of `W` exactly in the boundary of `S`:
  `f ⁻¹' (𝓡∂ (n + 1)).boundary W = (𝓡∂ (k + 1)).boundary S`.

These are the conditions of Tau Ceti's smooth slice discs and slice surfaces
(`TauCeti.IsSmoothSliceDisc`, `TauCeti.SmoothSliceSurface`). Mathlib's immersions are defined by
the normal form `u ↦ (u, 0)` in charts of the maximal atlases, which at a boundary point is a
strong condition: it forces transversality. Prove:

- **Transversality to the boundary.** At every boundary point `x` of `S`, the first coordinate
  of a half-space chart of `W` at `f x`, the boundary-defining coordinate, pulled back along `f`,
  has nonzero derivative at `x` (`IsNeatEmbedding.mfderiv_boundaryCoord_ne_zero`); equivalently
  `df_x(T_x S) + T_{f x}(∂W) = T_{f x} W`. The condition does not depend on the chart (the
  transition maps of the half-space atlas preserve the boundary hyperplane and the sign of the
  normal component, Tau Ceti's `TauCeti.tangentCoordChange_normal_pos`). Route: Tau Ceti's
  straightening of a neat embedding at a point
  (`TauCeti.exists_isSliceChart_of_isImmersionAtOfComplement_of_preimage_boundary`, whose proof
  shows that the pulled-back boundary coordinate is a positive multiple of the boundary
  coordinate of `S` in the normal-form charts).
- **Comparison with injective derivatives.** Conversely, a smooth topological embedding with
  injective `mfderiv` at every point, satisfying the boundary condition and transverse to `∂W`
  in this sense, is a neat embedding: transversality gives normal-form charts in the maximal
  atlases (Hirsch, *Differential Topology*, Chapter 1, §4, neat submanifolds).

- **Restriction to the boundary.** A neat embedding restricts to a smooth embedding
  `∂f : ∂S → ∂W` of boundary manifolds (through `TauCeti.isSmoothEmbedding_subtypeVal_boundary`
  on both sides), and to a smooth embedding of the interiors which is proper onto its image
  when `S` is compact. The image `f(S)` is closed when `S` is compact, and
  `f(S) ∩ ∂W = f(∂S)`. For a compact surface in a four-manifold, `∂f` is a link in the
  boundary three-manifold: choosing a diffeomorphism of each boundary circle with `Circle`
  presents it as a `TauCeti.SmoothLinkEmbedding (𝓡 3) ((𝓡∂ 4).boundary W) m`.
- **Closure properties.** Neat embeddings are closed under composition with diffeomorphisms of
  `S` and of `W`, under finite disjoint unions of sources with disjoint images, and under
  restriction to unions of components of `S`. A smooth embedding of a boundaryless `S` into
  the interior of `W` with closed image is neat.
- **Neatening.** If `S` is compact and `f` is a smooth topological embedding with injective
  `mfderiv` at every point and `f ⁻¹' ∂W = ∂S`, there is a jointly smooth family
  `F : [0, 1] × S → W` from `f` to a neat embedding, through maps with these properties, fixing
  `∂S` pointwise and supported in any prescribed neighbourhood of `∂S`
  (`exists_isNeatEmbedding_of_preimage_boundary`). It is not a `TauCeti.SmoothIsotopy`, whose
  slices are all `Manifold.IsSmoothEmbedding`, since `f` itself need not be one (Check
  *Tangency*). Route: take an
  inward-pointing vector field `X` on `W` (Tau Ceti's `TauCeti.exists_isOutwardPointingField`,
  negated), a collar coordinate `s` of `S` near `∂S` and a bump function `ρ` equal to `1` near
  `0`, and let `f_ε(x)` be the time-`ε · s(x) · ρ(s(x)/δ)` flow of `X` applied to `f(x)`. These
  maps agree with `f` on `∂S`, keep the interior of `S` in the interior of `W`, and the
  pulled-back boundary coordinate gains a term `ε s (X·x₀) ρ(s/δ) + O(ε s²)`, so its derivative
  at `s = 0` is positive; they converge to `f` in the `C¹` topology as `ε → 0` for fixed `δ`,
  embeddings of a compact manifold form a `C¹`-open set, so `f_ε` is an embedding for small
  `ε`, and `t ↦ f_{tε}` is the isotopy.
- **Neatness is open.** For compact `S`, a smooth map `C¹`-close to a neat embedding and
  satisfying the boundary condition is a neat embedding.
- **Related notions.** Neat smooth embeddings are neatly locally flat (Tau Ceti's
  `TauCeti.IsLocallyFlat.of_isSmoothEmbedding_of_preimage_boundary`, GeometricTopology 2.1). The
  neat embeddings of compact collared manifolds into half-spaces `ℝ^(N−1) × [0, ∞)`, their
  stabilized uniqueness and the neat submanifolds produced by relative transversality are
  TangentialBordism 2.1's; they are neat embeddings in the sense above, and this section does not
  construct them again.

**Checks.**
- *Tangency.* `t ↦ (t²(1 − t)², t)` from `[0, 1]` into the half-plane `{x₀ ≥ 0}` is a smooth
  topological embedding with injective derivative, meeting the boundary line exactly at
  `t ∈ {0, 1}`, and is not neat: the pulled-back boundary coordinate `t²(1 − t)²` has derivative
  `0` at both ends, so by the transversality statement it is not a `Manifold.IsSmoothEmbedding`
  (no boundary-preserving chart straightens a curve tangent to the boundary line into a ray that
  leaves it). Neatening replaces it by `t ↦ (t²(1 − t)² + εt(1 − t), t)`, whose boundary
  coordinate has derivative `ε` at `0` and `−ε` at `1`.
- *Interior points of the boundary.* The inclusion of the closed unit disc into the closed disc
  of radius `2` is a smooth embedding and does not satisfy the boundary condition, since the
  boundary circle of the source is mapped into the interior: neat surfaces cannot end in the
  interior. At `(1, 0)` the charts `p ↦ (1 − |p|, arg p + 1)` of the small disc and
  `p ↦ (2 − |p| + arg p, arg p + 1)` of the large one read the inclusion as the linear map
  `(u₀, u₁) ↦ (u₀ + u₁, u₁)`. In dimension one the inclusion of `[0, 1]` into `[0, 2]` fails
  both conditions: every chart sends the boundary point `1` of `[0, 1]` to `0`, every chart of
  `[0, 2]` sends its interior point `1` to a nonzero point, and the normal form is linear.
- *Pushed-in disc.* The flat disc `{(x₀, x₁, 0, 0) : x₀² + x₁² ≤ 1}` in `D⁴` is neat, meeting
  `S³` orthogonally along the unknot; the hemisphere
  `{(x₀, x₁, x₂, 0) : ‖x‖ = 1, x₂ ≥ 0}` lies in `∂D⁴` and violates the boundary condition.

*Needs:* Mathlib `Manifold.IsSmoothEmbedding`, `ModelWithCorners.boundary`, `extChartAt`,
`mfderiv`, `SmoothBumpFunction`; Tau Ceti `TauCeti.isSmoothEmbedding_subtypeVal_boundary`,
`TauCeti.tangentCoordChange_normal_pos`,
`TauCeti.exists_isSliceChart_of_isImmersionAtOfComplement_of_preimage_boundary`,
`TauCeti.IsLocallyFlat.of_isSmoothEmbedding_of_preimage_boundary`,
`TauCeti.exists_isOutwardPointingField`, `TauCeti.SmoothIsotopy`, `TauCeti.SmoothLinkEmbedding`;
DifferentialGeometry Layer 3 (flows); GeometricTopology 1.1 (collars), 2.1 (neat local
flatness); TangentialBordism 2.1 (neat Euclidean embeddings).

### 1.3 Compatible collars and cylindrical ends

A **collared neat embedding** is a neat embedding `f` together with smooth collars `c_W` of `W`
and `c_S` of `S` (GeometricTopology 1.1) and `0 < ε ≤ 1` with
`f(c_S(x, t)) = c_W(∂f(x), t)` for `x ∈ ∂S`, `t < ε`.

- **Existence.** For compact `S`, a neat embedding `f` and a smooth collar `c_W` of `W`, there
  is a smooth isotopy of `f` through neat embeddings, fixed on `∂S` and supported in a
  neighbourhood of `∂S`, to an embedding `f'` that is collared for `c_W` and some collar of `S`
  (Hirsch, *Differential Topology*, Chapter 4, §6, collars and neat
  submanifolds). Route: transversality to `∂W` makes the collar coordinate `t ∘ c_W⁻¹ ∘ f` a
  defining function of `∂S` with nonvanishing normal derivative, so its gradient flow for a
  metric on `S` gives a collar `c_S` in which `f` reads `(x, t) ↦ c_W(γ(x, t), t)` with `γ`
  smooth and `γ(x, 0) = ∂f(x)`; replace `γ(x, t)` by `γ(x, λ(t) t)` with `λ` a cutoff vanishing
  near `0` and equal to `1` beyond `ε`, an isotopy through neat embeddings for `ε` small by
  openness of embeddings.
- **Change of collar.** Collared neat embeddings for two collars of `W` are related by an
  isotopy through neat embeddings fixed on `∂S`, using GeometricTopology 1.1's uniqueness of
  collars as a diffeotopy relative to `∂W`.
- **Cylindrical ends.** For a collared neat embedding attach the open collars
  `∂W × (−1, 0]` to `W` and `∂S × (−1, 0]` to `S` along the boundaries (GeometricTopology 1.3
  with the given collars), and extend `f` by `∂f × id`. The result `f̂ : Ŝ → Ŵ` is a smooth
  embedding between boundaryless manifolds with closed image, restricting to `f` on `S`;
  isotopies of collared neat embeddings that are constant on the collars extend to isotopies of
  the `f̂` constant on the ends. Layer 2 builds tubes through this construction.

KhovanovHomology 7.2 owns collar straightening and cylindrical ends for product-collared
surfaces in `ℝ³ × [0, 1]`; the statements here are their generalization to an arbitrary ambient
`W` and arbitrary collars, and in that slab they are applied through KhovanovHomology 7.2 rather
than proved again.

**Checks.**
- *Product cylinder.* For a link `L` in a closed three-manifold `Y`, `L × [0, 1]` in
  `Y × [0, 1]` is collared for the product collars of both, with `ε = 1`.
- *Collar mismatch.* The disc `{(r cos θ, r sin θ, a(1 − r), 0)}` in `D⁴` for small `a ≠ 0`
  is neat and not collared for the radial collar of `D⁴`, since along the radial direction it
  leaves `S³` at an angle; the existence theorem straightens it near `S³`.

*Needs:* §1.2; GeometricTopology 1.1 (collars, their uniqueness as a diffeotopy), 1.3
(gluing); Tau Ceti `TauCeti.SmoothIsotopy`, `TauCeti.Diffeotopy`.

### Examples

The product structure on `S³ × [0, 1]` and its product collar; the flat slice disc of the
unknot in `D⁴`; the tangent embedding `t ↦ (t²(1 − t)², t)` and its neatening.

### Dependencies

GeometricTopology Layer 1 (collars, gluing); Tau Ceti's boundary charts, regular bands and
sublevels, boundary embedding and outward fields; DifferentialGeometry Layer 3 (flows).

## Layer 2: normal bundles, tubes and framings

### 2.1 The normal bundle of a neat embedding

The normal bundle of a neat embedding is Tau Ceti's, with no boundarylessness assumption: a neat
embedding is a `Manifold.IsSmoothEmbedding`, hence a `TauCeti.SmoothEmbedding` through
`TauCeti.SmoothEmbedding.ofIsSmoothEmbedding`; its normal space
`TauCeti.SmoothEmbedding.NormalSpace f x` is the quotient of `T_{f x} W` by the image of `df_x`,
and these spaces form a vector bundle `ν_f` over `S` (`TauCeti.SmoothEmbedding.normalSpaceFiberBundle`,
`TauCeti.SmoothEmbedding.normalSpaceVectorBundle`), smooth for every model with corners
(`TauCeti.SmoothEmbedding.normalSpaceContMDiffVectorBundle`). This section does not construct it
again. For a collared neat embedding `f` of compact `S`, prove the boundary comparisons:

- `ν_f` is the restriction to `S` of the normal bundle of the cylindrical extension `f̂` (1.3);
- at a boundary point `x`, the inclusion `T(∂W) → TW` induces an isomorphism from the normal
  space of `∂f` at `x` (in `∂W`) to the normal space of `f` at `x`; over the collar, `ν_f` is
  the pullback of `ν_{∂f}` along the collar projection;
- a diffeomorphism of `W` preserving `f(S)`, or an isotopy of collared neat embeddings,
  induces the evident bundle maps, functorially.

*Needs:* §1.3; Tau Ceti `TauCeti.SmoothEmbedding.ofIsSmoothEmbedding`,
`TauCeti.SmoothEmbedding.NormalSpace`, `TauCeti.SmoothEmbedding.normalSpaceFiberBundle`,
`TauCeti.SmoothEmbedding.normalSpaceVectorBundle`,
`TauCeti.SmoothEmbedding.normalSpaceContMDiffVectorBundle`; GeometricTopology 1.3.

### 2.2 Neat tubular neighbourhoods

A **neat tube** of a collared neat embedding `f : S → W` of compact `S` is a smooth embedding
`τ` of the total space of `ν_f` onto an open neighbourhood of `f(S)` in `W`, sending the zero
section to `f`, carrying the restriction of `ν_f` to `∂S` into `∂W`, and over the collar of `S`
equal to the product of a tube of `∂f` in `∂W` with the collar coordinate.

- **Existence.** Apply Tau Ceti's tubular neighbourhood theorem
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` (or its Riemannian form
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_riemannian_subset`) to `f̂` in `Ŵ`
  with a metric that is a product on the ends, take the tube of the end `∂f × (−1, 0]` to be
  the product of a tube of `∂f` with the end coordinate (a product metric makes the normal
  exponential a product there), and restrict to `W` (Hirsch, *Differential Topology*, Chapter 4,
  Theorem 6.3, for neat submanifolds). The resulting data satisfy
  `TauCeti.IsTubularNeighborhood` on the interior.
- **Relative uniqueness.** Prove the relative form of GeometricTopology 1.5's uniqueness: two
  tubes of an embedding between boundaryless manifolds that agree on a neighbourhood of a
  closed set `C` are isotopic through tubes by an isotopy fixed near `C`, realized by a
  diffeotopy fixing `f(S)` and the identity near the image of `C` (the linearization of the
  fibre derivative and the radial shrinking in the proof of Hirsch, *Differential Topology*,
  Chapter 4, Theorem 5.3, are the identity where the tubes agree).
- **Uniqueness.** Two neat tubes of `f` are isotopic through neat tubes by an isotopy fixed on
  the zero section, realized by a diffeotopy of `W` fixing `f(S)`, preserving `∂W` and equal
  to the identity outside a compact neighbourhood of `f(S)`: first make the boundary tubes in
  `∂W` agree by GeometricTopology 1.5's diffeotopy of `∂W`, spread as a product over the collar
  of `W`, then apply the relative form to the cylindrical extensions with `C` the ends (Hirsch,
  *Differential Topology*, Chapter 4, Theorem 6.5).
- **Disc bundles.** For a metric on `ν_f`, the image of the closed unit disc bundle is a
  compact codimension-zero submanifold of `W`, with corners along the sphere bundle over `∂S`
  when `∂S` is nonempty; the closure of its complement is the exterior of `f`. For closed `S`
  in the interior of a compact `W`, the exterior is a compact manifold with boundary the sphere
  bundle, GeometricTopology 1.5's sphere-bundle statement.

*Needs:* §§1.3, 2.1; Tau Ceti `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`,
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_riemannian_subset`,
`TauCeti.IsTubularNeighborhood`; GeometricTopology 1.5 (uniqueness by a diffeotopy, sphere and
disc bundles).

### 2.3 Normal orientations

Sections 2.3 and 2.4 hold for every oriented codimension-two neat submanifold: `f : S → W` is a
collared neat embedding of a compact manifold `S` over `𝓡∂ (k + 1)` into an oriented manifold `W`
over `𝓡∂ (k + 3)` (Convention 3 with `n = k + 2`), so that `ν_f` has rank two. Surfaces in
four-manifolds are the case `k = 1`. Convention 6 applies verbatim with `T_xS` in place of
`T_xΣ`: from a local orientation of `S` at `x` it defines an orientation of `N_x`, and reversing
the local orientation of `S` reverses that of `N_x`.

- `ν_f` is orientable exactly when `S` is (for `W` oriented); an orientation of `S` determines
  one of `ν_f`, and through `TauCeti.Manifold.Orientation.toVectorBundleOrientation` of `TW`
  and of `TS` the normal orientation is the quotient orientation of `TW|_S / TS`.
- At a boundary point, the normal orientation of `f` agrees under 2.1's isomorphism with the
  normal orientation of the oriented submanifold `∂f` of the oriented `∂W` (both boundaries
  oriented outward normal first), because the outward normal is common to both and comes first
  in both boundary orientations.
- Reversing the orientation of `S` or of `W` reverses the normal orientation; reversing both
  keeps it.

**Checks.**
- *Product.* For `S × {0}` in `S × ℝ²` with the product orientation, the normal orientation is
  the standard orientation of `ℝ²`, and the coordinate framing `(e₁, e₂)` is positive.

*Needs:* §§2.1–2.2; Tau Ceti `TauCeti.Manifold.Orientation`,
`TauCeti.Manifold.Orientation.toVectorBundleOrientation`, `TauCeti.boundaryOrientation`.

### 2.4 Framings

Let `f : S → W` be as in 2.3: an oriented codimension-two collared neat submanifold of an
oriented manifold, `S` compact. A **framing** of `f` is an ordered pair `(s₁, s₂)` of smooth
sections of `ν_f` forming a basis of every fibre, equivalently a smooth bundle isomorphism
`S × ℝ² ≅ ν_f`; it is **positive** when the basis is oriented for the normal orientation of 2.3
(Convention 6). The determinant of the change of frame between two framings is continuous and
nowhere zero, so a framing and its reflection `(s₁, −s₂)` are never homotopic, and on each
component the framings fall into the positive ones and their reflections. Every
statement below about homotopy classes concerns positive framings. Framings are data; a **framed submanifold** is a submanifold with a framing.
For a closed `S` in a boundaryless `W` the suggested carrier is a **framed tube**
`FramedSurface`, stated over arbitrary models: a smooth embedding `S × ℝ² → W` whose restriction
to `S × {0}` is the submanifold; its derivative in the `ℝ²` directions along `S × {0}` is the
framing, and every framing arises from a framed tube, unique up to isotopy of framed tubes (2.2
applied to the trivial bundle). A **boundary framing** is a framing of `ν_f` over `∂S`,
equivalently (2.1) a framing of the normal bundle of `∂f` in `∂W`; for a surface with
`∂W = S³` the first vector gives a framing of each component of the link `∂f` in the sense of
GeometricTopology 4.1, and the second is then determined up to homotopy by the normal
orientation.

- **Classification.** The homotopy classes of positive framings of `ν_f`, if nonempty, form a
  torsor under `[S, SO(2)] = [S, Circle]`, which is `H¹(S; ℤ)` by AlgebraicTopology 8.10 (the
  circle being a `K(ℤ, 1)`, and `S` a finite CW complex through GeometricTopology 11.3's smooth
  triangulations); relative to a fixed boundary framing, homotopy classes of extensions form a
  torsor under `[(S, ∂S), (Circle, 1)] = H¹(S, ∂S; ℤ)`.
- **Existence.** A positive framing exists exactly when the Euler class `e(ν_f) ∈ H²(S; ℤ)`
  vanishes; a boundary framing `φ` extends exactly when the relative Euler class
  `e(ν_f; φ) ∈ H²(S, ∂S; ℤ)` vanishes. Route: a positive framing is a section of the unit circle
  bundle of `ν_f` for a metric, and by obstruction theory on the cells of `S` relative to `∂S`
  (AlgebraicTopology 8.9) the obstructions to a section extending a given one lie in
  `H^{i+1}(S, ∂S; π_i(Circle))`, which vanish for `i ≥ 2` since `Circle` is a `K(ℤ, 1)`; the
  primary obstruction in `H²(S, ∂S; ℤ)` is the (relative) Euler class (CharacteristicClasses 2.2,
  Euler class as the primary obstruction). The relative class is natural under restriction to
  unions of components, and changing `φ` by `δ ∈ H¹(∂S; ℤ)` (rotating both vectors by a map
  `∂S → Circle`) changes it by the image of `δ` under the coboundary
  `H¹(∂S; ℤ) → H²(S, ∂S; ℤ)`, with the sign fixed by Convention 6.
- **Surfaces.** For `k = 1` the absolute criterion is automatic for compact `S` with no closed
  component (`H²(S; ℤ) = 0`); for a closed oriented surface `e(ν_f)` evaluated on `[S]` is the
  normal Euler number of 3.1, and for a connected surface with boundary `e(ν_f; φ)` evaluated on
  `[S, ∂S]` is the relative normal Euler number of 3.2 (CharacteristicClasses 2.3, transverse
  sections represent the Euler class), so a boundary framing extends exactly when the relative
  normal Euler number vanishes on every component.
- **Transport.** A diffeomorphism of `W` carrying `f` to `g` carries framings of `f` to
  framings of `g`, functorially; through isotopy extension (Layer 5.2) an isotopy from `f` to
  `g` transports homotopy classes of framings, independently of the extension.
- **Reversal.** Convention 7 defines the framing of the reversed submanifold; it is positive, and
  reversal is an involution on homotopy classes of positive framings compatible with the
  torsor structures through `−1` on `H¹(S; ℤ)`.

**Checks.**
- *Torus framings.* For `T² × {0} ⊂ T² × ℝ²`, the framings `(x ↦ g(x)e₁, x ↦ g(x)e₂)` with
  `g : T² → Circle ⊂ ℂ` acting on `ℝ² = ℂ` realize every class of `H¹(T²; ℤ) ≅ ℤ²`: for
  `g(e^{iα}, e^{iβ}) = e^{i(aα + bβ)}` the class is `(a, b)`, and `(a, b) ≠ (0, 0)` is not
  homotopic to the product framing.
- *Discs.* A disc has a single homotopy class of positive framings, and extensions of a boundary
  framing of `∂D²` form a torsor under `H¹(D², S¹; ℤ) = 0`, so a boundary framing extends in
  at most one way up to homotopy, and extends exactly when its relative Euler number is `0`.
  Rotating a boundary framing of the flat disc in `D⁴` once (`δ = 1 ∈ H¹(S¹; ℤ)`) changes the
  framing coefficient of the unknot by `1` and the relative Euler number by `1` (3.2), the image of
  `δ` under the coboundary `H¹(S¹; ℤ) ≅ H²(D², S¹; ℤ)`.
- *Sphere.* `S² × {pt} ⊂ S² × S²` has trivial normal bundle and its positive framings form a
  single class, `H¹(S²; ℤ) = 0`; `(e₁, e₂)` and `(e₁, −e₂)` are two non-homotopic framings, only
  the first positive. The diagonal has normal bundle `TS²` and no framing.
- *Higher dimension.* `ℂP^{m−1} ⊂ ℂP^m` (`k = 2m − 3`) has normal bundle `O(1)`, with Euler class
  the generator of `H²(ℂP^{m−1}; ℤ)`, so it has no framing; `S^{k+1} × {0} ⊂ S^{k+1} × ℝ²` has
  positive framings forming a single class for `k ≥ 1`.

*Needs:* §§2.1–2.3; Tau Ceti `TauCeti.SmoothEmbedding`; GeometricTopology §11.3 (smooth
triangulations); AlgebraicTopology §§8.9 (relative obstruction theory) and 8.10 (representability);
CharacteristicClasses §§2.2 (Euler class as the primary obstruction) and 2.3 (transverse sections);
Layers 3.1–3.2 for the surface case; Layer 5.2 for transport along isotopies.

### Examples

The neat tube of the flat disc in `D⁴` as `D² × D²` cut down to the ball; the framed tube of
`Σ × {0}` in `Σ × ℝ²`; the framings of `T² × {0}` indexed by `ℤ²`.

### Dependencies

Layer 1; Tau Ceti's normal bundle and tubular neighbourhood theorem; GeometricTopology 1.5;
AlgebraicTopology 8.9–8.10; CharacteristicClasses 2.2.

## Layer 3: normal Euler numbers, homology classes and Euler characteristics

In Layers 3 and 4 surfaces lie in four-manifolds: `k = 1`, `n = 3`. Layer 5, Sections 6.3–6.4
and 7.1 return to arbitrary dimensions (Convention 3).

### 3.1 The normal Euler number of a closed surface

Let `Σ` be a closed surface (not necessarily orientable), `W` an oriented four-manifold and
`f : Σ → W` a smooth embedding into the interior. A smooth section `s` of `ν_f` is
*transverse* when it is transverse to the zero section; at a zero `x` its intrinsic derivative
`ds_x : T_xΣ → N_x` is then an isomorphism. The **sign** of `x` is the sign of the determinant
of `ds_x` for a local orientation of `T_xΣ` and the induced orientation of `N_x`
(Convention 6); changing the local orientation changes both and keeps the sign. The **normal
Euler number** `e(f)`, an integer depending on `f` and the orientation of `W`, is the sum of the
signs of the zeros of a transverse section. Its definition needs the existence of a transverse
section, the first statement below.

- **Well defined.** Transverse sections exist (TangentialBordism 2.1's transversality theorem,
  or CharacteristicClasses 2.3); the zero set is finite; for two transverse sections a generic
  homotopy between them has a compact one-dimensional zero set whose boundary points carry
  opposite signs at the two ends, so the counts agree.
- **Comparison with the Euler class.** When `Σ` is oriented, with fundamental class
  `[Σ] = TauCeti.HomologicalOrientation.fundamentalClass`, the normal Euler number is
  `⟨e(ν_f), [Σ]⟩`, the evaluation (`TauCeti.HomologicalOrientation.evalFundamentalClass`) of
  the Euler class `TauCeti.eulerClass` of the Thom class of `ν_f` normalized by the normal
  orientation; this is CharacteristicClasses 2.3's identification of the zeros of a transverse
  section with the Euler class.
- **Naturality.** `e` is invariant under orientation-preserving diffeomorphisms of `W` and
  changes sign with the orientation of `W`; it is invariant under smooth isotopy (via isotopy
  extension and naturality), and additive over disjoint unions.
- **Framed surfaces.** A surface with a framing, in particular the core of a framed tube, has
  `e = 0`: the first framing vector is a nowhere-zero
  section (Tau Ceti's `TauCeti.eulerClass_eq_zero_of_forall_ne_zero` in the oriented case).
  Conversely, for oriented `Σ`, `e = 0` on every component implies that the normal bundle is
  trivial (2.4).
- **Parity.** `e(f)` is congruent modulo `2` to the mod-`2` self-intersection of the class of
  `Σ` in `H₂(W; ℤ/2)` when `W` is compact (3.3 with `ℤ/2` coefficients, where no orientation
  is needed).

**Checks.**
- *Diagonal.* For the diagonal `Δ ⊂ S² × S²` with the product orientation, `ν ≅ TS²` and
  `e = χ(S²) = 2`; the height gradient on `S²` has two zeros of index `+1`.
- *Antidiagonal.* The graph of the antipodal map has `e = −2`: its class is `A − B` in the
  basis `A = [S² × pt]`, `B = [pt × S²]` with `A² = B² = 0`, `A·B = 1`, and
  `(A − B)² = −2`. Counting zeros without signs would give `+2`, so the signs are not cosmetic.
- *Product slices.* `S² × {pt}` in `S² × S²` and `T² × {0}` in `T² × ℝ²` have `e = 0`.
- *Complex curves.* A line in `ℂP²` has `e = 1` and a smooth conic `e = 4`, the squares of
  their degrees.
- *Non-orientable surfaces.* A smoothly embedded `ℝP²` in `S⁴` has `e ≡ 0 (mod 2)`, since
  `H₂(S⁴; ℤ/2) = 0`; Massey's theorem (*Proof of a conjecture of Whitney*) gives `e = ±2` for
  `ℝP²` (Massey, *Proof of a conjecture of Whitney*, §2, Theorem, with `χ = 1`), the two
  standard embeddings, mirror images of each other, having opposite signs. The
  definition through `⟨e(ν), [Σ]⟩` is unavailable for these, which is why the count is the
  definition.

*Needs:* §§2.1–2.3; Tau Ceti `TauCeti.eulerClass`, `TauCeti.IsThomClass`,
`TauCeti.eulerClass_eq_zero_of_forall_ne_zero`, `TauCeti.HomologicalOrientation`,
`TauCeti.HomologicalOrientation.fundamentalClass`,
`TauCeti.HomologicalOrientation.evalFundamentalClass`; CharacteristicClasses 2.1–2.3;
TangentialBordism 2.1 (transversality); Layer 5.2 for isotopy invariance.

### 3.2 Relative normal Euler numbers

Let `f : Σ → W` be a collared neat surface with `∂Σ` nonempty, `W` oriented, and `φ` a
nowhere-zero section of `ν_f` over `∂Σ`, extended to the collar as the pullback (2.1). The
**relative normal Euler number** `e(f; φ)` is the signed count of zeros of a transverse section
of `ν_f` equal to `φ` on the collar; it is defined for each component of `Σ`, and `e(f; φ)` is
their sum.

- **Well defined.** As in 3.1, with homotopies fixed on the collar. `e(f; φ)` depends only on
  the homotopy class of `φ` among nowhere-zero sections over `∂Σ`; changing `φ` on one
  boundary circle by a map of degree `d` to `Circle` (rotating it `d` times in the oriented
  normal plane, the boundary circle oriented as the boundary of `Σ`) changes `e` by `d`: on a
  disc with trivial normal bundle `D² × ℂ`, the boundary section `z ↦ z^d` (for `d ≥ 0`) or
  `z ↦ z̄^{−d}` (for `d < 0`) extends over the disc by the same formula, with one zero of index
  `d`, which a perturbation splits into `|d|` transverse zeros of sign `sign d`. `e(f; φ) = 0` on each component exactly when `φ` extends
  to a nowhere-zero section over `Σ` (CharacteristicClasses 2.2, relative form).
- **Linking formula in the four-ball.** For an oriented neat surface `f : Σ → D⁴` bounded by
  the oriented link `L ⊂ S³` and a boundary section `φ` giving the framing `φ` of `L`,
  `e(f; φ) = lk(L, L^φ)` (Convention 9). Route: the push-off `f'` of `f` along a transverse
  section extending `φ` (Layer 4.1) meets `f` exactly at the zeros, with the sign of each zero
  as intersection sign (Convention 8); and for oriented neat surfaces `F`, `G` in `D⁴` with
  disjoint boundaries meeting transversally, `F · G = lk(∂F, ∂G)` (3.3).
- **Seifert framing.** Consequently, for a connected neat oriented surface in `D⁴` bounded by a
  knot `K`, the boundary framings that extend over the surface are exactly those in the class
  of the Seifert framing of `K` (GeometricTopology 4.1), and for a connected surface bounded
  by a link `L` they are the framings with `Σᵢ nᵢ = −Σ_{i≠j} lk(Lᵢ, Lⱼ)`.

**Checks.**
- *Flat disc.* The flat disc bounded by the unknot `U` has `e(f; φ₀) = 0` for the Seifert
  framing `φ₀`, consistent with `lk(U, U^{φ₀}) = 0`; for the framing with coefficient `n`,
  `e = n`, and in particular the `±1` framings do not extend over the disc.
- *Hopf link.* The pushed-in Seifert annulus `F` of the positive Hopf link `L` has
  `e(F; φ₀ ⊔ φ₀) = lk(L, L^{φ₀}) = 0 + 0 + 2·1 = 2` for the Seifert framings `φ₀`, so they do
  not extend over `F`; the framings that extend have `n₁ + n₂ = −2`, among them the annulus's
  own surface framing `n₁ = n₂ = −1`.
- *Additivity check.* Capping the flat disc by the flat disc in the complementary ball of
  `S⁴ = D⁴ ∪ D⁴` gives an unknotted sphere with `e = 0 + 0 = 0`.

*Needs:* §§2.1–2.3, 3.1; Layer 4.1 (push-offs), Layer 3.3 (intersections and linking numbers);
CharacteristicClasses 2.2; GeometricTopology 4.1 (framings and linking numbers of links in
`S³`).

### 3.3 Homology classes, intersection numbers and self-intersection

For a closed oriented surface `f : Σ → W`, its **homology class** is
`[Σ] = f_*[Σ] ∈ H₂(W; ℤ)`, `TauCeti.HomologicalOrientation.mapFundamentalClass`. For a compact
oriented neat surface its **relative class** is the image of the relative fundamental class
`[Σ, ∂Σ]` (AlgebraicTopology 6.3) in `H₂(W, ∂W; ℤ)`. Relative homology is Tau Ceti's native
relative singular homology of pairs, `TopPair.singularHomology` (functorial as
`TopPair.singularHomologyFunctor`), with the connecting map `TopPair.singularHomologyδ` to the
homology of the subspace, as consumed in AlgebraicTopology 2.1 and 2.4. A surface is **null-homologous** when its
class is zero. The mod-`2` classes are defined for every surface, orientable or not, from the
mod-`2` fundamental class.

- **Algebraic intersection number.** For closed oriented surfaces `Σ₁`, `Σ₂` in oriented `W`
  meeting transversally, `Σ₁ · Σ₂` is the sum of the signs of Convention 8. It is symmetric,
  bilinear under disjoint union, and depends only on `[Σ₁]` and `[Σ₂]`: it equals
  `⟨u₁, [Σ₂]⟩` for `u₁ ∈ H²(W; ℤ)` the embedding Gysin image `i_!(1)` of CharacteristicClasses
  2.4 (the Thom class of the normal bundle extended by zero through the tube), which depends
  only on `[Σ₁]` because its Poincaré–Lefschetz dual is the image of `[Σ₁]`
  (AlgebraicTopology 6.4). The same holds for a neat compact oriented `Σ₁` and a closed
  `Σ₂` in the interior, with `[Σ₁]` its relative class.
- **The intersection pairing of `W`.** For compact oriented `W`, possibly with boundary, set
  `Q_W(a, b) = ⟨D⁻¹(j a), b⟩` for `a, b ∈ H₂(W; ℤ)`, with `j : H₂(W) → H₂(W, ∂W)` and
  `D : H²(W) ≅ H₂(W, ∂W)` the Lefschetz duality isomorphism (cap with `[W, ∂W]`,
  AlgebraicTopology 6.4). `Q_W` is symmetric, `Σ₁ · Σ₂ = Q_W([Σ₁], [Σ₂])`, and for closed
  connected `W` it is the intersection form of FourManifolds (Conventions) evaluated on
  representatives of the torsion quotient.
- **Self-intersection.** For a closed oriented surface in compact oriented `W`,
  `e(f) = Q_W([Σ], [Σ])`: a push-off along a transverse section (Layer 4.1) is isotopic to `f`
  and meets it exactly at the zeros, with the zero signs as intersection signs; this is also
  CharacteristicClasses 2.4's self-intersection formula `i^* i_!(1) = e(ν)` evaluated on
  `[Σ]`.
- **Null-homologous surfaces.** If a closed oriented `Σ` is null-homologous in an oriented
  boundaryless `W`, compact or not, then `e(f) = 0` on every component and the normal bundle is
  trivial, so `f` is the core of a framed tube
  (`exists_framedSurface_core_eq_of_mapFundamentalClass_eq_zero`). For components `Σᵢ` with
  classes `aᵢ`, `Σ aᵢ = 0` and disjointness give `aᵢ · aᵢ = −Σ_{j≠i} aᵢ · aⱼ = 0`; for
  non-compact `W` apply the compact case to a compact codimension-zero submanifold
  containing `Σ`, its push-off and a singular chain bounding `[Σ]` (TangentialBordism 2.1's
  compact neighbourhoods).
- **Linking numbers as intersections.** For oriented neat surfaces `F`, `G` in `D⁴` with
  disjoint boundaries, transverse to each other, `F · G = lk(∂F, ∂G)` (Rolfsen, *Knots and
  Links*, Chapter 5, §D, linking numbers). Route: `F · G` depends only on `∂F` and `∂G`,
  since replacing `F` by `F'` with the same boundary changes it by the intersection of `G`
  with the closed surface `F ∪ −F'` (after a collar adjustment), which is null-homologous because
  `H₂(D⁴) = 0`; then compute with staggered pushed-in Seifert surfaces (GeometricTopology 4.3):
  `F` the Seifert surface `V` of `∂F` placed at radius `ρ` together with `∂F × [ρ, 1]`, and `G`
  equal to `∂G × [r, 1]` with `r < ρ` capped by a Seifert surface of `∂G` at radius `r`. The
  only intersections are those of `V` with `∂G` at radius `ρ`, whose signed count is the
  homological linking number of GeometricTopology 4.1.
- **Boundary of the relative class.** The connecting map `H₂(W, ∂W) → H₁(∂W)` sends the
  relative class of a neat oriented surface to the class of its boundary link.

**Checks.**
- *Hopf discs.* The flat discs `{z₂ = 0}` and `{z₁ = 0}` in the unit ball of `ℂ²` meet once,
  at the origin, with sign `+1` (complex lines meet positively), and their boundaries form the
  positive Hopf link of linking number `+1`; with `S³` oriented as the boundary of `D⁴` outward
  normal first the two sides agree, while the opposite boundary convention would give `−1`.
- *Pairs of parallel tori.* In `T² × D²`, `[T² × {p}]` generates `H₂ ≅ ℤ` and
  `T² × {p} ⊔ −(T² × {q})` is null-homologous; `Q_{T² × D²} = 0`, consistent with `e = 0`.
- *`ℂP²`.* The line generates `H₂(ℂP²) = ℤ` with `Q = [1]`, so a surface of degree `d` has
  `e = d²`; the null-homologous surfaces of `ℂP²` are those of degree `0`.

*Needs:* §3.1; Tau Ceti `TauCeti.HomologicalOrientation.mapFundamentalClass`,
`TopPair.singularHomology`, `TopPair.singularHomologyFunctor`, `TopPair.singularHomologyδ`;
AlgebraicTopology §§2.1, 2.4 (relative singular homology), 6.3 (relative fundamental classes), 6.4 (Poincaré–Lefschetz duality);
CharacteristicClasses §2.4 (embedding Gysin maps, self-intersection formula); FourManifolds
(Conventions: the intersection form of closed four-manifolds); GeometricTopology §§4.1, 4.3
(linking numbers, Seifert surfaces); TangentialBordism §2.1 (compact neighbourhoods); Layer 4.1.

### 3.4 Euler characteristic bookkeeping

The Euler characteristic `χ(Σ)` is that of Convention 11.

- **Surfaces.** For compact `Σ`, `χ(Σ)` is finite and agrees with `2 − 2g − b` for connected
  orientable `Σ` of genus `g` with `b` boundary circles and `2 − k − b` for the non-orientable
  surface with `k` crosscaps (GeometricTopology 1.7); circles have `χ = 0`.
- **Gluing along circles.** If `Σ = Σ₁ ∪_C Σ₂` is glued along a union `C` of boundary circles
  (GeometricTopology 1.3), then `χ(Σ) = χ(Σ₁) + χ(Σ₂)`, by the rank form of Mayer–Vietoris
  (`TauCeti.finsum_finrank_singularHomology_mayerVietoris`) on collar neighbourhoods.
- **Parallel copies.** `m` parallel copies of `Σ` have `χ = mχ(Σ)`; reversing orientations
  does not change `χ`.
- **Genus of glued surfaces.** For connected oriented surfaces glued along `c ≥ 1` circles into
  a connected surface, `g = g₁ + g₂ + c − 1` when `Σ₁` and `Σ₂` are connected, from the two
  formulas above.
- **Link cobordisms.** For a link cobordism with `b₀` and `b₁` boundary circles at the two ends,
  `χ(Σ) = Σ_components (2 − 2gᵢ) − b₀ − b₁`, and the genus of a connected cobordism between
  knots is Tau Ceti's `TauCeti.KnotCobordism.genus` of the extended surface (Layer 6.2).

**Checks.**
- *Pair of pants.* The saddle cobordism from an unknot to a two-component unlink is a pair of
  pants, `χ = −1`; it and its reverse glued along the two-component unlink give a connected
  surface with two boundary circles and `χ = −2`, of genus `1 = 0 + 0 + 2 − 1`, the
  once-holed-twice torus; the formula `g = g₁ + g₂` would give `0`.
- *Tori.* `j` pairs of oppositely oriented parallel copies of a torus have `χ = 0` and are
  null-homologous; of a sphere, `χ = 4j`.

*Needs:* GeometricTopology 1.3 (gluing), 1.7 (classification and genus); Tau Ceti
`TauCeti.finsum_finrank_singularHomology_mayerVietoris`, `TauCeti.KnotCobordism`.

### Examples

The diagonal and antidiagonal of `S² × S²` (`e = ±2`); lines and conics in `ℂP²`; `ℝP²` in
`S⁴`; the flat Hopf discs in `D⁴`; pairs of oppositely oriented parallel tori in `T² × D²`.

### Dependencies

Layers 1–2; CharacteristicClasses 2.1–2.4; AlgebraicTopology 6.3–6.4, 8.9–8.10; FourManifolds
(Conventions); GeometricTopology 1.7, 4.1, 4.3; TangentialBordism 2.1. Isotopy invariance uses
Layer 5.2; the linking formula uses Layer 4.1 and the gluing statements Layer 6.3.

## Layer 4: push-offs and parallel copies

### 4.1 Push-offs along sections

Let `f` be a collared neat surface with a neat tube `τ` (2.2) and a metric on `ν_f`. For a
smooth section `s` of `ν_f` with `|s| < 1`, the **push-off** is `f_s = τ ∘ s : Σ → W`.

- `f_s` is a collared neat embedding; it is disjoint from `f` exactly when `s` is nowhere zero,
  and meets it transversally when `s` is transverse to the zero section, at the zeros of `s`
  with the zero signs as intersection signs (for oriented `Σ`, with `f_s` carrying the
  orientation of `f`).
- `t ↦ f_{ts}` is an isotopy from `f` to `f_s`, fixed on `∂Σ` when `s` vanishes there; a
  homotopy of nowhere-zero sections gives an isotopy of push-offs through embeddings disjoint
  from `f`; changing the tube by 2.2's uniqueness changes the push-off by an ambient isotopy
  fixing `f(Σ)`.
- On the boundary, the push-off of a neat surface along `s` restricts to the push-off of the
  link `∂f` along `s|∂Σ`, so for `∂W = S³` the boundary of a push-off along a section
  extending a framing `φ` is `L^φ` (GeometricTopology 4.1).

*Needs:* §§2.1–2.3, 3.1; GeometricTopology §4.1.

### 4.2 Parallel copies and oppositely oriented pairs

Let `F` be a framed surface, presented by a framed tube (closed case) or by a neat tube and a
framing `(s₁, s₂)` (neat case). For `p = (p₁, p₂)` in the open unit disc, the **parallel copy**
at `p` is the push-off along `p₁ s₁ + p₂ s₂`, `x ↦ F.tube (x, p)` in the closed case; it
carries the framing `(s₁, s₂)` transported along the fibres. For distinct points
`p₁, …, p_m` and signs `ε₁, …, ε_m ∈ {±1}`, the **signed parallel copies** are the surface
`⊔ᵢ εᵢ F_{pᵢ}` with the `i`-th copy oriented as `Σ` when `εᵢ = +1` and reversed, with the
framing of Convention 7, when `εᵢ = −1`.

- **Disjointness.** Parallel copies at distinct points are disjoint, by injectivity of the tube.
- **Independence of the points.** The isotopy class of the signed parallel copies, as a
  framed surface, does not depend on the choice of distinct points: the ordered configuration
  space of `m` distinct points in the open disc is path connected, and a path of
  configurations gives an isotopy of parallel copies. Reordering the copies together with
  their signs gives the same surface.
- **Dependence on the framing.** Homotopic framings give isotopic signed parallel copies; the
  isotopy class depends on the framing only through its homotopy class.
- **Homology and Euler numbers.** For closed oriented `Σ`, every parallel copy has the class of
  the core (`TauCeti.HomologicalOrientation.mapFundamentalClass_eq_of_homotopic` applied to the
  straight-line homotopy `t ↦ F.tube (·, t p)`), so `[⊔ εᵢ F_{pᵢ}] = (Σᵢ εᵢ) [Σ]`; each
  copy has `e = e(Σ) = 0` (it is framed), and copies at distinct points have intersection number
  `0` with each other; so the union has `e = 0`. For neat `Σ` with boundary, the boundary of
  the signed parallel copies is the corresponding signed cable of parallel push-offs of the
  link `∂f` along the boundary framing.
- **Oppositely oriented pairs.** `j` pairs `F_{pᵢ} ⊔ −F_{qᵢ}` form a null-homologous framed
  surface of Euler characteristic `2jχ(Σ)` (3.3, 3.4); for `Σ = T²` it lies in
  a null-homologous framed surface with `χ = 0` and `e = 0`.

**Checks.**
- *Sign bookkeeping.* Two copies with the same sign have class `2[Σ]` and, for `S² × {pt}` in
  `S² × S²`, are disjoint spheres in the class `2A`; with opposite signs the class is `0`.
- *Reversal framing.* For `T² × {0} ⊂ T² × ℝ²` the reversed copy at `q` with framing
  `(e₁, −e₂)` is positive for the reversed orientation; with `(e₁, e₂)` kept it would be a
  negative framing of `−T²`.

*Needs:* §§2.4, 3.3–3.4, 4.1; Mathlib's path-connectedness of the complement of finitely many
points in the plane (`Set.Countable.isPathConnected_compl_of_one_lt_rank`), by induction on
the number of points for configuration spaces.

### 4.3 Product framings and framed tubes

For a closed surface `Σ`, the **product framing** of `Σ × {0}` in `Σ × ℝ²` is the coordinate
framing (the framed tube `TauCeti.SmoothEmbedding.id` of `Σ × ℝ²`), and its parallel copies are the slices `Σ × {p}`. The same
holds in `Σ × D²` (Layer 1.1's disc products), and in particular for the core torus
`T² × {0}` of `T² × D²`.

- **Framed embeddings.** For closed `Σ`, a smooth embedding `ι : Σ × D² → W` into the interior
  determines a framed surface `ι|_{Σ × {0}}` with framing `dι(e₁), dι(e₂)`, and its parallel
  copies are `ι(Σ × {p})`. Conversely every framed closed surface arises this way, and two
  framed embeddings with the same framed core are isotopic rel the core (2.2's uniqueness for
  the trivial bundle). For neat `Σ` with boundary, framings stay bundle data (2.4).
- **Framed isotopy classes.** Isotopy classes of framed embeddings of `Σ × D²` correspond
  bijectively to isotopy classes of pairs (surface, homotopy class of framing), under the
  isotopy transport of 2.4.
- **Changing the product framing.** The diffeomorphism `(x, z) ↦ (x, g(x) z)` of `Σ × D²` for
  `g : Σ → Circle` fixes `Σ × {0}` and carries the product framing to the framing of class
  `[g] ∈ H¹(Σ; ℤ)` relative to it; every homotopy class of framings of `Σ × {0}` arises so.
- **Torus caps.** For `T² × D²` and an embedding `ι : T² × D² → W` (the caps of
  four-dimensional torus surgery, the FourDimensionalTorusSurgery roadmap), the core torus
  `ι(T² × {0})` with the framing of `ι` is a framed torus with `e = 0`, its `j` pairs of oppositely
  oriented parallel copies are `ι(T² × {pᵢ}) ⊔ −ι(T² × {qᵢ})`, null-homologous in `W` with `χ = 0`.
  Changing `ι` by the diffeomorphism above with `g` of class `(a, b)` changes the framing by
  `(a, b)`.

**Checks.**
- *Slices.* In `T² × D²` the parallel copies of the core for the product framing at `p` and `q`
  are `T² × {p}` and `T² × {q}`, and the straight path from `p` to `q` in `D²` is an isotopy
  between them.
- *Twisted parallels.* For `g(e^{iα}, e^{iβ}) = e^{iα}`, the parallel copy at `p ≠ 0` for the
  twisted framing is `{(x, g(x)p)}`, whose projection to `D²` is the circle of radius `|p|`;
  so it is not a slice, although it is a parallel copy for a framing of the same core.

*Needs:* §§2.2, 2.4, 4.2; Layer 1.1 (the `𝓡∂ 4` structure on products).

### Examples

Push-offs of the flat disc in `D⁴` along the `n`-framing, meeting it in `|n|` points; the
slices `T² × {p}` as parallel copies of the core torus; signed parallel copies of
`S² × {pt}` in `S² × S²`.

### Dependencies

Layers 2–3; GeometricTopology 4.1; Layer 5.2 for the transport of framings along isotopies.

## Layer 5: isotopy

### 5.1 Isotopy and ambient isotopy rel boundary

Sections 5.1 and 5.2 are dimension-free: `f, g : S → W` are neat embeddings of a compact manifold
`S` over `𝓡∂ (k + 1)` into `W` over `𝓡∂ (n + 1)`, for any `k ≤ n`, with `f = g` on a neighbourhood
of `∂S`; neat surfaces in four-manifolds are the instance `k = 1`, `n = 3`.

- A **neat isotopy rel boundary** `NeatIsotopy k n f g` is a Tau Ceti `TauCeti.SmoothIsotopy`
  from `f` to `g` all of whose slices are neat and which is constant on a neighbourhood of
  `∂S`.
- An **ambient isotopy rel boundary** is a `TauCeti.Diffeotopy (𝓡∂ (n + 1)) ∞ W` that is the
  identity on a neighbourhood of `∂W` and whose final diffeomorphism (`TauCeti.Diffeotopy.final`)
  carries `f` to `g`.
- A **boundary-moving neat isotopy** is a smooth isotopy through neat embeddings, collared for
  a fixed collar of `W` at every time, whose restriction to `∂S` is then a smooth isotopy of
  closed submanifolds of `∂W` (of links, for surfaces in four-manifolds).
- **Unparametrized submanifolds.** Two oriented neat submanifolds are *equivalent rel boundary*
  when an ambient isotopy rel boundary carries the image of one onto the image of the other
  preserving orientations; equivalently, when `g` is ambient isotopic rel boundary to `f ∘ ψ` for
  an orientation-preserving diffeomorphism `ψ` of `S` that is the identity near `∂S`.

Prove that each relation is an equivalence relation (by `TauCeti.SmoothIsotopy` and
`TauCeti.Diffeotopy` composition and reversal), and that ambient isotopy rel boundary implies
neat isotopy rel boundary (`TauCeti.Diffeotopy.smoothIsotopy`).

*Needs:* Layer 1; Tau Ceti `TauCeti.SmoothIsotopy`, `TauCeti.Diffeotopy`,
`TauCeti.Diffeotopy.final`, `TauCeti.Diffeotopy.smoothIsotopy`.

### 5.2 Isotopy extension

- **Rel boundary.** A neat isotopy rel boundary of a compact neat submanifold, in any dimension
  and codimension, is the restriction of an ambient isotopy rel boundary
  (`NeatIsotopy.exists_diffeotopy`): for compact `S`, neat isotopy rel boundary and ambient
  isotopy rel boundary are the same relation (the relative form of the isotopy extension theorem,
  Hirsch, *Differential Topology*, Chapter 8, Theorem 1.3). After the time change
  `Real.smoothTransition`, the isotopy is the trace `t ↦ Φ(t, f(·))` of the diffeotopy `Φ`, as in
  Tau Ceti's boundaryless form. Route: the
  moving part of the isotopy is a compact subset of the interior of `S` mapped into the
  interior of `W`; apply Tau Ceti's `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq` on the
  boundaryless interiors (AlgebraicTopology 6.3's recharted interior) with GeometricTopology
  3.3's relative isotopy extension, so that the diffeotopy is the identity where the family is
  constant, in particular near `f(∂S)`; it is compactly supported in the interior of `W` and
  extends by the identity.
- **Moving boundary.** A boundary-moving neat isotopy of a compact neat submanifold is the
  restriction of a diffeotopy of `W` which on `∂W` extends the isotopy of `∂f` (Tau Ceti's
  isotopy extension for the compact boundaryless submanifold `∂f` of `∂W`, through
  `TauCeti.smoothAmbientIsotopic_iff_smoothIsotopic`) and is a product on the collar of `W`.
  Route: extend on `∂W`, spread over the collar by a cutoff in the collar coordinate, and
  apply the rel-boundary form to the corrected isotopy.
- **Tubes and framings follow.** The diffeotopy can be chosen to carry a given neat tube of `f`
  to a neat tube of `g`, so isotopies transport framings (2.4, in codimension two) and, for
  surfaces, push-offs (4.1).

**Checks.**
- *Boundary must be fixed.* Rotating `D⁴` about the plane `{x₀ = x₁ = 0}` moves the flat disc
  `{x₂ = x₃ = 0}` to itself as a set while rotating its boundary circle; the rotation is a
  diffeotopy of `D⁴` that is not the identity near `S³`, so it witnesses a boundary-moving
  ambient isotopy, not one rel boundary.
- *Compactness.* The translation `x ↦ x + t e₃` of the plane `ℝ² × {0}` in `ℝ⁴` is an isotopy
  of a non-compact surface that no compactly supported diffeotopy realizes, since points of the
  plane outside every compact set move; this is why `S` is compact.

*Needs:* §5.1; Tau Ceti `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`,
`TauCeti.SmoothIsotopy.exists_diffeotopy_final_apply_eq`,
`TauCeti.smoothAmbientIsotopic_iff_smoothIsotopic`; GeometricTopology 1.1 (collars), 3.3
(relative isotopy extension); AlgebraicTopology 6.3 (recharted interior); Layer 2.2.

### 5.3 Invariance

Prove that the following are invariants of neat isotopy rel boundary of compact oriented
surfaces, with the boundary framing fixed where it enters: the homology and relative homology
classes (3.3), the normal Euler number and the relative normal Euler number (3.1–3.2), the
Euler characteristic and the number of components, and, for a link cobordism between knots,
the genus. The orientation of `Σ` is carried along. For unparametrized surfaces the same
invariants are defined, since they do not depend on the parametrization.

**Checks.**
- *Not complete.* The unknotted sphere in `S⁴` and Artin's spun trefoil are both
  null-homologous spheres with `e = 0`, and are not isotopic: their complements have
  fundamental groups `ℤ` and the trefoil group. The invariants of this section do not
  classify surfaces.

*Needs:* §§5.1–5.2; Layer 3.

### 5.4 Intersection numbers of neat surfaces with disjoint boundaries

Like the invariants of 5.3, this section is about surfaces in four-manifolds (`k = 1`, `n = 3` in
Convention 3). Let `W` be a compact oriented four-manifold with boundary and `F`, `G` compact
oriented neat surfaces in `W` whose boundary links `∂F` and `∂G` in `∂W` are disjoint. When `F`
and `G` meet transversally, they meet in finitely many points, all in the interior of `W`, and
`F · G` is the sum of the signs of these points (Convention 8). This extends the algebraic
intersection number of 3.3, which pairs two closed surfaces or a neat surface with a closed one.
Prove:

- **Invariance.** `F · G = G · F`, and `F · G` depends only on the class of `F` in
  `H₂(W, ∂F; ℤ)`, the image of its relative fundamental class `[F, ∂F]` (AlgebraicTopology 6.3)
  under the embedding, and on the class of `G` in `H₂(W, ∂G; ℤ)`, defined in the same way. Route:
  isotopies fixed on the boundary and supported near it, which create no intersection point, make
  `F` and `G` collared (1.3). As in 3.3, `F · G` is the value on the class of `G` of the Thom class
  of `ν_F` carried by a neat tube of `F` (2.2; CharacteristicClasses 2.4), a class of
  `H²(W, W ∖ F)` that restricts to `H²(W, ∂W ∖ int N)` for a closed tubular neighbourhood `N` of
  `∂F` in `∂W` that contains the boundary of the tube and misses `∂G`. As in the representability
  route of 6.1 below, Lefschetz duality for the decomposition `∂W = N ∪ (∂W ∖ int N)`
  (AlgebraicTopology 6.4) sends this class to the image of the class of `F` in `H₂(W, N)`, and the
  class of `G` maps to `H₂(W, ∂W ∖ int N)`. The signs are symmetric point by point (Convention 8).
- **Moving the boundary.** If `F_t`, `t ∈ [0, 1]`, is a boundary-moving neat isotopy (5.1) whose
  boundary links all miss `∂G`, and `F₀` and `F₁` meet `G` transversally, then
  `F₀ · G = F₁ · G`. Route: in the route of 5.2 (moving boundary), take the extension on `∂W` from
  Tau Ceti's isotopy extension fixing a closed set
  (`TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`), applied to the isotopy
  `∂F_t` of the closed curves `∂F` in `∂W` and to a closed neighbourhood `V` of `∂G` in `∂W` that
  misses the compact trace of `∂F_t`. That extension fixes `V` pointwise; spread over the collar it
  stays the identity over `V`, and the rel-boundary correction of 5.2 is compactly supported in
  the interior of `W`. So the isotopy is, after the time change of 5.2, the restriction of a
  diffeotopy `Φ` of `W` that is the identity near `∂G`. Then `F₁ · G = F₀ · Φ₁⁻¹(G)`, the family
  `t ↦ Φ_t⁻¹(G)` is a homotopy of `G` fixed near `∂G`, which keeps its class in `H₂(W, ∂G; ℤ)`,
  and Invariance gives `F₀ · Φ₁⁻¹(G) = F₀ · G`.

**Checks.**
- *Crossing boundaries.* In `D⁴`, let `D` be the flat disc bounded by the unknot `U` and `D′` a
  disc bounded by a push-off `U′` of `U` with `lk(U, U′) = n`. Then `D · D′ = n` (3.3, linking
  numbers as intersections), while `H₂(D⁴, U′; ℤ) ≅ H₁(U′; ℤ)` holds a single class with boundary
  `[U′]`; the relative classes of 3.3 lie in `H₂(D⁴, S³; ℤ) = 0` and do not determine `D · D′`.
  Moving `U′` once across `U` changes the linking number, and so `D · D′`, by `±1`, while at every
  time `H₂(D⁴, U′_t; ℤ)` holds exactly one class with boundary `[U′_t]`, so the classes cannot
  record the jump: the boundary links must stay disjoint along the isotopy.
- *Orientation of products.* In `S³ × [r, 1]`, oriented interval first as the shell of `D⁴`
  (1.1), two discs meeting transversally, bounded by the two components of the positive Hopf
  link in `S³ × {1}`, have intersection number `+1`: capping `S³ × {r}` with the ball of radius
  `r` makes them neat discs in `D⁴`, where 3.3 gives `lk = +1`. The product orientation with `S³`
  first differs by `(−1)³` and would give `−1`.

*Needs:* §§1.1, 1.3, 2.2, 3.3, 5.1 (boundary-moving isotopies) and 5.2 (their extension);
Tau Ceti `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` (isotopy extension
fixing a closed set); CharacteristicClasses 2.4 (Thom classes extended by zero through a tube);
AlgebraicTopology 6.3 (relative fundamental classes) and 6.4 (Lefschetz duality).

### Examples

The rotation of the flat disc; the extension of an isotopy of a pushed-in Seifert surface fixed
on its boundary knot.

### Dependencies

Layers 1–3; Tau Ceti's isotopy extension; GeometricTopology 1.1 and 3.3; AlgebraicTopology 6.3.
Section 5.4 also uses CharacteristicClasses 2.4 and AlgebraicTopology 6.4.

## Layer 6: surfaces with link boundary, gluing and cutting

### 6.1 Surfaces bounded by a link

Let `W` be a compact oriented four-manifold with boundary and `L` an oriented link in `∂W`,
presented as a `TauCeti.SmoothLinkEmbedding (𝓡 3) ((𝓡∂ 4).boundary W) m`. A **surface bounded
by `L`** is a compact oriented collared neat surface `f : Σ → W` together with an
orientation-preserving diffeomorphism of `∂Σ` (outward-first) with `⊔_{i < m} Circle` that
intertwines `∂f` with the components of `L` (Convention 10). Its **class** in the set
`Surf(W; L)` is its equivalence class rel boundary (5.1) of unparametrized surfaces.

- `Surf(W; L)` depends only on the isotopy class of `L`: an ambient isotopy of `∂W` carrying
  `L` to `L'`, spread over a collar, gives a bijection `Surf(W; L) ≅ Surf(W; L')` that depends
  only on the isotopy up to homotopy relative to its ends (5.2, moving boundary).
- Disjoint union of surfaces bounded by `L` and `L'`, for disjoint `L`, `L'`, defines
  `Surf(W; L) × Surf(W; L') → Surf(W; L ⊔ L')`.
- Diffeomorphisms of pairs `(W, L) ≅ (W', L')` act, and orientation reversal of `W` gives
  `Surf(W; L) ≅ Surf(−W; −L)` (reverse the surface).
- For a closed `W` (empty boundary) and the empty link, `Surf(W; ∅)` is the set of isotopy
  classes of closed oriented surfaces in `W`.
- **Representability.** Every class `α ∈ H₂(W, L; ℤ)` whose image under the connecting map
  (`TopPair.singularHomologyδ`) is the fundamental class `[L] ∈ H₁(L; ℤ)` is the relative class
  of a surface bounded by `L`. For closed oriented `W` and `L = ∅` this is not restated: every
  class of `H₂(W; ℤ)` is the class of a closed oriented embedded surface by CharacteristicClasses
  C2.4a with `m = c = 2`
  (`TauCetiRoadmap.CharacteristicClasses.exists_isSmoothEmbedding_mapFundamentalClass_eq`;
  Gompf–Stipsicz, *4-Manifolds and Kirby Calculus*, Proposition 1.2.3). Route for the relative
  statement, which uses the orientation of `W`: let `N` be a
  closed tubular neighbourhood of `L` in `∂W` and `W' = W` with the corners of `N` rounded into the
  boundary; Lefschetz duality (AlgebraicTopology 6.4) identifies `H₂(W, N)` with
  `H²(W, ∂W ∖ int N)`, a class there is a map to `ℂP^∞ = K(ℤ, 2)` (AlgebraicTopology 8.10)
  sending `∂W ∖ int N` to the base point, which factors up to homotopy through `ℂP²` by cellular
  approximation, and the preimage of a hyperplane `ℂP¹` under a smooth approximation transverse to
  it (TangentialBordism 2.1) is a neat oriented surface representing the dual class, meeting
  `∂N` in curves homologous in `∂N` to parallel copies of the components of `L`; tubing these
  curves to the longitudes along annuli in `∂N` and extending by the collar of `L` gives a
  surface bounded by `L`.

**Checks.**
- *Unknot in the four-ball.* `H₂(D⁴, U; ℤ) ≅ H₁(U; ℤ) = ℤ`, and the class with boundary `[U]` is
  the relative class of the flat disc.

*Needs:* Layers 1, 3.3, 5; Tau Ceti `TauCeti.SmoothLinkEmbedding`,
`TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`, `TopPair.singularHomology`,
`TopPair.singularHomologyδ`; AlgebraicTopology 2.1, 2.4 (relative singular homology), 6.4, 8.10;
CharacteristicClasses C2.4a (the closed case); TangentialBordism 2.1.

### 6.2 Link cobordisms and surfaces in the four-ball

No new carrier is introduced for link cobordisms: they are surfaces bounded by links in
`W = S³ × [0, 1]` (Layer 1.1), and their category structure is KhovanovHomology 7.1's. Prove
the comparisons:

- **KhovanovHomology.** A surface in `S³ × [0, 1]` bounded by `−L₀ ⊔ L₁`, collared for the
  product collar, is a link cobordism from `L₀` to `L₁` in the sense of KhovanovHomology 7.1,
  and conversely; equivalence rel boundary (5.1) with collars fixed is KhovanovHomology 7.1's
  boundary-fixed equivalence; KhovanovHomology's composition is the gluing of 6.3 followed by
  Layer 1.1's stacking diffeomorphism `S³ × [0, 2] ≅ S³ × [0, 1]`.
- **GeometricTopology.** The same surfaces with orientation reversed are GeometricTopology
  6.5's link cobordisms (`∂Σ = L₀ ⊔ −L₁`), and GeometricTopology 6.5's concordances of links
  are those whose components are annuli each meeting both ends.
- **Tau Ceti knot cobordisms.** For knots, a connected surface bounded by `−K₀ ⊔ K₁` extends
  along its product collars to a `TauCeti.KnotCobordism K₀ K₁` with the same genus
  (`TauCeti.KnotCobordism.genus`), the comparison KhovanovHomology 7.1 states for its carrier.
- **Slice surfaces.** A compact connected orientable surface in `D⁴` bounded by a knot `K` is a
  `TauCeti.SmoothSliceSurface K` of the same genus (its fields are the two conditions of 1.2), and a disc bounded
  by `K` gives `TauCeti.IsSmoothlySlice K`. Conversely, every `TauCeti.SmoothSliceSurface K` is
  a neat embedding (its two conditions are those of 1.2), and by collaring (1.3) it is isotopic
  rel boundary, through smooth slice surfaces, to a collared neat one; so `TauCeti.sliceGenus K` is the minimal genus of
  connected surfaces bounded by `K` in `D⁴` in the sense of 6.1.
- **Capping.** Gluing `D⁴` and `S³ × [0, 1]` along `S³ = S³ × {0}` (with orientations matched)
  is `D⁴` again (Layer 1.1, shell), so a surface in `D⁴` bounded by `L₀` and a link cobordism
  from `L₀` to `L₁` compose to a surface in `D⁴` bounded by `L₁`, compatibly with equivalence
  rel boundary; this is an action of KhovanovHomology's cobordism category on
  `L ↦ Surf(D⁴; L)`. Gluing two copies of `D⁴` along `S³` by the identity, one reversed, gives
  `S⁴` with a closed surface.

**Checks.**
- *Identity.* The product cylinder `L × [0, 1]` is bounded by `−L ⊔ L` and is KhovanovHomology's
  identity; in GeometricTopology's convention it is `−(L × [0, 1])` that is a cobordism from
  `L` to itself, by the statement that the conventions differ by reversal.
- *Slice genus.* The pushed-in Seifert surface of the trefoil is a connected genus-one surface
  in `D⁴` bounded by it, and there is no disc (GeometricTopology 6.1), so
  `TauCeti.sliceGenus` of the trefoil is `1`.

*Needs:* §6.1, Layers 1–5; KhovanovHomology 7.1; GeometricTopology 6.1, 6.5; Tau Ceti
`TauCeti.KnotCobordism`, `TauCeti.KnotCobordism.genus`, `TauCeti.SmoothSliceSurface`,
`TauCeti.IsSmoothlySlice`, `TauCeti.sliceGenus`.

### 6.3 Gluing pairs along their boundaries

Sections 6.3 and 6.4 are dimension-free; surfaces in four-manifolds glued along links are the
instance `k = 1`, `n = 3`. Let `(W₁, S₁)` and `(W₂, S₂)` be compact oriented manifolds of
dimension `n + 1` with collared compact neat submanifolds of dimension `k + 1`, `Y₁ ⊆ ∂W₁` and
`Y₂ ⊆ ∂W₂` unions of boundary components, and `ψ : Y₁ ≅ Y₂` an orientation-reversing
diffeomorphism (boundary orientations, Convention 5) with `ψ(S₁ ∩ Y₁) = S₂ ∩ Y₂` as sets,
carrying the boundary orientation of `S₁ ∩ Y₁` to the reverse of that of `S₂ ∩ Y₂` when the
`S_i` are oriented. The **glued pair** is `W = W₁ ∪_ψ W₂` (GeometricTopology 1.3, with the
collars carried by the submanifolds; Hirsch, *Differential Topology*, Chapter 8, §2) with
`S = S₁ ∪ S₂` glued along the closed submanifold `L = S₁ ∩ Y₁` by `ψ`.

- `S` is a smooth compact manifold (GeometricTopology 1.3 for the source, with the collars of
  the `S_i`) and the inclusion is a collared neat embedding of `S` in `W`, with boundary the
  remaining boundary `(S₁ ∩ (∂W₁ ∖ Y₁)) ⊔ (S₂ ∩ (∂W₂ ∖ Y₂))`; orientations of `W₁`, `W₂` and of
  `S₁`, `S₂` glue to orientations of `W` and `S`.
- Changing the collars, or changing `ψ` by an isotopy of diffeomorphisms of pairs `(Y₁, L)`,
  changes the glued pair by a diffeomorphism of pairs; neat submanifolds equivalent rel boundary
  (5.1) give equivalent glued submanifolds. For surfaces this induces
  `Surf(W₁; L ⊔ L₁) × Surf(W₂; ψ(L)ʳ ⊔ L₂) → Surf(W; L₁ ⊔ L₂)` (with `ʳ` the reversed link),
  associative and unital up to the canonical diffeomorphisms, the unit being the product
  cylinder `(Y × [0, 1], L × [0, 1])` (GeometricTopology 1.3's exterior collars).
- **Euler characteristics:** `χ(S) = χ(S₁) + χ(S₂) − χ(L)` (3.4, Mayer–Vietoris); for surfaces
  `χ(L) = 0` and Euler characteristics add.
- **Relative Euler classes** (codimension two, `n = k + 2`, 2.4): for a framing `φ` of the
  normal bundle of `L` in `Y₁` (transported by `ψ` to `Y₂`) and boundary framings `φ₁`, `φ₂` on
  the remaining boundary, `e(ν_S; φ₁ ⊔ φ₂)` restricts to `e(ν_{S₁}; φ ⊔ φ₁)` and
  `e(ν_{S₂}; ψ_*φ ⊔ φ₂)` under excision. For surfaces the relative normal Euler numbers add:
  `e(Σ; φ₁ ⊔ φ₂) = e(Σ₁; φ ⊔ φ₁) + e(Σ₂; ψ_*φ ⊔ φ₂)`, and for a closed glued surface
  `e(Σ) = e(Σ₁; φ) + e(Σ₂; ψ_*φ)` (3.1–3.2, cutting a transverse section along the collar).
- **Relative homology classes** restrict: for oriented `S`, the image of the relative class of
  `S` under `H_{k+1}(W, ∂W) → H_{k+1}(W, (W ∖ int W₁) ∪ ∂W) ≅ H_{k+1}(W₁, ∂W₁)` (excision) is the
  relative class of `S₁` (3.3 for surfaces; AlgebraicTopology 6.3 in general).
- Gluing commutes with disjoint union and, in codimension two, with push-offs and parallel
  copies along framings that agree on `L`.

**Checks.**
- *Doubling.* Gluing `(D⁴, D)` with the flat disc `D` to its reverse along `(S³, U)` gives the
  unknotted sphere in `S⁴`, with `χ = 1 + 1 − 0 = 2` and `e = 0`.
- *Euler correction.* Doubling `(D³, D²)` with the flat disc along `(S², S¹)` gives `S²` in `S³`
  with `χ = 1 + 1 − χ(S¹) = 2`; doubling `(D⁵, D³)` along `(S⁴, S²)` gives `S³` in `S⁵` with
  `χ = 1 + 1 − χ(S²) = 0`, where adding the Euler characteristics would give `2`.
- *Orientation of the gluing map.* Gluing `(D⁴, D)` to a copy of itself by the identity of
  `S³`, which preserves rather than reverses the boundary orientations, gives a manifold that
  cannot be oriented compatibly with both pieces; the hypothesis on `ψ` is what makes the glued
  pair oriented.

*Needs:* Layers 1–5; GeometricTopology 1.3 (gluing along the boundary, exterior collars);
AlgebraicTopology 6.3; DifferentialGeometry 5.1 (boundary orientations).

### 6.4 Cutting along a separating hypersurface

Let `Y ⊂ W` be a compact codimension-one submanifold, either closed and contained in the
interior of `W` with a bicollar `Y × (−1, 1) → W`, or neat in `W` (`∂Y = Y ∩ ∂W`, collared),
and let `f : S → W` be a collared compact neat submanifold of dimension `k + 1`.

- **Transversality.** `f` is isotopic rel boundary, by an isotopy supported away from `∂W` in
  the first case and fixed near `∂S` in the second, to an embedding transverse to `Y`, provided
  in the second case that `∂f` is transverse to `∂Y` in `∂W` and disjoint from it. Then
  `S ∩ Y` is a closed submanifold of dimension `k` in the interior of `Y` (TangentialBordism
  2.1's relative transversality theorem for half-space sources); for surfaces it is a link.
- **Product position.** An embedding transverse to `Y` is isotopic, by an isotopy fixed on
  `S ∩ Y` and supported in the bicollar, to one meeting the bicollar in `(S ∩ Y) × (−δ, δ)` for
  some `δ > 0`: straighten along the bicollar coordinate as in 1.3.
- **Cutting.** For `Y` closed and separating, let `W₋`, `W₊` be the closures of the two sides,
  manifolds with boundary through the bicollar (the construction of GeometricTopology 1.2 with
  the bicollar in place of the radial coordinate); for `S` in product position, `S± = S ∩ W±`
  are collared neat submanifolds meeting the cut face in `S ∩ Y` (with opposite boundary
  orientations when `S` is oriented), and the glued pair of 6.3 is diffeomorphic to `(W, S)` by
  a diffeomorphism that is the identity away from the bicollar. For `Y` neat, the pieces have
  corners along `∂Y`, which are rounded away from `S` (TangentialBordism 2.1's corner rounding);
  the gluing back is GeometricTopology 1.3's face gluing followed by the same rounding, and gives
  `(W, S)` up to diffeomorphism of pairs fixed near `S`.
- **Non-separating `Y`.** For closed non-separating two-sided `Y`, the cut manifold has two
  boundary copies of `Y`, and regluing them by the identity recovers `(W, S)`.
- **Invariance.** An isotopy of `S` rel boundary through embeddings transverse to `Y` restricts
  to an isotopy of `S ∩ Y` in `Y`; for surfaces the classes of `Σ₋` and `Σ₊` (6.1) correspond
  under the bijections of 6.1 induced by that link isotopy.

**Checks.**
- *Shell decomposition.* Cutting `D⁴` along the sphere of radius `1/2` is the decomposition of
  Layer 1.1 into a small ball and `S³ × [1/2, 1]`; a surface transverse to it is cut into a
  surface in the small ball and a link cobordism (Layer 7.2).
- *Boundary condition.* The flat disc `D = {x₂ = x₃ = 0}` lies inside the neat three-ball
  `{x₃ = 0}` of `D⁴`, so it is not transverse to it, and its boundary lies in the boundary
  sphere of that ball. It meets the neat three-ball `{x₀ = 0}` transversally, in the segment
  `{x₀ = x₂ = x₃ = 0}`, an arc whose endpoints lie on the boundary sphere: without the
  condition that `∂f` avoid `∂Y`, `S ∩ Y` need not be closed.

*Needs:* §6.3; GeometricTopology 1.2, 1.3 (complements, face gluing); TangentialBordism 2.1
(relative transversality, corner rounding); DifferentialGeometry 5.5b (faces).

### Examples

The product cylinder as the identity; capping a genus-one cobordism from the unknot to the
trefoil with the flat disc to get the pushed-in Seifert surface of the trefoil; the unknotted
sphere in `S⁴` as the double of the flat disc; the shell decomposition of `D⁴`.

### Dependencies

Layers 1–5; KhovanovHomology 7.1; GeometricTopology 1.2, 1.3, 6.1, 6.5; TangentialBordism 2.1;
AlgebraicTopology 6.3; DifferentialGeometry 5.1, 5.5b; Tau Ceti's link, knot cobordism and slice carriers.

## Layer 7: height functions and movies

### 7.1 Morse position in products

Section 7.1 is dimension-free. Let `Y` be a Hausdorff, second countable manifold over a
boundaryless model `J` of dimension `n`, as in Convention 1, `Y × [0, 1]` with the structure
of Layer 1.1, `h : Y × [0, 1] → [0, 1]` the projection, and `f : S → Y × [0, 1]` a compact neat
submanifold of dimension `k + 1`, collared for the product collar, with
`∂₀S = f⁻¹(Y × {0})` and `∂₁S = f⁻¹(Y × {1})`.

- **Morse position.** `f` is isotopic rel boundary to an embedding on which `h ∘ f` is a Morse
  function on the triad `(S; ∂₀S, ∂₁S)` in the sense of GeometricTopology 1.3.1 with pairwise
  distinct critical values (`exists_neatIsotopy_isMorseOn_height`, with `Y × [0, 1]` the band of
  1.1; Hirsch, *Differential Topology*, Chapter 6, Theorem 1.2, for the density of Morse
  functions). At `∂S` the height has no critical point, since `f` is transverse to the two
  levels. Route: GeometricTopology 1.3.1 gives a Morse function `μ` on the triad
  agreeing with `h ∘ f` near `∂S`, `C¹`-close to it; the maps
  `f_t = (pr_Y ∘ f, (1 − t)(h ∘ f) + tμ)` are embeddings for `μ` close enough (openness of
  embeddings of compact manifolds), neat and collared, and form the isotopy.
- **Levels.** For a regular value `c`, `S ∩ (Y × {c})` is a closed submanifold `S_c` of `Y` of
  dimension `k`; between two critical values the levels are isotopic in `Y`, by
  GeometricTopology 1.3.1's regular bands, and the part of `S` over an interval without critical
  values is the trace of that isotopy.
- **Handles.** Over a small interval around a critical value of index `λ`, `S` is obtained from
  the product on the level below by attaching one `λ`-handle (GeometricTopology 1.3.1's
  elementary handle step).
- **Euler count.** `χ(S) − χ(∂₀S) = Σ_λ (−1)^λ c_λ`, with `c_λ` the number of critical points of
  index `λ` (GeometricTopology 1.3.1, each index-`λ` handle changing `χ` by `(−1)^λ`, with 3.4).

*Corollary (surfaces in `S³ × [0, 1]`).* For `k = 1`, `Y = S³` and `S = Σ` a surface bounded
by `−L₀ ⊔ L₁`, the regular levels are links, `χ(∂₀Σ) = 0`, and the Euler count reads
`χ(Σ) = #minima − #saddles + #maxima`. The description of the surface near each critical point
as a birth, a saddle along a band or a death is not part of this roadmap; it is built downstream
on 7.1 (Downstream consumers).

**Checks.**
- *Torus.* The standard torus movie (birth, split saddle, merge saddle, death) has `χ = 1 − 2 + 1
  = 0`; counting saddles positively would give `4`.
- *Product.* The product cylinder `S₀ × [0, 1]` has no critical points and `χ(S) = χ(S₀)`.
- *Higher dimension.* The standard `2`-sphere in `S⁴ × [0, 1]` (`k = 1`, `n = 4`), born as a
  point and dying as a point, has `c₀ = c₂ = 1` and `χ = 2`.

*Needs:* Layer 1.1, Layers 5–6; Tau Ceti `TauCeti.IsMorseOn`, `TauCeti.IsRegularValue`,
`TauCeti.scalarRegularBandChartedSpace`; GeometricTopology 1.3.1 (Morse functions on triads,
regular bands, elementary handle step).

### 7.2 Surfaces in the four-ball as capped link cobordisms

- Every surface in `D⁴` bounded by `L` is isotopic rel boundary to one disjoint from the ball of
  radius `r` for some `r > 0`: the surface is a null set in `D⁴`, so some point `q` near `0`
  misses it, and a compactly supported diffeotopy of the interior carrying `q` to `0` (Tau
  Ceti's homogeneity lemma, consumed in GeometricTopology 3.3) moves the surface off `0`;
  compactness gives `r`. By the shell decomposition (1.1),
  such a surface is the empty surface in the small ball composed (6.2, capping) with a link
  cobordism in `S³ × [r, 1]` from the empty link to `L`.
- Consequently every surface in `D⁴` bounded by `L` is isotopic rel boundary to one on which
  `‖x‖²` is Morse with distinct critical values (7.1 on the shell), and every element of
  `Surf(D⁴; L)` is the image under capping of a link cobordism in `S³ × [r, 1]` from the empty
  link to `L`, for some `0 < r < 1`.

**Checks.**
- *Flat disc.* The flat disc bounded by the unknot, minus the small ball, is the birth of an
  unknot followed by the product, with one minimum and `χ = 1`.

*Needs:* §§1.1, 6.2, 7.1; GeometricTopology 3.3 (homogeneity).

### 7.3 Movies

Movie presentations of link cobordisms are KhovanovHomology's: the movies of plane diagrams and
local events (KhovanovHomology 7.4), the movie presentation theorem with the Carter–Saito
movie moves (7.5), and the movie Euler count (7.6), all in `ℝ³ × [0, 1]` through the affine
chart of KhovanovHomology 7.3. This roadmap does not rebuild them and adds only the
identification. For links `L₀`, `L₁` avoiding the point at infinity, every surface in
`S³ × [0, 1]` bounded by `−L₀ ⊔ L₁` is isotopic rel boundary to one avoiding the infinity
cylinder (an arc meets a generic surface in no point, `1 + 2 < 4`; TangentialBordism 2.1),
hence through 6.2 is a link cobordism of KhovanovHomology 7.3's affine chart, which
KhovanovHomology 7.5 presents by a movie; the movie Euler count of KhovanovHomology 7.6 is
then the Morse count of 7.1, both being `χ(Σ)`. Link cobordisms between knots, their genus and
the signature bounds are GeometricTopology 6.5's.

*Needs:* §§6.2, 7.1; KhovanovHomology 7.3–7.6; GeometricTopology 6.5; TangentialBordism 2.1.

### Examples

The torus movie; the flat disc as a birth; the genus-one cobordism from the unknot to the
trefoil as a birth, two saddles and the trefoil levels.

### Dependencies

Layers 1, 5–6; GeometricTopology 1.3.1 and 6.5; KhovanovHomology 7.3–7.6; TangentialBordism 2.1.

## Downstream consumers

- **The SkeinLasagnaModules roadmap**: surfaces in `W` bounded by links in `∂W`
  and their equivalence rel boundary (6.1, 5.1), the representability of relative classes by
  surfaces bounded by a link (6.1), gluing along `(Y, L)` (6.3), the capping action on `D⁴` (6.2,
  7.2), push-offs along framings (4.1), framings, relative normal Euler numbers and Euler
  characteristic bookkeeping (2.4, 3.2, 3.4).
- **The FourDimensionalTorusSurgery roadmap**: the product framing of
  `T² × {0}` in `T² × D²`, framed embeddings and the change of framing by maps to the circle
  (4.3), framings of a trivial normal bundle as an `H¹(T²; ℤ)`-torsor and their existence exactly
  when the normal Euler number vanishes (2.4), normal Euler numbers (3.1) and their equality with
  the self-intersection (3.3).

- **The KnottedSurfaceMovies roadmap**: products with an interval (1.1), neat embeddings and
  collars (1.2–1.3), isotopy and isotopy extension rel boundary (5.1–5.2) and the
  dimension-free Morse position of 7.1, for its Morse movie theorem in `M × [0, 1]`, whose case
  `M = S³` describes the surfaces of 7.1's corollary event by event.

KhovanovHomology Layer 7 and GeometricTopology 6.1 and 6.5 are suppliers, not consumers: 6.2
proves the comparisons of their link cobordisms and slice surfaces with the neat surfaces here.

## Scope and ownership

Owned here: the neat-embedding predicate in the half-space category in all dimensions, its
transversality, closure properties, neatening and collars (Layer 1); the comparison of Tau
Ceti's band structure on `Y × [0, 1]` with Mathlib's product structure, its orientation, product
collar and stacking, and the disc products and shell of 1.1; the boundary comparisons of the
normal bundle of a neat embedding and neat tubular neighbourhoods of compact neat submanifolds
(Layer 2.1–2.2); for codimension-two neat
submanifolds in every dimension, normal orientations, framings, their `H¹`-torsor classification
and the Euler-class obstruction (2.3–2.4); in every dimension, isotopy and ambient isotopy rel
boundary and their extension theorem (5.1–5.2), gluing and cutting of pairs (6.3–6.4), and Morse
position for the height on `Y × [0, 1]` (7.1); and, for surfaces in
four-manifolds, normal Euler numbers (absolute and relative),
homology classes, algebraic intersection numbers and the intersection pairing on `H₂` of a
compact oriented four-manifold with boundary, push-offs and parallel copies, product framings
and framed embeddings, the isotopy invariants of 5.3, surfaces bounded by links, and Morse
position for the radius on `D⁴`.

Not owned here, with owners:

- Collars, gluing along the boundary and along faces, tubular neighbourhoods of boundaryless
  submanifolds, isotopy extension in the boundaryless setting, Morse functions on triads,
  compact surfaces and their genus, framings of knots and linking numbers in `S³`, Seifert
  surfaces, link cobordisms between knots, concordance, the slice genus and the signature
  bounds, neat local flatness: GeometricTopology (Layers 1, 2.1, 3.3, 4.1, 4.3, 6.1, 6.5).
- The collared link-cobordism category of `S³ × [0, 1]` and `ℝ³ × [0, 1]`, its composition and
  boundary-fixed equivalence, collar straightening and cylindrical ends in `ℝ³ × [0, 1]`, movies of diagrams, the statement of the movie presentation
  theorem there, the movie Euler count and the Khovanov maps of cobordisms: KhovanovHomology
  (Layer 7). The movie theorem itself, with the movie moves, relative to the boundary in thickened
  surfaces: KnottedSurfaceMovies (Layer 4).
- Immersed discs and spheres, their double points, the invariants `λ` and `μ`, Whitney moves,
  gropes and Casson handles, locally flat surfaces and the intersection form of closed
  topological four-manifolds: FourManifolds (Conventions, Layer 3).
- Thom and Euler classes, embedding Gysin maps and the self-intersection formula:
  CharacteristicClasses (Layer C2).
- Fundamental classes, Poincaré–Lefschetz duality, obstruction theory and representability:
  AlgebraicTopology (Layers 6, 8).
- Neat embeddings of compact collared manifolds into half-spaces and their stabilized
  uniqueness, transversality on manifolds with boundary, corner rounding, compact
  neighbourhoods: TangentialBordism 2.1.
- Skein lasagna modules and their gluing formulas: the SkeinLasagnaModules roadmap. Torus
  surgery and logarithmic transforms: the FourDimensionalTorusSurgery roadmap.

Not treated in any form here: surfaces meeting the corner of a cut (surfaces with tangle
boundary in pieces with corners), surface diagrams and Roseman moves for knotted surfaces in
`S⁴` beyond the movie moves of KnottedSurfaceMovies §4.1, Morse movies of tangle cobordisms in
`M × [0, 1]` (births, saddles and deaths as events, built downstream on 7.1), the classification
of knotted surfaces, the
Whitney–Massey theorem on normal Euler numbers of non-orientable surfaces (used only as a cited
value in a Check), and the adjunction and Thom-conjecture genus bounds.

## Exact supplier contracts

### From Mathlib

`Manifold.IsSmoothEmbedding`, `ModelWithCorners.boundary`, `ModelWithCorners.interior`,
`ModelWithCorners.isOpen_interior`, `ModelWithCorners.Boundaryless`, `ModelWithCorners.prod`,
`modelWithCornersEuclideanHalfSpace` (`𝓡∂ n`) on `EuclideanHalfSpace n`, whose first coordinate
is the constrained one, `Set.Icc` with its `𝓡∂ 1` structure (`instIccChartedSpace`),
`extChartAt`, `mfderiv`, `Diffeomorph`, `ContMDiffMap`, `SmoothBumpFunction`, `Circle`,
`Metric.sphere`, `Metric.closedBall`, `Bundle.TotalSpace`, `finrank_euclideanSpace_fin`,
`Set.Countable.isPathConnected_compl_of_one_lt_rank`, `Topology.IsEmbedding`,
`Real.smoothTransition`, `unitInterval`.

### From Tau Ceti

- Embeddings and normal bundles: `TauCeti.SmoothEmbedding` with
  `TauCeti.SmoothEmbedding.ofIsSmoothEmbedding` and `TauCeti.SmoothEmbedding.id`,
  `TauCeti.SmoothEmbedding.NormalSpace`, `TauCeti.SmoothEmbedding.normalSpaceFiberBundle`,
  `TauCeti.SmoothEmbedding.normalSpaceVectorBundle`,
  `TauCeti.SmoothEmbedding.normalSpaceContMDiffVectorBundle`,
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`,
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_riemannian_subset`,
  `TauCeti.IsTubularNeighborhood`.
- Isotopy: `TauCeti.SmoothIsotopy`, `TauCeti.SmoothIsotopic`, `TauCeti.Diffeotopy`,
  `TauCeti.Diffeotopy.final`, `TauCeti.Diffeotopy.smoothIsotopy`,
  `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`,
  `TauCeti.SmoothIsotopy.exists_diffeotopy_final_apply_eq`,
  `TauCeti.smoothAmbientIsotopic_iff_smoothIsotopic`.
  Section 5.4 also uses `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`.
- Boundaries and orientations: `TauCeti.boundaryChartedSpace`, `TauCeti.isManifold_boundary`,
  `TauCeti.isSmoothEmbedding_subtypeVal_boundary`, `TauCeti.tangentCoordChange_normal_pos`,
  `TauCeti.exists_isSliceChart_of_isImmersionAtOfComplement_of_preimage_boundary`,
  `TauCeti.IsLocallyFlat.of_isSmoothEmbedding_of_preimage_boundary`,
  `TauCeti.exists_isOutwardPointingField`, `TauCeti.boundaryOrientation`,
  `TauCeti.Manifold.Orientation` with its negation, `TauCeti.Orientable`,
  `TauCeti.Manifold.Orientation.toVectorBundleOrientation`.
- Regular bands, sublevels and Morse functions: `TauCeti.IsRegularValue`,
  `TauCeti.scalarRegularBandChartedSpace`, `TauCeti.isManifold_scalarRegularBand`,
  `TauCeti.boundary_scalarRegularBand`, `TauCeti.interior_scalarRegularBand`,
  `TauCeti.scalarRegularSublevelChartedSpace`, `TauCeti.isManifold_scalarRegularSublevel`,
  `TauCeti.boundary_scalarRegularSublevel`, `TauCeti.IsMorseOn`.
- Homology and characteristic classes: `TauCeti.HomologicalOrientation`,
  `TauCeti.HomologicalOrientation.fundamentalClass`,
  `TauCeti.HomologicalOrientation.mapFundamentalClass`,
  `TauCeti.HomologicalOrientation.mapFundamentalClass_eq_of_homotopic`,
  `TauCeti.HomologicalOrientation.evalFundamentalClass`, `TopPair.singularHomology`,
  `TopPair.singularHomologyFunctor`, `TopPair.singularHomologyδ`, `TauCeti.eulerClass`,
  `TauCeti.IsThomClass`, `TauCeti.eulerClass_eq_zero_of_forall_ne_zero`, `TauCeti.eulerChar`,
  `TauCeti.finsum_finrank_singularHomology_mayerVietoris`.
- Knots, links and their surfaces: `TauCeti.SmoothLinkEmbedding`,
  `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`, `TauCeti.KnotCobordism`,
  `TauCeti.KnotCobordism.genus`, `TauCeti.SmoothSliceSurface`,
  `TauCeti.IsSmoothSliceDisc`, `TauCeti.IsSmoothlySlice`, `TauCeti.sliceGenus`.

### From TauCetiRoadmap.GeometricTopology

Layer 1.1 (smooth collars as data, their existence and uniqueness as a diffeotopy relative to
the boundary), 2.1 (neat local flatness of neat smooth embeddings), 1.2 (complements with collars, used for cutting), 1.3 (gluing along the boundary
and along faces, exterior collars), 1.3.1 (Morse functions on triads, regular bands, the
elementary handle step), 1.5 (uniqueness of tubes by a diffeotopy, sphere and disc bundles),
1.7 (classification and genus of compact surfaces), 3.3 (relative isotopy extension), 4.1
(framings of knots in `S³`, Seifert framing, linking numbers), 4.3 (Seifert surfaces), 6.1
(slice genus), 6.5 (link cobordisms and the slice genus inequalities).

### From TauCetiRoadmap.KhovanovHomology

Layer 7: the collared link-cobordism carrier with its boundary-fixed equivalence, composition
and comparison with `TauCeti.KnotCobordism` (7.1), collar straightening and the cylindrical-end
and ambient-extension constructions in `ℝ³ × ℝ` (7.2), the affine chart and infinity cylinder (7.3), movies (7.4),
the movie presentation theorem (7.5) and the movie Euler count (7.6).

### From TauCetiRoadmap.FourManifolds

The intersection form `Q_M` of a closed connected oriented four-manifold (Conventions), with
which 3.3's pairing is compared; the immersed theory of Layer 3.2 is not consumed.

### From TauCetiRoadmap.CharacteristicClasses

C2.1 (Thom classes), C2.2 (Euler classes and the primary-obstruction criterion for a
nowhere-zero section), C2.3 (transverse sections represent the Euler class), C2.4 (embedding
Gysin maps, the Thom class of the normal bundle as the dual class, the self-intersection
formula), C2.4a (Thom's representation theorem in codimension two,
`TauCetiRoadmap.CharacteristicClasses.exists_isSmoothEmbedding_mapFundamentalClass_eq`: every
class of `H₂(W; ℤ)` of a closed oriented four-manifold is represented by a smoothly embedded
closed oriented surface; the closed case of 6.1).

### From TauCetiRoadmap.AlgebraicTopology

2.1 and 2.4 (relative singular homology of pairs on Tau Ceti's `TopPair`, its long exact
sequence and connecting map), 6.3 (fundamental classes with boundary, the boundaryless recharted
interior), 6.4
(Poincaré–Lefschetz duality), 8.9 (relative obstruction theory), 8.10 (representability of
`H¹(−; ℤ)` by the circle).

### From TauCetiRoadmap.TangentialBordism

2.1: neat embeddings of compact collared manifolds into half-spaces, parametric and relative
transversality for half-space sources, corner rounding, compact codimension-zero neighbourhoods
of compact sets.

### From TauCetiRoadmap.DifferentialGeometry

Layer 2 (orientations), Layer 3 (flows), 5.1 (outward-first boundary orientation), 5.5b (smooth
face structures, for the pieces with corners of 6.4).

## References

- M. W. Hirsch, *Differential Topology*, GTM 33, Springer (1976): Chapter 1, §4 (neat
  submanifolds, 1.2); Chapter 4, §6 (collars and neat submanifolds, 1.3), Theorem 5.3
  (uniqueness of tubular neighbourhoods) and Theorems 6.3 and 6.5 (tubular neighbourhoods of
  neat submanifolds, existence and uniqueness, 2.2); Chapter 6, Theorem 1.2 (density of Morse
  functions, 7.1); Chapter 8, Theorem 1.3 (isotopy extension, 5.2) and §2 (gluing manifolds
  together, 6.3).
- R. E. Gompf and A. I. Stipsicz, *4-Manifolds and Kirby Calculus*, GSM 20, AMS (1999):
  Proposition 1.2.3 (classes of `H₂` represented by embedded surfaces, 6.1).
- D. Rolfsen, *Knots and Links*, Publish or Perish (1976): Chapter 5, §D (linking numbers,
  including as intersection numbers in `D⁴`, 3.3).
- W. S. Massey, *Proof of a conjecture of Whitney*, Pacific J. Math. 31 (1969), 143–156: §2,
  Theorem (normal Euler numbers of non-orientable surfaces in `S⁴`, the Check of 3.1).
